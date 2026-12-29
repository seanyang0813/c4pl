import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p24_ent_0 : DagTree :=
  DagTree.entry 149469569160 90230509639 309510340880 [(1, .toExpr 0 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p24_ent_1 : DagTree :=
  DagTree.entry 149469569156 90230509891 309510341128 [(0, .toExpr 0 (C4Expr.staticThreat (.safePairs 131))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149473763460, opp0 := 90230575427, next0 := 309514600968, footprint := 80, threats := ⟨206208761856, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149473763460, opp0 := 90230575427, next0 := 309514600968, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90234704195, next0 := 309514600968, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90234704195, next0 := 309514600968, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90498945347, next0 := 309778842120, footprint := 72, threats := ⟨206159216640, 4194305, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90498945347, next0 := 309778842120, footprint := 55, threats := ⟨3271569603, 4061150, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 365108416835, next0 := 584388313608, footprint := 24, threats := ⟨51118080, 1065281, 262144, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 365108416835, next0 := 584388313608, footprint := 103, threats := ⟨209379668163, 7190174, 536771, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_2 : DagTree := DagTree.split p24_ent_0 458979910040 p24_ent_1

private noncomputable def p24_ent_3 : DagTree :=
  DagTree.entry 149469569156 90234703939 309514535176 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90234704195, next0 := 309514600968, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90234704195, next0 := 309514600968, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149738004612, opp0 := 90234769475, next0 := 309783036168, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 149738004612, opp0 := 90234769475, next0 := 309783036168, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90503139395, next0 := 309783036168, footprint := 66, threats := ⟨206158430400, 4194304, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 149469634692, opp0 := 90503139395, next0 := 309783036168, footprint := 61, threats := ⟨3272355843, 4061151, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469569412, opp0 := 365112610883, next0 := 584392442376, footprint := 20, threats := ⟨50343936, 66056, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 149469569412, opp0 := 365112610883, next0 := 584392442376, footprint := 107, threats := ⟨209380442307, 8189399, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_4 : DagTree :=
  DagTree.entry 149469569172 90234703947 309514535200 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634708, opp0 := 90234704203, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149469634708, opp0 := 90234704203, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469634708, opp0 := 90503139403, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 149469634708, opp0 := 90503139403, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149469569428, opp0 := 365112610891, next0 := 584392442400, footprint := 20, threats := ⟨50343936, 66056, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 149469569428, opp0 := 365112610891, next0 := 584392442400, footprint := 107, threats := ⟨209380442307, 8189399, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_5 : DagTree := DagTree.split p24_ent_3 458984104332 p24_ent_4

private noncomputable def p24_sub_6 : DagTree := DagTree.split p24_sub_2 458979910284 p24_sub_5

private noncomputable def p24_ent_7 : DagTree :=
  DagTree.entry 150342472979 89126871756 309279606816 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150342505747, opp0 := 89126888140, next0 := 309279655968, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 150342505747, opp0 := 89126888140, next0 := 309279655968, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_8 : DagTree :=
  DagTree.entry 150342477075 89126867660 309279606816 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150342509843, opp0 := 89126884044, next0 := 309279655968, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 150342509843, opp0 := 89126884044, next0 := 309279655968, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 6)]

private noncomputable def p24_sub_9 : DagTree := DagTree.split p24_ent_7 459622079795 p24_ent_8

private noncomputable def p24_ent_10 : DagTree :=
  DagTree.entry 150409585939 89160422092 309380270112 []

private noncomputable def p24_ent_11 : DagTree :=
  DagTree.entry 155779342364 83924881411 309514485856 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155779358748, opp0 := 83924881475, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 155779358748, opp0 := 83924881475, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155779342428, opp0 := 83924897795, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 155779342428, opp0 := 83924897795, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155779342428, opp0 := 84193316867, next0 := 309782921376, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 155779342428, opp0 := 84193316867, next0 := 309782921376, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155779342428, opp0 := 358802788355, next0 := 584392392864, footprint := 20, threats := ⟨50343936, 1064960, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 155779342428, opp0 := 358802788355, next0 := 584392392864, footprint := 107, threats := ⟨209380442307, 7190495, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_12 : DagTree := DagTree.split p24_ent_10 459789856051 p24_ent_11

private noncomputable def p24_sub_13 : DagTree := DagTree.split p24_sub_9 459622083891 p24_sub_12

private noncomputable def p24_sub_14 : DagTree := DagTree.split p24_sub_6 458984104372 p24_sub_13

noncomputable def p24_chunk_15 : DagTree := p24_sub_14

private noncomputable def p24_ent_16 : DagTree :=
  DagTree.entry 155813421064 83886608391 309510291536 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p24_ent_17 : DagTree :=
  DagTree.entry 156067169666 83905483329 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 705822983554, opp0 := 358783390273, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 705822983554, opp0 := 358783390273, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_18 : DagTree := DagTree.split p24_ent_16 465323712600 p24_ent_17

private noncomputable def p24_ent_19 : DagTree :=
  DagTree.entry 156067169674 83905483333 309782915088 []

private noncomputable def p24_ent_20 : DagTree :=
  DagTree.entry 156067172746 83905480261 309782915088 []

private noncomputable def p24_sub_21 : DagTree := DagTree.split p24_ent_19 465850084762 p24_ent_20

private noncomputable def p24_sub_22 : DagTree := DagTree.split p24_sub_18 465850084742 p24_sub_21

private noncomputable def p24_ent_23 : DagTree :=
  DagTree.entry 156067173256 83905479751 309782915088 []

private noncomputable def p24_ent_24 : DagTree :=
  DagTree.entry 156067173768 83905479239 309782915088 []

private noncomputable def p24_sub_25 : DagTree := DagTree.split p24_ent_23 465850088344 p24_ent_24

private noncomputable def p24_ent_26 : DagTree :=
  DagTree.entry 157847695496 81655316551 309313274128 []

private noncomputable def p24_ent_27 : DagTree :=
  DagTree.entry 157912667522 82059985473 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 707668481410, opp0 := 356937892417, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 707668481410, opp0 := 356937892417, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_28 : DagTree :=
  DagTree.entry 157912667530 82059985477 309782915088 []

private noncomputable def p24_sub_29 : DagTree := DagTree.split p24_ent_27 467695582598 p24_ent_28

private noncomputable def p24_sub_30 : DagTree := DagTree.split p24_ent_26 467160969624 p24_sub_29

private noncomputable def p24_sub_31 : DagTree := DagTree.split p24_sub_25 465850088856 p24_sub_30

private noncomputable def p24_sub_32 : DagTree := DagTree.split p24_sub_22 465850087834 p24_sub_31

noncomputable def p24_chunk_33 : DagTree := p24_sub_32

noncomputable def p24_node_34 : DagTree := DagTree.split p24_chunk_15 465293828220 p24_chunk_33

private noncomputable def p24_ent_35 : DagTree :=
  DagTree.entry 158181101962 81791551045 309782915088 []

private noncomputable def p24_ent_36 : DagTree :=
  DagTree.entry 158181102984 81791550023 309782915088 []

private noncomputable def p24_sub_37 : DagTree := DagTree.split p24_ent_35 467964017050 p24_ent_36

private noncomputable def p24_ent_38 : DagTree :=
  DagTree.entry 158214656392 81757996615 309782915088 []

private noncomputable def p24_ent_39 : DagTree :=
  DagTree.entry 158918828232 80533852167 309262942480 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 158918828248, opp0 := 80533852423, next0 := 309262942752, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 158918828248, opp0 := 80533852423, next0 := 309262942752, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_40 : DagTree := DagTree.split p24_ent_38 467997571480 p24_ent_39

private noncomputable def p24_sub_41 : DagTree := DagTree.split p24_sub_37 467964018072 p24_sub_40

private noncomputable def p24_ent_42 : DagTree :=
  DagTree.entry 158919828755 80549515980 309279606816 [(4, .toTable 4), (6, .toTable 6)]

private noncomputable def p24_ent_43 : DagTree :=
  DagTree.entry 158986937619 80583070412 309380270112 []

private noncomputable def p24_sub_44 : DagTree := DagTree.split p24_ent_42 468199435571 p24_ent_43

private noncomputable def p24_ent_45 : DagTree :=
  DagTree.entry 159993643090 79475814541 309279719712 [(6, .toTable 6)]

private noncomputable def p24_ent_46 : DagTree :=
  DagTree.entry 160006160531 79463297100 309279719712 [(6, .toTable 6)]

private noncomputable def p24_ent_47 : DagTree :=
  DagTree.entry 160006226051 79463231580 309279719712 [(6, .toMirror 6)]

private noncomputable def p24_sub_48 : DagTree := DagTree.split p24_ent_46 469285880243 p24_ent_47

private noncomputable def p24_sub_49 : DagTree := DagTree.split p24_ent_45 469273362802 p24_sub_48

private noncomputable def p24_sub_50 : DagTree := DagTree.split p24_sub_44 468367207731 p24_sub_49

private noncomputable def p24_sub_51 : DagTree := DagTree.split p24_sub_41 468181770712 p24_sub_50

noncomputable def p24_chunk_52 : DagTree := p24_sub_51

private noncomputable def p24_ent_53 : DagTree :=
  DagTree.entry 160105766922 79866892293 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_ent_54 : DagTree :=
  DagTree.entry 160105766986 79866892309 309782921376 []

private noncomputable def p24_sub_55 : DagTree := DagTree.split p24_ent_53 469888688218 p24_ent_54

private noncomputable def p24_ent_56 : DagTree :=
  DagTree.entry 160109961224 79862697991 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_ent_57 : DagTree :=
  DagTree.entry 160109961288 79862698007 309782921376 []

private noncomputable def p24_sub_58 : DagTree := DagTree.split p24_ent_56 469892882520 p24_ent_57

private noncomputable def p24_sub_59 : DagTree := DagTree.split p24_sub_55 469888688362 p24_sub_58

private noncomputable def p24_ent_60 : DagTree :=
  DagTree.entry 160361611272 79611035655 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p24_ent_61 : DagTree :=
  DagTree.entry 160361611336 79611035671 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p24_sub_62 : DagTree := DagTree.split p24_ent_60 470144520280 p24_ent_61

private noncomputable def p24_ent_63 : DagTree :=
  DagTree.entry 160361619464 79611039751 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_ent_64 : DagTree :=
  DagTree.entry 160361619528 79611039767 309782921376 []

private noncomputable def p24_ent_65 : DagTree :=
  DagTree.entry 160374202376 79598456839 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_sub_66 : DagTree := DagTree.split p24_ent_64 470144540904 p24_ent_65

private noncomputable def p24_sub_67 : DagTree := DagTree.split p24_ent_63 470144540760 p24_sub_66

private noncomputable def p24_sub_68 : DagTree := DagTree.split p24_sub_62 470144520424 p24_sub_67

private noncomputable def p24_sub_69 : DagTree := DagTree.split p24_sub_59 469892882664 p24_sub_68

noncomputable def p24_chunk_70 : DagTree := p24_sub_69

noncomputable def p24_node_71 : DagTree := DagTree.split p24_chunk_52 469285945763 p24_chunk_70

noncomputable def p24_node_72 : DagTree := DagTree.split p24_node_34 467695582618 p24_node_71

private noncomputable def p24_ent_73 : DagTree :=
  DagTree.entry 160374202440 79598456855 309782921376 []

private noncomputable def p24_ent_74 : DagTree :=
  DagTree.entry 161062675523 78406783872 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 161062675531, opp0 := 78406783876, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 161062675531, opp0 := 78406783876, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p24_sub_75 : DagTree := DagTree.split p24_ent_73 470157123816 p24_ent_74

private noncomputable def p24_ent_76 : DagTree :=
  DagTree.entry 161066804291 78402655104 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 161066804299, opp0 := 78402655108, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 161066804299, opp0 := 78402655108, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p24_ent_77 : DagTree :=
  DagTree.entry 161079387203 78390072192 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 161079387211, opp0 := 78390072196, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 161079387211, opp0 := 78390072196, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p24_sub_78 : DagTree := DagTree.split p24_ent_76 470346525767 p24_ent_77

private noncomputable def p24_sub_79 : DagTree := DagTree.split p24_sub_75 470342396999 p24_sub_78

private noncomputable def p24_ent_80 : DagTree :=
  DagTree.entry 161083557064 78385779463 309279598608 [(0, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 161083573448, opp0 := 78385787655, next0 := 309279623184, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 161083573448, opp0 := 78385787655, next0 := 309279623184, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 710839370952, opp0 := 353263686407, next0 := 1133913319440, footprint := 65, threats := ⟨206158430211, 2097160, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 710839370952, opp0 := 353263686407, next0 := 1133913319440, footprint := 62, threats := ⟨3272356032, 6158295, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_81 : DagTree :=
  DagTree.entry 161165385751 78807388360 309783036192 []

private noncomputable def p24_sub_82 : DagTree := DagTree.split p24_ent_80 470363155672 p24_ent_81

private noncomputable def p24_ent_83 : DagTree :=
  DagTree.entry 161165385813 78807388298 309783036192 []

private noncomputable def p24_ent_84 : DagTree :=
  DagTree.entry 162169892867 77333119168 309313274116 [(0, .toMirror 6), (1, .toTable 1)]

private noncomputable def p24_sub_85 : DagTree := DagTree.split p24_ent_83 470948422005 p24_ent_84

private noncomputable def p24_sub_86 : DagTree := DagTree.split p24_sub_82 470948421943 p24_sub_85

private noncomputable def p24_sub_87 : DagTree := DagTree.split p24_sub_79 470359108679 p24_sub_86

noncomputable def p24_chunk_88 : DagTree := p24_sub_87

private noncomputable def p24_ent_89 : DagTree :=
  DagTree.entry 162169893379 77333119424 309313274884 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (1, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p24_ent_90 : DagTree :=
  DagTree.entry 162169893514 77333119301 309313274896 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (1, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p24_sub_91 : DagTree := DagTree.split p24_ent_89 471483168263 p24_ent_90

private noncomputable def p24_ent_92 : DagTree :=
  DagTree.entry 162174087304 77328924743 309313274128 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p24_ent_93 : DagTree :=
  DagTree.entry 162438320135 77534339160 309782921376 [(1, .toTable 1)]

private noncomputable def p24_sub_94 : DagTree := DagTree.split p24_ent_92 471487361432 p24_ent_93

private noncomputable def p24_sub_95 : DagTree := DagTree.split p24_sub_91 471483168410 p24_sub_94

private noncomputable def p24_ent_96 : DagTree :=
  DagTree.entry 162438320391 77534339288 309782921760 []

private noncomputable def p24_ent_97 : DagTree :=
  DagTree.entry 163245731926 76253085833 309309079840 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 97))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 438123638870, opp0 := 76257280137, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 1024, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 438123638870, opp0 := 76257280137, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249926230, opp0 := 351130992777, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249926230, opp0 := 351130992777, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_98 : DagTree := DagTree.split p24_ent_96 472221242151 p24_ent_97

private noncomputable def p24_ent_99 : DagTree :=
  DagTree.entry 163312869389 76391403538 309514535008 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312934925, opp0 := 76391403602, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163312934925, opp0 := 76391403602, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76391469074, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76391469074, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76659838994, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76659838994, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 351269310482, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 8322, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 351269310482, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8247133, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_100 : DagTree :=
  DagTree.entry 163312869389 76659838978 309782970448 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76659838994, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76659838994, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659839042, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659839042, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659904514, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659904514, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 351537745922, next0 := 584660877408, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 351537745922, next0 := 584660877408, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_101 : DagTree :=
  DagTree.entry 163598065672 76374642695 309782970448 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163598065736, opp0 := 76374642711, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 163598065736, opp0 := 76374642711, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163598065688, opp0 := 76374708231, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163598065688, opp0 := 76374708231, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163598065688, opp0 := 351252549639, next0 := 584660877408, footprint := 6, threats := ⟨12480, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 163598065688, opp0 := 351252549639, next0 := 584660877408, footprint := 121, threats := ⟨209430773763, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_102 : DagTree := DagTree.split p24_ent_100 473095839837 p24_ent_101

private noncomputable def p24_sub_103 : DagTree := DagTree.split p24_ent_99 472827404397 p24_sub_102

private noncomputable def p24_sub_104 : DagTree := DagTree.split p24_sub_98 472554811766 p24_sub_103

private noncomputable def p24_sub_105 : DagTree := DagTree.split p24_sub_95 472221241511 p24_sub_104

noncomputable def p24_chunk_106 : DagTree := p24_sub_105

noncomputable def p24_node_107 : DagTree := DagTree.split p24_chunk_88 471483166983 p24_chunk_106

private noncomputable def p24_ent_108 : DagTree :=
  DagTree.entry 165475082248 74229256199 309514600528 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 165475082312, opp0 := 74229256215, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 165475082312, opp0 := 74229256215, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 165475082264, opp0 := 74229256263, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 165475082264, opp0 := 74229256263, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 165475082264, opp0 := 74497691655, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 512, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 165475082264, opp0 := 74497691655, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 165475082264, opp0 := 349107163143, next0 := 584392507488, footprint := 18, threats := ⟨50331840, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 165475082264, opp0 := 349107163143, next0 := 584392507488, footprint := 109, threats := ⟨209380454403, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_109 : DagTree :=
  DagTree.entry 166464852615 73507807560 309782922256 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 166464853639, opp0 := 73507807576, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 166464853639, opp0 := 73507807576, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 166464852631, opp0 := 73507808584, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 166464852631, opp0 := 73507808584, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 166464852631, opp0 := 348385714504, next0 := 584660829216, footprint := 6, threats := ⟨12480, 1544, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 166464852631, opp0 := 348385714504, next0 := 584660829216, footprint := 121, threats := ⟨209430773763, 8253911, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_110 : DagTree := DagTree.split p24_ent_108 474989682776 p24_ent_109

private noncomputable def p24_ent_111 : DagTree :=
  DagTree.entry 206193894151 90232024 276094388256 [(4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 755949708039, opp0 := 274968138968, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 755949708039, opp0 := 274968138968, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_112 : DagTree :=
  DagTree.entry 206195400733 88723522 276094386336 [(4, .toTable 4), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 755951214621, opp0 := 274966630466, next0 := 1100728107168, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 755951214621, opp0 := 274966630466, next0 := 1100728107168, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_113 : DagTree := DagTree.split p24_ent_111 482288282407 p24_ent_112

private noncomputable def p24_sub_114 : DagTree := DagTree.split p24_sub_110 476247774871 p24_sub_113

private noncomputable def p24_ent_115 : DagTree :=
  DagTree.entry 206195400733 222875714 276228538528 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p24_ent_116 : DagTree :=
  DagTree.entry 206195466269 491311170 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 275369218114, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 275369218114, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_117 : DagTree := DagTree.split p24_ent_115 482423939261 p24_ent_116

private noncomputable def p24_ent_118 : DagTree :=
  DagTree.entry 206262521864 419995655 276492779600 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 0), (3, .toTable 5), (6, .toTable 0)]

private noncomputable def p24_ent_119 : DagTree :=
  DagTree.entry 206262521992 419995719 276492779792 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p24_ent_120 : DagTree :=
  DagTree.entry 206262521880 420061191 276492845152 [(1, .toTable 1), (3, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266716184, opp0 := 275297968135, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 206266716184, opp0 := 275297968135, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_121 : DagTree := DagTree.split p24_ent_119 482755301784 p24_ent_120

private noncomputable def p24_sub_122 : DagTree := DagTree.split p24_ent_118 482755301464 p24_sub_121

private noncomputable def p24_sub_123 : DagTree := DagTree.split p24_sub_117 482692505789 p24_sub_122

private noncomputable def p24_sub_124 : DagTree := DagTree.split p24_sub_114 482289787069 p24_sub_123

noncomputable def p24_chunk_125 : DagTree := p24_sub_124

private noncomputable def p24_ent_126 : DagTree :=
  DagTree.entry 206262522008 420061255 276492845344 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266716312, opp0 := 420061511, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 206266716312, opp0 := 420061511, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_127 : DagTree :=
  DagTree.entry 206262587400 419995671 276492845152 [(1, .toTable 1), (3, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266781704, opp0 := 275297902615, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 206266781704, opp0 := 275297902615, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_128 : DagTree := DagTree.split p24_ent_126 482755367352 p24_ent_127

private noncomputable def p24_ent_129 : DagTree :=
  DagTree.entry 206262587528 419995735 276492845344 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266781832, opp0 := 419995991, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 206266781832, opp0 := 419995991, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_130 : DagTree :=
  DagTree.entry 206462329607 224449752 276497041440 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 756218143495, opp0 := 275102356696, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 756218143495, opp0 := 275102356696, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_131 : DagTree := DagTree.split p24_ent_129 482755432872 p24_ent_130

private noncomputable def p24_sub_132 : DagTree := DagTree.split p24_sub_128 482755432552 p24_sub_131

private noncomputable def p24_ent_133 : DagTree :=
  DagTree.entry 206463836189 222941250 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 756219650077, opp0 := 275100848194, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 756219650077, opp0 := 275100848194, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_134 : DagTree :=
  DagTree.entry 206160274183 1080055000 277050591264 [(2, .toTable 2), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toTable 6), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 208307757831, opp0 := 275957961944, next0 := 554075981856, footprint := 48, threats := ⟨3271557120, 2129920, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 208307757831, opp0 := 275957961944, next0 := 554075981856, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_135 : DagTree := DagTree.split p24_ent_133 482960875709 p24_ent_134

private noncomputable def p24_ent_136 : DagTree :=
  DagTree.entry 206160339719 1080087768 277050689568 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toTable 6), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 208307823367, opp0 := 275957994712, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2129920, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 208307823367, opp0 := 275957994712, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_137 : DagTree :=
  DagTree.entry 206243684360 1109987335 277163933776 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206243684424, opp0 := 1109987351, next0 := 277163933856, footprint := 72, threats := ⟨206159216640, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 206243684424, opp0 := 1109987351, next0 := 277163933856, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206243684376, opp0 := 1109987399, next0 := 277163933856, footprint := 72, threats := ⟨206159216640, 524289, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 206243684376, opp0 := 1109987399, next0 := 277163933856, footprint := 55, threats := ⟨3271569603, 7731166, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206243684376, opp0 := 1114181639, next0 := 277168128096, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 206243684376, opp0 := 1114181639, next0 := 277168128096, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206243684376, opp0 := 275987894279, next0 := 552041840736, footprint := 10, threats := ⟨786624, 1, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 206243684376, opp0 := 275987894279, next0 := 552041840736, footprint := 117, threats := ⟨209429999619, 8255454, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_138 : DagTree :=
  DagTree.entry 206329634824 1158156359 277298053264 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206333829128, opp0 := 1158156375, next0 := 277302247584, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 206333829128, opp0 := 1158156375, next0 := 277302247584, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206333829128, opp0 := 1426591815, next0 := 277570683024, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 206333829128, opp0 := 1426591815, next0 := 277570683024, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206333829128, opp0 := 276036063303, next0 := 552180154512, footprint := 17, threats := ⟨50331651, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 206333829128, opp0 := 276036063303, next0 := 552180154512, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_139 : DagTree := DagTree.split p24_ent_137 483407618136 p24_ent_138

private noncomputable def p24_sub_140 : DagTree := DagTree.split p24_ent_136 483211029287 p24_sub_139

private noncomputable def p24_sub_141 : DagTree := DagTree.split p24_sub_135 483210865447 p24_sub_140

private noncomputable def p24_sub_142 : DagTree := DagTree.split p24_sub_132 482959371047 p24_sub_141

noncomputable def p24_chunk_143 : DagTree := p24_sub_142

noncomputable def p24_node_144 : DagTree := DagTree.split p24_chunk_125 482755367032 p24_chunk_143

noncomputable def p24_node_145 : DagTree := DagTree.split p24_node_107 473381036120 p24_node_144

noncomputable def p24_node_146 : DagTree := DagTree.split p24_node_72 470157123672 p24_node_145

private noncomputable def p24_ent_147 : DagTree :=
  DagTree.entry 206329634952 1162350663 277302247696 []

private noncomputable def p24_ent_148 : DagTree :=
  DagTree.entry 206210082244 1550324227 277570668552 []

private noncomputable def p24_sub_149 : DagTree := DagTree.split p24_ent_147 483631882648 p24_ent_148

private noncomputable def p24_ent_150 : DagTree :=
  DagTree.entry 207233507843 23630272 277067400196 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207233508867, opp0 := 23630276, next0 := 277067401224, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 207233508867, opp0 := 23630276, next0 := 277067401224, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207233507847, opp0 := 23631296, next0 := 277067401224, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 207233507847, opp0 := 23631296, next0 := 277067401224, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207233507847, opp0 := 23695808, next0 := 277067465736, footprint := 66, threats := ⟨206158430400, 524808, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 207233507847, opp0 := 23695808, next0 := 277067465736, footprint := 61, threats := ⟨3272355843, 7730647, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207233507847, opp0 := 274901537216, next0 := 551945307144, footprint := 6, threats := ⟨12480, 8840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 207233507847, opp0 := 274901537216, next0 := 551945307144, footprint := 121, threats := ⟨209430773763, 8246615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_151 : DagTree :=
  DagTree.entry 207233507847 57184704 277100954632 [(0, .toTable 6)]

private noncomputable def p24_sub_152 : DagTree := DagTree.split p24_ent_150 484300908039 p24_ent_151

private noncomputable def p24_sub_153 : DagTree := DagTree.split p24_sub_149 483780750796 p24_sub_152

private noncomputable def p24_ent_154 : DagTree :=
  DagTree.entry 207336263688 424189959 277570715728 []

private noncomputable def p24_ent_155 : DagTree :=
  DagTree.entry 207336263704 424255495 277570781280 []

private noncomputable def p24_sub_156 : DagTree := DagTree.split p24_ent_154 484906979416 p24_ent_155

private noncomputable def p24_ent_157 : DagTree :=
  DagTree.entry 207336329224 424189975 277570781280 []

private noncomputable def p24_ent_158 : DagTree :=
  DagTree.entry 206244151304 3256877063 279311290448 [(0, .toTable 6), (1, .toExpr 2 (C4Expr.staticThreat (.steady 22))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 22))), (3, .toTable 6), (4, .toTable 6), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p24_sub_159 : DagTree := DagTree.split p24_ent_157 484907110504 p24_ent_158

private noncomputable def p24_sub_160 : DagTree := DagTree.split p24_sub_156 484907044984 p24_sub_159

private noncomputable def p24_sub_161 : DagTree := DagTree.split p24_sub_153 484334462479 p24_sub_160

noncomputable def p24_chunk_162 : DagTree := p24_sub_161

private noncomputable def p24_ent_163 : DagTree :=
  DagTree.entry 206210082244 3429372419 279449716744 []

private noncomputable def p24_ent_164 : DagTree :=
  DagTree.entry 206214275788 3425178899 279449716768 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p24_sub_165 : DagTree := DagTree.split p24_ent_163 485659798988 p24_ent_164

private noncomputable def p24_ent_166 : DagTree :=
  DagTree.entry 206329634952 3305640007 279445537040 []

private noncomputable def p24_ent_167 : DagTree :=
  DagTree.entry 206348501196 3290969859 279449733136 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p24_sub_168 : DagTree := DagTree.split p24_ent_166 485775171992 p24_ent_167

private noncomputable def p24_sub_169 : DagTree := DagTree.split p24_sub_165 485663992556 p24_sub_168

private noncomputable def p24_ent_170 : DagTree :=
  DagTree.entry 206348566732 3291002627 279449831440 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_171 : DagTree :=
  DagTree.entry 206214275788 3693614339 279718152208 [(0, .toTable 2), (2, .toTable 0), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p24_sub_172 : DagTree := DagTree.split p24_ent_170 485798398172 p24_ent_171

private noncomputable def p24_ent_173 : DagTree :=
  DagTree.entry 206214275804 3693630723 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 7988598019, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 7988598019, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_174 : DagTree :=
  DagTree.entry 206214292172 3693614355 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 7988581651, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 7988581651, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_175 : DagTree :=
  DagTree.entry 206214341340 3693663491 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p24_sub_176 : DagTree := DagTree.split p24_ent_174 485932460780 p24_ent_175

private noncomputable def p24_sub_177 : DagTree := DagTree.split p24_ent_173 485932444412 p24_sub_176

private noncomputable def p24_sub_178 : DagTree := DagTree.split p24_sub_172 485932427996 p24_sub_177

private noncomputable def p24_sub_179 : DagTree := DagTree.split p24_sub_169 485798234332 p24_sub_178

noncomputable def p24_chunk_180 : DagTree := p24_sub_179

noncomputable def p24_node_181 : DagTree := DagTree.split p24_chunk_162 485555441752 p24_chunk_180

private noncomputable def p24_ent_182 : DagTree :=
  DagTree.entry 206214342348 3693662483 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p24_ent_183 : DagTree :=
  DagTree.entry 206214350540 3693654291 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p24_sub_184 : DagTree := DagTree.split p24_ent_182 485932609260 p24_ent_183

private noncomputable def p24_ent_185 : DagTree :=
  DagTree.entry 206214357708 3693647123 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p24_ent_186 : DagTree :=
  DagTree.entry 206333878934 3574125897 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_sub_187 : DagTree := DagTree.split p24_ent_185 485932624620 p24_ent_186

private noncomputable def p24_sub_188 : DagTree := DagTree.split p24_sub_184 485932617452 p24_sub_187

private noncomputable def p24_ent_189 : DagTree :=
  DagTree.entry 206348501196 3559403795 279718167072 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214938435788, opp0 := 7854371091, next0 := 292603068960, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214938435788, opp0 := 7854371091, next0 := 292603068960, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_190 : DagTree :=
  DagTree.entry 206348566732 3559436563 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_sub_191 : DagTree := DagTree.split p24_ent_189 486066668268 p24_ent_190

private noncomputable def p24_ent_192 : DagTree :=
  DagTree.entry 206348567756 3559437075 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_193 : DagTree :=
  DagTree.entry 206482711244 3425195283 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215072645836, opp0 := 7720162579, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215072645836, opp0 := 7720162579, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_194 : DagTree :=
  DagTree.entry 206482719436 3425187091 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215072654028, opp0 := 7720154387, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215072654028, opp0 := 7720154387, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_195 : DagTree := DagTree.split p24_ent_193 486200879852 p24_ent_194

private noncomputable def p24_sub_196 : DagTree := DagTree.split p24_ent_192 486066834668 p24_sub_195

private noncomputable def p24_sub_197 : DagTree := DagTree.split p24_sub_191 486066832108 p24_sub_196

private noncomputable def p24_sub_198 : DagTree := DagTree.split p24_sub_188 486052145846 p24_sub_197

noncomputable def p24_chunk_199 : DagTree := p24_sub_198

private noncomputable def p24_ent_200 : DagTree :=
  DagTree.entry 206482776780 3425228051 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p24_ent_201 : DagTree :=
  DagTree.entry 206482784972 3425219859 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p24_sub_202 : DagTree := DagTree.split p24_ent_200 486201043692 p24_ent_201

private noncomputable def p24_ent_203 : DagTree :=
  DagTree.entry 206602248854 3305755977 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_204 : DagTree :=
  DagTree.entry 207233507847 2166919624 279210689552 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p24_sub_205 : DagTree := DagTree.split p24_ent_203 486320515766 p24_ent_204

private noncomputable def p24_sub_206 : DagTree := DagTree.split p24_sub_202 486201051884 p24_sub_205

private noncomputable def p24_ent_207 : DagTree :=
  DagTree.entry 207233507851 2166919620 279210689552 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p24_ent_208 : DagTree :=
  DagTree.entry 207300616711 2200474056 279311352848 [(5, .toTable 4)]

private noncomputable def p24_sub_209 : DagTree := DagTree.split p24_ent_207 486444197403 p24_ent_208

private noncomputable def p24_ent_210 : DagTree :=
  DagTree.entry 207300616715 2200474052 279311352848 [(5, .toTable 4)]

private noncomputable def p24_ent_211 : DagTree :=
  DagTree.entry 207267123207 2368249944 279445635232 [(3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p24_ent_212 : DagTree :=
  DagTree.entry 207267123207 2372444232 279449829520 [(0, .toTable 4), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p24_sub_213 : DagTree := DagTree.split p24_ent_211 486712758439 p24_ent_212

private noncomputable def p24_sub_214 : DagTree := DagTree.split p24_ent_210 486611969563 p24_sub_213

private noncomputable def p24_sub_215 : DagTree := DagTree.split p24_sub_209 486611969559 p24_sub_214

private noncomputable def p24_sub_216 : DagTree := DagTree.split p24_sub_206 486444197399 p24_sub_215

noncomputable def p24_chunk_217 : DagTree := p24_sub_216

noncomputable def p24_node_218 : DagTree := DagTree.split p24_chunk_199 486200888044 p24_chunk_217

noncomputable def p24_node_219 : DagTree := DagTree.split p24_node_181 485932608252 p24_node_218

private noncomputable def p24_ent_220 : DagTree :=
  DagTree.entry 207267123207 2636685384 279714070672 [(0, .toTable 3), (3, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p24_ent_221 : DagTree :=
  DagTree.entry 207267123223 2640879688 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 6935846984, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6324224, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 6935846984, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1931231, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_222 : DagTree := DagTree.split p24_ent_220 486981193879 p24_ent_221

private noncomputable def p24_ent_223 : DagTree :=
  DagTree.entry 207271317511 2636685400 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 6931652696, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 6931652696, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p24_ent_224 : DagTree :=
  DagTree.entry 207535558663 2372444248 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216125493255, opp0 := 6667411544, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 216125493255, opp0 := 6667411544, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p24_sub_225 : DagTree := DagTree.split p24_ent_223 486989582503 p24_ent_224

private noncomputable def p24_sub_226 : DagTree := DagTree.split p24_sub_222 486985388215 p24_sub_225

private noncomputable def p24_ent_227 : DagTree :=
  DagTree.entry 208342884381 1162465346 279315611808 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216932818973, opp0 := 5457432642, next0 := 292200513696, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 216932818973, opp0 := 5457432642, next0 := 292200513696, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_228 : DagTree :=
  DagTree.entry 208342884381 1296617538 279449764000 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p24_sub_229 : DagTree := DagTree.split p24_ent_227 487658496189 p24_ent_228

private noncomputable def p24_ent_230 : DagTree :=
  DagTree.entry 208342949917 1565052994 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 5860020290, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 5860020290, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_231 : DagTree :=
  DagTree.entry 208611319837 1296683074 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 217201254429, opp0 := 5591650370, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 217201254429, opp0 := 5591650370, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_232 : DagTree :=
  DagTree.entry 209515196552 388497479 279713956112 [(1, .toTable 5)]

private noncomputable def p24_sub_233 : DagTree := DagTree.split p24_ent_231 488329584829 p24_ent_232

private noncomputable def p24_sub_234 : DagTree := DagTree.split p24_ent_230 488061214909 p24_sub_233

private noncomputable def p24_sub_235 : DagTree := DagTree.split p24_sub_229 487792648381 p24_sub_234

private noncomputable def p24_sub_236 : DagTree := DagTree.split p24_sub_226 487253823655 p24_sub_235

noncomputable def p24_chunk_237 : DagTree := p24_sub_236

private noncomputable def p24_ent_238 : DagTree :=
  DagTree.entry 209687245320 220759511 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p24_ent_239 : DagTree :=
  DagTree.entry 207336251417 6598217734 283744731232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336316953, opp0 := 6598217798, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 207336316953, opp0 := 6598217798, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336251481, opp0 := 6598283270, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 207336251481, opp0 := 6598283270, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336251481, opp0 := 6866653190, next0 := 284013166752, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 207336251481, opp0 := 6866653190, next0 := 284013166752, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336251481, opp0 := 281476124678, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 8322, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 207336251481, opp0 := 281476124678, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 8247133, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_240 : DagTree := DagTree.split p24_ent_238 489405512232 p24_ent_239

private noncomputable def p24_ent_241 : DagTree :=
  DagTree.entry 207434834439 6495441352 283740537872 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p24_ent_242 : DagTree :=
  DagTree.entry 207434834443 6495441348 283740537872 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p24_sub_243 : DagTree := DagTree.split p24_ent_241 491175372311 p24_ent_242

private noncomputable def p24_sub_244 : DagTree := DagTree.split p24_sub_240 491080982649 p24_sub_243

private noncomputable def p24_ent_245 : DagTree :=
  DagTree.entry 210455232520 3223322631 283488817232 [(0, .toTable 5), (1, .toExpr 2 (C4Expr.staticThreat (.steady 38))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 38))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 6), (6, .toTable 3)]

private noncomputable def p24_ent_246 : DagTree :=
  DagTree.entry 210476220498 3223433357 283509915936 [(5, .toTable 5), (6, .toTable 6)]

private noncomputable def p24_sub_247 : DagTree := DagTree.split p24_ent_245 493944049752 p24_ent_246

private noncomputable def p24_ent_248 : DagTree :=
  DagTree.entry 210557509655 3645460680 284013232416 []

private noncomputable def p24_ent_249 : DagTree :=
  DagTree.entry 210825945095 3377025240 284013232416 []

private noncomputable def p24_ent_250 : DagTree :=
  DagTree.entry 211631222788 2303246411 283744731280 []

private noncomputable def p24_sub_251 : DagTree := DagTree.split p24_ent_249 494839177511 p24_ent_250

private noncomputable def p24_sub_252 : DagTree := DagTree.split p24_ent_248 494570742071 p24_sub_251

private noncomputable def p24_sub_253 : DagTree := DagTree.split p24_sub_247 493986136434 p24_sub_252

private noncomputable def p24_sub_254 : DagTree := DagTree.split p24_sub_244 491175372315 p24_sub_253

noncomputable def p24_chunk_255 : DagTree := p24_sub_254

noncomputable def p24_node_256 : DagTree := DagTree.split p24_chunk_237 489229152664 p24_chunk_255

private noncomputable def p24_ent_257 : DagTree :=
  DagTree.entry 211631222804 2303311947 283744796832 []

private noncomputable def p24_ent_258 : DagTree :=
  DagTree.entry 211631288324 2303246427 283744796832 []

private noncomputable def p24_sub_259 : DagTree := DagTree.split p24_ent_257 495376019636 p24_ent_258

private noncomputable def p24_ent_260 : DagTree :=
  DagTree.entry 211631218709 2571685962 284013166752 []

private noncomputable def p24_ent_261 : DagTree :=
  DagTree.entry 211631222804 2571681867 284013166752 []

private noncomputable def p24_sub_262 : DagTree := DagTree.split p24_ent_260 495644385461 p24_ent_261

private noncomputable def p24_sub_263 : DagTree := DagTree.split p24_sub_259 495376085156 p24_sub_262

private noncomputable def p24_ent_264 : DagTree :=
  DagTree.entry 211631218709 2571751434 284013232224 []

private noncomputable def p24_ent_265 : DagTree :=
  DagTree.entry 211631222804 2571747339 284013232224 []

private noncomputable def p24_sub_266 : DagTree := DagTree.split p24_ent_264 495644450933 p24_ent_265

private noncomputable def p24_ent_267 : DagTree :=
  DagTree.entry 211899654149 2303316042 284013232272 []

private noncomputable def p24_ent_268 : DagTree :=
  DagTree.entry 213810163848 388497735 284008923664 []

private noncomputable def p24_ent_269 : DagTree :=
  DagTree.entry 210454241480 11814375431 292078878992 [(1, .toTable 1)]

private noncomputable def p24_sub_270 : DagTree := DagTree.split p24_ent_268 497819087512 p24_ent_269

private noncomputable def p24_sub_271 : DagTree := DagTree.split p24_ent_267 495912886421 p24_sub_270

private noncomputable def p24_sub_272 : DagTree := DagTree.split p24_sub_266 495644455028 p24_sub_271

private noncomputable def p24_sub_273 : DagTree := DagTree.split p24_sub_263 495644389556 p24_sub_272

noncomputable def p24_chunk_274 : DagTree := p24_sub_273

private noncomputable def p24_ent_275 : DagTree :=
  DagTree.entry 210454241992 11814375687 292078879760 []

private noncomputable def p24_ent_276 : DagTree :=
  DagTree.entry 211631222804 10893181003 292334665888 []

private noncomputable def p24_sub_277 : DagTree := DagTree.split p24_ent_275 502533121752 p24_ent_276

private noncomputable def p24_ent_278 : DagTree :=
  DagTree.entry 211631284245 11161620554 292603166880 []

private noncomputable def p24_ent_279 : DagTree :=
  DagTree.entry 211631288340 11161616459 292603166880 []

private noncomputable def p24_sub_280 : DagTree := DagTree.split p24_ent_278 504234451125 p24_ent_279

private noncomputable def p24_sub_281 : DagTree := DagTree.split p24_sub_277 503965888692 p24_sub_280

private noncomputable def p24_ent_282 : DagTree :=
  DagTree.entry 211899654165 10893250634 292603166880 []

private noncomputable def p24_ent_283 : DagTree :=
  DagTree.entry 211899658260 10893246539 292603166880 []

private noncomputable def p24_sub_284 : DagTree := DagTree.split p24_ent_282 504502821045 p24_ent_283

private noncomputable def p24_ent_285 : DagTree :=
  DagTree.entry 211899723780 10893181019 292603166880 []

private noncomputable def p24_ent_286 : DagTree :=
  DagTree.entry 214800048328 7523028999 292133339408 [(1, .toTable 4)]

private noncomputable def p24_ent_287 : DagTree :=
  DagTree.entry 214834085896 7551844359 292196192336 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 22)))]

private noncomputable def p24_sub_288 : DagTree := DagTree.split p24_ent_286 506933387736 p24_ent_287

private noncomputable def p24_sub_289 : DagTree := DagTree.split p24_ent_285 504502890660 p24_sub_288

private noncomputable def p24_sub_290 : DagTree := DagTree.split p24_sub_284 504502825140 p24_sub_289

private noncomputable def p24_sub_291 : DagTree := DagTree.split p24_sub_281 504234455220 p24_sub_290

noncomputable def p24_chunk_292 : DagTree := p24_sub_291

noncomputable def p24_node_293 : DagTree := DagTree.split p24_chunk_274 502533120472 p24_chunk_292

noncomputable def p24_node_294 : DagTree := DagTree.split p24_node_256 495375954068 p24_node_293

noncomputable def p24_node_295 : DagTree := DagTree.split p24_node_219 486716952727 p24_node_294

noncomputable def p24_node_296 : DagTree := DagTree.split p24_node_146 483627688088 p24_node_295

private noncomputable def p24_ent_297 : DagTree :=
  DagTree.entry 214867157192 7523029255 292200448528 [(4, .toExpr 1 (C4Expr.staticThreat (.safePairs 66724)))]

private noncomputable def p24_ent_298 : DagTree :=
  DagTree.entry 214783836189 7740633090 292334731360 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215052271645, opp0 := 7740633154, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215052271645, opp0 := 7740633154, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 8009068546, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6324224, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 8009068546, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1931231, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 24920502274, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 24920502274, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 282618540034, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 282618540034, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_299 : DagTree := DagTree.split p24_ent_297 507067605720 p24_ent_298

private noncomputable def p24_ent_300 : DagTree :=
  DagTree.entry 214783868939 7740600340 292334731360 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 8009035796, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 8009035796, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 24920469524, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 24920469524, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 282618507284, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 282618507284, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_301 : DagTree :=
  DagTree.entry 214804210380 7720146195 292334618656 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215072645836, opp0 := 7720162579, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215072645836, opp0 := 7720162579, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 7988581651, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 7988581651, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 24900015379, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 24900015379, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 282598053139, next0 := 567212541984, footprint := 48, threats := ⟨3271557120, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 282598053139, next0 := 567212541984, footprint := 79, threats := ⟨206159229123, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_302 : DagTree := DagTree.split p24_ent_300 507118600299 p24_ent_301

private noncomputable def p24_sub_303 : DagTree := DagTree.split p24_sub_299 507118567549 p24_sub_302

private noncomputable def p24_ent_304 : DagTree :=
  DagTree.entry 214850355271 7674015752 292334633104 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215118790727, opp0 := 7674015768, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215118790727, opp0 := 7674015768, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214850355287, opp0 := 7942451208, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214850355287, opp0 := 7942451208, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214850355287, opp0 := 24853884936, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4726912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 214850355287, opp0 := 24853884936, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3528543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214850355287, opp0 := 282551922696, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 2138240, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 214850355287, opp0 := 282551922696, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 6117215, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_305 : DagTree :=
  DagTree.entry 214804210380 7988581635 292603054096 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 7988581651, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214804226764, opp0 := 7988581651, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 7988598019, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 7988598019, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 25168450819, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 25168450819, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 282866488579, next0 := 567480961056, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 214804210396, opp0 := 282866488579, next0 := 567480961056, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_306 : DagTree := DagTree.split p24_ent_304 507184988375 p24_ent_305

private noncomputable def p24_ent_307 : DagTree :=
  DagTree.entry 215823442439 6461886920 292095591440 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (4, .toTable 2), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_ent_308 : DagTree :=
  DagTree.entry 215823442443 6461886916 292095591440 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (4, .toTable 2), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_sub_309 : DagTree := DagTree.split p24_ent_307 507919033879 p24_ent_308

private noncomputable def p24_sub_310 : DagTree := DagTree.split p24_sub_306 507407264476 p24_sub_309

private noncomputable def p24_sub_311 : DagTree := DagTree.split p24_sub_303 507138829036 p24_sub_310

noncomputable def p24_chunk_312 : DagTree := p24_sub_311

private noncomputable def p24_ent_313 : DagTree :=
  DagTree.entry 215823507975 6495441352 292129211408 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p24_ent_314 : DagTree :=
  DagTree.entry 215823507979 6495441348 292129211408 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p24_sub_315 : DagTree := DagTree.split p24_ent_313 507952719383 p24_ent_314

private noncomputable def p24_ent_316 : DagTree :=
  DagTree.entry 215859077256 6526865479 292196204816 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 65)))]

private noncomputable def p24_ent_317 : DagTree :=
  DagTree.entry 215857057799 6663217240 292330537120 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216125493255, opp0 := 6667411544, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 216125493255, opp0 := 6667411544, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 6931652696, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 6931652696, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 23843086424, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 23843086424, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 281541124184, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2138240, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 281541124184, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6117215, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_318 : DagTree := DagTree.split p24_ent_316 508055282072 p24_ent_317

private noncomputable def p24_sub_319 : DagTree := DagTree.split p24_sub_315 507952719387 p24_sub_318

private noncomputable def p24_ent_320 : DagTree :=
  DagTree.entry 215857057799 6667411528 292334731408 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216125493255, opp0 := 6667411544, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 216125493255, opp0 := 6667411544, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 6935846984, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6324224, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 6935846984, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1931231, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 23847280712, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4726912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 23847280712, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3528543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 281545318472, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2138240, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 281545318472, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6117215, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_321 : DagTree :=
  DagTree.entry 215857057799 6931652680 292598972560 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 6931652696, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215861252103, opp0 := 6931652696, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 6935846984, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6324224, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 6935846984, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1931231, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 24111521864, next0 := 309778841760, footprint := 72, threats := ⟨206159216640, 5242880, 8256, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 24111521864, next0 := 309778841760, footprint := 55, threats := ⟨3271569603, 3012575, 790659, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 281809559624, next0 := 567476879520, footprint := 40, threats := ⟨3222011904, 3178496, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 215857057815, opp0 := 281809559624, next0 := 567476879520, footprint := 87, threats := ⟨206208774339, 5076959, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_322 : DagTree := DagTree.split p24_ent_320 508191789207 p24_ent_321

private noncomputable def p24_ent_323 : DagTree :=
  DagTree.entry 216899354824 5390233607 292099850512 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p24_ent_324 : DagTree :=
  DagTree.entry 216932818973 5591584834 292334665888 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 217201254429, opp0 := 5591650370, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 217201254429, opp0 := 5591650370, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 5860020290, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 5860020290, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 22771454018, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 22771454018, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 280469491778, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 216932884509, opp0 := 280469491778, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_325 : DagTree :=
  DagTree.entry 219044175880 3224440839 292078878800 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p24_sub_326 : DagTree := DagTree.split p24_ent_324 509267484861 p24_ent_325

private noncomputable def p24_sub_327 : DagTree := DagTree.split p24_ent_323 508999205336 p24_sub_326

private noncomputable def p24_sub_328 : DagTree := DagTree.split p24_sub_322 508456030359 p24_sub_327

private noncomputable def p24_sub_329 : DagTree := DagTree.split p24_sub_319 508187594919 p24_sub_328

noncomputable def p24_chunk_330 : DagTree := p24_sub_329

noncomputable def p24_node_331 : DagTree := DagTree.split p24_chunk_312 507919033883 p24_chunk_330

private noncomputable def p24_ent_332 : DagTree :=
  DagTree.entry 219044175944 3224440855 292078878880 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219060953160, opp0 := 3228635159, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219060953160, opp0 := 3228635159, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219048370248, opp0 := 3241218071, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219048370248, opp0 := 3241218071, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219048370248, opp0 := 20404310039, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219048370248, opp0 := 20404310039, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219048370248, opp0 := 278102347799, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 3145728, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219048370248, opp0 := 278102347799, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 5109727, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_333 : DagTree :=
  DagTree.entry 219045167112 3223322647 292078751840 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_334 : DagTree := DagTree.split p24_ent_332 511123054824 p24_ent_333

private noncomputable def p24_ent_335 : DagTree :=
  DagTree.entry 219045167240 3223322711 292078752032 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_336 : DagTree :=
  DagTree.entry 219045167752 3223322967 292078752800 [(1, .toTable 3), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p24_sub_337 : DagTree := DagTree.split p24_ent_335 511123919272 p24_ent_336

private noncomputable def p24_sub_338 : DagTree := DagTree.split p24_sub_334 511123918952 p24_sub_337

private noncomputable def p24_ent_339 : DagTree :=
  DagTree.entry 219044175896 3228635143 292083073120 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 3245412359, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 3245412359, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 20408504327, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4259840, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 20408504327, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 278106542087, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 3211264, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 278106542087, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 5044191, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_340 : DagTree :=
  DagTree.entry 219045167112 3227516935 292082946128 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p24_sub_341 : DagTree := DagTree.split p24_ent_339 511127249016 p24_ent_340

private noncomputable def p24_ent_342 : DagTree :=
  DagTree.entry 219045167128 3227516999 292082946208 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 3227521095, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 3227521095, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 3244294215, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 3244294215, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20407386183, next0 := 309262819488, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20407386183, next0 := 309262819488, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278105423943, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278105423943, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_343 : DagTree :=
  DagTree.entry 219045167176 3227516951 292082946208 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944392, opp0 := 3227521047, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061944392, opp0 := 3227521047, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 3244294167, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 3244294167, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20407386135, next0 := 309262819488, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20407386135, next0 := 309262819488, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278105423895, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278105423895, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_344 : DagTree :=
  DagTree.entry 219045167384 3227517127 292082946592 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171480, opp0 := 3244294343, next0 := 292099727904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171480, opp0 := 3244294343, next0 := 292099727904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171480, opp0 := 20407386311, next0 := 309262819872, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171480, opp0 := 20407386311, next0 := 309262819872, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171480, opp0 := 278105424071, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171480, opp0 := 278105424071, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_345 : DagTree := DagTree.split p24_ent_343 511128113384 p24_ent_344

private noncomputable def p24_sub_346 : DagTree := DagTree.split p24_ent_342 511128113336 p24_sub_345

private noncomputable def p24_sub_347 : DagTree := DagTree.split p24_sub_341 511128113240 p24_sub_346

private noncomputable def p24_sub_348 : DagTree := DagTree.split p24_sub_338 511123920552 p24_sub_347

noncomputable def p24_chunk_349 : DagTree := p24_sub_348

private noncomputable def p24_ent_350 : DagTree :=
  DagTree.entry 219045167432 3227517079 292082946592 [(1, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 3244294295, next0 := 292099727904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 3244294295, next0 := 292099727904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20407386263, next0 := 309262819872, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20407386263, next0 := 309262819872, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278105424023, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278105424023, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_351 : DagTree :=
  DagTree.entry 219045167496 3227517015 292082946592 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 3244294231, next0 := 292099727904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 3244294231, next0 := 292099727904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 20407386199, next0 := 309262819872, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 20407386199, next0 := 309262819872, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 278105423959, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 278105423959, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_352 : DagTree := DagTree.split p24_ent_350 511128114024 p24_ent_351

private noncomputable def p24_ent_353 : DagTree :=
  DagTree.entry 219045168408 3227517639 292082948128 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172504, opp0 := 3244294855, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045172504, opp0 := 3244294855, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172504, opp0 := 20407386823, next0 := 309262821408, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045172504, opp0 := 20407386823, next0 := 309262821408, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172504, opp0 := 278105424583, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045172504, opp0 := 278105424583, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_354 : DagTree :=
  DagTree.entry 219045168520 3227517527 292082948128 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172616, opp0 := 3244294743, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045172616, opp0 := 3244294743, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172616, opp0 := 20407386711, next0 := 309262821408, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045172616, opp0 := 20407386711, next0 := 309262821408, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172616, opp0 := 278105424471, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045172616, opp0 := 278105424471, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_355 : DagTree := DagTree.split p24_ent_353 511128116536 p24_ent_354

private noncomputable def p24_sub_356 : DagTree := DagTree.split p24_sub_352 511128114088 p24_sub_355

private noncomputable def p24_ent_357 : DagTree :=
  DagTree.entry 219045167128 3227521031 292082950240 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 3227521095, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 3227521095, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 3244298247, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 3244298247, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 20407390215, next0 := 309279596640, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 20407390215, next0 := 309279596640, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p24_ent_358 : DagTree :=
  DagTree.entry 219045171528 3227517591 292082951200 []

private noncomputable def p24_sub_359 : DagTree := DagTree.split p24_ent_357 511128117368 p24_ent_358

private noncomputable def p24_ent_360 : DagTree :=
  DagTree.entry 219045183512 3227529223 292082974816 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061960728, opp0 := 3227529287, next0 := 292099752096, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061960728, opp0 := 3227529287, next0 := 292099752096, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045183576, opp0 := 3244306439, next0 := 292099752096, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045183576, opp0 := 3244306439, next0 := 292099752096, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045183576, opp0 := 20407398407, next0 := 309262844064, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045183576, opp0 := 20407398407, next0 := 309262844064, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045183576, opp0 := 278105436167, next0 := 566960881824, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045183576, opp0 := 278105436167, next0 := 566960881824, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_361 : DagTree :=
  DagTree.entry 219045183576 3227561991 292083007648 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061960792, opp0 := 3227627527, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061960792, opp0 := 3227627527, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045249112, opp0 := 3244339207, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045249112, opp0 := 3244339207, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045249112, opp0 := 20407431175, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045249112, opp0 := 20407431175, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045249112, opp0 := 278105468935, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045249112, opp0 := 278105468935, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_362 : DagTree :=
  DagTree.entry 219045183832 3227562119 292083008032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_sub_363 : DagTree := DagTree.split p24_ent_361 511128191224 p24_ent_362

private noncomputable def p24_sub_364 : DagTree := DagTree.split p24_ent_360 511128158328 p24_sub_363

private noncomputable def p24_sub_365 : DagTree := DagTree.split p24_sub_359 511128122728 p24_sub_364

private noncomputable def p24_sub_366 : DagTree := DagTree.split p24_sub_356 511128116648 p24_sub_365

noncomputable def p24_chunk_367 : DagTree := p24_sub_366

noncomputable def p24_node_368 : DagTree := DagTree.split p24_chunk_349 511128113976 p24_chunk_367

noncomputable def p24_node_369 : DagTree := DagTree.split p24_node_331 511123054680 p24_node_368

private noncomputable def p24_ent_370 : DagTree :=
  DagTree.entry 219049362056 3223323991 292082948128 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066139272, opp0 := 3223328087, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219066139272, opp0 := 3223328087, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 3240101207, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 3240101207, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 20403193175, next0 := 309262821408, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 20403193175, next0 := 309262821408, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 278101230935, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 278101230935, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_371 : DagTree :=
  DagTree.entry 219049394180 3223416835 292083073096 [(0, .toTable 4), (1, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p24_sub_372 : DagTree := DagTree.split p24_ent_370 511132310184 p24_ent_371

private noncomputable def p24_ent_373 : DagTree :=
  DagTree.entry 219049394308 3223416899 292083073288 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066171524, opp0 := 3223417155, next0 := 292099850760, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219066171524, opp0 := 3223417155, next0 := 292099850760, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049394564, opp0 := 20403286083, next0 := 309262942728, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219049394564, opp0 := 20403286083, next0 := 309262942728, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049394564, opp0 := 278101323843, next0 := 566960980488, footprint := 48, threats := ⟨3271557120, 2097152, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049394564, opp0 := 278101323843, next0 := 566960980488, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_374 : DagTree :=
  DagTree.entry 219045167112 3240099847 292095529040 [(0, .toTable 1), (1, .toExpr 2 (C4Expr.staticThreat (.steady 22))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 22))), (3, .toTable 0), (4, .toTable 4), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p24_sub_375 : DagTree := DagTree.split p24_ent_373 511132467596 p24_ent_374

private noncomputable def p24_sub_376 : DagTree := DagTree.split p24_sub_372 511132467276 p24_sub_375

private noncomputable def p24_ent_377 : DagTree :=
  DagTree.entry 219045167176 3240099863 292095529120 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361480, opp0 := 3240103959, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219049361480, opp0 := 3240103959, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 3244294167, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 3244294167, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20419969047, next0 := 309275402400, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20419969047, next0 := 309275402400, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278118006807, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278118006807, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_378 : DagTree :=
  DagTree.entry 219045167432 3240099991 292095529504 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 3244294295, next0 := 292099727904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 3244294295, next0 := 292099727904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20419969175, next0 := 309275402784, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20419969175, next0 := 309275402784, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278118006935, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278118006935, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_379 : DagTree := DagTree.split p24_ent_377 511140696296 p24_ent_378

private noncomputable def p24_ent_380 : DagTree :=
  DagTree.entry 219045167128 3244294151 292099723360 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 3244294215, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 3244294215, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 3244298247, next0 := 292099727520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 3244298247, next0 := 292099727520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20424163335, next0 := 309279596640, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20424163335, next0 := 309279596640, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278122201095, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278122201095, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_381 : DagTree :=
  DagTree.entry 219061944968 3227517271 292099724320 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061949064, opp0 := 3227518295, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061949064, opp0 := 3227518295, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 3227521367, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 3227521367, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 20407386455, next0 := 309279594528, footprint := 68, threats := ⟨206158442496, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 20407386455, next0 := 309279594528, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 278105424215, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 278105424215, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_382 : DagTree :=
  DagTree.entry 219066171396 3223416843 292099850320 [(0, .toTable 5), (1, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p24_sub_383 : DagTree := DagTree.split p24_ent_381 511161669288 p24_ent_382

private noncomputable def p24_sub_384 : DagTree := DagTree.split p24_ent_380 511144890488 p24_sub_383

private noncomputable def p24_sub_385 : DagTree := DagTree.split p24_sub_379 511140696936 p24_sub_384

private noncomputable def p24_sub_386 : DagTree := DagTree.split p24_sub_376 511140696152 p24_sub_385

noncomputable def p24_chunk_387 : DagTree := p24_sub_386

private noncomputable def p24_ent_388 : DagTree :=
  DagTree.entry 219112275976 3273654279 292196192336 []

private noncomputable def p24_ent_389 : DagTree :=
  DagTree.entry 219112276040 3273654295 292196192416 []

private noncomputable def p24_sub_390 : DagTree := DagTree.split p24_ent_388 511308468312 p24_ent_389

private noncomputable def p24_ent_391 : DagTree :=
  DagTree.entry 219112275992 3277848583 292200386656 []

private noncomputable def p24_ent_392 : DagTree :=
  DagTree.entry 219129053832 3261071703 292200387616 []

private noncomputable def p24_sub_393 : DagTree := DagTree.split p24_ent_391 511312662648 p24_ent_392

private noncomputable def p24_sub_394 : DagTree := DagTree.split p24_sub_390 511308468456 p24_sub_393

private noncomputable def p24_ent_395 : DagTree :=
  DagTree.entry 219133280260 3256971275 292200513616 []

private noncomputable def p24_ent_396 : DagTree :=
  DagTree.entry 220221222916 2571681883 292603166880 []

private noncomputable def p24_sub_397 : DagTree := DagTree.split p24_ent_395 511333793876 p24_ent_396

private noncomputable def p24_ent_398 : DagTree :=
  DagTree.entry 220489588741 2303316058 292603166880 []

private noncomputable def p24_ent_399 : DagTree :=
  DagTree.entry 211631288340 28073050187 309514600608 []

private noncomputable def p24_ent_400 : DagTree :=
  DagTree.entry 211631284245 28341489674 309783036000 []

private noncomputable def p24_sub_401 : DagTree := DagTree.split p24_ent_399 521145888948 p24_ent_400

private noncomputable def p24_sub_402 : DagTree := DagTree.split p24_ent_398 513092755621 p24_sub_401

private noncomputable def p24_sub_403 : DagTree := DagTree.split p24_sub_397 512824389796 p24_sub_402

private noncomputable def p24_sub_404 : DagTree := DagTree.split p24_sub_394 511329441448 p24_sub_403

noncomputable def p24_chunk_405 : DagTree := p24_sub_404

noncomputable def p24_node_406 : DagTree := DagTree.split p24_chunk_387 511166021716 p24_chunk_405

private noncomputable def p24_ent_407 : DagTree :=
  DagTree.entry 211631288340 28341485579 309783036000 []

private noncomputable def p24_ent_408 : DagTree :=
  DagTree.entry 211632783370 28339863557 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p24_sub_409 : DagTree := DagTree.split p24_ent_407 521414324340 p24_ent_408

private noncomputable def p24_ent_410 : DagTree :=
  DagTree.entry 211632783434 28339863573 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p24_ent_411 : DagTree :=
  DagTree.entry 211632791562 28339867653 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_sub_412 : DagTree := DagTree.split p24_ent_410 521415692522 p24_ent_411

private noncomputable def p24_sub_413 : DagTree := DagTree.split p24_sub_409 521415692378 p24_sub_412

private noncomputable def p24_ent_414 : DagTree :=
  DagTree.entry 211632791626 28339867669 309782921376 []

private noncomputable def p24_ent_415 : DagTree :=
  DagTree.entry 211897032714 28075626501 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_sub_416 : DagTree := DagTree.split p24_ent_414 521415713002 p24_ent_415

private noncomputable def p24_ent_417 : DagTree :=
  DagTree.entry 211897032778 28075626517 309782921376 []

private noncomputable def p24_ent_418 : DagTree :=
  DagTree.entry 211899654165 28073119754 309783036000 []

private noncomputable def p24_ent_419 : DagTree :=
  DagTree.entry 211899658260 28073115659 309783036000 []

private noncomputable def p24_sub_420 : DagTree := DagTree.split p24_ent_418 521682690165 p24_ent_419

private noncomputable def p24_sub_421 : DagTree := DagTree.split p24_ent_417 521679954154 p24_sub_420

private noncomputable def p24_sub_422 : DagTree := DagTree.split p24_sub_416 521679954010 p24_sub_421

private noncomputable def p24_sub_423 : DagTree := DagTree.split p24_sub_413 521415712858 p24_sub_422

noncomputable def p24_chunk_424 : DagTree := p24_sub_423

private noncomputable def p24_ent_425 : DagTree :=
  DagTree.entry 211899723780 28073050139 309783036000 []

private noncomputable def p24_ent_426 : DagTree :=
  DagTree.entry 211901218824 28071428103 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p24_sub_427 : DagTree := DagTree.split p24_ent_425 521682759780 p24_ent_426

private noncomputable def p24_ent_428 : DagTree :=
  DagTree.entry 211901218888 28071428119 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p24_ent_429 : DagTree :=
  DagTree.entry 211901227016 28071432199 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_sub_430 : DagTree := DagTree.split p24_ent_428 521684127976 p24_ent_429

private noncomputable def p24_sub_431 : DagTree := DagTree.split p24_sub_427 521684127832 p24_sub_430

private noncomputable def p24_ent_432 : DagTree :=
  DagTree.entry 211901227080 28071432215 309782921376 []

private noncomputable def p24_ent_433 : DagTree :=
  DagTree.entry 214800048328 24698703879 309309014288 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 32898)))]

private noncomputable def p24_sub_434 : DagTree := DagTree.split p24_ent_432 521684148456 p24_ent_433

private noncomputable def p24_ent_435 : DagTree :=
  DagTree.entry 216899354824 22565908487 309275525392 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p24_ent_436 : DagTree :=
  DagTree.entry 219044175896 20404310023 309258748000 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 20408504327, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4259840, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 20408504327, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 20421087239, next0 := 309275525280, footprint := 72, threats := ⟨206159216640, 790528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 20421087239, next0 := 309275525280, footprint := 55, threats := ⟨3271569603, 7464927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 295282216967, next0 := 584136655008, footprint := 24, threats := ⟨51118080, 69632, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 295282216967, next0 := 584136655008, footprint := 103, threats := ⟨209379668163, 8185823, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_437 : DagTree :=
  DagTree.entry 219045167176 20403191831 309258621088 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20407386135, next0 := 309262819488, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20407386135, next0 := 309262819488, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20419969047, next0 := 309275402400, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 20419969047, next0 := 309275402400, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 295281098775, next0 := 584136532128, footprint := 24, threats := ⟨51118080, 8834, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 295281098775, next0 := 584136532128, footprint := 103, threats := ⟨209379668163, 8246621, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_438 : DagTree := DagTree.split p24_ent_436 528302923896 p24_ent_437

private noncomputable def p24_sub_439 : DagTree := DagTree.split p24_ent_435 526174880216 p24_sub_438

private noncomputable def p24_sub_440 : DagTree := DagTree.split p24_sub_434 524109062616 p24_sub_439

private noncomputable def p24_sub_441 : DagTree := DagTree.split p24_sub_431 521684148312 p24_sub_440

noncomputable def p24_chunk_442 : DagTree := p24_sub_441

noncomputable def p24_node_443 : DagTree := DagTree.split p24_chunk_424 521682694260 p24_chunk_442

noncomputable def p24_node_444 : DagTree := DagTree.split p24_node_406 521414320245 p24_node_443

noncomputable def p24_node_445 : DagTree := DagTree.split p24_node_369 511128191864 p24_node_444

private noncomputable def p24_ent_446 : DagTree :=
  DagTree.entry 219045167432 20403191959 309258621472 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20407386263, next0 := 309262819872, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20407386263, next0 := 309262819872, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20419969175, next0 := 309275402784, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 20419969175, next0 := 309275402784, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 295281098903, next0 := 584136532512, footprint := 24, threats := ⟨51118080, 8834, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 295281098903, next0 := 584136532512, footprint := 103, threats := ⟨209379668163, 8246621, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_447 : DagTree :=
  DagTree.entry 219045167496 20403191895 309258621472 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 20407386199, next0 := 309262819872, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 20407386199, next0 := 309262819872, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 20419969111, next0 := 309275402784, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 20419969111, next0 := 309275402784, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 295281098839, next0 := 584136532512, footprint := 24, threats := ⟨51118080, 8704, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 295281098839, next0 := 584136532512, footprint := 103, threats := ⟨209379668163, 8246751, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_448 : DagTree := DagTree.split p24_ent_446 528303788904 p24_ent_447

private noncomputable def p24_ent_449 : DagTree :=
  DagTree.entry 219045167128 20407386119 309262815328 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20407386183, next0 := 309262819488, footprint := 80, threats := ⟨206208761856, 4194816, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20407386183, next0 := 309262819488, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 20407390215, next0 := 309279596640, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219061944344, opp0 := 20407390215, next0 := 309279596640, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20424163335, next0 := 309279596640, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20424163335, next0 := 309279596640, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 295285293063, next0 := 584140722336, footprint := 20, threats := ⟨50343936, 66048, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 295285293063, next0 := 584140722336, footprint := 107, threats := ⟨209380442307, 8189407, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_450 : DagTree :=
  DagTree.entry 219049362056 20403192151 309262816288 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 20403193175, next0 := 309262821408, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219049366152, opp0 := 20403193175, next0 := 309262821408, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363080, opp0 := 20403196247, next0 := 309262821408, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 219049363080, opp0 := 20403196247, next0 := 309262821408, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363080, opp0 := 20419969367, next0 := 309279594528, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 219049363080, opp0 := 20419969367, next0 := 309279594528, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363080, opp0 := 295281099095, next0 := 584140724256, footprint := 20, threats := ⟨50343936, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219049363080, opp0 := 295281099095, next0 := 584140724256, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_451 : DagTree := DagTree.split p24_ent_449 528307982456 p24_ent_450

private noncomputable def p24_sub_452 : DagTree := DagTree.split p24_sub_448 528303788968 p24_sub_451

private noncomputable def p24_ent_453 : DagTree :=
  DagTree.entry 219045167128 20419969031 309275398240 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20419969095, next0 := 309275402400, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20419969095, next0 := 309275402400, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 20419973127, next0 := 309275402400, footprint := 72, threats := ⟨206159216640, 798850, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 20419973127, next0 := 309275402400, footprint := 55, threats := ⟨3271569603, 7456605, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20424163335, next0 := 309279596640, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 20424163335, next0 := 309279596640, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 295297875975, next0 := 584153309280, footprint := 10, threats := ⟨786624, 8322, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 295297875975, next0 := 584153309280, footprint := 117, threats := ⟨209429999619, 8247133, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_454 : DagTree :=
  DagTree.entry 219066171396 20403286019 309279719496 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066171524, opp0 := 20403286083, next0 := 309279719688, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219066171524, opp0 := 20403286083, next0 := 309279719688, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p24_sub_455 : DagTree := DagTree.split p24_ent_453 528320565368 p24_ent_454

private noncomputable def p24_ent_456 : DagTree :=
  DagTree.entry 219066171412 20403286027 309279719520 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066171540, opp0 := 20403286091, next0 := 309279719712, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 219066171540, opp0 := 20403286091, next0 := 309279719712, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 6)]

private noncomputable def p24_ent_457 : DagTree :=
  DagTree.entry 219112275992 20453523463 309376061536 []

private noncomputable def p24_sub_458 : DagTree := DagTree.split p24_ent_456 528345890932 p24_ent_457

private noncomputable def p24_sub_459 : DagTree := DagTree.split p24_sub_455 528345890892 p24_sub_458

private noncomputable def p24_sub_460 : DagTree := DagTree.split p24_sub_452 528312178344 p24_sub_459

noncomputable def p24_chunk_461 : DagTree := p24_sub_460

private noncomputable def p24_ent_462 : DagTree :=
  DagTree.entry 219133280260 20436840451 309380382792 []

private noncomputable def p24_ent_463 : DagTree :=
  DagTree.entry 219133280276 20436840459 309380382816 []

private noncomputable def p24_sub_464 : DagTree := DagTree.split p24_ent_462 528513663052 p24_ent_463

private noncomputable def p24_ent_465 : DagTree :=
  DagTree.entry 220221222916 19751551003 309783036000 []

private noncomputable def p24_ent_466 : DagTree :=
  DagTree.entry 220489588741 19483185178 309783036000 []

private noncomputable def p24_sub_467 : DagTree := DagTree.split p24_ent_465 530004258916 p24_ent_466

private noncomputable def p24_sub_468 : DagTree := DagTree.split p24_sub_464 528513663092 p24_sub_467

private noncomputable def p24_ent_469 : DagTree :=
  DagTree.entry 224514015368 15049687111 309373964560 [(0, .toTable 1), (1, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 12))), (3, .toTable 0), (4, .toTable 1), (6, .toMirror 6)]

private noncomputable def p24_ent_470 : DagTree :=
  DagTree.entry 224514015624 15049687127 309373964832 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516112776, opp0 := 289927594071, next0 := 584253968928, footprint := 12, threats := ⟨798720, 2130497, 64, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 224516112776, opp0 := 289927594071, next0 := 584253968928, footprint := 115, threats := ⟨209429987523, 6124958, 798851, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_471 : DagTree := DagTree.split p24_ent_469 533887979928 p24_ent_470

private noncomputable def p24_ent_472 : DagTree :=
  DagTree.entry 224514016648 15049687639 309373966368 [(3, .toTable 2), (4, .toTable 2), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516113800, opp0 := 289927594583, next0 := 584253970464, footprint := 12, threats := ⟨798720, 2130497, 64, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 224516113800, opp0 := 289927594583, next0 := 584253970464, footprint := 115, threats := ⟨209429987523, 6124958, 798851, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_473 : DagTree :=
  DagTree.entry 224514015384 15051784263 309376061728 [(1, .toTable 4), (2, .toTable 2), (3, .toTable 1), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_474 : DagTree :=
  DagTree.entry 224514016136 15051784279 309376062496 [(1, .toTable 2)]

private noncomputable def p24_sub_475 : DagTree := DagTree.split p24_ent_473 533890077112 p24_ent_474

private noncomputable def p24_sub_476 : DagTree := DagTree.split p24_ent_472 533887983016 p24_sub_475

private noncomputable def p24_sub_477 : DagTree := DagTree.split p24_sub_471 533887980456 p24_sub_476

private noncomputable def p24_sub_478 : DagTree := DagTree.split p24_sub_468 530272624741 p24_sub_477

noncomputable def p24_chunk_479 : DagTree := p24_sub_478

noncomputable def p24_node_480 : DagTree := DagTree.split p24_chunk_461 528488337528 p24_chunk_479

private noncomputable def p24_ent_481 : DagTree :=
  DagTree.entry 224514020232 15051785303 309376067616 []

private noncomputable def p24_ent_482 : DagTree :=
  DagTree.entry 224514020744 15051784791 309376067616 []

private noncomputable def p24_sub_483 : DagTree := DagTree.split p24_ent_481 533890087848 p24_ent_482

private noncomputable def p24_ent_484 : DagTree :=
  DagTree.entry 224514023576 15051788359 309376074016 []

private noncomputable def p24_ent_485 : DagTree :=
  DagTree.entry 224514015640 15055978567 309380256288 [(1, .toTable 1), (4, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224648233368, opp0 := 289933885511, next0 := 584392380960, footprint := 20, threats := ⟨50343936, 2138624, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 224648233368, opp0 := 289933885511, next0 := 584392380960, footprint := 107, threats := ⟨209380442307, 6116831, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_486 : DagTree := DagTree.split p24_ent_484 533890097592 p24_ent_485

private noncomputable def p24_sub_487 : DagTree := DagTree.split p24_sub_483 533890088360 p24_sub_486

private noncomputable def p24_ent_488 : DagTree :=
  DagTree.entry 224514016664 15055979079 309380257824 [(4, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224648234392, opp0 := 289933886023, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2138624, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 224648234392, opp0 := 289933886023, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6116831, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_489 : DagTree :=
  DagTree.entry 224514015624 15183904839 309508182544 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toMirror 6)]

private noncomputable def p24_sub_490 : DagTree := DagTree.split p24_ent_488 533894274488 p24_ent_489

private noncomputable def p24_ent_491 : DagTree :=
  DagTree.entry 224514015640 15183905351 309508183072 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_492 : DagTree :=
  DagTree.entry 224514016136 15183904855 309508183072 [(1, .toTable 2)]

private noncomputable def p24_ent_493 : DagTree :=
  DagTree.entry 224514019720 15183905351 309508187152 []

private noncomputable def p24_sub_494 : DagTree := DagTree.split p24_ent_492 534022199208 p24_ent_493

private noncomputable def p24_sub_495 : DagTree := DagTree.split p24_ent_491 534022198712 p24_sub_494

private noncomputable def p24_sub_496 : DagTree := DagTree.split p24_sub_490 534022198168 p24_sub_495

private noncomputable def p24_sub_497 : DagTree := DagTree.split p24_sub_487 533894271928 p24_sub_496

noncomputable def p24_chunk_498 : DagTree := p24_sub_497

private noncomputable def p24_ent_499 : DagTree :=
  DagTree.entry 224514019736 15183906375 309508188192 []

private noncomputable def p24_ent_500 : DagTree :=
  DagTree.entry 224514020232 15183905879 309508188192 []

private noncomputable def p24_sub_501 : DagTree := DagTree.split p24_ent_499 534022207928 p24_ent_500

private noncomputable def p24_ent_502 : DagTree :=
  DagTree.entry 224514020744 15183905367 309508188192 []

private noncomputable def p24_ent_503 : DagTree :=
  DagTree.entry 224514015640 15186001991 309510279712 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_sub_504 : DagTree := DagTree.split p24_ent_502 534022208936 p24_ent_503

private noncomputable def p24_sub_505 : DagTree := DagTree.split p24_sub_501 534022208424 p24_sub_504

private noncomputable def p24_ent_506 : DagTree :=
  DagTree.entry 224514016664 15186002503 309510281248 [(3, .toTable 2), (4, .toTable 2), (6, .toTable 6)]

private noncomputable def p24_ent_507 : DagTree :=
  DagTree.entry 224514020232 15186003015 309510285328 []

private noncomputable def p24_sub_508 : DagTree := DagTree.split p24_ent_506 534024297912 p24_ent_507

private noncomputable def p24_ent_509 : DagTree :=
  DagTree.entry 224514020744 15186002503 309510285328 []

private noncomputable def p24_ent_510 : DagTree :=
  DagTree.entry 224514016152 15190196295 309514474528 [(1, .toTable 2)]

private noncomputable def p24_ent_511 : DagTree :=
  DagTree.entry 224514020248 15190197319 309514479648 []

private noncomputable def p24_sub_512 : DagTree := DagTree.split p24_ent_510 534028490680 p24_ent_511

private noncomputable def p24_sub_513 : DagTree := DagTree.split p24_ent_509 534024306072 p24_sub_512

private noncomputable def p24_sub_514 : DagTree := DagTree.split p24_sub_508 534024305560 p24_sub_513

private noncomputable def p24_sub_515 : DagTree := DagTree.split p24_sub_505 534024295352 p24_sub_514

noncomputable def p24_chunk_516 : DagTree := p24_sub_515

noncomputable def p24_node_517 : DagTree := DagTree.split p24_chunk_498 534022206872 p24_chunk_516

noncomputable def p24_node_518 : DagTree := DagTree.split p24_node_480 533890078632 p24_node_517

private noncomputable def p24_ent_519 : DagTree :=
  DagTree.entry 224514020760 15190196807 309514479648 []

private noncomputable def p24_ent_520 : DagTree :=
  DagTree.entry 224516120601 15188152326 309514535008 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516186137, opp0 := 15188152390, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 224516186137, opp0 := 15188152390, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516120665, opp0 := 15188217862, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 224516120665, opp0 := 15188217862, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516120665, opp0 := 15456587782, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 224516120665, opp0 := 15456587782, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516120665, opp0 := 290066059270, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 8322, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 224516120665, opp0 := 290066059270, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8247133, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_521 : DagTree := DagTree.split p24_ent_519 534028500408 p24_ent_520

private noncomputable def p24_ent_522 : DagTree :=
  DagTree.entry 224648233096 15049687367 309508182544 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224648233112, opp0 := 15318122823, next0 := 309776618016, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 224648233112, opp0 := 15318122823, next0 := 309776618016, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_523 : DagTree :=
  DagTree.entry 224648233112 15051784519 309510279712 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224652427416, opp0 := 15320219975, next0 := 309782909472, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 224652427416, opp0 := 15320219975, next0 := 309782909472, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_524 : DagTree := DagTree.split p24_ent_522 534156415640 p24_ent_523

private noncomputable def p24_sub_525 : DagTree := DagTree.split p24_sub_521 534030655609 p24_sub_524

private noncomputable def p24_ent_526 : DagTree :=
  DagTree.entry 224514015640 15452340295 309776618016 [(1, .toTable 1), (3, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516112792, opp0 := 290330247239, next0 := 584656622112, footprint := 12, threats := ⟨798720, 2130497, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 224516112792, opp0 := 290330247239, next0 := 584656622112, footprint := 115, threats := ⟨209429987523, 6124958, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_527 : DagTree :=
  DagTree.entry 224514016664 15452340807 309776619552 [(3, .toTable 2), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516113816, opp0 := 290330247751, next0 := 584656623648, footprint := 12, threats := ⟨798720, 2130497, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 224516113816, opp0 := 290330247751, next0 := 584656623648, footprint := 115, threats := ⟨209429987523, 6124958, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_528 : DagTree := DagTree.split p24_ent_526 534290633656 p24_ent_527

private noncomputable def p24_ent_529 : DagTree :=
  DagTree.entry 224514020232 15452341319 309776623632 []

private noncomputable def p24_ent_530 : DagTree :=
  DagTree.entry 224514016152 15454437447 309778715680 [(1, .toTable 2)]

private noncomputable def p24_ent_531 : DagTree :=
  DagTree.entry 224514020248 15454438471 309778720800 []

private noncomputable def p24_sub_532 : DagTree := DagTree.split p24_ent_530 534292731832 p24_ent_531

private noncomputable def p24_sub_533 : DagTree := DagTree.split p24_ent_529 534290643864 p24_sub_532

private noncomputable def p24_sub_534 : DagTree := DagTree.split p24_sub_528 534290636216 p24_sub_533

private noncomputable def p24_sub_535 : DagTree := DagTree.split p24_sub_525 534158512824 p24_sub_534

noncomputable def p24_chunk_536 : DagTree := p24_sub_535

private noncomputable def p24_ent_537 : DagTree :=
  DagTree.entry 224514020760 15454437959 309778720800 []

private noncomputable def p24_ent_538 : DagTree :=
  DagTree.entry 224514020746 15458632261 309782915088 []

private noncomputable def p24_sub_539 : DagTree := DagTree.split p24_ent_537 534292741560 p24_ent_538

private noncomputable def p24_ent_540 : DagTree :=
  DagTree.entry 224518210954 15454442053 309782915088 []

private noncomputable def p24_ent_541 : DagTree :=
  DagTree.entry 224518214536 15454438471 309782915088 []

private noncomputable def p24_sub_542 : DagTree := DagTree.split p24_ent_540 534301126042 p24_ent_541

private noncomputable def p24_sub_543 : DagTree := DagTree.split p24_sub_539 534296935834 p24_sub_542

private noncomputable def p24_ent_544 : DagTree :=
  DagTree.entry 224518215048 15454437959 309782915088 []

private noncomputable def p24_ent_545 : DagTree :=
  DagTree.entry 224782452106 15190200901 309782915088 []

private noncomputable def p24_sub_546 : DagTree := DagTree.split p24_ent_544 534301130136 p24_ent_545

private noncomputable def p24_ent_547 : DagTree :=
  DagTree.entry 224782455688 15190197319 309782915088 []

private noncomputable def p24_ent_548 : DagTree :=
  DagTree.entry 224782456200 15190196807 309782915088 []

private noncomputable def p24_ent_549 : DagTree :=
  DagTree.entry 224786645384 15186006087 309782913552 []

private noncomputable def p24_sub_550 : DagTree := DagTree.split p24_ent_548 534565371288 p24_ent_549

private noncomputable def p24_sub_551 : DagTree := DagTree.split p24_ent_547 534565370776 p24_sub_550

private noncomputable def p24_sub_552 : DagTree := DagTree.split p24_sub_546 534565367194 p24_sub_551

private noncomputable def p24_sub_553 : DagTree := DagTree.split p24_sub_543 534301129624 p24_sub_552

noncomputable def p24_chunk_554 : DagTree := p24_sub_553

noncomputable def p24_node_555 : DagTree := DagTree.split p24_chunk_536 534292741048 p24_chunk_554

private noncomputable def p24_ent_556 : DagTree :=
  DagTree.entry 224786646408 15186006599 309782915088 []

private noncomputable def p24_ent_557 : DagTree :=
  DagTree.entry 226632143241 13340509766 309782915088 []

private noncomputable def p24_sub_558 : DagTree := DagTree.split p24_ent_556 534569561496 p24_ent_557

private noncomputable def p24_ent_559 : DagTree :=
  DagTree.entry 226900578696 13072074311 309782915088 []

private noncomputable def p24_ent_560 : DagTree :=
  DagTree.entry 227656089682 11813367949 309279719712 [(6, .toTable 6)]

private noncomputable def p24_sub_561 : DagTree := DagTree.split p24_ent_559 536683493784 p24_ent_560

private noncomputable def p24_sub_562 : DagTree := DagTree.split p24_sub_558 536415058329 p24_sub_561

private noncomputable def p24_ent_563 : DagTree :=
  DagTree.entry 227751501832 11948527623 309510291536 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (3, .toTable 4), (4, .toTable 3)]

private noncomputable def p24_ent_564 : DagTree :=
  DagTree.entry 227751501896 11948527639 309510291616 []

private noncomputable def p24_sub_565 : DagTree := DagTree.split p24_ent_563 537261793368 p24_ent_564

private noncomputable def p24_ent_566 : DagTree :=
  DagTree.entry 227737378839 12235395272 309783036192 []

private noncomputable def p24_ent_567 : DagTree :=
  DagTree.entry 227755696136 12216963079 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_ent_568 : DagTree :=
  DagTree.entry 227755696200 12216963095 309782921376 []

private noncomputable def p24_sub_569 : DagTree := DagTree.split p24_ent_567 537538617432 p24_ent_568

private noncomputable def p24_sub_570 : DagTree := DagTree.split p24_ent_566 537520415031 p24_sub_569

private noncomputable def p24_sub_571 : DagTree := DagTree.split p24_sub_565 537261793512 p24_sub_570

private noncomputable def p24_sub_572 : DagTree := DagTree.split p24_sub_562 536935809394 p24_sub_571

noncomputable def p24_chunk_573 : DagTree := p24_sub_572

private noncomputable def p24_ent_574 : DagTree :=
  DagTree.entry 228005814279 11966959832 309783036192 []

private noncomputable def p24_ent_575 : DagTree :=
  DagTree.entry 228019937288 11952721927 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_sub_576 : DagTree := DagTree.split p24_ent_574 537788850471 p24_ent_575

private noncomputable def p24_ent_577 : DagTree :=
  DagTree.entry 228019937352 11952721943 309782921376 []

private noncomputable def p24_ent_578 : DagTree :=
  DagTree.entry 228808466442 11164192773 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_sub_579 : DagTree := DagTree.split p24_ent_577 537802858728 p24_ent_578

private noncomputable def p24_sub_580 : DagTree := DagTree.split p24_sub_576 537802858584 p24_sub_579

private noncomputable def p24_ent_581 : DagTree :=
  DagTree.entry 228808466506 11164192789 309782921376 []

private noncomputable def p24_ent_582 : DagTree :=
  DagTree.entry 228812652552 11159994375 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p24_sub_583 : DagTree := DagTree.split p24_ent_581 538591387882 p24_ent_582

private noncomputable def p24_ent_584 : DagTree :=
  DagTree.entry 228812652616 11159994391 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p24_ent_585 : DagTree :=
  DagTree.entry 228812660744 11159998471 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_ent_586 : DagTree :=
  DagTree.entry 228812660808 11159998487 309782921376 []

private noncomputable def p24_sub_587 : DagTree := DagTree.split p24_ent_585 538595582040 p24_ent_586

private noncomputable def p24_sub_588 : DagTree := DagTree.split p24_ent_584 538595561704 p24_sub_587

private noncomputable def p24_sub_589 : DagTree := DagTree.split p24_sub_583 538595561560 p24_sub_588

private noncomputable def p24_sub_590 : DagTree := DagTree.split p24_sub_580 538591387738 p24_sub_589

noncomputable def p24_chunk_591 : DagTree := p24_sub_590

noncomputable def p24_node_592 : DagTree := DagTree.split p24_chunk_573 537538617576 p24_chunk_591

noncomputable def p24_node_593 : DagTree := DagTree.split p24_node_555 534569558936 p24_node_592

noncomputable def p24_node_594 : DagTree := DagTree.split p24_node_518 534028499896 p24_node_593

noncomputable def p24_node_595 : DagTree := DagTree.split p24_node_445 528303788264 p24_node_594

noncomputable def p24_node_596 : DagTree := DagTree.split p24_node_296 507030278232 p24_node_595

private noncomputable def p24_ent_597 : DagTree :=
  DagTree.entry 229076901896 10895757319 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p24_ent_598 : DagTree :=
  DagTree.entry 229076901960 10895757335 309782921376 []

private noncomputable def p24_sub_599 : DagTree := DagTree.split p24_ent_597 538859823192 p24_ent_598

private noncomputable def p24_ent_600 : DagTree :=
  DagTree.entry 236229263364 3240194051 309279719496 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236229263492, opp0 := 3240194115, next0 := 309279719688, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 236229263492, opp0 := 3240194115, next0 := 309279719688, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p24_ent_601 : DagTree :=
  DagTree.entry 236229263380 3240194059 309279719520 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236229263508, opp0 := 3240194123, next0 := 309279719712, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 236229263508, opp0 := 3240194123, next0 := 309279719712, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 6)]

private noncomputable def p24_sub_602 : DagTree := DagTree.split p24_ent_600 545508982860 p24_ent_601

private noncomputable def p24_sub_603 : DagTree := DagTree.split p24_sub_599 538859823336 p24_sub_602

private noncomputable def p24_ent_604 : DagTree :=
  DagTree.entry 236246040580 3223416859 309279719520 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236246040708, opp0 := 3223416923, next0 := 309279719712, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 236246040708, opp0 := 3223416923, next0 := 309279719712, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p24_ent_605 : DagTree :=
  DagTree.entry 236296372228 3273748483 309380382792 []

private noncomputable def p24_sub_606 : DagTree := DagTree.split p24_ent_604 545525760100 p24_ent_605

private noncomputable def p24_ent_607 : DagTree :=
  DagTree.entry 236296372244 3273748491 309380382816 []

private noncomputable def p24_ent_608 : DagTree :=
  DagTree.entry 236313149444 3256971291 309380382816 []

private noncomputable def p24_sub_609 : DagTree := DagTree.split p24_ent_607 545676755060 p24_ent_608

private noncomputable def p24_sub_610 : DagTree := DagTree.split p24_sub_606 545676755020 p24_sub_609

private noncomputable def p24_sub_611 : DagTree := DagTree.split p24_sub_603 545508982900 p24_sub_610

noncomputable def p24_chunk_612 : DagTree := p24_sub_611

private noncomputable def p24_ent_613 : DagTree :=
  DagTree.entry 68721345434 412323180613 550854788128 [(1, .toTable 2)]

private noncomputable def p24_ent_614 : DagTree :=
  DagTree.entry 68721410970 412323181637 550854854688 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618477224858, opp0 := 412339958853, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 618477224858, opp0 := 412339958853, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618477224858, opp0 := 413396923461, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 618477224858, opp0 := 413396923461, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_615 : DagTree := DagTree.split p24_ent_613 619576133562 p24_ent_614

private noncomputable def p24_ent_616 : DagTree :=
  DagTree.entry 68738123162 412323181125 550871566368 []

private noncomputable def p24_ent_617 : DagTree :=
  DagTree.entry 68756463629 412535525378 551102251088 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p24_sub_618 : DagTree := DagTree.split p24_ent_616 619609689530 p24_ent_617

private noncomputable def p24_sub_619 : DagTree := DagTree.split p24_sub_615 619576265658 p24_sub_618

private noncomputable def p24_ent_620 : DagTree :=
  DagTree.entry 68756463681 412535525376 551102251138 [(1, .toMirror 6)]

private noncomputable def p24_ent_621 : DagTree :=
  DagTree.entry 68756463693 412535525394 551102251168 []

private noncomputable def p24_sub_622 : DagTree := DagTree.split p24_ent_620 619858714819 p24_ent_621

private noncomputable def p24_ent_623 : DagTree :=
  DagTree.entry 68756463701 412535525386 551102251168 []

private noncomputable def p24_ent_624 : DagTree :=
  DagTree.entry 68756463623 412535590912 551102316616 [(0, .toTable 0)]

private noncomputable def p24_ent_625 : DagTree :=
  DagTree.entry 68756463639 412535590920 551102316640 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760657943, opp0 := 412804026376, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760657943, opp0 := 412804026376, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_sub_626 : DagTree := DagTree.split p24_ent_624 619858780239 p24_ent_625

private noncomputable def p24_sub_627 : DagTree := DagTree.split p24_ent_623 619858714869 p24_sub_626

private noncomputable def p24_sub_628 : DagTree := DagTree.split p24_sub_622 619858714861 p24_sub_627

private noncomputable def p24_sub_629 : DagTree := DagTree.split p24_sub_619 619858714717 p24_sub_628

noncomputable def p24_chunk_630 : DagTree := p24_sub_629

noncomputable def p24_node_631 : DagTree := DagTree.split p24_chunk_612 545693532260 p24_chunk_630

private noncomputable def p24_ent_632 : DagTree :=
  DagTree.entry 68756463645 412535590914 551102316640 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760657949, opp0 := 412804026370, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760657949, opp0 := 412804026370, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_ent_633 : DagTree :=
  DagTree.entry 68756463645 412539719682 551106445408 [(2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_sub_634 : DagTree := DagTree.split p24_ent_632 619858780285 p24_ent_633

private noncomputable def p24_ent_635 : DagTree :=
  DagTree.entry 68756463939 412539719808 551106445828 []

private noncomputable def p24_ent_636 : DagTree :=
  DagTree.entry 68756463703 412539785224 551106511008 []

private noncomputable def p24_sub_637 : DagTree := DagTree.split p24_ent_635 619862909767 p24_ent_636

private noncomputable def p24_sub_638 : DagTree := DagTree.split p24_sub_634 619862909053 p24_sub_637

private noncomputable def p24_ent_639 : DagTree :=
  DagTree.entry 68756463709 412539785218 551106511008 []

private noncomputable def p24_ent_640 : DagTree :=
  DagTree.entry 68823560220 412472623107 551106445408 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625756, opp0 := 412472623171, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823625756, opp0 := 412472623171, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412472688643, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412472688643, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412741058563, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412741058563, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_641 : DagTree := DagTree.split p24_ent_639 619862974717 p24_ent_640

private noncomputable def p24_ent_642 : DagTree :=
  DagTree.entry 68756463645 412803960834 551370686560 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760657949, opp0 := 412804026370, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760657949, opp0 := 412804026370, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_ent_643 : DagTree :=
  DagTree.entry 68756529181 412808155138 551374946400 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618512343069, opp0 := 413881896962, next0 := 1102204502112, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 618512343069, opp0 := 413881896962, next0 := 1102204502112, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_ent_644 : DagTree :=
  DagTree.entry 68827750485 412736868362 551374880928 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827816021, opp0 := 412736868490, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827816021, opp0 := 412736868490, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827750613, opp0 := 412736933898, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827750613, opp0 := 412736933898, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_645 : DagTree := DagTree.split p24_ent_643 620131475581 p24_ent_644

private noncomputable def p24_sub_646 : DagTree := DagTree.split p24_ent_642 620127150205 p24_sub_645

private noncomputable def p24_sub_647 : DagTree := DagTree.split p24_sub_641 619930005628 p24_sub_646

private noncomputable def p24_sub_648 : DagTree := DagTree.split p24_sub_638 619862974711 p24_sub_647

noncomputable def p24_chunk_649 : DagTree := p24_sub_648

private noncomputable def p24_ent_650 : DagTree :=
  DagTree.entry 68805201944 413426253831 552041717856 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68939419672, opp0 := 413426253895, next0 := 552175935648, footprint := 24, threats := ⟨51118080, 2629762, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68939419672, opp0 := 413426253895, next0 := 552175935648, footprint := 103, threats := ⟨209379668163, 5625693, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_651 : DagTree :=
  DagTree.entry 68756463623 413609267200 552175992904 [(0, .toTable 0)]

private noncomputable def p24_sub_652 : DagTree := DagTree.split p24_ent_650 620846919800 p24_ent_651

private noncomputable def p24_ent_653 : DagTree :=
  DagTree.entry 68756463639 413609267208 552175992928 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_ent_654 : DagTree :=
  DagTree.entry 68756463643 413609267204 552175992928 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_sub_655 : DagTree := DagTree.split p24_ent_653 620932456567 p24_ent_654

private noncomputable def p24_sub_656 : DagTree := DagTree.split p24_sub_652 620932456527 p24_sub_655

private noncomputable def p24_ent_657 : DagTree :=
  DagTree.entry 68756463645 413609267202 552175992928 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p24_ent_658 : DagTree :=
  DagTree.entry 68756463703 413609332744 552176058528 []

private noncomputable def p24_sub_659 : DagTree := DagTree.split p24_ent_657 620932456573 p24_ent_658

private noncomputable def p24_ent_660 : DagTree :=
  DagTree.entry 68756463707 413609332740 552176058528 []

private noncomputable def p24_ent_661 : DagTree :=
  DagTree.entry 68756463709 413609332738 552176058528 []

private noncomputable def p24_ent_662 : DagTree :=
  DagTree.entry 68756463703 413613461512 552180187296 []

private noncomputable def p24_sub_663 : DagTree := DagTree.split p24_ent_661 620932522237 p24_ent_662

private noncomputable def p24_sub_664 : DagTree := DagTree.split p24_ent_660 620932522235 p24_sub_663

private noncomputable def p24_sub_665 : DagTree := DagTree.split p24_sub_659 620932522231 p24_sub_664

private noncomputable def p24_sub_666 : DagTree := DagTree.split p24_sub_656 620932456571 p24_sub_665

noncomputable def p24_chunk_667 : DagTree := p24_sub_666

noncomputable def p24_node_668 : DagTree := DagTree.split p24_chunk_649 620202631413 p24_chunk_667

noncomputable def p24_node_669 : DagTree := DagTree.split p24_node_631 619858780279 p24_node_668

private noncomputable def p24_ent_670 : DagTree :=
  DagTree.entry 68756463707 413613461508 552180187296 []

private noncomputable def p24_ent_671 : DagTree :=
  DagTree.entry 68756463709 413613461506 552180187296 []

private noncomputable def p24_sub_672 : DagTree := DagTree.split p24_ent_670 620936651003 p24_ent_671

private noncomputable def p24_ent_673 : DagTree :=
  DagTree.entry 68756463703 413877702664 552444428448 []

private noncomputable def p24_ent_674 : DagTree :=
  DagTree.entry 68756463707 413877702660 552444428448 []

private noncomputable def p24_sub_675 : DagTree := DagTree.split p24_ent_673 621200892151 p24_ent_674

private noncomputable def p24_sub_676 : DagTree := DagTree.split p24_sub_672 620936651005 p24_sub_675

private noncomputable def p24_ent_677 : DagTree :=
  DagTree.entry 68756463709 413877702658 552444428448 []

private noncomputable def p24_ent_678 : DagTree :=
  DagTree.entry 68775396060 415607861507 554193519648 [(1, .toTable 6)]

private noncomputable def p24_sub_679 : DagTree := DagTree.split p24_ent_677 621200892157 p24_ent_678

private noncomputable def p24_ent_680 : DagTree :=
  DagTree.entry 68756463703 415756750856 554323476640 []

private noncomputable def p24_ent_681 : DagTree :=
  DagTree.entry 68756463707 415756750852 554323476640 []

private noncomputable def p24_ent_682 : DagTree :=
  DagTree.entry 68756463709 415756750850 554323476640 []

private noncomputable def p24_sub_683 : DagTree := DagTree.split p24_ent_681 623079940347 p24_ent_682

private noncomputable def p24_sub_684 : DagTree := DagTree.split p24_ent_680 623079940343 p24_sub_683

private noncomputable def p24_sub_685 : DagTree := DagTree.split p24_sub_679 622968915708 p24_sub_684

private noncomputable def p24_sub_686 : DagTree := DagTree.split p24_sub_676 621200892155 p24_sub_685

noncomputable def p24_chunk_687 : DagTree := p24_sub_686

private noncomputable def p24_ent_688 : DagTree :=
  DagTree.entry 68775323356 415742054659 554327640096 []

private noncomputable def p24_ent_689 : DagTree :=
  DagTree.entry 68775331548 415742046467 554327640096 []

private noncomputable def p24_sub_690 : DagTree := DagTree.split p24_ent_688 623102963452 p24_ent_689

private noncomputable def p24_ent_691 : DagTree :=
  DagTree.entry 68909548764 415607829251 554327640096 []

private noncomputable def p24_ent_692 : DagTree :=
  DagTree.entry 68771128774 416008376833 554589767688 []

private noncomputable def p24_sub_693 : DagTree := DagTree.split p24_ent_691 623237188860 p24_ent_692

private noncomputable def p24_sub_694 : DagTree := DagTree.split p24_sub_690 623102971644 p24_sub_693

private noncomputable def p24_ent_695 : DagTree :=
  DagTree.entry 68775323078 416010473985 554596059144 []

private noncomputable def p24_ent_696 : DagTree :=
  DagTree.entry 68909614530 415876297217 554596173828 [(0, .toTable 0)]

private noncomputable def p24_sub_697 : DagTree := DagTree.split p24_ent_695 623371382222 p24_ent_696

private noncomputable def p24_ent_698 : DagTree :=
  DagTree.entry 68909614538 415876297221 554596173840 [(0, .toTable 6)]

private noncomputable def p24_ent_699 : DagTree :=
  DagTree.entry 69178049228 415607861523 554596172832 [(1, .toTable 6)]

private noncomputable def p24_ent_700 : DagTree :=
  DagTree.entry 69897298009 414615916550 554323476640 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 414615982086, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 414615982086, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265305, opp0 := 414620110854, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 74192265305, opp0 := 414620110854, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69897363545, opp0 := 414884352006, next0 := 554591977632, footprint := 40, threats := ⟨3222011904, 2134016, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69897363545, opp0 := 414884352006, next0 := 554591977632, footprint := 87, threats := ⟨206208774339, 6121439, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 418910883846, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 418910883846, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_701 : DagTree := DagTree.split p24_ent_699 623774222060 p24_ent_700

private noncomputable def p24_sub_702 : DagTree := DagTree.split p24_ent_698 623505788378 p24_sub_701

private noncomputable def p24_sub_703 : DagTree := DagTree.split p24_sub_697 623505788358 p24_sub_702

private noncomputable def p24_sub_704 : DagTree := DagTree.split p24_sub_694 623360896462 p24_sub_703

noncomputable def p24_chunk_705 : DagTree := p24_sub_704

noncomputable def p24_node_706 : DagTree := DagTree.split p24_chunk_687 623079940349 p24_chunk_705

private noncomputable def p24_ent_707 : DagTree :=
  DagTree.entry 69832364183 414953545800 554596172064 [(1, .toTable 1)]

private noncomputable def p24_ent_708 : DagTree :=
  DagTree.entry 69832364695 414953546056 554596172832 [(1, .toTable 6)]

private noncomputable def p24_sub_709 : DagTree := DagTree.split p24_ent_707 624428536247 p24_ent_708

private noncomputable def p24_ent_710 : DagTree :=
  DagTree.entry 70100799623 414685110360 554596172064 [(1, .toTable 1)]

private noncomputable def p24_ent_711 : DagTree :=
  DagTree.entry 70100800135 414685110616 554596172832 [(1, .toMirror 6)]

private noncomputable def p24_sub_712 : DagTree := DagTree.split p24_ent_710 624696971687 p24_ent_711

private noncomputable def p24_sub_713 : DagTree := DagTree.split p24_sub_709 624428537527 p24_sub_712

private noncomputable def p24_ent_714 : DagTree :=
  DagTree.entry 80670404739 434180276288 584660943108 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80670405251, opp0 := 434180276544, next0 := 584660943876, footprint := 3, threats := ⟨195, 0, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 80670405251, opp0 := 434180276544, next0 := 584660943876, footprint := 124, threats := ⟨209430786048, 8255455, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_715 : DagTree :=
  DagTree.entry 80670470274 434180210753 584660943108 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80670470786, opp0 := 434180211009, next0 := 584660943876, footprint := 3, threats := ⟨195, 0, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 80670470786, opp0 := 434180211009, next0 := 584660943876, footprint := 124, threats := ⟨209430786048, 8255455, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_716 : DagTree := DagTree.split p24_ent_714 665331347847 p24_ent_715

private noncomputable def p24_ent_717 : DagTree :=
  DagTree.entry 89262493826 425588187201 584660943108 []

private noncomputable def p24_ent_718 : DagTree :=
  DagTree.entry 137461842002 343599526029 550871630112 [(4, .toTable 4), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p24_ent_719 : DagTree :=
  DagTree.entry 137528950866 343633080461 550972293408 []

private noncomputable def p24_sub_720 : DagTree := DagTree.split p24_ent_718 688333472114 p24_ent_719

private noncomputable def p24_sub_721 : DagTree := DagTree.split p24_ent_717 673923436934 p24_sub_720

private noncomputable def p24_sub_722 : DagTree := DagTree.split p24_sub_716 665331413382 p24_sub_721

private noncomputable def p24_sub_723 : DagTree := DagTree.split p24_sub_713 624696972967 p24_sub_722

noncomputable def p24_chunk_724 : DagTree := p24_sub_723

private noncomputable def p24_ent_725 : DagTree :=
  DagTree.entry 137674625174 343885750345 551370637600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885750601, next0 := 551374832160, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885750601, next0 := 551374832160, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885766729, next0 := 551374848288, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885766729, next0 := 551374848288, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674625430, opp0 := 343889944649, next0 := 551374832160, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137674625430, opp0 := 343889944649, next0 := 551374832160, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p24_ent_726 : DagTree :=
  DagTree.entry 137677254670 343883235521 551370752272 []

private noncomputable def p24_sub_727 : DagTree := DagTree.split p24_ent_725 689045262774 p24_ent_726

private noncomputable def p24_ent_728 : DagTree :=
  DagTree.entry 137677320194 343883169985 551370752260 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137681514498, opp0 := 343883169989, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137681514498, opp0 := 343883169989, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137677320198, opp0 := 343887364289, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137677320198, opp0 := 343887364289, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 5)]

private noncomputable def p24_ent_729 : DagTree :=
  DagTree.entry 137445004430 344673264465 551928530976 [(2, .toTable 5), (4, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141739971726, opp0 := 346820748113, next0 := 558370981920, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 141739971726, opp0 := 346820748113, next0 := 558370981920, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p24_sub_730 : DagTree := DagTree.split p24_ent_728 689048072454 p24_ent_729

private noncomputable def p24_sub_731 : DagTree := DagTree.split p24_sub_727 689048006942 p24_sub_730

private noncomputable def p24_ent_732 : DagTree :=
  DagTree.entry 137445069966 344690041681 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 5)]

private noncomputable def p24_ent_733 : DagTree :=
  DagTree.entry 137456562332 344674287939 551941112352 [(4, .toTable 4)]

private noncomputable def p24_sub_734 : DagTree := DagTree.split p24_ent_732 689390443694 p24_ent_733

private noncomputable def p24_ent_735 : DagTree :=
  DagTree.entry 137475993684 344688476171 551974731936 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137480187988, opp0 := 344688476299, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 137480187988, opp0 := 344688476299, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p24_ent_736 : DagTree :=
  DagTree.entry 137495396434 344673267853 551978926368 [(5, .toTable 4)]

private noncomputable def p24_ent_737 : DagTree :=
  DagTree.entry 137523671196 344707842371 552041775648 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137657888924, opp0 := 344707907907, next0 := 552176058912, footprint := 24, threats := ⟨51118080, 2359552, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 137657888924, opp0 := 344707907907, next0 := 552176058912, footprint := 103, threats := ⟨209379668163, 5895903, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137657888924, opp0 := 344712036675, next0 := 552180187680, footprint := 20, threats := ⟨50343936, 2130688, 66, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 137657888924, opp0 := 344712036675, next0 := 552180187680, footprint := 107, threats := ⟨209380442307, 6124767, 798849, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p24_sub_738 : DagTree := DagTree.split p24_ent_736 689474322802 p24_ent_737

private noncomputable def p24_sub_739 : DagTree := DagTree.split p24_ent_735 689450725620 p24_sub_738

private noncomputable def p24_sub_740 : DagTree := DagTree.split p24_sub_734 689397674684 p24_sub_739

private noncomputable def p24_sub_741 : DagTree := DagTree.split p24_sub_731 689373535406 p24_sub_740

noncomputable def p24_chunk_742 : DagTree := p24_sub_741

noncomputable def p24_node_743 : DagTree := DagTree.split p24_chunk_724 688501244274 p24_chunk_742

noncomputable def p24_node_744 : DagTree := DagTree.split p24_node_706 624220774649 p24_node_743

noncomputable def p24_node_745 : DagTree := DagTree.split p24_node_669 620936650999 p24_node_744

private noncomputable def p24_ent_746 : DagTree :=
  DagTree.entry 137543102548 344692670475 552046035104 []

private noncomputable def p24_ent_747 : DagTree :=
  DagTree.entry 137492799938 344877192705 552180254724 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139640283586, opp0 := 345145628161, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 139640283586, opp0 := 345145628161, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761235394, opp0 := 347024676353, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 137761235394, opp0 := 347024676353, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p24_sub_748 : DagTree := DagTree.split p24_ent_746 689589137652 p24_ent_747

private noncomputable def p24_ent_749 : DagTree :=
  DagTree.entry 138514617486 343620494161 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 5)]

private noncomputable def p24_ent_750 : DagTree :=
  DagTree.entry 138518746254 343616365393 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 5)]

private noncomputable def p24_sub_751 : DagTree := DagTree.split p24_ent_749 690459991214 p24_ent_750

private noncomputable def p24_sub_752 : DagTree := DagTree.split p24_sub_748 689673054662 p24_sub_751

private noncomputable def p24_ent_753 : DagTree :=
  DagTree.entry 138564345880 343597912135 551972520096 [(3, .toTable 2), (4, .toTable 3), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_754 : DagTree :=
  DagTree.entry 138564362264 343600009287 551974633632 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138631471128, opp0 := 343600042055, next0 := 552041775264, footprint := 12, threats := ⟨798720, 3, 65, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 138631471128, opp0 := 343600042055, next0 := 552041775264, footprint := 115, threats := ⟨209429987523, 8255452, 798850, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_755 : DagTree := DagTree.split p24_ent_753 690536865976 p24_ent_754

private noncomputable def p24_ent_756 : DagTree :=
  DagTree.entry 138564878467 343603720268 551978860816 [(5, .toTable 4)]

private noncomputable def p24_ent_757 : DagTree :=
  DagTree.entry 138564878483 343603785804 551978926368 [(5, .toTable 4)]

private noncomputable def p24_sub_758 : DagTree := DagTree.split p24_ent_756 690543739283 p24_ent_757

private noncomputable def p24_sub_759 : DagTree := DagTree.split p24_sub_755 690538995896 p24_sub_758

private noncomputable def p24_sub_760 : DagTree := DagTree.split p24_sub_752 690464119982 p24_sub_759

noncomputable def p24_chunk_761 : DagTree := p24_sub_760

private noncomputable def p24_ent_762 : DagTree :=
  DagTree.entry 138564944003 343603720284 551978926368 [(5, .toTable 4)]

private noncomputable def p24_ent_763 : DagTree :=
  DagTree.entry 138566443032 343665020999 552041726112 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140713926680, opp0 := 343669215303, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140713926680, opp0 := 343669215303, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637336, opp0 := 345812504647, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637336, opp0 := 345812504647, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p24_sub_764 : DagTree := DagTree.split p24_ent_762 690543870371 p24_ent_763

private noncomputable def p24_ent_765 : DagTree :=
  DagTree.entry 138549682711 343820210632 552180155424 [(2, .toTable 6)]

private noncomputable def p24_ent_766 : DagTree :=
  DagTree.entry 138720051350 343649814345 552180127776 [(4, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_sub_767 : DagTree := DagTree.split p24_ent_765 690729838135 p24_ent_766

private noncomputable def p24_sub_768 : DagTree := DagTree.split p24_sub_764 690608169144 p24_sub_767

private noncomputable def p24_ent_769 : DagTree :=
  DagTree.entry 138720055446 343918249801 552448567328 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140867539094, opp0 := 343918257993, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140867539094, opp0 := 343918257993, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_770 : DagTree :=
  DagTree.entry 138834894872 343799336967 552444493920 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140982378520, opp0 := 343803531271, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 140982378520, opp0 := 343803531271, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138839089176, opp0 := 345946820615, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 138839089176, opp0 := 345946820615, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p24_sub_771 : DagTree := DagTree.split p24_ent_769 691168622774 p24_ent_770

private noncomputable def p24_ent_772 : DagTree :=
  DagTree.entry 138834894872 343803465735 552448622688 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140982378520, opp0 := 343803531271, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 140982378520, opp0 := 343803531271, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138834960408, opp0 := 345950949383, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 138834960408, opp0 := 345950949383, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p24_ent_773 : DagTree :=
  DagTree.entry 137475928142 346835959937 554122150160 []

private noncomputable def p24_ent_774 : DagTree :=
  DagTree.entry 137492717722 346886279237 554189259040 [(1, .toTable 1)]

private noncomputable def p24_sub_775 : DagTree := DagTree.split p24_ent_773 691598078302 p24_ent_774

private noncomputable def p24_sub_776 : DagTree := DagTree.split p24_ent_772 691283517560 p24_sub_775

private noncomputable def p24_sub_777 : DagTree := DagTree.split p24_sub_771 691279388792 p24_sub_776

private noncomputable def p24_sub_778 : DagTree := DagTree.split p24_sub_768 690900179126 p24_sub_777

noncomputable def p24_chunk_779 : DagTree := p24_sub_778

noncomputable def p24_node_780 : DagTree := DagTree.split p24_chunk_761 690543804851 p24_chunk_779

private noncomputable def p24_ent_781 : DagTree :=
  DagTree.entry 137492718234 346886279493 554189259808 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (6, .toTable 4)]

private noncomputable def p24_ent_782 : DagTree :=
  DagTree.entry 137492719258 346886345029 554189326368 [(3, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 163))), (6, .toTable 4)]

private noncomputable def p24_sub_783 : DagTree := DagTree.split p24_ent_781 691681978042 p24_ent_782

private noncomputable def p24_ent_784 : DagTree :=
  DagTree.entry 137492783770 346886280517 554189326368 [(3, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 163))), (6, .toTable 4)]

private noncomputable def p24_ent_785 : DagTree :=
  DagTree.entry 137492783258 346890473541 554193518880 [(1, .toTable 4)]

private noncomputable def p24_sub_786 : DagTree := DagTree.split p24_ent_784 691682110138 p24_ent_785

private noncomputable def p24_sub_787 : DagTree := DagTree.split p24_sub_783 691682045626 p24_sub_786

private noncomputable def p24_ent_788 : DagTree :=
  DagTree.entry 137562505298 346820751501 554193518880 []

private noncomputable def p24_ent_789 : DagTree :=
  DagTree.entry 137492750470 347020529729 554323542280 []

private noncomputable def p24_sub_790 : DagTree := DagTree.split p24_ent_788 691756024178 p24_ent_789

private noncomputable def p24_ent_791 : DagTree :=
  DagTree.entry 137626935962 346890473797 554327671840 [(4, .toTable 6)]

private noncomputable def p24_ent_792 : DagTree :=
  DagTree.entry 137626936982 346890539337 554327738400 [(4, .toTable 6)]

private noncomputable def p24_ent_793 : DagTree :=
  DagTree.entry 137626936986 346890539333 554327738400 [(4, .toTable 6)]

private noncomputable def p24_sub_794 : DagTree := DagTree.split p24_ent_792 691954675382 p24_ent_793

private noncomputable def p24_sub_795 : DagTree := DagTree.split p24_ent_791 691954607802 p24_sub_794

private noncomputable def p24_sub_796 : DagTree := DagTree.split p24_sub_790 691816292750 p24_sub_795

private noncomputable def p24_sub_797 : DagTree := DagTree.split p24_sub_787 691686302138 p24_sub_796

noncomputable def p24_chunk_798 : DagTree := p24_sub_797

private noncomputable def p24_ent_799 : DagTree :=
  DagTree.entry 137627000986 346890473797 554327736864 [(4, .toTable 6)]

private noncomputable def p24_ent_800 : DagTree :=
  DagTree.entry 137627001498 346890474821 554327738400 [(4, .toTable 6)]

private noncomputable def p24_sub_801 : DagTree := DagTree.split p24_ent_799 691954737850 p24_ent_800

private noncomputable def p24_ent_802 : DagTree :=
  DagTree.entry 137480200398 347305709585 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_803 : DagTree :=
  DagTree.entry 137480200406 347305709577 554596172064 [(1, .toTable 6)]

private noncomputable def p24_sub_804 : DagTree := DagTree.split p24_ent_802 692076372462 p24_ent_803

private noncomputable def p24_sub_805 : DagTree := DagTree.split p24_sub_801 691954739898 p24_sub_804

private noncomputable def p24_ent_806 : DagTree :=
  DagTree.entry 137480200410 347305709573 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_807 : DagTree :=
  DagTree.entry 137492717774 347293093905 554596073760 [(1, .toTable 2)]

private noncomputable def p24_sub_808 : DagTree := DagTree.split p24_ent_806 692076372474 p24_ent_807

private noncomputable def p24_ent_809 : DagTree :=
  DagTree.entry 137492717782 347293093897 554596073760 [(1, .toTable 6)]

private noncomputable def p24_ent_810 : DagTree :=
  DagTree.entry 137492717786 347293093893 554596073760 [(1, .toTable 2)]

private noncomputable def p24_ent_811 : DagTree :=
  DagTree.entry 137492750542 347293094161 554596106784 []

private noncomputable def p24_sub_812 : DagTree := DagTree.split p24_ent_810 692088791546 p24_ent_811

private noncomputable def p24_sub_813 : DagTree := DagTree.split p24_ent_809 692088791542 p24_sub_812

private noncomputable def p24_sub_814 : DagTree := DagTree.split p24_sub_808 692088791534 p24_sub_813

private noncomputable def p24_sub_815 : DagTree := DagTree.split p24_sub_805 692076372470 p24_sub_814

noncomputable def p24_chunk_816 : DagTree := p24_sub_815

noncomputable def p24_node_817 : DagTree := DagTree.split p24_chunk_798 691954675386 p24_chunk_816

noncomputable def p24_node_818 : DagTree := DagTree.split p24_node_780 691681976762 p24_node_817

private noncomputable def p24_ent_819 : DagTree :=
  DagTree.entry 137492750554 347293094149 554596106784 []

private noncomputable def p24_ent_820 : DagTree :=
  DagTree.entry 137492783310 347293126673 554596172064 [(1, .toTable 6)]

private noncomputable def p24_sub_821 : DagTree := DagTree.split p24_ent_819 692088857338 p24_ent_820

private noncomputable def p24_ent_822 : DagTree :=
  DagTree.entry 137492783318 347293126665 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_823 : DagTree :=
  DagTree.entry 137492783322 347293126661 554596172064 [(1, .toTable 6)]

private noncomputable def p24_sub_824 : DagTree := DagTree.split p24_ent_822 692088955382 p24_ent_823

private noncomputable def p24_sub_825 : DagTree := DagTree.split p24_sub_821 692088955374 p24_sub_824

private noncomputable def p24_ent_826 : DagTree :=
  DagTree.entry 137496912078 347288997905 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_827 : DagTree :=
  DagTree.entry 137496912086 347288997897 554596172064 [(1, .toTable 6)]

private noncomputable def p24_sub_828 : DagTree := DagTree.split p24_ent_826 692093084142 p24_ent_827

private noncomputable def p24_ent_829 : DagTree :=
  DagTree.entry 137496912090 347288997893 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_830 : DagTree :=
  DagTree.entry 137626911446 347154690313 554591863840 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105750, opp0 := 347154691337, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137631105750, opp0 := 347154691337, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137626912470, opp0 := 347158884617, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137626912470, opp0 := 347158884617, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p24_ent_831 : DagTree :=
  DagTree.entry 137626911450 347154690309 554591863840 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105754, opp0 := 347154691333, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137631105754, opp0 := 347154691333, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137626912474, opp0 := 347158884613, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137626912474, opp0 := 347158884613, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p24_sub_832 : DagTree := DagTree.split p24_ent_830 692218775286 p24_ent_831

private noncomputable def p24_sub_833 : DagTree := DagTree.split p24_ent_829 692093084154 p24_sub_832

private noncomputable def p24_sub_834 : DagTree := DagTree.split p24_sub_828 692093084150 p24_sub_833

private noncomputable def p24_sub_835 : DagTree := DagTree.split p24_sub_825 692088955386 p24_sub_834

noncomputable def p24_chunk_836 : DagTree := p24_sub_835

private noncomputable def p24_ent_837 : DagTree :=
  DagTree.entry 137627000974 347158909009 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_838 : DagTree :=
  DagTree.entry 137761137110 347024659977 554596059168 [(2, .toTable 6)]

private noncomputable def p24_sub_839 : DagTree := DagTree.split p24_ent_837 692223173038 p24_ent_838

private noncomputable def p24_ent_840 : DagTree :=
  DagTree.entry 137765331164 347020465923 554596059168 [(2, .toTable 6)]

private noncomputable def p24_ent_841 : DagTree :=
  DagTree.entry 138530841095 345747558856 554088662032 [(4, .toTable 4)]

private noncomputable def p24_sub_842 : DagTree := DagTree.split p24_ent_840 692361390332 p24_ent_841

private noncomputable def p24_sub_843 : DagTree := DagTree.split p24_sub_839 692357196278 p24_sub_842

private noncomputable def p24_ent_844 : DagTree :=
  DagTree.entry 138530841099 345747558852 554088662032 [(4, .toTable 4)]

private noncomputable def p24_ent_845 : DagTree :=
  DagTree.entry 138564345880 345745395719 554120003680 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p24_sub_846 : DagTree := DagTree.split p24_ent_844 692619503131 p24_ent_845

private noncomputable def p24_ent_847 : DagTree :=
  DagTree.entry 138564346008 345745395783 554120003872 [(1, .toTable 1)]

private noncomputable def p24_ent_848 : DagTree :=
  DagTree.entry 138564346056 345745395735 554120003872 [(1, .toTable 1)]

private noncomputable def p24_ent_849 : DagTree :=
  DagTree.entry 138564346520 345745396039 554120004640 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138631455384, opp0 := 345745397063, next0 := 554187114528, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138631455384, opp0 := 345745397063, next0 := 554187114528, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_sub_850 : DagTree := DagTree.split p24_ent_848 692684349928 p24_ent_849

private noncomputable def p24_sub_851 : DagTree := DagTree.split p24_ent_847 692684349880 p24_sub_850

private noncomputable def p24_sub_852 : DagTree := DagTree.split p24_sub_846 692684349560 p24_sub_851

private noncomputable def p24_sub_853 : DagTree := DagTree.split p24_sub_843 692619503127 p24_sub_852

noncomputable def p24_chunk_854 : DagTree := p24_sub_853

noncomputable def p24_node_855 : DagTree := DagTree.split p24_chunk_836 692218775290 p24_chunk_854

private noncomputable def p24_ent_856 : DagTree :=
  DagTree.entry 138564346568 345745395991 554120004640 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138631455432, opp0 := 345745397015, next0 := 554187114528, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138631455432, opp0 := 345745397015, next0 := 554187114528, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p24_ent_857 : DagTree :=
  DagTree.entry 138566443032 345812504583 554189209696 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637336, opp0 := 345812504647, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637336, opp0 := 345812504647, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138566443096, opp0 := 345816698887, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138566443096, opp0 := 345816698887, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p24_sub_858 : DagTree := DagTree.split p24_ent_856 692684351208 p24_ent_857

private noncomputable def p24_ent_859 : DagTree :=
  DagTree.entry 138566443672 345812504903 554189210656 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637976, opp0 := 345812505927, next0 := 554193405984, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637976, opp0 := 345812505927, next0 := 554193405984, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p24_ent_860 : DagTree :=
  DagTree.entry 138597949959 345781113288 554189325328 [(5, .toTable 3)]

private noncomputable def p24_sub_861 : DagTree := DagTree.split p24_ent_859 692755654328 p24_ent_860

private noncomputable def p24_sub_862 : DagTree := DagTree.split p24_sub_858 692755652728 p24_sub_861

private noncomputable def p24_ent_863 : DagTree :=
  DagTree.entry 138597949963 345781113284 554189325328 [(5, .toTable 4)]

private noncomputable def p24_ent_864 : DagTree :=
  DagTree.entry 138631454744 345747492871 554189209696 [(4, .toTable 2)]

private noncomputable def p24_sub_865 : DagTree := DagTree.split p24_ent_863 692787275291 p24_ent_864

private noncomputable def p24_ent_866 : DagTree :=
  DagTree.entry 138631455384 345747493191 554189210656 [(4, .toTable 2)]

private noncomputable def p24_ent_867 : DagTree :=
  DagTree.entry 138631455432 345747493143 554189210656 [(4, .toTable 2)]

private noncomputable def p24_ent_868 : DagTree :=
  DagTree.entry 138631987331 345751203916 554193453328 []

private noncomputable def p24_sub_869 : DagTree := DagTree.split p24_ent_867 692820666088 p24_ent_868

private noncomputable def p24_sub_870 : DagTree := DagTree.split p24_ent_866 692820666040 p24_sub_869

private noncomputable def p24_sub_871 : DagTree := DagTree.split p24_sub_865 692820664440 p24_sub_870

private noncomputable def p24_sub_872 : DagTree := DagTree.split p24_sub_862 692787275287 p24_sub_871

noncomputable def p24_chunk_873 : DagTree := p24_sub_872

private noncomputable def p24_ent_874 : DagTree :=
  DagTree.entry 138631987347 345751269452 554193518880 []

private noncomputable def p24_ent_875 : DagTree :=
  DagTree.entry 138632052867 345751203932 554193518880 []

private noncomputable def p24_sub_876 : DagTree := DagTree.split p24_ent_874 692825506227 p24_ent_875

private noncomputable def p24_ent_877 : DagTree :=
  DagTree.entry 138566443034 345946722373 554323427488 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138834878490, opp0 := 345950916677, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138834878490, opp0 := 345950916677, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637338, opp0 := 346215157829, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637338, opp0 := 346215157829, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p24_ent_878 : DagTree :=
  DagTree.entry 138566460056 345946722631 554323444768 []

private noncomputable def p24_sub_879 : DagTree := DagTree.split p24_ent_877 692889870522 p24_ent_878

private noncomputable def p24_sub_880 : DagTree := DagTree.split p24_sub_876 692825571747 p24_sub_879

private noncomputable def p24_ent_881 : DagTree :=
  DagTree.entry 138597409669 345915805770 554323477520 [(1, .toTable 5)]

private noncomputable def p24_ent_882 : DagTree :=
  DagTree.entry 138616778840 345896435719 554323476640 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 345896501255, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 345896501255, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 345900630023, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 345900630023, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 346164871175, next0 := 554591977632, footprint := 40, threats := ⟨3222011904, 2392064, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 346164871175, next0 := 554591977632, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 350191403015, next0 := 558618509472, footprint := 24, threats := ⟨51118080, 3194880, 262273, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 350191403015, next0 := 558618509472, footprint := 103, threats := ⟨209379668163, 5060575, 536642, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p24_sub_883 : DagTree := DagTree.split p24_ent_881 692920887189 p24_ent_882

private noncomputable def p24_ent_884 : DagTree :=
  DagTree.entry 138631471128 345881710599 554323443808 []

private noncomputable def p24_ent_885 : DagTree :=
  DagTree.entry 138631471768 345881710919 554323444768 []

private noncomputable def p24_ent_886 : DagTree :=
  DagTree.entry 138631471816 345881710871 554323444768 []

private noncomputable def p24_sub_887 : DagTree := DagTree.split p24_ent_885 692954916536 p24_ent_886

private noncomputable def p24_sub_888 : DagTree := DagTree.split p24_ent_884 692954914936 p24_sub_887

private noncomputable def p24_sub_889 : DagTree := DagTree.split p24_sub_883 692940255480 p24_sub_888

private noncomputable def p24_sub_890 : DagTree := DagTree.split p24_sub_880 692889904824 p24_sub_889

noncomputable def p24_chunk_891 : DagTree := p24_sub_890

noncomputable def p24_node_892 : DagTree := DagTree.split p24_chunk_873 692825440659 p24_chunk_891

noncomputable def p24_node_893 : DagTree := DagTree.split p24_node_855 692684351160 p24_node_892

noncomputable def p24_node_894 : DagTree := DagTree.split p24_node_818 692088857326 p24_node_893

noncomputable def p24_node_895 : DagTree := DagTree.split p24_node_745 689565446844 p24_node_894

private noncomputable def p24_ent_896 : DagTree :=
  DagTree.entry 138700661400 345816699207 554327622688 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p24_ent_897 : DagTree :=
  DagTree.entry 138834894872 345946755079 554591912032 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138839089176, opp0 := 345946820615, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 138839089176, opp0 := 345946820615, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138834960408, opp0 := 345950949383, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 138834960408, opp0 := 345950949383, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p24_sub_898 : DagTree := DagTree.split p24_ent_896 693028284088 p24_ent_897

private noncomputable def p24_ent_899 : DagTree :=
  DagTree.entry 139587269788 344674288451 554071820320 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 344674353987, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 344674353987, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 344678482755, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 344678482755, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (6, .toTable 3)]

private noncomputable def p24_ent_900 : DagTree :=
  DagTree.entry 139592488078 344673330001 554076080160 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148182422670, opp0 := 348968297297, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 148182422670, opp0 := 348968297297, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143887455374, opp0 := 894429143889, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 143887455374, opp0 := 894429143889, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_901 : DagTree := DagTree.split p24_ent_899 693659090108 p24_ent_900

private noncomputable def p24_sub_902 : DagTree := DagTree.split p24_sub_898 693426806904 p24_sub_901

private noncomputable def p24_ent_903 : DagTree :=
  DagTree.entry 139592488090 344673329989 554076080160 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148182422682, opp0 := 348968297285, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 148182422682, opp0 := 348968297285, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143887455386, opp0 := 894429143877, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 143887455386, opp0 := 894429143877, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_904 : DagTree :=
  DagTree.entry 139592553614 344723596113 554126411808 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p24_sub_905 : DagTree := DagTree.split p24_ent_903 693668568250 p24_ent_904

private noncomputable def p24_ent_906 : DagTree :=
  DagTree.entry 139638112983 344745144584 554193519648 [(1, .toTable 6)]

private noncomputable def p24_ent_907 : DagTree :=
  DagTree.entry 139672159507 344710972108 554193393696 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 344710976204, next0 := 554327615520, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 344710976204, next0 := 554327615520, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 349005939404, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130440, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 349005939404, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p24_sub_908 : DagTree := DagTree.split p24_ent_906 693831632631 p24_ent_907

private noncomputable def p24_sub_909 : DagTree := DagTree.split p24_sub_905 693718965422 p24_sub_908

private noncomputable def p24_sub_910 : DagTree := DagTree.split p24_sub_902 693668568238 p24_sub_909

noncomputable def p24_chunk_911 : DagTree := p24_sub_910

private noncomputable def p24_ent_912 : DagTree :=
  DagTree.entry 139621356250 344896053509 554327671840 [(1, .toTable 5)]

private noncomputable def p24_ent_913 : DagTree :=
  DagTree.entry 139776524501 344740950282 554327736864 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_sub_914 : DagTree := DagTree.split p24_ent_912 693949028090 p24_ent_913

private noncomputable def p24_ent_915 : DagTree :=
  DagTree.entry 139621421786 345164488965 554596172832 [(1, .toTable 5)]

private noncomputable def p24_ent_916 : DagTree :=
  DagTree.entry 139625517207 345160294472 554596073760 [(1, .toTable 5)]

private noncomputable def p24_sub_917 : DagTree := DagTree.split p24_ent_915 694217594618 p24_ent_916

private noncomputable def p24_sub_918 : DagTree := DagTree.split p24_sub_914 694104261365 p24_sub_917

private noncomputable def p24_ent_919 : DagTree :=
  DagTree.entry 139625582743 345160327240 554596172064 [(1, .toTable 1)]

private noncomputable def p24_ent_920 : DagTree :=
  DagTree.entry 139625583255 345160327496 554596172832 [(1, .toTable 6)]

private noncomputable def p24_sub_921 : DagTree := DagTree.split p24_ent_919 694221754807 p24_ent_920

private noncomputable def p24_ent_922 : DagTree :=
  DagTree.entry 139627618510 345158291473 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_923 : DagTree :=
  DagTree.entry 139627618518 345158291465 554596172064 [(1, .toTable 6)]

private noncomputable def p24_ent_924 : DagTree :=
  DagTree.entry 139627618522 345158291461 554596172064 [(1, .toTable 6)]

private noncomputable def p24_sub_925 : DagTree := DagTree.split p24_ent_923 694223790582 p24_ent_924

private noncomputable def p24_sub_926 : DagTree := DagTree.split p24_ent_922 694223790574 p24_sub_925

private noncomputable def p24_sub_927 : DagTree := DagTree.split p24_sub_921 694221756087 p24_sub_926

private noncomputable def p24_sub_928 : DagTree := DagTree.split p24_sub_918 694221590967 p24_sub_927

noncomputable def p24_chunk_929 : DagTree := p24_sub_928

noncomputable def p24_node_930 : DagTree := DagTree.split p24_chunk_911 693865553203 p24_chunk_929

private noncomputable def p24_ent_931 : DagTree :=
  DagTree.entry 139638089158 345147707905 554596059144 []

private noncomputable def p24_ent_932 : DagTree :=
  DagTree.entry 139757707406 345028202577 554596172064 [(1, .toTable 6)]

private noncomputable def p24_sub_933 : DagTree := DagTree.split p24_ent_931 694234148302 p24_ent_932

private noncomputable def p24_ent_934 : DagTree :=
  DagTree.entry 139772412620 345013498131 554596172832 [(1, .toTable 6)]

private noncomputable def p24_ent_935 : DagTree :=
  DagTree.entry 139906548439 344879362312 554596172832 [(1, .toTable 6)]

private noncomputable def p24_sub_936 : DagTree := DagTree.split p24_ent_934 694368585452 p24_ent_935

private noncomputable def p24_sub_937 : DagTree := DagTree.split p24_sub_933 694353879470 p24_sub_936

private noncomputable def p24_ent_938 : DagTree :=
  DagTree.entry 140662101134 343654048593 554126411808 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 343721157457, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 343721157457, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p24_ent_939 : DagTree :=
  DagTree.entry 140666229902 343649919825 554126411808 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p24_sub_940 : DagTree := DagTree.split p24_ent_938 694788512942 p24_ent_939

private noncomputable def p24_ent_941 : DagTree :=
  DagTree.entry 140902674438 343883235545 554596172064 [(5, .toTable 5)]

private noncomputable def p24_ent_942 : DagTree :=
  DagTree.entry 138564362904 350040363335 558414988320 [(2, .toTable 4)]

private noncomputable def p24_ent_943 : DagTree :=
  DagTree.entry 138564362952 350040363287 558414988320 [(2, .toTable 4)]

private noncomputable def p24_sub_944 : DagTree := DagTree.split p24_ent_942 696979351224 p24_ent_943

private noncomputable def p24_sub_945 : DagTree := DagTree.split p24_ent_941 695498846502 p24_sub_944

private noncomputable def p24_sub_946 : DagTree := DagTree.split p24_sub_940 694792641710 p24_sub_945

private noncomputable def p24_sub_947 : DagTree := DagTree.split p24_sub_937 694502721271 p24_sub_946

noncomputable def p24_chunk_948 : DagTree := p24_sub_947

private noncomputable def p24_ent_949 : DagTree :=
  DagTree.entry 138602144263 350076080584 558488486928 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138736361991, opp0 := 350076080600, next0 := 558622704672, footprint := 18, threats := ⟨50331840, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 138736361991, opp0 := 350076080600, next0 := 558622704672, footprint := 109, threats := ⟨209380454403, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138736361991, opp0 := 350076081608, next0 := 558622705680, footprint := 17, threats := ⟨50331651, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 138736361991, opp0 := 350076081608, next0 := 558622705680, footprint := 110, threats := ⟨209380454592, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 196))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p24_ent_950 : DagTree :=
  DagTree.entry 138631454744 350040363015 558482079840 [(4, .toTable 2)]

private noncomputable def p24_sub_951 : DagTree := DagTree.split p24_ent_949 697090631191 p24_ent_950

private noncomputable def p24_ent_952 : DagTree :=
  DagTree.entry 138631471768 350040396103 558482129952 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p24_ent_953 : DagTree :=
  DagTree.entry 138631471816 350040396055 558482129952 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p24_sub_954 : DagTree := DagTree.split p24_ent_952 697113601720 p24_ent_953

private noncomputable def p24_sub_955 : DagTree := DagTree.split p24_sub_951 697113534584 p24_sub_954

private noncomputable def p24_ent_956 : DagTree :=
  DagTree.entry 138631471128 350174580743 558616313952 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p24_ent_957 : DagTree :=
  DagTree.entry 138732167691 350076080580 558618510352 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732168715, opp0 := 350076080596, next0 := 558618511392, footprint := 24, threats := ⟨51118080, 3145792, 266240, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 138732168715, opp0 := 350076080596, next0 := 558618511392, footprint := 103, threats := ⟨209379668163, 5109663, 532675, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732167707, opp0 := 350076081604, next0 := 558618511392, footprint := 24, threats := ⟨51118080, 3146816, 266240, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 138732167707, opp0 := 350076081604, next0 := 558618511392, footprint := 103, threats := ⟨209379668163, 5108639, 532675, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732167707, opp0 := 350080274884, next0 := 558622704672, footprint := 18, threats := ⟨50331840, 2098176, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 138732167707, opp0 := 350080274884, next0 := 558622704672, footprint := 109, threats := ⟨209380454403, 6157279, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732167707, opp0 := 350344516036, next0 := 558886945824, footprint := 10, threats := ⟨786624, 1024, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 138732167707, opp0 := 350344516036, next0 := 558886945824, footprint := 117, threats := ⟨209429999619, 8254431, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p24_sub_958 : DagTree := DagTree.split p24_ent_956 697247785080 p24_ent_957

private noncomputable def p24_ent_959 : DagTree :=
  DagTree.entry 141770895446 346835959945 558417117472 [(6, .toTable 3)]

private noncomputable def p24_ent_960 : DagTree :=
  DagTree.entry 141770960980 346835959819 558417182880 [(6, .toTable 3)]

private noncomputable def p24_ent_961 : DagTree :=
  DagTree.entry 141775089748 346835959819 558421311648 [(6, .toTable 2)]

private noncomputable def p24_sub_962 : DagTree := DagTree.split p24_ent_960 700188143860 p24_ent_961

private noncomputable def p24_sub_963 : DagTree := DagTree.split p24_ent_959 700188012918 p24_sub_962

private noncomputable def p24_sub_964 : DagTree := DagTree.split p24_sub_958 697350678043 p24_sub_963

private noncomputable def p24_sub_965 : DagTree := DagTree.split p24_sub_955 697113601768 p24_sub_964

noncomputable def p24_chunk_966 : DagTree := p24_sub_965

noncomputable def p24_node_967 : DagTree := DagTree.split p24_chunk_948 696979351272 p24_chunk_966

noncomputable def p24_node_968 : DagTree := DagTree.split p24_node_930 694223790586 p24_node_967

private noncomputable def p24_ent_969 : DagTree :=
  DagTree.entry 142892376965 345915806794 558618445840 [(0, .toExpr 2 (C4Expr.staticThreat (.safePairs 134341))), (2, .toExpr 0 (C4Expr.staticThreat (.safePairs 134341))), (3, .toExpr 4 (C4Expr.staticThreat (.safePairs 65733))), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 197))), (5, .toExpr 6 (C4Expr.staticThreat (.safePairs 100516))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 100516)))]

private noncomputable def p24_ent_970 : DagTree :=
  DagTree.entry 142892376981 346184242250 558886881312 [(2, .toExpr 3 (C4Expr.staticThreat (.safePairs 197))), (3, .toTable 2), (5, .toExpr 6 (C4Expr.staticThreat (.safePairs 100549))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 100549)))]

private noncomputable def p24_sub_971 : DagTree := DagTree.split p24_ent_969 701510822805 p24_ent_970

private noncomputable def p24_ent_972 : DagTree :=
  DagTree.entry 142892442517 346188436554 558891141152 [(5, .toExpr 6 (C4Expr.staticThreat (.safePairs 197))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p24_ent_973 : DagTree :=
  DagTree.entry 143918399706 344692715525 558421377312 [(6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p24_sub_974 : DagTree := DagTree.split p24_ent_972 701783583669 p24_ent_973

private noncomputable def p24_sub_975 : DagTree := DagTree.split p24_sub_971 701779258293 p24_sub_974

private noncomputable def p24_ent_976 : DagTree :=
  DagTree.entry 143916323546 344896054533 558622640160 [(6, .toExpr 5 (C4Expr.staticThreat (.safePairs 133317)))]

private noncomputable def p24_ent_977 : DagTree :=
  DagTree.entry 143967126803 344845189836 558622578720 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 152557061395, opp0 := 344845193932, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 152557061395, opp0 := 344845193932, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 152557061395, opp0 := 345113625292, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195976, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 152557061395, opp0 := 345113625292, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059479, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_sub_978 : DagTree := DagTree.split p24_ent_976 702538963706 p24_ent_977

private noncomputable def p24_ent_979 : DagTree :=
  DagTree.entry 143916389062 345164489985 558891141128 [(6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p24_ent_980 : DagTree :=
  DagTree.entry 143916389078 345164489993 558891141152 [(6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p24_ent_981 : DagTree :=
  DagTree.entry 143916389082 345164489989 558891141152 [(6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p24_sub_982 : DagTree := DagTree.split p24_ent_980 702807530230 p24_ent_981

private noncomputable def p24_sub_983 : DagTree := DagTree.split p24_ent_979 702807530190 p24_sub_982

private noncomputable def p24_sub_984 : DagTree := DagTree.split p24_sub_978 702589705523 p24_sub_983

private noncomputable def p24_sub_985 : DagTree := DagTree.split p24_sub_975 702339777018 p24_sub_984

noncomputable def p24_chunk_986 : DagTree := p24_sub_985

private noncomputable def p24_ent_987 : DagTree :=
  DagTree.entry 143920484503 345160294728 558891041312 [(6, .toExpr 5 (C4Expr.staticThreat (.safePairs 65)))]

private noncomputable def p24_ent_988 : DagTree :=
  DagTree.entry 145039859845 343768387658 558618509584 [(5, .toMirror 6)]

private noncomputable def p24_sub_989 : DagTree := DagTree.split p24_ent_987 702811525815 p24_ent_988

private noncomputable def p24_ent_990 : DagTree :=
  DagTree.entry 145124233416 343688093703 558622589200 []

private noncomputable def p24_ent_991 : DagTree :=
  DagTree.entry 145039859845 344036757578 558886879504 [(5, .toExpr 6 (C4Expr.staticThreat (.safePairs 100549)))]

private noncomputable def p24_sub_992 : DagTree := DagTree.split p24_ent_990 703746822616 p24_ent_991

private noncomputable def p24_sub_993 : DagTree := DagTree.split p24_sub_989 703658369429 p24_sub_992

private noncomputable def p24_ent_994 : DagTree :=
  DagTree.entry 145039925381 344040951882 558891139344 [(5, .toExpr 6 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p24_ent_995 : DagTree :=
  DagTree.entry 145308295301 343768387674 558886945056 [(5, .toMirror 6)]

private noncomputable def p24_sub_996 : DagTree := DagTree.split p24_ent_994 703931064725 p24_ent_995

private noncomputable def p24_ent_997 : DagTree :=
  DagTree.entry 145308295301 343772516442 558891073824 [(5, .toMirror 6)]

private noncomputable def p24_ent_998 : DagTree :=
  DagTree.entry 145308295301 343772581962 558891139344 [(5, .toMirror 6)]

private noncomputable def p24_ent_999 : DagTree :=
  DagTree.entry 146030772251 351119880196 566960914528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837787, opp0 := 351119880260, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030837787, opp0 := 351119880260, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 351119945732, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2162688, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 351119945732, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 351136657412, next0 := 566977691808, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 351136657412, next0 := 566977691808, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 368299749380, next0 := 584140783776, footprint := 20, threats := ⟨50343936, 66048, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 368299749380, next0 := 584140783776, footprint := 107, threats := ⟨209380442307, 8189407, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_sub_1000 : DagTree := DagTree.split p24_ent_998 704199434645 p24_ent_999

private noncomputable def p24_sub_1001 : DagTree := DagTree.split p24_ent_997 704199369125 p24_sub_1000

private noncomputable def p24_sub_1002 : DagTree := DagTree.split p24_sub_996 704195240357 p24_sub_1001

private noncomputable def p24_sub_1003 : DagTree := DagTree.split p24_sub_993 703926739349 p24_sub_1002

noncomputable def p24_chunk_1004 : DagTree := p24_sub_1003

noncomputable def p24_node_1005 : DagTree := DagTree.split p24_chunk_986 702807530234 p24_chunk_1004

private noncomputable def p24_ent_1006 : DagTree :=
  DagTree.entry 146065862734 351130927233 567007052048 []

private noncomputable def p24_ent_1007 : DagTree :=
  DagTree.entry 146070057046 351130927241 567011246368 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249926230, opp0 := 351130992777, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249926230, opp0 := 351130992777, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146070122582, opp0 := 368310796425, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 146070122582, opp0 := 368310796425, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p24_sub_1008 : DagTree := DagTree.split p24_ent_1006 713072914782 p24_ent_1007

private noncomputable def p24_ent_1009 : DagTree :=
  DagTree.entry 146133000221 351269310466 567212572768 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 351269310530, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 351269310530, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 351269376002, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 351269376002, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 351537745922, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 65538, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 351537745922, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 368449179650, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 73858, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 368449179650, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8181597, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p24_ent_1010 : DagTree :=
  DagTree.entry 146416083650 351254614273 567480960004 [(0, .toExpr 0 (C4Expr.staticThreat (.safePairs 32))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 351254615297, next0 := 567480961032, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 351254615297, next0 := 567480961032, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 351254630657, next0 := 567480976392, footprint := 34, threats := ⟨3221225664, 2130440, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 351254630657, next0 := 567480976392, footprint := 93, threats := ⟨206209560579, 6125015, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 368434483457, next0 := 584660829192, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 368434483457, next0 := 584660829192, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p24_sub_1011 : DagTree := DagTree.split p24_ent_1009 713345572989 p24_ent_1010

private noncomputable def p24_sub_1012 : DagTree := DagTree.split p24_sub_1008 713081303414 p24_sub_1011

private noncomputable def p24_ent_1013 : DagTree :=
  DagTree.entry 147103998487 350042526152 566956786720 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 350042527176, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 350042527176, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 350046720456, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 350046720456, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 367222395336, next0 := 584136656928, footprint := 24, threats := ⟨51118080, 1114176, 262144, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 367222395336, next0 := 584136656928, footprint := 103, threats := ⟨209379668163, 7141279, 536771, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_ent_1014 : DagTree :=
  DagTree.entry 147103998491 350042526148 566956786720 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 350042527172, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 350042527172, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 350046720452, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 350046720452, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 367222395332, next0 := 584136656928, footprint := 24, threats := ⟨51118080, 1114176, 262144, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 367222395332, next0 := 584136656928, footprint := 103, threats := ⟨209379668163, 7141279, 536771, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_sub_1015 : DagTree := DagTree.split p24_ent_1013 714060785207 p24_ent_1014

private noncomputable def p24_ent_1016 : DagTree :=
  DagTree.entry 147156377624 350107471879 567074111584 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394008, opp0 := 350107471943, next0 := 567074128032, footprint := 40, threats := ⟨3222011904, 3178497, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 147156394008, opp0 := 350107471943, next0 := 567074128032, footprint := 87, threats := ⟨206208774339, 5076958, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 350111666183, next0 := 567078305952, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 350111666183, next0 := 567078305952, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 367287341063, next0 := 584253980832, footprint := 12, threats := ⟨798720, 1064962, 8193, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 367287341063, next0 := 584253980832, footprint := 115, threats := ⟨209429987523, 7190493, 790722, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p24_ent_1017 : DagTree :=
  DagTree.entry 147156378264 350107472199 567074112544 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_1018 : DagTree :=
  DagTree.entry 147156377626 350241689669 567208329376 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 350245883973, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 350245883973, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 350510125125, next0 := 567476781216, footprint := 40, threats := ⟨3222011904, 3178497, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 350510125125, next0 := 567476781216, footprint := 87, threats := ⟨206208774339, 5076958, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p24_sub_1019 : DagTree := DagTree.split p24_ent_1017 714230490808 p24_ent_1018

private noncomputable def p24_sub_1020 : DagTree := DagTree.split p24_ent_1016 714230489208 p24_sub_1019

private noncomputable def p24_sub_1021 : DagTree := DagTree.split p24_sub_1015 714060785211 p24_sub_1020

private noncomputable def p24_sub_1022 : DagTree := DagTree.split p24_sub_1012 713897043654 p24_sub_1021

noncomputable def p24_chunk_1023 : DagTree := p24_sub_1022

private noncomputable def p24_ent_1024 : DagTree :=
  DagTree.entry 147290595992 350111666503 567212524576 []

private noncomputable def p24_ent_1025 : DagTree :=
  DagTree.entry 147424829464 350241722375 567476813920 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350241787911, next0 := 567476879520, footprint := 40, threats := ⟨3222011904, 3178496, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350241787911, next0 := 567476879520, footprint := 87, threats := ⟨206208774339, 5076959, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350245916679, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350245916679, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 367421591559, next0 := 584656683168, footprint := 12, threats := ⟨798720, 1064962, 8193, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 367421591559, next0 := 584656683168, footprint := 115, threats := ⟨209429987523, 7190493, 790722, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p24_sub_1026 : DagTree := DagTree.split p24_ent_1024 714503120568 p24_ent_1025

private noncomputable def p24_ent_1027 : DagTree :=
  DagTree.entry 148182488206 349018563409 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_1028 : DagTree :=
  DagTree.entry 149252035726 347949015889 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p24_sub_1029 : DagTree := DagTree.split p24_ent_1027 715193801902 p24_ent_1028

private noncomputable def p24_sub_1030 : DagTree := DagTree.split p24_sub_1026 714901643384 p24_sub_1029

private noncomputable def p24_ent_1031 : DagTree :=
  DagTree.entry 149256164494 347944887121 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_1032 : DagTree :=
  DagTree.entry 149284999303 348117278792 567212540176 []

private noncomputable def p24_sub_1033 : DagTree := DagTree.split p24_ent_1031 716267478190 p24_ent_1032

private noncomputable def p24_ent_1034 : DagTree :=
  DagTree.entry 149492609030 348178202841 567481073952 []

private noncomputable def p24_ent_1035 : DagTree :=
  DagTree.entry 140802109443 374048571584 584660943108 []

private noncomputable def p24_ent_1036 : DagTree :=
  DagTree.entry 141066350730 373784330309 584660943120 []

private noncomputable def p24_sub_1037 : DagTree := DagTree.split p24_ent_1035 725463052551 p24_ent_1036

private noncomputable def p24_sub_1038 : DagTree := DagTree.split p24_ent_1034 716973682982 p24_sub_1037

private noncomputable def p24_sub_1039 : DagTree := DagTree.split p24_sub_1033 716497539479 p24_sub_1038

private noncomputable def p24_sub_1040 : DagTree := DagTree.split p24_sub_1030 716263349422 p24_sub_1039

noncomputable def p24_chunk_1041 : DagTree := p24_sub_1040

noncomputable def p24_node_1042 : DagTree := DagTree.split p24_chunk_1023 714364707002 p24_chunk_1041

noncomputable def p24_node_1043 : DagTree := DagTree.split p24_node_1005 712991686779 p24_node_1042

noncomputable def p24_node_1044 : DagTree := DagTree.split p24_node_968 700196401396 p24_node_1043

private noncomputable def p24_ent_1045 : DagTree :=
  DagTree.entry 145428361352 369422319687 584660943120 []

private noncomputable def p24_ent_1046 : DagTree :=
  DagTree.entry 158183239816 356667441223 584660943120 []

private noncomputable def p24_sub_1047 : DagTree := DagTree.split p24_ent_1045 730089304472 p24_ent_1046

private noncomputable def p24_ent_1048 : DagTree :=
  DagTree.entry 162478174217 352372506822 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p24_ent_1049 : DagTree :=
  DagTree.entry 162478206984 352372474055 584660943120 []

private noncomputable def p24_sub_1050 : DagTree := DagTree.split p24_ent_1048 747139117337 p24_ent_1049

private noncomputable def p24_sub_1051 : DagTree := DagTree.split p24_sub_1047 742844182936 p24_sub_1050

private noncomputable def p24_ent_1052 : DagTree :=
  DagTree.entry 163249926228 351130927115 584191115424 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249991764, opp0 := 351130927243, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249991764, opp0 := 351130927243, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249926356, opp0 := 351130992651, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249926356, opp0 := 351130992651, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p24_ent_1053 : DagTree :=
  DagTree.entry 166773174280 348077506759 584660943120 []

private noncomputable def p24_sub_1054 : DagTree := DagTree.split p24_ent_1052 747441041652 p24_ent_1053

private noncomputable def p24_ent_1055 : DagTree :=
  DagTree.entry 206262509573 275297914882 551370686536 [(0, .toMirror 6), (1, .toTable 5), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266703877, opp0 := 275297980418, next0 := 551374946376, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 206266703877, opp0 := 275297980418, next0 := 551374946376, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (6, .toTable 5)]

private noncomputable def p24_ent_1056 : DagTree :=
  DagTree.entry 206262521880 275297902599 551370686560 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266716184, opp0 := 275297968135, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 206266716184, opp0 := 275297968135, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (6, .toTable 2)]

private noncomputable def p24_sub_1057 : DagTree := DagTree.split p24_ent_1055 757633196109 p24_ent_1056

private noncomputable def p24_sub_1058 : DagTree := DagTree.split p24_sub_1054 751434117400 p24_sub_1057

private noncomputable def p24_sub_1059 : DagTree := DagTree.split p24_sub_1051 747139150104 p24_sub_1058

noncomputable def p24_chunk_1060 : DagTree := p24_sub_1059

private noncomputable def p24_ent_1061 : DagTree :=
  DagTree.entry 206262522008 275297902663 551370686752 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266716312, opp0 := 275297902919, next0 := 551374881312, footprint := 36, threats := ⟨3221237760, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 206266716312, opp0 := 275297902919, next0 := 551374881312, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_1062 : DagTree :=
  DagTree.entry 207336251397 275297914946 552444428424 [(5, .toTable 5)]

private noncomputable def p24_sub_1063 : DagTree := DagTree.split p24_ent_1061 757633208760 p24_ent_1062

private noncomputable def p24_ent_1064 : DagTree :=
  DagTree.entry 207336251397 275302109186 552448622664 [(5, .toTable 5)]

private noncomputable def p24_ent_1065 : DagTree :=
  DagTree.entry 207336263704 275302096903 552448622688 []

private noncomputable def p24_sub_1066 : DagTree := DagTree.split p24_ent_1064 759784874061 p24_ent_1065

private noncomputable def p24_sub_1067 : DagTree := DagTree.split p24_sub_1063 759780679821 p24_sub_1066

private noncomputable def p24_ent_1068 : DagTree :=
  DagTree.entry 206244151320 278134784007 554189197408 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 2), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p24_ent_1069 : DagTree :=
  DagTree.entry 206244155416 278138978311 554193395808 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206378373144, opp0 := 278138978375, next0 := 554327613600, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 206378373144, opp0 := 278138978375, next0 := 554327613600, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_sub_1070 : DagTree := DagTree.split p24_ent_1068 760433348728 p24_ent_1069

private noncomputable def p24_ent_1071 : DagTree :=
  DagTree.entry 206244155416 278269001735 554323419232 [(1, .toTable 5)]

private noncomputable def p24_ent_1072 : DagTree :=
  DagTree.entry 206210082246 278575714817 554596059144 []

private noncomputable def p24_ent_1073 : DagTree :=
  DagTree.entry 210455232516 278101229571 558366724168 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_1074 : DagTree := DagTree.split p24_ent_1072 760806141390 p24_ent_1073

private noncomputable def p24_sub_1075 : DagTree := DagTree.split p24_ent_1071 760567574648 p24_sub_1074

private noncomputable def p24_sub_1076 : DagTree := DagTree.split p24_sub_1070 760437551224 p24_sub_1075

private noncomputable def p24_sub_1077 : DagTree := DagTree.split p24_sub_1067 759784886392 p24_sub_1076

noncomputable def p24_chunk_1078 : DagTree := p24_sub_1077

noncomputable def p24_node_1079 : DagTree := DagTree.split p24_chunk_1060 757633208440 p24_chunk_1078

private noncomputable def p24_ent_1080 : DagTree :=
  DagTree.entry 210455232532 278101229579 558366724192 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p24_ent_1081 : DagTree :=
  DagTree.entry 210455232524 278101229635 558366724240 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 70))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_sub_1082 : DagTree := DagTree.split p24_ent_1080 768821956724 p24_ent_1081

private noncomputable def p24_ent_1083 : DagTree :=
  DagTree.entry 210455232540 278101229763 558366724384 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232796, opp0 := 278105424067, next0 := 558370918944, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232796, opp0 := 278105424067, next0 := 558370918944, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1084 : DagTree :=
  DagTree.entry 210455232652 278101229651 558366724384 [(1, .toTable 3), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232908, opp0 := 278105423955, next0 := 558370918944, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232908, opp0 := 278105423955, next0 := 558370918944, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_sub_1085 : DagTree := DagTree.split p24_ent_1083 768821956924 p24_ent_1084

private noncomputable def p24_sub_1086 : DagTree := DagTree.split p24_sub_1082 768821956764 p24_sub_1085

private noncomputable def p24_ent_1087 : DagTree :=
  DagTree.entry 210455232660 278101229643 558366724384 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p24_ent_1088 : DagTree :=
  DagTree.entry 210455233052 278101230019 558366725152 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_sub_1089 : DagTree := DagTree.split p24_ent_1087 768821957044 p24_ent_1088

private noncomputable def p24_ent_1090 : DagTree :=
  DagTree.entry 210455233172 278101229899 558366725152 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p24_ent_1091 : DagTree :=
  DagTree.entry 210455232524 278101233667 558366728272 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 70))), (2, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1092 : DagTree :=
  DagTree.entry 210455232588 278101233683 558366728352 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248972, opp0 := 278101241875, next0 := 558366752928, footprint := 24, threats := ⟨51118080, 2142338, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455248972, opp0 := 278101241875, next0 := 558366752928, footprint := 103, threats := ⟨209379668163, 6113117, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278105427987, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278105427987, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278118010899, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278118010899, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_1093 : DagTree := DagTree.split p24_ent_1091 768821960796 p24_ent_1092

private noncomputable def p24_sub_1094 : DagTree := DagTree.split p24_ent_1090 768821958324 p24_sub_1093

private noncomputable def p24_sub_1095 : DagTree := DagTree.split p24_sub_1089 768821958204 p24_sub_1094

private noncomputable def p24_sub_1096 : DagTree := DagTree.split p24_sub_1086 768821957036 p24_sub_1095

noncomputable def p24_chunk_1097 : DagTree := p24_sub_1096

private noncomputable def p24_ent_1098 : DagTree :=
  DagTree.entry 210455232596 278101233675 558366728352 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248980, opp0 := 278101241867, next0 := 558366752928, footprint := 24, threats := ⟨51118080, 2142338, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455248980, opp0 := 278101241867, next0 := 558366752928, footprint := 103, threats := ⟨209379668163, 6113117, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278105427979, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278105427979, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278118010891, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278118010891, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1099 : DagTree :=
  DagTree.entry 210455232796 278101233859 558366728736 []

private noncomputable def p24_sub_1100 : DagTree := DagTree.split p24_ent_1098 768821960948 p24_ent_1099

private noncomputable def p24_ent_1101 : DagTree :=
  DagTree.entry 210455232844 278101233811 558366728736 []

private noncomputable def p24_ent_1102 : DagTree :=
  DagTree.entry 210455232852 278101233803 558366728736 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278105428107, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278105428107, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278118011019, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278118011019, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_sub_1103 : DagTree := DagTree.split p24_ent_1101 768821961580 p24_ent_1102

private noncomputable def p24_sub_1104 : DagTree := DagTree.split p24_sub_1100 768821961532 p24_sub_1103

private noncomputable def p24_ent_1105 : DagTree :=
  DagTree.entry 210455232908 278101233747 558366728736 []

private noncomputable def p24_ent_1106 : DagTree :=
  DagTree.entry 210455232916 278101233739 558366728736 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278105428043, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278105428043, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278118010955, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 2109505, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278118010955, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 6145950, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p24_sub_1107 : DagTree := DagTree.split p24_ent_1105 768821961644 p24_ent_1106

private noncomputable def p24_ent_1108 : DagTree :=
  DagTree.entry 210455237148 278101231043 558366730272 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171740, opp0 := 278105425347, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171740, opp0 := 278105425347, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171740, opp0 := 278118008259, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 8322, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171740, opp0 := 278118008259, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1109 : DagTree :=
  DagTree.entry 210455237268 278101230923 558366730272 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171860, opp0 := 278105425227, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171860, opp0 := 278105425227, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171860, opp0 := 278118008139, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 8192, 262144, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171860, opp0 := 278118008139, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p24_ent_1110 : DagTree :=
  DagTree.entry 210455248908 278101241859 558366752848 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248972, opp0 := 278101241875, next0 := 558366752928, footprint := 24, threats := ⟨51118080, 2142338, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455248972, opp0 := 278101241875, next0 := 558366752928, footprint := 103, threats := ⟨209379668163, 6113117, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278101241923, next0 := 558366752928, footprint := 24, threats := ⟨51118080, 2142403, 4160, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278101241923, next0 := 558366752928, footprint := 103, threats := ⟨209379668163, 6113052, 794755, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278105436163, next0 := 558370947168, footprint := 18, threats := ⟨50331840, 2130432, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278105436163, next0 := 558370947168, footprint := 109, threats := ⟨209380454403, 6125023, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278118019075, next0 := 558383530080, footprint := 10, threats := ⟨786624, 12483, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278118019075, next0 := 558383530080, footprint := 117, threats := ⟨209429999619, 8242972, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 5)]

private noncomputable def p24_sub_1111 : DagTree := DagTree.split p24_ent_1109 768821967540 p24_ent_1110

private noncomputable def p24_sub_1112 : DagTree := DagTree.split p24_ent_1108 768821967420 p24_sub_1111

private noncomputable def p24_sub_1113 : DagTree := DagTree.split p24_sub_1107 768821961652 p24_sub_1112

private noncomputable def p24_sub_1114 : DagTree := DagTree.split p24_sub_1104 768821961588 p24_sub_1113

noncomputable def p24_chunk_1115 : DagTree := p24_sub_1114

noncomputable def p24_node_1116 : DagTree := DagTree.split p24_chunk_1097 768821960940 p24_chunk_1115

noncomputable def p24_node_1117 : DagTree := DagTree.split p24_node_1079 768821956684 p24_node_1116

private noncomputable def p24_ent_1118 : DagTree :=
  DagTree.entry 210455248924 278101274627 558366785632 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455314460, opp0 := 278101274691, next0 := 558366851232, footprint := 24, threats := ⟨51118080, 2142403, 4160, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455314460, opp0 := 278101274691, next0 := 558366851232, footprint := 103, threats := ⟨209379668163, 6113052, 794755, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 278101340163, next0 := 558366851232, footprint := 24, threats := ⟨51118080, 2142338, 4096, 98304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 278101340163, next0 := 558366851232, footprint := 103, threats := ⟨209379668163, 6113117, 794819, 6293016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 278105468931, next0 := 558370980000, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 278105468931, next0 := 558370980000, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 278118051843, next0 := 558383562912, footprint := 12, threats := ⟨798720, 12418, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 278118051843, next0 := 558383562912, footprint := 115, threats := ⟨209429987523, 8243037, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p24_ent_1119 : DagTree :=
  DagTree.entry 210455232524 278105423875 558370918480 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p24_sub_1120 : DagTree := DagTree.split p24_ent_1118 768822034556 p24_ent_1119

private noncomputable def p24_ent_1121 : DagTree :=
  DagTree.entry 210455232540 278105423939 558370918560 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232796, opp0 := 278105424067, next0 := 558370918944, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232796, opp0 := 278105424067, next0 := 558370918944, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278105428035, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278105428035, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p24_ent_1122 : DagTree :=
  DagTree.entry 210455232588 278105423891 558370918560 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232844, opp0 := 278105424019, next0 := 558370918944, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232844, opp0 := 278105424019, next0 := 558370918944, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278105427987, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278105427987, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p24_sub_1123 : DagTree := DagTree.split p24_ent_1121 768826151100 p24_ent_1122

private noncomputable def p24_sub_1124 : DagTree := DagTree.split p24_sub_1120 768826151004 p24_sub_1123

private noncomputable def p24_ent_1125 : DagTree :=
  DagTree.entry 210455232596 278105423883 558370918560 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278105427979, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278105427979, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_1126 : DagTree :=
  DagTree.entry 210455232852 278105424011 558370918944 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278105428107, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278105428107, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278122201227, next0 := 566977630752, footprint := 36, threats := ⟨3221237760, 2130440, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278122201227, next0 := 566977630752, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_sub_1127 : DagTree := DagTree.split p24_ent_1125 768826151156 p24_ent_1126

private noncomputable def p24_ent_1128 : DagTree :=
  DagTree.entry 210455232916 278105423947 558370918944 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278105428043, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278105428043, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278122201163, next0 := 566977630752, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278122201163, next0 := 566977630752, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_1129 : DagTree :=
  DagTree.entry 210455233876 278105424523 558370920480 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278105428619, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278105428619, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278122201739, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2130440, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278122201739, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_ent_1130 : DagTree :=
  DagTree.entry 210455233940 278105424459 558370920480 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168532, opp0 := 278105428555, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045168532, opp0 := 278105428555, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168532, opp0 := 278122201675, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168532, opp0 := 278122201675, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p24_sub_1131 : DagTree := DagTree.split p24_ent_1129 768826154356 p24_ent_1130

private noncomputable def p24_sub_1132 : DagTree := DagTree.split p24_ent_1128 768826151860 p24_sub_1131

private noncomputable def p24_sub_1133 : DagTree := DagTree.split p24_sub_1127 768826151796 p24_sub_1132

private noncomputable def p24_sub_1134 : DagTree := DagTree.split p24_sub_1124 768826151148 p24_sub_1133

noncomputable def p24_chunk_1135 : DagTree := p24_sub_1134

private noncomputable def p24_ent_1136 : DagTree :=
  DagTree.entry 210455234076 278105424323 558370920480 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278105428419, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278105428419, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278122201539, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278122201539, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1137 : DagTree :=
  DagTree.entry 210455234196 278105424203 558370920480 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278105428299, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278105428299, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278122201419, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278122201419, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p24_sub_1138 : DagTree := DagTree.split p24_ent_1136 768826154556 p24_ent_1137

private noncomputable def p24_ent_1139 : DagTree :=
  DagTree.entry 210455232540 278105427971 558370922592 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278105428035, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278105428035, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278105436163, next0 := 558370947168, footprint := 18, threats := ⟨50331840, 2130432, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278105436163, next0 := 558370947168, footprint := 109, threats := ⟨209380454403, 6125023, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278122205187, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 2097152, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278122205187, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 6158303, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p24_ent_1140 : DagTree :=
  DagTree.entry 210459426824 278101229575 558370918480 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_1141 : DagTree := DagTree.split p24_ent_1139 768826155132 p24_ent_1140

private noncomputable def p24_sub_1142 : DagTree := DagTree.split p24_sub_1138 768826154676 p24_sub_1141

private noncomputable def p24_ent_1143 : DagTree :=
  DagTree.entry 210459426840 278101229639 558370918560 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 1)]

private noncomputable def p24_ent_1144 : DagTree :=
  DagTree.entry 210459426888 278101229591 558370918560 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p24_sub_1145 : DagTree := DagTree.split p24_ent_1143 768830345400 p24_ent_1144

private noncomputable def p24_ent_1146 : DagTree :=
  DagTree.entry 210459426956 278101229907 558370918944 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p24_ent_1147 : DagTree :=
  DagTree.entry 210459427980 278101230419 558370920480 [(2, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p24_ent_1148 : DagTree :=
  DagTree.entry 210459427468 278101234003 558370923552 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049362060, opp0 := 278101235027, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049362060, opp0 := 278101235027, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459443852, opp0 := 278101242195, next0 := 558370948128, footprint := 18, threats := ⟨50331840, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210459443852, opp0 := 278101242195, next0 := 558370948128, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049362060, opp0 := 278118011219, next0 := 566977635360, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049362060, opp0 := 278118011219, next0 := 566977635360, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p24_sub_1149 : DagTree := DagTree.split p24_ent_1147 768830348460 p24_ent_1148

private noncomputable def p24_sub_1150 : DagTree := DagTree.split p24_ent_1146 768830345900 p24_sub_1149

private noncomputable def p24_sub_1151 : DagTree := DagTree.split p24_sub_1145 768830345448 p24_sub_1150

private noncomputable def p24_sub_1152 : DagTree := DagTree.split p24_sub_1142 768830345304 p24_sub_1151

noncomputable def p24_chunk_1153 : DagTree := p24_sub_1152

noncomputable def p24_node_1154 : DagTree := DagTree.split p24_chunk_1135 768826154420 p24_chunk_1153

private noncomputable def p24_ent_1155 : DagTree :=
  DagTree.entry 210459436172 278101234515 558370932768 [(2, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459452556, opp0 := 286691169107, next0 := 566960883744, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459452556, opp0 := 286691169107, next0 := 566960883744, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459452556, opp0 := 827857048403, next0 := 1108126763040, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459452556, opp0 := 827857048403, next0 := 1108126763040, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p24_ent_1156 : DagTree :=
  DagTree.entry 210459468940 278101250899 558370981920 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049403532, opp0 := 278101316435, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049403532, opp0 := 278101316435, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p24_sub_1157 : DagTree := DagTree.split p24_ent_1155 768830368940 p24_ent_1156

private noncomputable def p24_ent_1158 : DagTree :=
  DagTree.entry 210455232524 278118006787 558383501392 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1159 : DagTree :=
  DagTree.entry 210455232540 278118006851 558383501472 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278118010947, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109635, 270400, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278118010947, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145820, 528515, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_1160 : DagTree := DagTree.split p24_ent_1158 768838733916 p24_ent_1159

private noncomputable def p24_sub_1161 : DagTree := DagTree.split p24_sub_1157 768830450860 p24_sub_1160

private noncomputable def p24_ent_1162 : DagTree :=
  DagTree.entry 210455232588 278118006803 558383501472 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278118010899, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167180, opp0 := 278118010899, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p24_ent_1163 : DagTree :=
  DagTree.entry 210455232596 278118006795 558383501472 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278118010891, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167188, opp0 := 278118010891, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_1164 : DagTree := DagTree.split p24_ent_1162 768838734060 p24_ent_1163

private noncomputable def p24_ent_1165 : DagTree :=
  DagTree.entry 210455232796 278118006979 558383501856 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488787228, opp0 := 278122201283, next0 := 558421250592, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488787228, opp0 := 278122201283, next0 := 558421250592, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_ent_1166 : DagTree :=
  DagTree.entry 210455232844 278118006931 558383501856 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488787276, opp0 := 278122201235, next0 := 558421250592, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488787276, opp0 := 278122201235, next0 := 558421250592, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p24_ent_1167 : DagTree :=
  DagTree.entry 210455232852 278118006923 558383501856 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278118011019, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278118011019, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278122201227, next0 := 566977630752, footprint := 36, threats := ⟨3221237760, 2130440, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167444, opp0 := 278122201227, next0 := 566977630752, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_sub_1168 : DagTree := DagTree.split p24_ent_1166 768838734700 p24_ent_1167

private noncomputable def p24_sub_1169 : DagTree := DagTree.split p24_ent_1165 768838734652 p24_sub_1168

private noncomputable def p24_sub_1170 : DagTree := DagTree.split p24_sub_1164 768838734068 p24_sub_1169

private noncomputable def p24_sub_1171 : DagTree := DagTree.split p24_sub_1161 768838734012 p24_sub_1170

noncomputable def p24_chunk_1172 : DagTree := p24_sub_1171

private noncomputable def p24_ent_1173 : DagTree :=
  DagTree.entry 210455232908 278118006867 558383501856 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488787340, opp0 := 278122201171, next0 := 558421250592, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488787340, opp0 := 278122201171, next0 := 558421250592, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p24_ent_1174 : DagTree :=
  DagTree.entry 210455232916 278118006859 558383501856 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278118010955, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 2109505, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278118010955, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 6145950, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278122201163, next0 := 566977630752, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167508, opp0 := 278122201163, next0 := 566977630752, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_sub_1175 : DagTree := DagTree.split p24_ent_1173 768838734764 p24_ent_1174

private noncomputable def p24_ent_1176 : DagTree :=
  DagTree.entry 210455233820 278118007491 558383503392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788252, opp0 := 278122201795, next0 := 558421252128, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788252, opp0 := 278122201795, next0 := 558421252128, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_ent_1177 : DagTree :=
  DagTree.entry 210455233868 278118007443 558383503392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788300, opp0 := 278122201747, next0 := 558421252128, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788300, opp0 := 278122201747, next0 := 558421252128, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_sub_1178 : DagTree := DagTree.split p24_ent_1176 768838737212 p24_ent_1177

private noncomputable def p24_sub_1179 : DagTree := DagTree.split p24_sub_1175 768838734772 p24_sub_1178

private noncomputable def p24_ent_1180 : DagTree :=
  DagTree.entry 210455233876 278118007435 558383503392 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278118011531, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278118011531, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278122201739, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2130440, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168468, opp0 := 278122201739, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1181 : DagTree :=
  DagTree.entry 210455233932 278118007379 558383503392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788364, opp0 := 278122201683, next0 := 558421252128, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788364, opp0 := 278122201683, next0 := 558421252128, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p24_sub_1182 : DagTree := DagTree.split p24_ent_1180 768838737268 p24_ent_1181

private noncomputable def p24_ent_1183 : DagTree :=
  DagTree.entry 210455234076 278118007235 558383503392 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278118011331, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 2109635, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278118011331, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 6145820, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278122201539, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168668, opp0 := 278122201539, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p24_ent_1184 : DagTree :=
  DagTree.entry 210455234196 278118007115 558383503392 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278118011211, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 2109505, 270400, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278118011211, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 6145950, 528515, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278122201419, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168788, opp0 := 278122201419, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p24_ent_1185 : DagTree :=
  DagTree.entry 210455232540 278118010883 558383505504 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278118010947, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109635, 270400, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278118010947, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145820, 528515, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278118019075, next0 := 558383530080, footprint := 10, threats := ⟨786624, 12483, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 210455248924, opp0 := 278118019075, next0 := 558383530080, footprint := 117, threats := ⟨209429999619, 8242972, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278122205187, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 2097152, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278122205187, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 6158303, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p24_sub_1186 : DagTree := DagTree.split p24_ent_1184 768838737588 p24_ent_1185

private noncomputable def p24_sub_1187 : DagTree := DagTree.split p24_ent_1183 768838737468 p24_sub_1186

private noncomputable def p24_sub_1188 : DagTree := DagTree.split p24_sub_1182 768838737324 p24_sub_1187

private noncomputable def p24_sub_1189 : DagTree := DagTree.split p24_sub_1179 768838737260 p24_sub_1188

noncomputable def p24_chunk_1190 : DagTree := p24_sub_1189

noncomputable def p24_node_1191 : DagTree := DagTree.split p24_chunk_1172 768838734708 p24_chunk_1190

noncomputable def p24_node_1192 : DagTree := DagTree.split p24_node_1154 768830351020 p24_node_1191

noncomputable def p24_node_1193 : DagTree := DagTree.split p24_node_1117 768822001756 p24_node_1192

noncomputable def p24_node_1194 : DagTree := DagTree.split p24_node_1044 725727293850 p24_node_1193

noncomputable def p24_node_1195 : DagTree := DagTree.split p24_node_895 692954916584 p24_node_1194

noncomputable def p24_node_1196 : DagTree := DagTree.split p24_node_596 538595582184 p24_node_1195

noncomputable def part_24 : DagTree := p24_node_1196

end LeanC4PL.Exports.B7x5Draw1
