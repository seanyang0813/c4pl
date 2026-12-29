import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p16_ent_0 : DagTree :=
  DagTree.entry 5477052488 71286964359 146574278928 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5477053000, opp0 := 71286964615, next0 := 146574279696, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 5477053000, opp0 := 71286964615, next0 := 146574279696, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1 : DagTree :=
  DagTree.entry 5539902084 71224000835 146574165000 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_2 : DagTree := DagTree.split p16_ent_0 152051331416 p16_ent_1

private noncomputable def p16_ent_3 : DagTree :=
  DagTree.entry 5539902100 71224000843 146574165024 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_4 : DagTree :=
  DagTree.entry 5539902104 71224000839 146574165024 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_5 : DagTree := DagTree.split p16_ent_3 152114067124 p16_ent_4

private noncomputable def p16_sub_6 : DagTree := DagTree.split p16_sub_2 152114067084 p16_sub_5

private noncomputable def p16_ent_7 : DagTree :=
  DagTree.entry 5539902092 71224001859 146574166032 [(0, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_8 : DagTree :=
  DagTree.entry 5604376835 71155319488 146569958404 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 3), (3, .toTable 6), (5, .toTable 6), (6, .toTable 0)]

private noncomputable def p16_sub_9 : DagTree := DagTree.split p16_ent_7 152114068124 p16_ent_8

private noncomputable def p16_ent_10 : DagTree :=
  DagTree.entry 5604376843 71155319492 146569958416 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604377867, opp0 := 71155319508, next0 := 146569959456, footprint := 12, threats := ⟨798720, 64, 128, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 5604377867, opp0 := 71155319508, next0 := 146569959456, footprint := 115, threats := ⟨209429987523, 8255391, 798787, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604376859, opp0 := 71155320516, next0 := 146569959456, footprint := 12, threats := ⟨798720, 1088, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 5604376859, opp0 := 71155320516, next0 := 146569959456, footprint := 115, threats := ⟨209429987523, 8254367, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604376859, opp0 := 71159513796, next0 := 146574152736, footprint := 6, threats := ⟨12480, 1028, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5604376859, opp0 := 71159513796, next0 := 146574152736, footprint := 121, threats := ⟨209430773763, 8254427, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_11 : DagTree :=
  DagTree.entry 5604376839 71155320512 146569959432 [(0, .toTable 3)]

private noncomputable def p16_sub_12 : DagTree := DagTree.split p16_ent_10 152174335259 p16_ent_11

private noncomputable def p16_sub_13 : DagTree := DagTree.split p16_sub_9 152174335239 p16_sub_12

private noncomputable def p16_sub_14 : DagTree := DagTree.split p16_sub_6 152114067128 p16_sub_13

noncomputable def p16_chunk_15 : DagTree := p16_sub_14

private noncomputable def p16_ent_16 : DagTree :=
  DagTree.entry 5604380929 71155319488 146569962498 [(5, .toMirror 6)]

private noncomputable def p16_ent_17 : DagTree :=
  DagTree.entry 5608571143 71155320520 146574153744 [(6, .toTable 5)]

private noncomputable def p16_sub_18 : DagTree := DagTree.split p16_ent_16 152174343427 p16_ent_17

private noncomputable def p16_ent_19 : DagTree :=
  DagTree.entry 5608571139 71155323584 146574156804 [(6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608572163, opp0 := 208594277056, next0 := 284013111300, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608572163, opp0 := 208594277056, next0 := 284013111300, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_20 : DagTree :=
  DagTree.entry 5608591617 71155360448 146574214146 []

private noncomputable def p16_sub_21 : DagTree := DagTree.split p16_ent_19 152182727943 p16_ent_20

private noncomputable def p16_sub_22 : DagTree := DagTree.split p16_sub_18 152182724887 p16_sub_21

private noncomputable def p16_ent_23 : DagTree :=
  DagTree.entry 5745422408 71018594439 146574278928 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5745422920, opp0 := 71018594695, next0 := 146574279696, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 5745422920, opp0 := 71018594695, next0 := 146574279696, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_24 : DagTree :=
  DagTree.entry 6443787329 69793780608 146047830018 [(0, .toTable 5), (2, .toTable 5), (3, .toTable 0), (4, .toTable 0), (5, .toTable 3), (6, .toTable 0)]

private noncomputable def p16_sub_25 : DagTree := DagTree.split p16_ent_23 152319701336 p16_ent_24

private noncomputable def p16_ent_26 : DagTree :=
  DagTree.entry 6443787331 69795877760 146049927172 [(0, .toTable 0), (2, .toTable 5), (3, .toTable 5), (4, .toTable 2), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p16_ent_27 : DagTree :=
  DagTree.entry 6443787339 69795877764 146049927184 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 69795877780, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 69795877780, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69795943300, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69795943300, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69800072068, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130560, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69800072068, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6124895, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69812654980, next0 := 146066704416, footprint := 12, threats := ⟨798720, 266372, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69812654980, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7989083, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_28 : DagTree :=
  DagTree.entry 6447973056 69795885312 146054120449 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447974080, opp0 := 69795885313, next0 := 146054121474, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6447974080, opp0 := 69795885313, next0 := 146054121474, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447973057, opp0 := 69795886336, next0 := 146054121474, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6447973057, opp0 := 69795886336, next0 := 146054121474, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447973057, opp0 := 69795950848, next0 := 146054185986, footprint := 18, threats := ⟨50331840, 2130570, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6447973057, opp0 := 69795950848, next0 := 146054185986, footprint := 109, threats := ⟨209380454403, 6124885, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447973057, opp0 := 69812662528, next0 := 146070897666, footprint := 6, threats := ⟨12480, 138, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 6447973057, opp0 := 69812662528, next0 := 146070897666, footprint := 121, threats := ⟨209430773763, 8255317, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_29 : DagTree := DagTree.split p16_ent_27 152493714523 p16_ent_28

private noncomputable def p16_sub_30 : DagTree := DagTree.split p16_ent_26 152493714503 p16_sub_29

private noncomputable def p16_sub_31 : DagTree := DagTree.split p16_sub_25 152491617347 p16_sub_30

private noncomputable def p16_sub_32 : DagTree := DagTree.split p16_sub_22 152182805763 p16_sub_31

noncomputable def p16_chunk_33 : DagTree := p16_sub_32

noncomputable def p16_node_34 : DagTree := DagTree.split p16_chunk_15 152174336271 p16_chunk_33

private noncomputable def p16_ent_35 : DagTree :=
  DagTree.entry 6443787331 69810557824 146064607236 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69810557828, next0 := 146064607248, footprint := 5, threats := ⟨12291, 138, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69810557828, next0 := 146064607248, footprint := 122, threats := ⟨209430773952, 8255317, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445884483, opp0 := 69810623360, next0 := 146066769924, footprint := 9, threats := ⟨786435, 266248, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 6445884483, opp0 := 69810623360, next0 := 146066769924, footprint := 118, threats := ⟨209429999808, 7989207, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_36 : DagTree :=
  DagTree.entry 6443852867 69812654976 146066769924 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 69812654980, next0 := 146066769936, footprint := 9, threats := ⟨786435, 266248, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 69812654980, next0 := 146066769936, footprint := 118, threats := ⟨209429999808, 7989207, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p16_sub_37 : DagTree := DagTree.split p16_ent_35 152508394567 p16_ent_36

private noncomputable def p16_ent_38 : DagTree :=
  DagTree.entry 6447981635 69812654976 146070898692 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981643, opp0 := 69812654980, next0 := 146070898704, footprint := 5, threats := ⟨12291, 138, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6447981643, opp0 := 69812654980, next0 := 146070898704, footprint := 122, threats := ⟨209430773952, 8255317, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p16_ent_39 : DagTree :=
  DagTree.entry 6461071635 69799514828 146070848544 [(4, .toTable 4)]

private noncomputable def p16_sub_40 : DagTree := DagTree.split p16_ent_38 152518880327 p16_ent_39

private noncomputable def p16_sub_41 : DagTree := DagTree.split p16_sub_37 152510622791 p16_sub_40

private noncomputable def p16_ent_42 : DagTree :=
  DagTree.entry 6464750784 69795885824 146070898689 [(0, .toTable 2), (2, .toTable 5), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p16_ent_43 : DagTree :=
  DagTree.entry 6464816320 69795885825 146070964226 [(0, .toTable 5), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p16_sub_44 : DagTree := DagTree.split p16_ent_42 152535649473 p16_ent_43

private noncomputable def p16_ent_45 : DagTree :=
  DagTree.entry 6479454784 69810606464 146100323329 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563648, opp0 := 69810607488, next0 := 146167433217, footprint := 9, threats := ⟨786435, 266260, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 6546563648, opp0 := 69810607488, next0 := 146167433217, footprint := 118, threats := ⟨209429999808, 7989195, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_46 : DagTree :=
  DagTree.entry 6477407299 69816849280 146104518660 []

private noncomputable def p16_ent_47 : DagTree :=
  DagTree.entry 6481536067 69812720512 146104518660 []

private noncomputable def p16_sub_48 : DagTree := DagTree.split p16_ent_46 152581925959 p16_ent_47

private noncomputable def p16_sub_49 : DagTree := DagTree.split p16_ent_45 152579778113 p16_sub_48

private noncomputable def p16_sub_50 : DagTree := DagTree.split p16_sub_44 152535780546 p16_sub_49

private noncomputable def p16_sub_51 : DagTree := DagTree.split p16_sub_41 152531920179 p16_sub_50

noncomputable def p16_chunk_52 : DagTree := p16_sub_51

private noncomputable def p16_ent_53 : DagTree :=
  DagTree.entry 6481601601 69812654978 146104518660 []

private noncomputable def p16_ent_54 : DagTree :=
  DagTree.entry 6481601602 69812654977 146104518660 []

private noncomputable def p16_sub_55 : DagTree := DagTree.split p16_ent_53 152586120261 p16_ent_54

private noncomputable def p16_ent_56 : DagTree :=
  DagTree.entry 6498313281 69795943298 146104518660 []

private noncomputable def p16_ent_57 : DagTree :=
  DagTree.entry 6528180499 69833069260 146171511840 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528213267, opp0 := 69833085644, next0 := 146171560992, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 6528213267, opp0 := 69833085644, next0 := 146171560992, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_58 : DagTree := DagTree.split p16_ent_56 152602831941 p16_ent_57

private noncomputable def p16_sub_59 : DagTree := DagTree.split p16_sub_55 152586120262 p16_sub_58

private noncomputable def p16_ent_60 : DagTree :=
  DagTree.entry 6527689152 69967827456 146305778689 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 69967827457, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 33288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 69967827457, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 8222167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 69967828480, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 34312, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 69967828480, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 8221143, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 69967892992, next0 := 146305844226, footprint := 18, threats := ⟨50331840, 1024, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 69967892992, next0 := 146305844226, footprint := 109, threats := ⟨209380454403, 8254431, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 70236262912, next0 := 146574214146, footprint := 6, threats := ⟨12480, 34442, 130, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 70236262912, next0 := 146574214146, footprint := 121, threats := ⟨209430773763, 8221013, 798785, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p16_ent_61 : DagTree :=
  DagTree.entry 6546526232 69944745991 146301534304 [(2, .toTable 2)]

private noncomputable def p16_sub_62 : DagTree := DagTree.split p16_ent_60 152833467841 p16_ent_61

private noncomputable def p16_ent_63 : DagTree :=
  DagTree.entry 6546534408 69944754183 146301550672 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546534472, opp0 := 69944754199, next0 := 146301550752, footprint := 24, threats := ⟨51118080, 294912, 129, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546534472, opp0 := 69944754199, next0 := 146301550752, footprint := 103, threats := ⟨209379668163, 7960543, 798786, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546534424, opp0 := 69944754247, next0 := 146301550752, footprint := 24, threats := ⟨51118080, 294912, 129, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546534424, opp0 := 69944754247, next0 := 146301550752, footprint := 103, threats := ⟨209379668163, 7960543, 798786, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546534424, opp0 := 69948948487, next0 := 146305744992, footprint := 18, threats := ⟨50331840, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6546534424, opp0 := 69948948487, next0 := 146305744992, footprint := 109, threats := ⟨209380454403, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546534424, opp0 := 70213189639, next0 := 146569986144, footprint := 10, threats := ⟨786624, 295428, 131, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6546534424, opp0 := 70213189639, next0 := 146569986144, footprint := 117, threats := ⟨209429999619, 7960027, 798784, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p16_ent_64 : DagTree :=
  DagTree.entry 6546559000 69944762375 146301583456 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p16_ent_65 : DagTree :=
  DagTree.entry 6546559116 69944827971 146301649168 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (5, .toTable 0)]

private noncomputable def p16_sub_66 : DagTree := DagTree.split p16_ent_64 152848142456 p16_ent_65

private noncomputable def p16_sub_67 : DagTree := DagTree.split p16_ent_63 152848085080 p16_sub_66

private noncomputable def p16_sub_68 : DagTree := DagTree.split p16_sub_62 152848060536 p16_sub_67

private noncomputable def p16_sub_69 : DagTree := DagTree.split p16_sub_59 152699692339 p16_sub_68

noncomputable def p16_chunk_70 : DagTree := p16_sub_69

noncomputable def p16_node_71 : DagTree := DagTree.split p16_chunk_52 152586054727 p16_chunk_70

noncomputable def p16_node_72 : DagTree := DagTree.split p16_node_34 152502093505 p16_node_71

private noncomputable def p16_ent_73 : DagTree :=
  DagTree.entry 6546563073 69944823810 146301648964 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0)]

private noncomputable def p16_ent_74 : DagTree :=
  DagTree.entry 6546563081 69944823814 146301648976 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563145, opp0 := 69944823830, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 266240, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563145, opp0 := 69944823830, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 7989215, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563097, opp0 := 69944823878, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 266304, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563097, opp0 := 69944823878, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 7989151, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563097, opp0 := 69949018118, next0 := 146305843296, footprint := 18, threats := ⟨50331840, 1024, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6546563097, opp0 := 69949018118, next0 := 146305843296, footprint := 109, threats := ⟨209380454403, 8254431, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563097, opp0 := 70213259270, next0 := 146570084448, footprint := 10, threats := ⟨786624, 267332, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6546563097, opp0 := 70213259270, next0 := 146570084448, footprint := 117, threats := ⟨209429999619, 7988123, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p16_sub_75 : DagTree := DagTree.split p16_ent_73 152848212037 p16_ent_74

private noncomputable def p16_ent_76 : DagTree :=
  DagTree.entry 6546563073 69944823872 146301649026 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p16_ent_77 : DagTree :=
  DagTree.entry 6546563077 69944823874 146301649032 [(0, .toTable 0), (1, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 69949018178, next0 := 146305843344, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 69949018178, next0 := 146305843344, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 70213259330, next0 := 146570084496, footprint := 9, threats := ⟨786435, 266305, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 70213259330, next0 := 146570084496, footprint := 118, threats := ⟨209429999808, 7989150, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p16_sub_78 : DagTree := DagTree.split p16_ent_76 152848212099 p16_ent_77

private noncomputable def p16_sub_79 : DagTree := DagTree.split p16_sub_75 152848212057 p16_sub_78

private noncomputable def p16_ent_80 : DagTree :=
  DagTree.entry 6546563093 69944823882 146301649056 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1)]

private noncomputable def p16_ent_81 : DagTree :=
  DagTree.entry 6546563075 69944824000 146301649156 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p16_sub_82 : DagTree := DagTree.split p16_ent_80 152848212149 p16_ent_81

private noncomputable def p16_ent_83 : DagTree :=
  DagTree.entry 6546563083 69944824004 146301649168 []

private noncomputable def p16_ent_84 : DagTree :=
  DagTree.entry 6546563085 69944824002 146301649168 []

private noncomputable def p16_sub_85 : DagTree := DagTree.split p16_ent_83 152848212251 p16_ent_84

private noncomputable def p16_sub_86 : DagTree := DagTree.split p16_sub_82 152848212231 p16_sub_85

private noncomputable def p16_sub_87 : DagTree := DagTree.split p16_sub_79 152848212109 p16_sub_86

noncomputable def p16_chunk_88 : DagTree := p16_sub_87

private noncomputable def p16_ent_89 : DagTree :=
  DagTree.entry 6546563587 69944824256 146301649924 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563591, opp0 := 69944825280, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 267584, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563591, opp0 := 69944825280, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 7987871, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_90 : DagTree :=
  DagTree.entry 6546567680 69944820160 146301649921 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546567681, opp0 := 69944821184, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 263424, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546567681, opp0 := 69944821184, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 7992031, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_91 : DagTree := DagTree.split p16_ent_89 152848213511 p16_ent_90

private noncomputable def p16_ent_92 : DagTree :=
  DagTree.entry 6546563077 69949018114 146305843272 [(0, .toTable 0), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 69949018178, next0 := 146305843344, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 69949018178, next0 := 146305843344, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 70217453570, next0 := 146574278736, footprint := 3, threats := ⟨195, 1040, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6546563085, opp0 := 70217453570, next0 := 146574278736, footprint := 124, threats := ⟨209430786048, 8254415, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p16_ent_93 : DagTree :=
  DagTree.entry 6546563093 69949018122 146305843296 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_sub_94 : DagTree := DagTree.split p16_ent_92 152852406349 p16_ent_93

private noncomputable def p16_sub_95 : DagTree := DagTree.split p16_sub_91 152848217601 p16_sub_94

private noncomputable def p16_ent_96 : DagTree :=
  DagTree.entry 6546563075 69949018176 146305843332 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563083, opp0 := 69949018180, next0 := 146305843344, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6546563083, opp0 := 69949018180, next0 := 146305843344, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p16_ent_97 : DagTree :=
  DagTree.entry 6546563079 69949018304 146305843464 [(0, .toTable 0)]

private noncomputable def p16_sub_98 : DagTree := DagTree.split p16_ent_96 152852406407 p16_ent_97

private noncomputable def p16_ent_99 : DagTree :=
  DagTree.entry 6546563095 69949018312 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563607, opp0 := 69949018568, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 1024, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6546563607, opp0 := 69949018568, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 8254431, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p16_ent_100 : DagTree :=
  DagTree.entry 6546563221 69949018186 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563733, opp0 := 69949018442, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 1024, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6546563733, opp0 := 69949018442, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 8254431, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p16_ent_101 : DagTree :=
  DagTree.entry 6550753304 69944827911 146305843296 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p16_sub_102 : DagTree := DagTree.split p16_ent_100 152852406709 p16_ent_101

private noncomputable def p16_sub_103 : DagTree := DagTree.split p16_ent_99 152852406583 p16_sub_102

private noncomputable def p16_sub_104 : DagTree := DagTree.split p16_sub_98 152852406543 p16_sub_103

private noncomputable def p16_sub_105 : DagTree := DagTree.split p16_sub_95 152852406389 p16_sub_104

noncomputable def p16_chunk_106 : DagTree := p16_sub_105

noncomputable def p16_node_107 : DagTree := DagTree.split p16_chunk_88 152848212253 p16_chunk_106

private noncomputable def p16_ent_108 : DagTree :=
  DagTree.entry 6550753420 69944827987 146305843488 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p16_ent_109 : DagTree :=
  DagTree.entry 6550753432 69944827975 146305843488 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p16_sub_110 : DagTree := DagTree.split p16_ent_108 152856596908 p16_ent_109

private noncomputable def p16_ent_111 : DagTree :=
  DagTree.entry 6550757397 69944824010 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757909, opp0 := 69944824266, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6550757909, opp0 := 69944824266, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710869, opp0 := 70213259466, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710869, opp0 := 70213259466, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p16_ent_112 : DagTree :=
  DagTree.entry 6546563093 70213259274 146570084448 [(1, .toTable 3), (3, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_sub_113 : DagTree := DagTree.split p16_ent_111 152856600885 p16_ent_112

private noncomputable def p16_sub_114 : DagTree := DagTree.split p16_sub_110 152856596920 p16_sub_113

private noncomputable def p16_ent_115 : DagTree :=
  DagTree.entry 6546563075 70213259328 146570084484 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563083, opp0 := 70213259332, next0 := 146570084496, footprint := 9, threats := ⟨786435, 266305, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 6546563083, opp0 := 70213259332, next0 := 146570084496, footprint := 118, threats := ⟨209429999808, 7989150, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 78803193920, next0 := 155164213380, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 78803193920, next0 := 155164213380, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_116 : DagTree :=
  DagTree.entry 6546563079 70213259456 146570084616 [(0, .toTable 0)]

private noncomputable def p16_sub_117 : DagTree := DagTree.split p16_ent_115 153116647559 p16_ent_116

private noncomputable def p16_ent_118 : DagTree :=
  DagTree.entry 6546563095 70213259464 146570084640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563607, opp0 := 70213259720, next0 := 146570085408, footprint := 10, threats := ⟨786624, 267328, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6546563607, opp0 := 70213259720, next0 := 146570085408, footprint := 117, threats := ⟨209429999619, 7988127, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toTable 3)]

private noncomputable def p16_ent_119 : DagTree :=
  DagTree.entry 6546563221 70213259338 146570084640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563733, opp0 := 70213259594, next0 := 146570085408, footprint := 10, threats := ⟨786624, 267328, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6546563733, opp0 := 70213259594, next0 := 146570085408, footprint := 117, threats := ⟨209429999619, 7988127, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toTable 3)]

private noncomputable def p16_ent_120 : DagTree :=
  DagTree.entry 6546526876 70217376067 146574165024 []

private noncomputable def p16_sub_121 : DagTree := DagTree.split p16_ent_119 153116647861 p16_ent_120

private noncomputable def p16_sub_122 : DagTree := DagTree.split p16_ent_118 153116647735 p16_sub_121

private noncomputable def p16_sub_123 : DagTree := DagTree.split p16_sub_117 153116647695 p16_sub_122

private noncomputable def p16_sub_124 : DagTree := DagTree.split p16_sub_114 153116647541 p16_sub_123

noncomputable def p16_chunk_125 : DagTree := p16_sub_124

private noncomputable def p16_ent_126 : DagTree :=
  DagTree.entry 6546563079 70217453632 146574278792 [(0, .toTable 0)]

private noncomputable def p16_ent_127 : DagTree :=
  DagTree.entry 6546563095 70217453640 146574278816 [(1, .toTable 6), (5, .toTable 5)]

private noncomputable def p16_sub_128 : DagTree := DagTree.split p16_ent_126 153120841871 p16_ent_127

private noncomputable def p16_ent_129 : DagTree :=
  DagTree.entry 6546563157 70217453578 146574278816 [(1, .toTable 6), (5, .toTable 5)]

private noncomputable def p16_ent_130 : DagTree :=
  DagTree.entry 6550757377 70213259266 146574278724 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757385, opp0 := 70213259270, next0 := 146574278736, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6550757385, opp0 := 70213259270, next0 := 146574278736, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (5, .toTable 0)]

private noncomputable def p16_sub_131 : DagTree := DagTree.split p16_ent_129 153120841973 p16_ent_130

private noncomputable def p16_sub_132 : DagTree := DagTree.split p16_sub_128 153120841911 p16_sub_131

private noncomputable def p16_ent_133 : DagTree :=
  DagTree.entry 6550757381 70213259330 146574278792 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710853, opp0 := 70213259458, next0 := 284013232392, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710853, opp0 := 70213259458, next0 := 284013232392, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 78803193922, next0 := 155164213392, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 78803193922, next0 := 155164213392, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_134 : DagTree :=
  DagTree.entry 6550757397 70213259338 146574278816 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710869, opp0 := 70213259466, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710869, opp0 := 70213259466, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p16_sub_135 : DagTree := DagTree.split p16_ent_133 153125036173 p16_ent_134

private noncomputable def p16_ent_136 : DagTree :=
  DagTree.entry 6680740352 70078955968 146569958401 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6684934656, opp0 := 70078956992, next0 := 146574153729, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 6684934656, opp0 := 70078956992, next0 := 146574153729, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toMirror 6), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6680741376, opp0 := 70083150272, next0 := 146574153729, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 6680741376, opp0 := 70083150272, next0 := 146574153729, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_137 : DagTree :=
  DagTree.entry 6680740928 70078956417 146569959426 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6680740930, opp0 := 70083150721, next0 := 146574153732, footprint := 5, threats := ⟨12291, 2, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6680740930, opp0 := 70083150721, next0 := 146574153732, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_138 : DagTree :=
  DagTree.entry 6750048907 70013969748 146574280736 [(6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15339983499, opp0 := 207452923220, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15339983499, opp0 := 207452923220, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_139 : DagTree := DagTree.split p16_ent_137 153250700354 p16_ent_138

private noncomputable def p16_sub_140 : DagTree := DagTree.split p16_ent_136 153250698753 p16_sub_139

private noncomputable def p16_sub_141 : DagTree := DagTree.split p16_sub_135 153125036213 p16_sub_140

private noncomputable def p16_sub_142 : DagTree := DagTree.split p16_sub_132 153125036101 p16_sub_141

noncomputable def p16_chunk_143 : DagTree := p16_sub_142

noncomputable def p16_node_144 : DagTree := DagTree.split p16_chunk_125 153120691900 p16_chunk_143

noncomputable def p16_node_145 : DagTree := DagTree.split p16_node_107 152856596600 p16_node_144

noncomputable def p16_node_146 : DagTree := DagTree.split p16_node_72 152848208284 p16_node_145

private noncomputable def p16_ent_147 : DagTree :=
  DagTree.entry 7518049422 68772012881 146100324384 []

private noncomputable def p16_ent_148 : DagTree :=
  DagTree.entry 7518049482 68772012821 146100324384 []

private noncomputable def p16_sub_149 : DagTree := DagTree.split p16_ent_147 153618373806 p16_ent_148

private noncomputable def p16_ent_150 : DagTree :=
  DagTree.entry 7518049422 68776141649 146104453152 []

private noncomputable def p16_ent_151 : DagTree :=
  DagTree.entry 7518049482 68776141589 146104453152 []

private noncomputable def p16_sub_152 : DagTree := DagTree.split p16_ent_150 153622502574 p16_ent_151

private noncomputable def p16_sub_153 : DagTree := DagTree.split p16_sub_149 153618373866 p16_sub_152

private noncomputable def p16_ent_154 : DagTree :=
  DagTree.entry 7534321729 68755673222 146100257032 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p16_ent_155 : DagTree :=
  DagTree.entry 7534321729 68755673474 146100257284 [(5, .toTable 4)]

private noncomputable def p16_sub_156 : DagTree := DagTree.split p16_ent_154 153634578761 p16_ent_155

private noncomputable def p16_ent_157 : DagTree :=
  DagTree.entry 7534322753 68755673986 146100258820 [(5, .toTable 4)]

private noncomputable def p16_ent_158 : DagTree :=
  DagTree.entry 7534321729 68759867522 146104451332 [(5, .toTable 4)]

private noncomputable def p16_sub_159 : DagTree := DagTree.split p16_ent_157 153634581573 p16_ent_158

private noncomputable def p16_sub_160 : DagTree := DagTree.split p16_sub_156 153634579013 p16_sub_159

private noncomputable def p16_sub_161 : DagTree := DagTree.split p16_sub_153 153622502634 p16_sub_160

noncomputable def p16_chunk_162 : DagTree := p16_sub_161

private noncomputable def p16_ent_163 : DagTree :=
  DagTree.entry 7534321729 68759867776 146104451586 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7601430593, opp0 := 77349802368, next0 := 154761495042, footprint := 36, threats := ⟨3221237760, 565898, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7601430593, opp0 := 77349802368, next0 := 154761495042, footprint := 91, threats := ⟨206209548483, 7689557, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_164 : DagTree :=
  DagTree.entry 7534322753 68759868288 146104453122 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7601431617, opp0 := 77349802880, next0 := 154761496578, footprint := 36, threats := ⟨3221237760, 565898, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7601431617, opp0 := 77349802880, next0 := 154761496578, footprint := 91, threats := ⟨206209548483, 7689557, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_165 : DagTree := DagTree.split p16_ent_163 153638773315 p16_ent_164

private noncomputable def p16_ent_166 : DagTree :=
  DagTree.entry 7551087106 68743102913 146104452100 []

private noncomputable def p16_ent_167 : DagTree :=
  DagTree.entry 7551087104 68806017472 146167366657 [(5, .toTable 4)]

private noncomputable def p16_sub_168 : DagTree := DagTree.split p16_ent_166 153655539206 p16_ent_167

private noncomputable def p16_sub_169 : DagTree := DagTree.split p16_sub_165 153638775875 p16_sub_168

private noncomputable def p16_ent_170 : DagTree :=
  DagTree.entry 7551062023 68940210248 146301534352 [(5, .toTable 3)]

private noncomputable def p16_ent_171 : DagTree :=
  DagTree.entry 7685280448 68810187011 146305729540 [(5, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_172 : DagTree := DagTree.split p16_ent_170 153852596375 p16_ent_171

private noncomputable def p16_ent_173 : DagTree :=
  DagTree.entry 7685288449 68810179010 146305729540 []

private noncomputable def p16_ent_174 : DagTree :=
  DagTree.entry 7685279745 69074427968 146569969794 [(5, .toTable 3)]

private noncomputable def p16_ent_175 : DagTree :=
  DagTree.entry 2153047111 82680812416 154644121608 [(0, .toTable 5)]

private noncomputable def p16_sub_176 : DagTree := DagTree.split p16_ent_174 154255249539 p16_ent_175

private noncomputable def p16_sub_177 : DagTree := DagTree.split p16_ent_173 153991017989 p16_sub_176

private noncomputable def p16_sub_178 : DagTree := DagTree.split p16_sub_172 153991009988 p16_sub_177

private noncomputable def p16_sub_179 : DagTree := DagTree.split p16_sub_169 153718453761 p16_sub_178

noncomputable def p16_chunk_180 : DagTree := p16_sub_179

noncomputable def p16_node_181 : DagTree := DagTree.split p16_chunk_162 153638773061 p16_chunk_180

private noncomputable def p16_ent_182 : DagTree :=
  DagTree.entry 2153047131 82680812420 154644121632 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139592000603, opp0 := 99860681604, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139592000603, opp0 := 99860681604, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19332916315, opp0 := 220119765892, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 19332916315, opp0 := 220119765892, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_183 : DagTree :=
  DagTree.entry 2155086016 82678648832 154643996929 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086272, opp0 := 82678648833, next0 := 154643997186, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155086272, opp0 := 82678648833, next0 := 154643997186, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086017, opp0 := 82678649088, next0 := 154643997186, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155086017, opp0 := 82678649088, next0 := 154643997186, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086017, opp0 := 82695426048, next0 := 154660774146, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2155086017, opp0 := 82695426048, next0 := 154660774146, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086017, opp0 := 99858518016, next0 := 171823866114, footprint := 18, threats := ⟨50331840, 130, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2155086017, opp0 := 99858518016, next0 := 171823866114, footprint := 109, threats := ⟨209380454403, 8255325, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_184 : DagTree := DagTree.split p16_ent_182 156797168763 p16_ent_183

private noncomputable def p16_ent_185 : DagTree :=
  DagTree.entry 2155086017 82678657024 154644005122 [(2, .toTable 2)]

private noncomputable def p16_ent_186 : DagTree :=
  DagTree.entry 2155118785 82678673408 154644054274 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896001, opp0 := 82678673664, next0 := 154660831746, footprint := 36, threats := ⟨3221237760, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2171896001, opp0 := 82678673664, next0 := 154660831746, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896001, opp0 := 82678738944, next0 := 154660897026, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2171896001, opp0 := 82678738944, next0 := 154660897026, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896001, opp0 := 99858542592, next0 := 171840700674, footprint := 6, threats := ⟨12480, 130, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2171896001, opp0 := 99858542592, next0 := 171840700674, footprint := 121, threats := ⟨209430773763, 8255325, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p16_sub_187 : DagTree := DagTree.split p16_ent_185 156799091139 p16_ent_186

private noncomputable def p16_sub_188 : DagTree := DagTree.split p16_sub_184 156799082945 p16_sub_187

private noncomputable def p16_ent_189 : DagTree :=
  DagTree.entry 2155118787 82695450624 154660831492 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_190 : DagTree :=
  DagTree.entry 2167767232 82678673408 154656702721 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167767488, opp0 := 82678673409, next0 := 154656702978, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2167767488, opp0 := 82678673409, next0 := 154656702978, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167767233, opp0 := 82678673664, next0 := 154656702978, footprint := 40, threats := ⟨3222011904, 532480, 262144, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2167767233, opp0 := 82678673664, next0 := 154656702978, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167767233, opp0 := 82682867712, next0 := 154660897026, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2167767233, opp0 := 82682867712, next0 := 154660897026, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167767233, opp0 := 99858542592, next0 := 171836571906, footprint := 10, threats := ⟨786624, 130, 262144, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 2167767233, opp0 := 99858542592, next0 := 171836571906, footprint := 117, threats := ⟨209429999619, 8255325, 536771, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p16_sub_191 : DagTree := DagTree.split p16_ent_189 156815950279 p16_ent_190

private noncomputable def p16_ent_192 : DagTree :=
  DagTree.entry 2171896001 82678673410 154660831492 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896257, opp0 := 82678673414, next0 := 154660831752, footprint := 36, threats := ⟨3221237760, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2171896257, opp0 := 82678673414, next0 := 154660831752, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896005, opp0 := 82678673666, next0 := 154660831752, footprint := 36, threats := ⟨3221237760, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2171896005, opp0 := 82678673666, next0 := 154660831752, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896005, opp0 := 82678738946, next0 := 154660897032, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2171896005, opp0 := 82678738946, next0 := 154660897032, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171896005, opp0 := 99858542594, next0 := 171840700680, footprint := 6, threats := ⟨12480, 130, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2171896005, opp0 := 99858542594, next0 := 171840700680, footprint := 121, threats := ⟨209430773763, 8255325, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p16_ent_193 : DagTree :=
  DagTree.entry 2199654675 82680218316 154690135072 []

private noncomputable def p16_ent_194 : DagTree :=
  DagTree.entry 2232713667 82714324992 154757300740 []

private noncomputable def p16_sub_195 : DagTree := DagTree.split p16_ent_193 156889789747 p16_ent_194

private noncomputable def p16_sub_196 : DagTree := DagTree.split p16_ent_192 156832727493 p16_sub_195

private noncomputable def p16_sub_197 : DagTree := DagTree.split p16_sub_191 156824469953 p16_sub_196

private noncomputable def p16_sub_198 : DagTree := DagTree.split p16_sub_188 156799173059 p16_sub_197

noncomputable def p16_chunk_199 : DagTree := p16_sub_198

private noncomputable def p16_ent_200 : DagTree :=
  DagTree.entry 2236907719 82714325248 154761495048 [(0, .toTable 4)]

private noncomputable def p16_ent_201 : DagTree :=
  DagTree.entry 2236973249 82714324992 154761560322 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190977, opp0 := 82714325248, next0 := 154895778306, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371190977, opp0 := 82714325248, next0 := 154895778306, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190977, opp0 := 99894194176, next0 := 172075647234, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2371190977, opp0 := 99894194176, next0 := 172075647234, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_sub_202 : DagTree := DagTree.split p16_ent_200 156998402767 p16_ent_201

private noncomputable def p16_ent_203 : DagTree :=
  DagTree.entry 2239004865 82712227842 154761494788 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239004869, opp0 := 82712293378, next0 := 154761560328, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2239004869, opp0 := 82712293378, next0 := 154761560328, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_204 : DagTree :=
  DagTree.entry 2251563587 82695442816 154757268484 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_205 : DagTree := DagTree.split p16_ent_203 157000499653 p16_ent_204

private noncomputable def p16_sub_206 : DagTree := DagTree.split p16_sub_202 156998533571 p16_sub_205

private noncomputable def p16_ent_207 : DagTree :=
  DagTree.entry 2251563607 82699637128 154761462816 [(4, .toTable 6)]

private noncomputable def p16_ent_208 : DagTree :=
  DagTree.entry 2266267843 82680836096 154757366020 [(4, .toTable 1)]

private noncomputable def p16_sub_209 : DagTree := DagTree.split p16_ent_207 157013026423 p16_ent_208

private noncomputable def p16_ent_210 : DagTree :=
  DagTree.entry 2236973505 82848542720 154895778306 []

private noncomputable def p16_ent_211 : DagTree :=
  DagTree.entry 2266268099 82815053824 154891584004 []

private noncomputable def p16_ent_212 : DagTree :=
  DagTree.entry 2366931143 82718519296 154895712520 [(0, .toTable 0)]

private noncomputable def p16_sub_213 : DagTree := DagTree.split p16_ent_211 157157852103 p16_ent_212

private noncomputable def p16_sub_214 : DagTree := DagTree.split p16_ent_210 157132751811 p16_sub_213

private noncomputable def p16_sub_215 : DagTree := DagTree.split p16_sub_209 157023633863 p16_sub_214

private noncomputable def p16_sub_216 : DagTree := DagTree.split p16_sub_206 157008832071 p16_sub_215

noncomputable def p16_chunk_217 : DagTree := p16_sub_216

noncomputable def p16_node_218 : DagTree := DagTree.split p16_chunk_199 156990014407 p16_chunk_217

noncomputable def p16_node_219 : DagTree := DagTree.split p16_node_181 156797168719 p16_node_218

private noncomputable def p16_ent_220 : DagTree :=
  DagTree.entry 2366931159 82718519304 154895712544 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996695, opp0 := 82718519560, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996695, opp0 := 82718519560, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 82718584840, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 82718584840, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 82986954760, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 82986954760, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 99898388488, next0 := 172075581984, footprint := 20, threats := ⟨50343936, 2195976, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 99898388488, next0 := 172075581984, footprint := 107, threats := ⟨209380442307, 6059479, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_221 : DagTree :=
  DagTree.entry 2371125447 82714325256 154895712784 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 82714390792, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 82714390792, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 82982760712, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 532488, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 82982760712, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 7722967, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 99894194440, next0 := 172075581984, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 99894194440, next0 := 172075581984, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_222 : DagTree := DagTree.split p16_ent_220 157262643703 p16_ent_221

private noncomputable def p16_ent_223 : DagTree :=
  DagTree.entry 2371190977 82714324994 154895778052 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371191233, opp0 := 82714324998, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371191233, opp0 := 82714324998, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190981, opp0 := 82714325250, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371190981, opp0 := 82714325250, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190981, opp0 := 82982760450, next0 := 155164213512, footprint := 34, threats := ⟨3221225664, 532610, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2371190981, opp0 := 82982760450, next0 := 155164213512, footprint := 93, threats := ⟨206209560579, 7722845, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190981, opp0 := 99894194178, next0 := 172075647240, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2371190981, opp0 := 99894194178, next0 := 172075647240, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_ent_224 : DagTree :=
  DagTree.entry 2371191233 82714325506 154895778820 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371192257, opp0 := 82714325510, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371192257, opp0 := 82714325510, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371191237, opp0 := 82714326530, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371191237, opp0 := 82714326530, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371191237, opp0 := 82982760962, next0 := 155164214280, footprint := 34, threats := ⟨3221225664, 532610, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2371191237, opp0 := 82982760962, next0 := 155164214280, footprint := 93, threats := ⟨206209560579, 7722845, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371191237, opp0 := 99894194690, next0 := 172075648008, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2371191237, opp0 := 99894194690, next0 := 172075648008, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_sub_225 : DagTree := DagTree.split p16_ent_223 157266969029 p16_ent_224

private noncomputable def p16_sub_226 : DagTree := DagTree.split p16_sub_222 157266838231 p16_sub_225

private noncomputable def p16_ent_227 : DagTree :=
  DagTree.entry 2389999808 82695516160 154895778049 [(4, .toMirror 5)]

private noncomputable def p16_ent_228 : DagTree :=
  DagTree.entry 2538963392 82814989824 155164215297 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139977916864, opp0 := 99994859008, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 139977916864, opp0 := 99994859008, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_229 : DagTree := DagTree.split p16_ent_227 157285777857 p16_ent_228

private noncomputable def p16_ent_230 : DagTree :=
  DagTree.entry 3222549376 81623778368 154656589825 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81623778369, next0 := 154656606210, footprint := 40, threats := ⟨3222011904, 786432, 262144, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81623778369, next0 := 154656606210, footprint := 87, threats := ⟨206208774339, 7469023, 536771, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toMirror 5), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81627972672, next0 := 154660800513, footprint := 33, threats := ⟨3221225475, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81627972672, next0 := 154660800513, footprint := 94, threats := ⟨206209560768, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 81))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 98803647552, next0 := 171836475393, footprint := 9, threats := ⟨786435, 0, 262144, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 98803647552, next0 := 171836475393, footprint := 118, threats := ⟨209429999808, 8255455, 536771, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p16_ent_231 : DagTree :=
  DagTree.entry 3226735488 81623777345 154660774914 [(1, .toMirror 5)]

private noncomputable def p16_ent_232 : DagTree :=
  DagTree.entry 3226743684 81623778371 154660784136 []

private noncomputable def p16_sub_233 : DagTree := DagTree.split p16_ent_231 157887510402 p16_ent_232

private noncomputable def p16_sub_234 : DagTree := DagTree.split p16_ent_230 157879139201 p16_sub_233

private noncomputable def p16_sub_235 : DagTree := DagTree.split p16_sub_229 157703178689 p16_sub_234

private noncomputable def p16_sub_236 : DagTree := DagTree.split p16_sub_226 157266970053 p16_sub_235

noncomputable def p16_chunk_237 : DagTree := p16_sub_236

private noncomputable def p16_ent_238 : DagTree :=
  DagTree.entry 3260289940 81623778379 154694330400 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 81690887243, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 81690887243, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3260298132, opp0 := 98803647563, next0 := 171874207776, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 3260298132, opp0 := 98803647563, next0 := 171874207776, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_ent_239 : DagTree :=
  DagTree.entry 3289646492 81655235139 154755143712 [(3, .toTable 3), (4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864220, opp0 := 98835104323, next0 := 172069230624, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864220, opp0 := 98835104323, next0 := 172069230624, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_sub_240 : DagTree := DagTree.split p16_ent_238 157954620340 p16_ent_239

private noncomputable def p16_ent_241 : DagTree :=
  DagTree.entry 3293839772 81657331779 154761433632 [(1, .toTable 1), (4, .toTable 1), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 98837200963, next0 := 172075520544, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 98837200963, next0 := 172075520544, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_ent_242 : DagTree :=
  DagTree.entry 3293840796 81657332291 154761435168 [(4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058524, opp0 := 98837201475, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428058524, opp0 := 98837201475, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_sub_243 : DagTree := DagTree.split p16_ent_241 158055273404 p16_ent_242

private noncomputable def p16_sub_244 : DagTree := DagTree.split p16_sub_240 158044790204 p16_sub_243

private noncomputable def p16_ent_245 : DagTree :=
  DagTree.entry 3293843840 81657331776 154761437697 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 81657331777, next0 := 154895655426, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 81657331777, next0 := 154895655426, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toMirror 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 98837200960, next0 := 172075524609, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 98837200960, next0 := 172075524609, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p16_ent_246 : DagTree :=
  DagTree.entry 3295936898 81655235137 154761434116 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295937922, opp0 := 81655235141, next0 := 154761435144, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3295937922, opp0 := 81655235141, next0 := 154761435144, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 81655236161, next0 := 154761435144, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 81655236161, next0 := 154761435144, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 81655239233, next0 := 154761438216, footprint := 34, threats := ⟨3221225664, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 81655239233, next0 := 154761438216, footprint := 93, threats := ⟨206209560579, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 98835104321, next0 := 171941303304, footprint := 6, threats := ⟨12480, 128, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 98835104321, next0 := 171941303304, footprint := 121, threats := ⟨209430773763, 8255327, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p16_sub_247 : DagTree := DagTree.split p16_ent_245 158055281537 p16_ent_246

private noncomputable def p16_ent_248 : DagTree :=
  DagTree.entry 3289645980 81789452355 154889360416 [(1, .toTable 2)]

private noncomputable def p16_ent_249 : DagTree :=
  DagTree.entry 3289650076 81789453379 154889365536 []

private noncomputable def p16_ent_250 : DagTree :=
  DagTree.entry 3289650588 81789452867 154889365536 []

private noncomputable def p16_sub_251 : DagTree := DagTree.split p16_ent_249 158179015612 p16_ent_250

private noncomputable def p16_sub_252 : DagTree := DagTree.split p16_ent_248 158179006396 p16_sub_251

private noncomputable def p16_sub_253 : DagTree := DagTree.split p16_sub_247 158057371014 p16_sub_252

private noncomputable def p16_sub_254 : DagTree := DagTree.split p16_sub_244 158055275964 p16_sub_253

noncomputable def p16_chunk_255 : DagTree := p16_sub_254

noncomputable def p16_node_256 : DagTree := DagTree.split p16_chunk_237 157887527820 p16_chunk_255

private noncomputable def p16_ent_257 : DagTree :=
  DagTree.entry 3293840284 81791549507 154895651872 [(1, .toTable 2)]

private noncomputable def p16_ent_258 : DagTree :=
  DagTree.entry 3293844358 81791550529 154895656968 [(0, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p16_sub_259 : DagTree := DagTree.split p16_ent_257 158189492156 p16_ent_258

private noncomputable def p16_ent_260 : DagTree :=
  DagTree.entry 3293844374 81791550537 154895656992 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p16_ent_261 : DagTree :=
  DagTree.entry 3293844380 81791550531 154895656992 []

private noncomputable def p16_sub_262 : DagTree := DagTree.split p16_ent_260 158189501366 p16_ent_261

private noncomputable def p16_sub_263 : DagTree := DagTree.split p16_sub_259 158189501326 p16_sub_262

private noncomputable def p16_ent_264 : DagTree :=
  DagTree.entry 3293844892 81791550019 154895656992 []

private noncomputable def p16_ent_265 : DagTree :=
  DagTree.entry 3295936898 81789452353 154895651332 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 81789456449, next0 := 154895655432, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 81789456449, next0 := 154895655432, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 82057887809, next0 := 155164086792, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 82057887809, next0 := 155164086792, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 98969321537, next0 := 172075520520, footprint := 20, threats := ⟨50343936, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 98969321537, next0 := 172075520520, footprint := 107, threats := ⟨209380442307, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_266 : DagTree := DagTree.split p16_ent_264 158189501884 p16_ent_265

private noncomputable def p16_ent_267 : DagTree :=
  DagTree.entry 3423863170 81655234625 154889359876 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863174, opp0 := 81655238721, next0 := 154889363976, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423863174, opp0 := 81655238721, next0 := 154889363976, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863174, opp0 := 81923670081, next0 := 155157795336, footprint := 36, threats := ⟨3221237760, 532488, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3423863174, opp0 := 81923670081, next0 := 155157795336, footprint := 91, threats := ⟨206209548483, 7722967, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863174, opp0 := 98835103809, next0 := 172069229064, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863174, opp0 := 98835103809, next0 := 172069229064, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p16_ent_268 : DagTree :=
  DagTree.entry 3428057474 81657331777 154895651332 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 81657335873, next0 := 154895655432, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 81657335873, next0 := 154895655432, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 81925767233, next0 := 155164086792, footprint := 36, threats := ⟨3221237760, 532488, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 81925767233, next0 := 155164086792, footprint := 91, threats := ⟨206209548483, 7722967, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 98837200961, next0 := 172075520520, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 98837200961, next0 := 172075520520, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_269 : DagTree :=
  DagTree.entry 3293844366 82059985985 155164092432 []

private noncomputable def p16_sub_270 : DagTree := DagTree.split p16_ent_268 158323708806 p16_ent_269

private noncomputable def p16_sub_271 : DagTree := DagTree.split p16_ent_267 158313223046 p16_sub_270

private noncomputable def p16_sub_272 : DagTree := DagTree.split p16_sub_266 158191588230 p16_sub_271

private noncomputable def p16_sub_273 : DagTree := DagTree.split p16_sub_263 158189501372 p16_sub_272

noncomputable def p16_chunk_274 : DagTree := p16_sub_273

private noncomputable def p16_ent_275 : DagTree :=
  DagTree.entry 3293852566 82059985993 155164100640 []

private noncomputable def p16_ent_276 : DagTree :=
  DagTree.entry 3562382208 81791571008 155164215297 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141001335680, opp0 := 98971440192, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 141001335680, opp0 := 98971440192, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_277 : DagTree := DagTree.split p16_ent_275 158457953206 p16_ent_276

private noncomputable def p16_ent_278 : DagTree :=
  DagTree.entry 4296802702 80532734033 154639798816 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 80536928337, next0 := 154660770336, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 80536928337, next0 := 154660770336, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806798, opp0 := 80549511249, next0 := 154656580128, footprint := 40, threats := ⟨3222011904, 794624, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4296806798, opp0 := 80549511249, next0 := 154656580128, footprint := 87, threats := ⟨206208774339, 7460831, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 97712603217, next0 := 171836445216, footprint := 12, threats := ⟨798720, 565761, 8256, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 97712603217, next0 := 171836445216, footprint := 115, threats := ⟨209429987523, 7689694, 790659, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p16_ent_279 : DagTree :=
  DagTree.entry 4296803726 80532734545 154639800352 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 80536928849, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 80536928849, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807822, opp0 := 80549511761, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794624, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4296807822, opp0 := 80549511761, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460831, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 97712603729, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565761, 8256, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 97712603729, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7689694, 790659, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_280 : DagTree := DagTree.split p16_ent_278 158936601518 p16_ent_279

private noncomputable def p16_sub_281 : DagTree := DagTree.split p16_sub_277 158726597505 p16_sub_280

private noncomputable def p16_ent_282 : DagTree :=
  DagTree.entry 4296803982 80532734289 154639800352 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 80536928593, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 80536928593, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808078, opp0 := 80549511505, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794624, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4296808078, opp0 := 80549511505, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460831, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 97712603473, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565249, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 97712603473, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7690206, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_283 : DagTree :=
  DagTree.entry 4296804110 80532734161 154639800352 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 80536928465, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 80536928465, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808206, opp0 := 80549511377, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4296808206, opp0 := 80549511377, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 97712603345, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565377, 8257, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 97712603345, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7690078, 790658, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_sub_284 : DagTree := DagTree.split p16_ent_282 158936604334 p16_ent_283

private noncomputable def p16_ent_285 : DagTree :=
  DagTree.entry 4296804118 80532734153 154639800352 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80532738249, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532609, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80532738249, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722846, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80536928457, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80536928457, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808214, opp0 := 80549511369, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4296808214, opp0 := 80549511369, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 97712603337, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565377, 8257, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 97712603337, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7690078, 790658, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p16_ent_286 : DagTree :=
  DagTree.entry 4296820171 80532779540 154639861792 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 80532845076, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 80532845076, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 80536973844, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 80536973844, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 80549556756, next0 := 154656704544, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 80549556756, next0 := 154656704544, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 97712648724, next0 := 171819796512, footprint := 24, threats := ⟨51118080, 2929152, 12288, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 97712648724, next0 := 171819796512, footprint := 103, threats := ⟨209379668163, 5326303, 786627, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_287 : DagTree :=
  DagTree.entry 4296844827 80532754884 154639861792 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 80532820420, next0 := 154656704544, footprint := 40, threats := ⟨3222011904, 524292, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 80532820420, next0 := 154656704544, footprint := 87, threats := ⟨206208774339, 7731163, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 80536949188, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 80536949188, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 97712624068, next0 := 171836508192, footprint := 12, threats := ⟨798720, 565380, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 97712624068, next0 := 171836508192, footprint := 115, threats := ⟨209429987523, 7690075, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_288 : DagTree := DagTree.split p16_ent_286 158936681963 p16_ent_287

private noncomputable def p16_sub_289 : DagTree := DagTree.split p16_ent_285 158936604470 p16_sub_288

private noncomputable def p16_sub_290 : DagTree := DagTree.split p16_sub_284 158936604462 p16_sub_289

private noncomputable def p16_sub_291 : DagTree := DagTree.split p16_sub_281 158936604078 p16_sub_290

noncomputable def p16_chunk_292 : DagTree := p16_sub_291

noncomputable def p16_node_293 : DagTree := DagTree.split p16_chunk_274 158457936798 p16_chunk_292

noncomputable def p16_node_294 : DagTree := DagTree.split p16_node_256 158179016124 p16_node_293

noncomputable def p16_node_295 : DagTree := DagTree.split p16_node_219 157262643663 p16_node_294

noncomputable def p16_node_296 : DagTree := DagTree.split p16_node_146 153324329643 p16_node_295

private noncomputable def p16_ent_297 : DagTree :=
  DagTree.entry 4296851483 80536940548 154644054112 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917019, opp0 := 80536940612, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296917019, opp0 := 80536940612, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 80537006084, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 80537006084, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 80553717764, next0 := 154660831392, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 80553717764, next0 := 154660831392, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 97716809732, next0 := 171823923360, footprint := 20, threats := ⟨50343936, 2195968, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 97716809732, next0 := 171823923360, footprint := 107, threats := ⟨209380442307, 6059487, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_298 : DagTree :=
  DagTree.entry 4312577180 80531702595 154654541856 [(4, .toTable 4)]

private noncomputable def p16_sub_299 : DagTree := DagTree.split p16_ent_297 158940905595 p16_ent_298

private noncomputable def p16_ent_300 : DagTree :=
  DagTree.entry 4313593107 80536928972 154660784160 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313625875, opp0 := 80536945356, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313625875, opp0 := 80536945356, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p16_ent_301 : DagTree :=
  DagTree.entry 4379686044 80565257027 154755205152 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4381783196, opp0 := 80565322563, next0 := 154757367840, footprint := 40, threats := ⟨3222011904, 2621440, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4381783196, opp0 := 80565322563, next0 := 154757367840, footprint := 87, threats := ⟨206208774339, 5634015, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4381783196, opp0 := 97745126211, next0 := 171937171488, footprint := 12, threats := ⟨798720, 2662913, 8258, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4381783196, opp0 := 97745126211, next0 := 171937171488, footprint := 115, threats := ⟨209429987523, 5592542, 790657, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_302 : DagTree := DagTree.split p16_ent_300 158974377267 p16_ent_301

private noncomputable def p16_sub_303 : DagTree := DagTree.split p16_sub_299 158967119036 p16_sub_302

private noncomputable def p16_ent_304 : DagTree :=
  DagTree.entry 4379751580 80567354179 154757367840 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4513969308, opp0 := 80571548483, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4513969308, opp0 := 80571548483, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_305 : DagTree :=
  DagTree.entry 4380701971 80570483404 154761447456 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4380734739, opp0 := 80570499788, next0 := 154761496608, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4380734739, opp0 := 80570499788, next0 := 154761496608, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_306 : DagTree := DagTree.split p16_ent_304 159137119420 p16_ent_305

private noncomputable def p16_ent_307 : DagTree :=
  DagTree.entry 4414252307 80536933068 154761447456 []

private noncomputable def p16_ent_308 : DagTree :=
  DagTree.entry 4379751580 80699474755 154889488416 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4381848732, opp0 := 80967910211, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 2621440, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4381848732, opp0 := 80967910211, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 5634015, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4381848732, opp0 := 97879343939, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2883840, 0, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4381848732, opp0 := 97879343939, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 199844)))]

private noncomputable def p16_sub_309 : DagTree := DagTree.split p16_ent_307 159175699763 p16_ent_308

private noncomputable def p16_sub_310 : DagTree := DagTree.split p16_sub_306 159142149427 p16_sub_309

private noncomputable def p16_sub_311 : DagTree := DagTree.split p16_sub_303 159134891196 p16_sub_310

noncomputable def p16_chunk_312 : DagTree := p16_sub_311

private noncomputable def p16_ent_313 : DagTree :=
  DagTree.entry 4399050822 80682172545 154891485448 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p16_ent_314 : DagTree :=
  DagTree.entry 4399050838 80682172553 154891485472 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_sub_315 : DagTree := DagTree.split p16_ent_313 159290536270 p16_ent_314

private noncomputable def p16_ent_316 : DagTree :=
  DagTree.entry 4399050964 80682172427 154891485472 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_ent_317 : DagTree :=
  DagTree.entry 4399051476 80682172683 154891486240 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 80682173707, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 80682173707, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 80950608139, next0 := 155164116000, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 80950608139, next0 := 155164116000, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 97862041867, next0 := 172075549728, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 97862041867, next0 := 172075549728, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_318 : DagTree := DagTree.split p16_ent_316 159290536436 p16_ent_317

private noncomputable def p16_sub_319 : DagTree := DagTree.split p16_sub_315 159290536310 p16_sub_318

private noncomputable def p16_ent_320 : DagTree :=
  DagTree.entry 4399046749 80682209282 154891518112 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403241053, opp0 := 80682274818, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4403241053, opp0 := 80682274818, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399112285, opp0 := 80686403586, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4399112285, opp0 := 80686403586, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399112285, opp0 := 80950644738, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 299008, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4399112285, opp0 := 80950644738, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7956447, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399112285, opp0 := 97862078466, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 823296, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399112285, opp0 := 97862078466, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_321 : DagTree :=
  DagTree.entry 4399050830 80682205313 154891518224 []

private noncomputable def p16_sub_322 : DagTree := DagTree.split p16_ent_320 159290564861 p16_ent_321

private noncomputable def p16_ent_323 : DagTree :=
  DagTree.entry 4399116374 80682205321 154891583776 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_ent_324 : DagTree :=
  DagTree.entry 4399144981 80682176522 154891583584 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_ent_325 : DagTree :=
  DagTree.entry 4399144983 80682176712 154891583776 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_sub_326 : DagTree := DagTree.split p16_ent_324 159290728565 p16_ent_325

private noncomputable def p16_sub_327 : DagTree := DagTree.split p16_ent_323 159290700150 p16_sub_326

private noncomputable def p16_sub_328 : DagTree := DagTree.split p16_sub_322 159290569054 p16_sub_327

private noncomputable def p16_sub_329 : DagTree := DagTree.split p16_sub_319 159290537716 p16_sub_328

noncomputable def p16_chunk_330 : DagTree := p16_sub_329

noncomputable def p16_node_331 : DagTree := DagTree.split p16_chunk_312 159269239996 p16_chunk_330

private noncomputable def p16_ent_332 : DagTree :=
  DagTree.entry 4399145109 80682176586 154891583776 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_ent_333 : DagTree :=
  DagTree.entry 4399145157 80682176538 154891583776 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_sub_334 : DagTree := DagTree.split p16_ent_332 159290728885 p16_ent_333

private noncomputable def p16_ent_335 : DagTree :=
  DagTree.entry 4399050830 80686366849 154895679760 []

private noncomputable def p16_ent_336 : DagTree :=
  DagTree.entry 4399079453 80686370818 154895712352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399144989, opp0 := 80686370882, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4399144989, opp0 := 80686370882, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079517, opp0 := 80686436354, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4399079517, opp0 := 80686436354, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079517, opp0 := 80954806274, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4399079517, opp0 := 80954806274, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079517, opp0 := 97866240002, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 598146, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4399079517, opp0 := 97866240002, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 7657309, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_337 : DagTree := DagTree.split p16_ent_335 159294730590 p16_ent_336

private noncomputable def p16_sub_338 : DagTree := DagTree.split p16_sub_334 159290728933 p16_sub_337

private noncomputable def p16_ent_339 : DagTree :=
  DagTree.entry 4399083606 80686366857 154895712544 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_ent_340 : DagTree :=
  DagTree.entry 4399083732 80686366731 154895712544 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_sub_341 : DagTree := DagTree.split p16_ent_339 159294796150 p16_ent_340

private noncomputable def p16_ent_342 : DagTree :=
  DagTree.entry 4399084118 80686367113 154895713312 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 80686368137, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 80686368137, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_343 : DagTree :=
  DagTree.entry 4399084244 80686366987 154895713312 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 80686368011, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 80686368011, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_344 : DagTree :=
  DagTree.entry 4399144967 80686370880 154895777928 [(0, .toTable 0)]

private noncomputable def p16_sub_345 : DagTree := DagTree.split p16_ent_343 159294797556 p16_ent_344

private noncomputable def p16_sub_346 : DagTree := DagTree.split p16_ent_342 159294797430 p16_sub_345

private noncomputable def p16_sub_347 : DagTree := DagTree.split p16_sub_341 159294796276 p16_sub_346

private noncomputable def p16_sub_348 : DagTree := DagTree.split p16_sub_338 159294791805 p16_sub_347

noncomputable def p16_chunk_349 : DagTree := p16_sub_348

private noncomputable def p16_ent_350 : DagTree :=
  DagTree.entry 4399144983 80686370888 154895777952 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_ent_351 : DagTree :=
  DagTree.entry 4399145045 80686370826 154895777952 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_sub_352 : DagTree := DagTree.split p16_ent_350 159294922935 p16_ent_351

private noncomputable def p16_ent_353 : DagTree :=
  DagTree.entry 4403245268 80682205195 154895712544 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_ent_354 : DagTree :=
  DagTree.entry 4403277908 80682172555 154895712544 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_sub_355 : DagTree := DagTree.split p16_ent_353 159298957812 p16_ent_354

private noncomputable def p16_sub_356 : DagTree := DagTree.split p16_sub_352 159294922997 p16_sub_355

private noncomputable def p16_ent_357 : DagTree :=
  DagTree.entry 4403310676 80682205195 154895777952 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_ent_358 : DagTree :=
  DagTree.entry 4432113756 80649142275 154891518112 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4436308060, opp0 := 80649207811, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 16384, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4436308060, opp0 := 80649207811, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4432179292, opp0 := 80653336579, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 16384, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4432179292, opp0 := 80653336579, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4432179292, opp0 := 80917577731, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 802816, 262273, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4432179292, opp0 := 80917577731, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7452639, 536642, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4432179292, opp0 := 97829011459, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 2883584, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4432179292, opp0 := 97829011459, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 5371871, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_sub_359 : DagTree := DagTree.split p16_ent_357 159299088628 p16_ent_358

private noncomputable def p16_ent_360 : DagTree :=
  DagTree.entry 4497125596 80584130819 154891518496 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4501319900, opp0 := 80584196355, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4501319900, opp0 := 80584196355, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497191132, opp0 := 80588325123, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4497191132, opp0 := 80588325123, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497191132, opp0 := 80852566275, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 786432, 262144, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4497191132, opp0 := 80852566275, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 7469023, 536771, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497191132, opp0 := 97764000003, next0 := 172071453216, footprint := 24, threats := ⟨51118080, 2883840, 0, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4497191132, opp0 := 97764000003, next0 := 172071453216, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_361 : DagTree :=
  DagTree.entry 4497126108 80588325123 154895713312 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497191644, opp0 := 80588326147, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4497191644, opp0 := 80588326147, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497127132, opp0 := 80588390659, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2179328, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4497127132, opp0 := 80588390659, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6076127, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497127132, opp0 := 80856760579, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 65536, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4497127132, opp0 := 80856760579, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4497127132, opp0 := 97768194307, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 2195712, 8194, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4497127132, opp0 := 97768194307, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 6059743, 790721, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_362 : DagTree :=
  DagTree.entry 4399050830 80950608001 155159920912 []

private noncomputable def p16_sub_363 : DagTree := DagTree.split p16_ent_361 159392839420 p16_ent_362

private noncomputable def p16_sub_364 : DagTree := DagTree.split p16_ent_360 159388644092 p16_sub_363

private noncomputable def p16_sub_365 : DagTree := DagTree.split p16_sub_359 159323631868 p16_sub_364

private noncomputable def p16_sub_366 : DagTree := DagTree.split p16_sub_356 159298990452 p16_sub_365

noncomputable def p16_chunk_367 : DagTree := p16_sub_366

noncomputable def p16_node_368 : DagTree := DagTree.split p16_chunk_349 159294922895 p16_chunk_367

noncomputable def p16_node_369 : DagTree := DagTree.split p16_node_331 159290728759 p16_node_368

private noncomputable def p16_ent_370 : DagTree :=
  DagTree.entry 4399083606 80950608009 155159953696 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_ent_371 : DagTree :=
  DagTree.entry 4399083732 80950607883 155159953696 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_sub_372 : DagTree := DagTree.split p16_ent_370 159559037302 p16_ent_371

private noncomputable def p16_ent_373 : DagTree :=
  DagTree.entry 4399084118 80950608265 155159954464 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 80950609289, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 80950609289, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_374 : DagTree :=
  DagTree.entry 4399084244 80950608139 155159954464 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 80950609163, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 80950609163, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_375 : DagTree := DagTree.split p16_ent_373 159559038582 p16_ent_374

private noncomputable def p16_sub_376 : DagTree := DagTree.split p16_sub_372 159559037428 p16_sub_375

private noncomputable def p16_ent_377 : DagTree :=
  DagTree.entry 4399145045 80950611978 155160019104 [(1, .toTable 3), (3, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_ent_378 : DagTree :=
  DagTree.entry 4399145111 80954806344 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145623, opp0 := 80954806600, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4399145623, opp0 := 80954806600, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098583, opp0 := 98134675528, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098583, opp0 := 98134675528, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_379 : DagTree := DagTree.split p16_ent_377 159559164149 p16_ent_378

private noncomputable def p16_ent_380 : DagTree :=
  DagTree.entry 4399145173 80954806282 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145685, opp0 := 80954806538, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4399145685, opp0 := 80954806538, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098645, opp0 := 98134675466, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098645, opp0 := 98134675466, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_381 : DagTree :=
  DagTree.entry 4399149142 80954802313 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 80954802569, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 80954802569, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102614, opp0 := 98134671497, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102614, opp0 := 98134671497, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_382 : DagTree :=
  DagTree.entry 4399149268 80954802187 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 80954802443, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 80954802443, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102740, opp0 := 98134671371, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102740, opp0 := 98134671371, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_383 : DagTree := DagTree.split p16_ent_381 159563362678 p16_ent_382

private noncomputable def p16_sub_384 : DagTree := DagTree.split p16_ent_380 159563358709 p16_sub_383

private noncomputable def p16_sub_385 : DagTree := DagTree.split p16_sub_379 159563358647 p16_sub_384

private noncomputable def p16_sub_386 : DagTree := DagTree.split p16_sub_376 159559038708 p16_sub_385

noncomputable def p16_chunk_387 : DagTree := p16_sub_386

private noncomputable def p16_ent_388 : DagTree :=
  DagTree.entry 4403277910 80950673545 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403278422, opp0 := 80950673801, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403278422, opp0 := 80950673801, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_389 : DagTree :=
  DagTree.entry 4403278036 80950673419 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403278548, opp0 := 80950673675, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403278548, opp0 := 80950673675, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842231508, opp0 := 98130542603, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842231508, opp0 := 98130542603, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_390 : DagTree := DagTree.split p16_ent_388 159567491446 p16_ent_389

private noncomputable def p16_ent_391 : DagTree :=
  DagTree.entry 4403310678 80950640777 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403311190, opp0 := 80950641033, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403311190, opp0 := 80950641033, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842264150, opp0 := 98130509961, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842264150, opp0 := 98130509961, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_392 : DagTree :=
  DagTree.entry 4403310804 80950640651 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403311316, opp0 := 80950640907, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403311316, opp0 := 80950640907, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842264276, opp0 := 98130509835, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842264276, opp0 := 98130509835, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_393 : DagTree := DagTree.split p16_ent_391 159567524214 p16_ent_392

private noncomputable def p16_sub_394 : DagTree := DagTree.split p16_sub_390 159567491572 p16_sub_393

private noncomputable def p16_ent_395 : DagTree :=
  DagTree.entry 4403339287 80950612168 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339799, opp0 := 80950612424, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403339799, opp0 := 80950612424, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_396 : DagTree :=
  DagTree.entry 4403339349 80950612106 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339861, opp0 := 80950612362, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403339861, opp0 := 80950612362, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292821, opp0 := 98130481290, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292821, opp0 := 98130481290, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_397 : DagTree := DagTree.split p16_ent_395 159567552823 p16_ent_396

private noncomputable def p16_ent_398 : DagTree :=
  DagTree.entry 4403339413 80950612042 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339925, opp0 := 80950612298, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403339925, opp0 := 80950612298, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292885, opp0 := 98130481226, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292885, opp0 := 98130481226, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_399 : DagTree :=
  DagTree.entry 4403339461 80950611994 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339973, opp0 := 80950612250, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403339973, opp0 := 80950612250, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292933, opp0 := 98130481178, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292933, opp0 := 98130481178, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_400 : DagTree :=
  DagTree.entry 4403343444 80950608011 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403343956, opp0 := 80950608267, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403343956, opp0 := 80950608267, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842296916, opp0 := 98130477195, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842296916, opp0 := 98130477195, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_401 : DagTree := DagTree.split p16_ent_399 159567552997 p16_ent_400

private noncomputable def p16_sub_402 : DagTree := DagTree.split p16_ent_398 159567552949 p16_sub_401

private noncomputable def p16_sub_403 : DagTree := DagTree.split p16_sub_397 159567552885 p16_sub_402

private noncomputable def p16_sub_404 : DagTree := DagTree.split p16_sub_394 159567524340 p16_sub_403

noncomputable def p16_chunk_405 : DagTree := p16_sub_404

noncomputable def p16_node_406 : DagTree := DagTree.split p16_chunk_387 159563362804 p16_chunk_405

private noncomputable def p16_ent_407 : DagTree :=
  DagTree.entry 4530655383 80819036232 155159953696 [(2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p16_ent_408 : DagTree :=
  DagTree.entry 4530720919 80823230536 155164213536 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_409 : DagTree := DagTree.split p16_ent_407 159690609079 p16_ent_408

private noncomputable def p16_ent_410 : DagTree :=
  DagTree.entry 4534849687 80819101768 155164213536 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_411 : DagTree :=
  DagTree.entry 4667519062 80686432393 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667519574, opp0 := 80686432649, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667519574, opp0 := 80686432649, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106472534, opp0 := 97866301577, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106472534, opp0 := 97866301577, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_412 : DagTree := DagTree.split p16_ent_410 159699063223 p16_ent_411

private noncomputable def p16_sub_413 : DagTree := DagTree.split p16_sub_409 159694934455 p16_sub_412

private noncomputable def p16_ent_414 : DagTree :=
  DagTree.entry 4667519188 80686432267 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667519700, opp0 := 80686432523, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667519700, opp0 := 80686432523, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106472660, opp0 := 97866301451, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106472660, opp0 := 97866301451, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_415 : DagTree :=
  DagTree.entry 4667551830 80686399625 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667552342, opp0 := 80686399881, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667552342, opp0 := 80686399881, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106505302, opp0 := 97866268809, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106505302, opp0 := 97866268809, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_416 : DagTree := DagTree.split p16_ent_414 159831732724 p16_ent_415

private noncomputable def p16_ent_417 : DagTree :=
  DagTree.entry 4667580439 80686371016 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667580951, opp0 := 80686371272, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667580951, opp0 := 80686371272, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106533911, opp0 := 97866240200, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106533911, opp0 := 97866240200, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_418 : DagTree :=
  DagTree.entry 4667580501 80686370954 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667581013, opp0 := 80686371210, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667581013, opp0 := 80686371210, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106533973, opp0 := 97866240138, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106533973, opp0 := 97866240138, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_419 : DagTree :=
  DagTree.entry 4667580565 80686370890 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667581077, opp0 := 80686371146, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667581077, opp0 := 80686371146, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106534037, opp0 := 97866240074, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106534037, opp0 := 97866240074, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_420 : DagTree := DagTree.split p16_ent_418 159831794037 p16_ent_419

private noncomputable def p16_sub_421 : DagTree := DagTree.split p16_ent_417 159831793975 p16_sub_420

private noncomputable def p16_sub_422 : DagTree := DagTree.split p16_sub_416 159831765366 p16_sub_421

private noncomputable def p16_sub_423 : DagTree := DagTree.split p16_sub_413 159831732598 p16_sub_422

noncomputable def p16_chunk_424 : DagTree := p16_sub_423

private noncomputable def p16_ent_425 : DagTree :=
  DagTree.entry 4667580613 80686370842 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667581125, opp0 := 80686371098, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194832⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667581125, opp0 := 80686371098, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196488⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106534085, opp0 := 97866240026, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106534085, opp0 := 97866240026, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_426 : DagTree :=
  DagTree.entry 4667584596 80686366859 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4667585108, opp0 := 80686367115, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4667585108, opp0 := 80686367115, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142106538068, opp0 := 97866236043, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142106538068, opp0 := 97866236043, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_427 : DagTree := DagTree.split p16_ent_425 159831794149 p16_ent_426

private noncomputable def p16_ent_428 : DagTree :=
  DagTree.entry 4671680598 80682270857 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4671681110, opp0 := 80682271113, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4671681110, opp0 := 80682271113, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142110634070, opp0 := 97862140041, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142110634070, opp0 := 97862140041, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_429 : DagTree :=
  DagTree.entry 4671680724 80682270731 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4671681236, opp0 := 80682270987, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4671681236, opp0 := 80682270987, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142110634196, opp0 := 97862139915, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142110634196, opp0 := 97862139915, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_430 : DagTree := DagTree.split p16_ent_428 159835894134 p16_ent_429

private noncomputable def p16_sub_431 : DagTree := DagTree.split p16_sub_427 159831798132 p16_sub_430

private noncomputable def p16_ent_432 : DagTree :=
  DagTree.entry 4671713364 80682238091 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4671713876, opp0 := 80682238347, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4671713876, opp0 := 80682238347, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142110666836, opp0 := 97862107275, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142110666836, opp0 := 97862107275, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_433 : DagTree :=
  DagTree.entry 4671746132 80682205323 155164213536 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142110699604, opp0 := 97862074507, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142110699604, opp0 := 97862074507, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_434 : DagTree := DagTree.split p16_ent_432 159835926900 p16_ent_433

private noncomputable def p16_ent_435 : DagTree :=
  DagTree.entry 4671774741 80682176714 155164213536 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142110728213, opp0 := 97862045898, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142110728213, opp0 := 97862045898, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_436 : DagTree :=
  DagTree.entry 4671774789 80682176666 155164213536 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142110728261, opp0 := 97862045850, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 142110728261, opp0 := 97862045850, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_437 : DagTree :=
  DagTree.entry 6443762368 78383681792 154637706241 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6460539584, opp0 := 78383681793, next0 := 154654483458, footprint := 34, threats := ⟨3221225664, 532618, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6460539584, opp0 := 78383681793, next0 := 154654483458, footprint := 93, threats := ⟨206209560579, 7722837, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6460539584, opp0 := 78383682816, next0 := 154654484481, footprint := 33, threats := ⟨3221225475, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6460539584, opp0 := 78383682816, next0 := 154654484481, footprint := 94, threats := ⟨206209560768, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toTable 3), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443762369, opp0 := 78400459008, next0 := 154654483458, footprint := 34, threats := ⟨3221225664, 532618, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6443762369, opp0 := 78400459008, next0 := 154654483458, footprint := 93, threats := ⟨206209560579, 7722837, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6460539584, opp0 := 95563550976, next0 := 171834352641, footprint := 3, threats := ⟨195, 138, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6460539584, opp0 := 95563550976, next0 := 171834352641, footprint := 124, threats := ⟨209430786048, 8255317, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_438 : DagTree := DagTree.split p16_ent_436 159835988325 p16_ent_437

private noncomputable def p16_sub_439 : DagTree := DagTree.split p16_ent_435 159835988277 p16_sub_438

private noncomputable def p16_sub_440 : DagTree := DagTree.split p16_sub_434 159835959668 p16_sub_439

private noncomputable def p16_sub_441 : DagTree := DagTree.split p16_sub_431 159835894260 p16_sub_440

noncomputable def p16_chunk_442 : DagTree := p16_sub_441

noncomputable def p16_node_443 : DagTree := DagTree.split p16_chunk_424 159831794101 p16_chunk_442

noncomputable def p16_node_444 : DagTree := DagTree.split p16_node_406 159567556980 p16_node_443

noncomputable def p16_node_445 : DagTree := DagTree.split p16_node_369 159558971742 p16_node_444

private noncomputable def p16_ent_446 : DagTree :=
  DagTree.entry 6445884481 78383715200 154639861762 [(0, .toTable 3), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6450078785, opp0 := 78383780736, next0 := 154644121602, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6450078785, opp0 := 78383780736, next0 := 154644121602, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6450078785, opp0 := 95563584384, next0 := 171823925250, footprint := 20, threats := ⟨50343936, 130, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6450078785, opp0 := 95563584384, next0 := 171823925250, footprint := 107, threats := ⟨209380442307, 8255325, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p16_ent_447 : DagTree :=
  DagTree.entry 6445884483 78387909504 154644056068 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445950019, opp0 := 78387909508, next0 := 154644121608, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6445950019, opp0 := 78387909508, next0 := 154644121608, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445884487, opp0 := 78387975040, next0 := 154644121608, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6445884487, opp0 := 78387975040, next0 := 154644121608, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445884487, opp0 := 78404686720, next0 := 154660833288, footprint := 36, threats := ⟨3221237760, 532608, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 6445884487, opp0 := 78404686720, next0 := 154660833288, footprint := 91, threats := ⟨206209548483, 7722847, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445884487, opp0 := 95567778688, next0 := 171823925256, footprint := 20, threats := ⟨50343936, 65664, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6445884487, opp0 := 95567778688, next0 := 171823925256, footprint := 107, threats := ⟨209380442307, 8189791, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_448 : DagTree := DagTree.split p16_ent_446 161085746243 p16_ent_447

private noncomputable def p16_ent_449 : DagTree :=
  DagTree.entry 6447956672 78385778944 154643997697 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 78385778945, next0 := 154660774914, footprint := 34, threats := ⟨3221225664, 532618, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 78385778945, next0 := 154660774914, footprint := 93, threats := ⟨206209560579, 7722837, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 78385779968, next0 := 154660775937, footprint := 33, threats := ⟨3221225475, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 78385779968, next0 := 154660775937, footprint := 94, threats := ⟨206209560768, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447956673, opp0 := 78402556160, next0 := 154660774914, footprint := 34, threats := ⟨3221225664, 532618, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6447956673, opp0 := 78402556160, next0 := 154660774914, footprint := 93, threats := ⟨206209560579, 7722837, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 95565648128, next0 := 171840644097, footprint := 3, threats := ⟨195, 138, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 95565648128, next0 := 171840644097, footprint := 124, threats := ⟨209430786048, 8255317, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_450 : DagTree :=
  DagTree.entry 6450078785 78383715202 154644056068 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6450144321, opp0 := 78383715206, next0 := 154644121608, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6450144321, opp0 := 78383715206, next0 := 154644121608, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6450078789, opp0 := 78383780738, next0 := 154644121608, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6450078789, opp0 := 78383780738, next0 := 154644121608, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6450078789, opp0 := 78400492418, next0 := 154660833288, footprint := 36, threats := ⟨3221237760, 532610, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 6450078789, opp0 := 78400492418, next0 := 154660833288, footprint := 91, threats := ⟨206209548483, 7722845, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6450078789, opp0 := 95563584386, next0 := 171823925256, footprint := 20, threats := ⟨50343936, 130, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6450078789, opp0 := 95563584386, next0 := 171823925256, footprint := 107, threats := ⟨209380442307, 8255325, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_451 : DagTree := DagTree.split p16_ent_449 161091954369 p16_ent_450

private noncomputable def p16_sub_452 : DagTree := DagTree.split p16_sub_448 161089940551 p16_sub_451

private noncomputable def p16_ent_453 : DagTree :=
  DagTree.entry 6464734400 78385779456 154660775937 [(0, .toTable 2), (2, .toTable 2), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6531843264, opp0 := 78419333888, next0 := 154761439233, footprint := 33, threats := ⟨3221225475, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6531843264, opp0 := 78419333888, next0 := 154761439233, footprint := 94, threats := ⟨206209560768, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p16_ent_454 : DagTree :=
  DagTree.entry 6464742592 78385779457 154660784130 [(0, .toTable 2), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464775360, opp0 := 78385795841, next0 := 154660833282, footprint := 36, threats := ⟨3221237760, 565768, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 6464775360, opp0 := 78385795841, next0 := 154660833282, footprint := 91, threats := ⟨206209548483, 7689687, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 2), (6, .toMirror 5)]

private noncomputable def p16_sub_455 : DagTree := DagTree.split p16_ent_453 161125510337 p16_ent_454

private noncomputable def p16_ent_456 : DagTree :=
  DagTree.entry 6464750784 78385787648 154660800513 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 78385787649, next0 := 154660833282, footprint := 36, threats := ⟨3221237760, 532488, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 78385787649, next0 := 154660833282, footprint := 91, threats := ⟨206209548483, 7722967, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 95565656832, next0 := 171840702465, footprint := 5, threats := ⟨12291, 8, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 95565656832, next0 := 171840702465, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_457 : DagTree :=
  DagTree.entry 6464758976 78385779459 154660800516 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464758984, opp0 := 78385779463, next0 := 154660800528, footprint := 33, threats := ⟨3221225475, 524296, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6464758984, opp0 := 78385779463, next0 := 154660800528, footprint := 94, threats := ⟨206209560768, 7731159, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 95565648643, next0 := 171840702468, footprint := 5, threats := ⟨12291, 8, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 95565648643, next0 := 171840702468, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_458 : DagTree := DagTree.split p16_ent_456 161125551297 p16_ent_457

private noncomputable def p16_sub_459 : DagTree := DagTree.split p16_sub_455 161125526722 p16_sub_458

private noncomputable def p16_sub_460 : DagTree := DagTree.split p16_sub_452 161094134853 p16_sub_459

noncomputable def p16_chunk_461 : DagTree := p16_sub_460

private noncomputable def p16_ent_462 : DagTree :=
  DagTree.entry 6464816320 78385820416 154660898817 [(0, .toMirror 6), (5, .toTable 0), (6, .toMirror 5)]

private noncomputable def p16_ent_463 : DagTree :=
  DagTree.entry 6464824386 78385812353 154660898820 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464824394, opp0 := 78385812357, next0 := 154660898832, footprint := 33, threats := ⟨3221225475, 524296, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6464824394, opp0 := 78385812357, next0 := 154660898832, footprint := 94, threats := ⟨206209560768, 7731159, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p16_sub_464 : DagTree := DagTree.split p16_ent_462 161125715137 p16_ent_463

private noncomputable def p16_ent_465 : DagTree :=
  DagTree.entry 6464824512 78385812227 154660898820 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464824520, opp0 := 78385812231, next0 := 154660898832, footprint := 33, threats := ⟨3221225475, 524296, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6464824520, opp0 := 78385812231, next0 := 154660898832, footprint := 94, threats := ⟨206209560768, 7731159, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 6), (6, .toMirror 5)]

private noncomputable def p16_ent_466 : DagTree :=
  DagTree.entry 6531851456 78419333889 154761447426 []

private noncomputable def p16_sub_467 : DagTree := DagTree.split p16_ent_465 161125723332 p16_ent_466

private noncomputable def p16_sub_468 : DagTree := DagTree.split p16_sub_464 161125723206 p16_sub_467

private noncomputable def p16_ent_469 : DagTree :=
  DagTree.entry 6546559132 78534762563 154891583776 [(3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_ent_470 : DagTree :=
  DagTree.entry 6546563077 78534758402 154891583560 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p16_sub_471 : DagTree := DagTree.split p16_ent_469 161438142908 p16_ent_470

private noncomputable def p16_ent_472 : DagTree :=
  DagTree.entry 6546563093 78534758410 154891583584 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p16_ent_473 : DagTree :=
  DagTree.entry 6546563097 78534758406 154891583584 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757401, opp0 := 78534758470, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6550757401, opp0 := 78534758470, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563161, opp0 := 78538952710, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6546563161, opp0 := 78538952710, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563161, opp0 := 78803193862, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 331776, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 6546563161, opp0 := 78803193862, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7923679, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563161, opp0 := 95714627590, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 331776, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563161, opp0 := 95714627590, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 7923679, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_474 : DagTree :=
  DagTree.entry 6546563075 78534758464 154891583620 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 78534758468, next0 := 154895777928, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 78534758468, next0 := 154895777928, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 78803193920, next0 := 155164213380, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 78803193920, next0 := 155164213380, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 95714627648, next0 := 172075647108, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6550757379, opp0 := 95714627648, next0 := 172075647108, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_475 : DagTree := DagTree.split p16_ent_473 161438146681 p16_ent_474

private noncomputable def p16_sub_476 : DagTree := DagTree.split p16_ent_472 161438146677 p16_sub_475

private noncomputable def p16_sub_477 : DagTree := DagTree.split p16_sub_471 161438146637 p16_sub_476

private noncomputable def p16_sub_478 : DagTree := DagTree.split p16_sub_468 161293298882 p16_sub_477

noncomputable def p16_chunk_479 : DagTree := p16_sub_478

noncomputable def p16_node_480 : DagTree := DagTree.split p16_chunk_461 161125559492 p16_chunk_479

private noncomputable def p16_ent_481 : DagTree :=
  DagTree.entry 6546563085 78534758466 154891583632 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 78534758482, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 78534758482, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78538952770, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78538952770, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78803193922, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 331840, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78803193922, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7923615, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 95714627650, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 331840, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 95714627650, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 7923615, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_482 : DagTree :=
  DagTree.entry 6546563079 78534758592 154891583752 [(0, .toTable 0)]

private noncomputable def p16_sub_483 : DagTree := DagTree.split p16_ent_481 161438146717 p16_ent_482

private noncomputable def p16_ent_484 : DagTree :=
  DagTree.entry 6546563095 78534758600 154891583776 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_ent_485 : DagTree :=
  DagTree.entry 6546563221 78534758474 154891583776 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p16_sub_486 : DagTree := DagTree.split p16_ent_484 161438146871 p16_ent_485

private noncomputable def p16_sub_487 : DagTree := DagTree.split p16_sub_483 161438146831 p16_sub_486

private noncomputable def p16_ent_488 : DagTree :=
  DagTree.entry 6546563607 78534758856 154891584544 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757911, opp0 := 78534759880, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6550757911, opp0 := 78534759880, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_489 : DagTree :=
  DagTree.entry 6546563733 78534758730 154891584544 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550758037, opp0 := 78534759754, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6550758037, opp0 := 78534759754, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_490 : DagTree := DagTree.split p16_ent_488 161438148151 p16_ent_489

private noncomputable def p16_ent_491 : DagTree :=
  DagTree.entry 6546563085 78538952706 154895777872 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563149, opp0 := 78538952722, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6546563149, opp0 := 78538952722, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78538952770, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78538952770, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23726432269, opp0 := 78807388162, next0 := 172344082512, footprint := 3, threats := ⟨195, 1040, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 23726432269, opp0 := 78807388162, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8254415, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6814998541, opp0 := 95718821890, next0 := 172344082512, footprint := 3, threats := ⟨195, 16, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6814998541, opp0 := 95718821890, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_492 : DagTree :=
  DagTree.entry 6546563079 78538952768 154895777928 [(0, .toTable 0)]

private noncomputable def p16_ent_493 : DagTree :=
  DagTree.entry 6546563095 78538952776 154895777952 [(1, .toTable 4), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p16_sub_494 : DagTree := DagTree.split p16_ent_492 161442341007 p16_ent_493

private noncomputable def p16_sub_495 : DagTree := DagTree.split p16_ent_491 161442340957 p16_sub_494

private noncomputable def p16_sub_496 : DagTree := DagTree.split p16_sub_490 161438148277 p16_sub_495

private noncomputable def p16_sub_497 : DagTree := DagTree.split p16_sub_487 161438146997 p16_sub_496

noncomputable def p16_chunk_498 : DagTree := p16_sub_497

private noncomputable def p16_ent_499 : DagTree :=
  DagTree.entry 6546563157 78538952714 154895777952 [(1, .toTable 4), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p16_ent_500 : DagTree :=
  DagTree.entry 6546563085 78803193858 155160019024 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563149, opp0 := 78803193874, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 331776, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 6546563149, opp0 := 78803193874, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7923679, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78803193922, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 331840, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 78803193922, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7923615, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23726432269, opp0 := 78807388162, next0 := 172344082512, footprint := 3, threats := ⟨195, 1040, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 23726432269, opp0 := 78807388162, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8254415, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 95983063042, next0 := 172344082512, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 95983063042, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_501 : DagTree := DagTree.split p16_ent_499 161442341109 p16_ent_500

private noncomputable def p16_ent_502 : DagTree :=
  DagTree.entry 6546563157 78803193866 155160019104 [(1, .toTable 3), (3, .toTable 5), (5, .toTable 3)]

private noncomputable def p16_ent_503 : DagTree :=
  DagTree.entry 6550753436 78803198019 155164213536 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_504 : DagTree := DagTree.split p16_ent_502 161706582261 p16_ent_503

private noncomputable def p16_sub_505 : DagTree := DagTree.split p16_sub_501 161706582109 p16_sub_504

private noncomputable def p16_ent_506 : DagTree :=
  DagTree.entry 6550757381 78803193858 155164213320 [(0, .toTable 0), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 78803193922, next0 := 155164213392, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 78803193922, next0 := 155164213392, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 95983063042, next0 := 172344082512, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 95983063042, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_507 : DagTree :=
  DagTree.entry 6550757397 78803193866 155164213344 [(1, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710869, opp0 := 95983063050, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710869, opp0 := 95983063050, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_508 : DagTree := DagTree.split p16_ent_506 161714970701 p16_ent_507

private noncomputable def p16_ent_509 : DagTree :=
  DagTree.entry 6550757399 78803194056 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757911, opp0 := 78803194312, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6550757911, opp0 := 78803194312, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_510 : DagTree :=
  DagTree.entry 6550757461 78803193994 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757973, opp0 := 78803194250, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6550757973, opp0 := 78803194250, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710933, opp0 := 95983063178, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710933, opp0 := 95983063178, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_511 : DagTree :=
  DagTree.entry 6550757525 78803193930 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550758037, opp0 := 78803194186, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6550758037, opp0 := 78803194186, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710997, opp0 := 95983063114, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710997, opp0 := 95983063114, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_512 : DagTree := DagTree.split p16_ent_510 161714970997 p16_ent_511

private noncomputable def p16_sub_513 : DagTree := DagTree.split p16_ent_509 161714970935 p16_sub_512

private noncomputable def p16_sub_514 : DagTree := DagTree.split p16_sub_508 161714970741 p16_sub_513

private noncomputable def p16_sub_515 : DagTree := DagTree.split p16_sub_505 161714966972 p16_sub_514

noncomputable def p16_chunk_516 : DagTree := p16_sub_515

noncomputable def p16_node_517 : DagTree := DagTree.split p16_chunk_498 161442341047 p16_chunk_516

noncomputable def p16_node_518 : DagTree := DagTree.split p16_node_480 161438146695 p16_node_517

private noncomputable def p16_ent_519 : DagTree :=
  DagTree.entry 6814994588 78538956867 155164213536 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_520 : DagTree :=
  DagTree.entry 6814998551 78538952904 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6814999063, opp0 := 78538953160, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6814999063, opp0 := 78538953160, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 144253952023, opp0 := 95718822088, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 144253952023, opp0 := 95718822088, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_521 : DagTree := DagTree.split p16_ent_519 161979208124 p16_ent_520

private noncomputable def p16_ent_522 : DagTree :=
  DagTree.entry 6814998613 78538952842 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6814999125, opp0 := 78538953098, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6814999125, opp0 := 78538953098, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 144253952085, opp0 := 95718822026, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 144253952085, opp0 := 95718822026, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_523 : DagTree :=
  DagTree.entry 6814998677 78538952778 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6814999189, opp0 := 78538953034, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6814999189, opp0 := 78538953034, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 144253952149, opp0 := 95718821962, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 144253952149, opp0 := 95718821962, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_524 : DagTree := DagTree.split p16_ent_522 161979212149 p16_ent_523

private noncomputable def p16_sub_525 : DagTree := DagTree.split p16_sub_521 161979212087 p16_sub_524

private noncomputable def p16_ent_526 : DagTree :=
  DagTree.entry 6819192853 78534758602 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6819193365, opp0 := 78534758858, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 6819193365, opp0 := 78534758858, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 144258146325, opp0 := 95714627786, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 144258146325, opp0 := 95714627786, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_527 : DagTree :=
  DagTree.entry 7551062657 77400113472 154761438210 [(0, .toTable 2), (1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_528 : DagTree := DagTree.split p16_ent_526 161983406389 p16_ent_527

private noncomputable def p16_ent_529 : DagTree :=
  DagTree.entry 7551070849 77400113474 154761446404 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_530 : DagTree :=
  DagTree.entry 7551070849 77400114496 154761447426 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_531 : DagTree :=
  DagTree.entry 7601430593 77345608066 154757300740 [(4, .toTable 4)]

private noncomputable def p16_sub_532 : DagTree := DagTree.split p16_ent_530 162312518275 p16_ent_531

private noncomputable def p16_sub_533 : DagTree := DagTree.split p16_ent_529 162312517253 p16_sub_532

private noncomputable def p16_sub_534 : DagTree := DagTree.split p16_sub_528 162312500867 p16_sub_533

private noncomputable def p16_sub_535 : DagTree := DagTree.split p16_sub_525 161979212213 p16_sub_534

noncomputable def p16_chunk_536 : DagTree := p16_sub_535

private noncomputable def p16_ent_537 : DagTree :=
  DagTree.entry 7601431617 77345608578 154757302276 [(4, .toTable 4)]

private noncomputable def p16_ent_538 : DagTree :=
  DagTree.entry 7601430593 77349802114 154761494788 [(4, .toTable 4)]

private noncomputable def p16_sub_539 : DagTree := DagTree.split p16_ent_537 162358733893 p16_ent_538

private noncomputable def p16_ent_540 : DagTree :=
  DagTree.entry 7618167424 77333004608 154761434113 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7618168448, opp0 := 77333004609, next0 := 154761435138, footprint := 36, threats := ⟨3221237760, 32768, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7618168448, opp0 := 77333004609, next0 := 154761435138, footprint := 91, threats := ⟨206209548483, 8222687, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7618167425, opp0 := 77333005632, next0 := 154761435138, footprint := 36, threats := ⟨3221237760, 32768, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7618167425, opp0 := 77333005632, next0 := 154761435138, footprint := 91, threats := ⟨206209548483, 8222687, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7618167425, opp0 := 77333008704, next0 := 154761438210, footprint := 34, threats := ⟨3221225664, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 7618167425, opp0 := 77333008704, next0 := 154761438210, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7618167425, opp0 := 94512873792, next0 := 171941303298, footprint := 6, threats := ⟨12480, 33290, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 7618167425, opp0 := 94512873792, next0 := 171941303298, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_541 : DagTree :=
  DagTree.entry 7551070849 77534331200 154895664130 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_542 : DagTree := DagTree.split p16_ent_540 162379601537 p16_ent_541

private noncomputable def p16_sub_543 : DagTree := DagTree.split p16_sub_539 162362925381 p16_sub_542

private noncomputable def p16_ent_544 : DagTree :=
  DagTree.entry 7555256327 77530144840 154895663248 [(0, .toTable 4), (1, .toTable 1), (4, .toTable 1), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p16_ent_545 : DagTree :=
  DagTree.entry 7555256583 77530144968 154895663632 []

private noncomputable def p16_sub_546 : DagTree := DagTree.split p16_ent_544 162450919575 p16_ent_545

private noncomputable def p16_ent_547 : DagTree :=
  DagTree.entry 7685304832 77395952064 154891518977 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_548 : DagTree :=
  DagTree.entry 7555256455 77798580296 155164098832 [(0, .toTable 1), (1, .toTable 1), (5, .toTable 0), (6, .toTable 5)]

private noncomputable def p16_ent_549 : DagTree :=
  DagTree.entry 7555256711 77798580312 155164099104 []

private noncomputable def p16_sub_550 : DagTree := DagTree.split p16_ent_548 162719355287 p16_ent_549

private noncomputable def p16_sub_551 : DagTree := DagTree.split p16_ent_547 162576823809 p16_sub_550

private noncomputable def p16_sub_552 : DagTree := DagTree.split p16_sub_546 162450920215 p16_sub_551

private noncomputable def p16_sub_553 : DagTree := DagTree.split p16_sub_543 162446734979 p16_sub_552

noncomputable def p16_chunk_554 : DagTree := p16_sub_553

noncomputable def p16_node_555 : DagTree := DagTree.split p16_chunk_536 162358731333 p16_chunk_554

private noncomputable def p16_ent_556 : DagTree :=
  DagTree.entry 7555256967 77798580552 155164099600 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_557 : DagTree :=
  DagTree.entry 7689474049 77664362560 155164098690 [(6, .toTable 1)]

private noncomputable def p16_sub_558 : DagTree := DagTree.split p16_ent_556 162719356567 p16_ent_557

private noncomputable def p16_ent_559 : DagTree :=
  DagTree.entry 7823691783 77530144856 155164098720 [(1, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p16_ent_560 : DagTree :=
  DagTree.entry 7823692039 77530144984 155164099104 []

private noncomputable def p16_sub_561 : DagTree := DagTree.split p16_ent_559 162987790503 p16_ent_560

private noncomputable def p16_sub_562 : DagTree := DagTree.split p16_sub_558 162853572739 p16_sub_561

private noncomputable def p16_ent_563 : DagTree :=
  DagTree.entry 7869866049 77479825794 155159953924 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 1))), (1, .toTable 1), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77479891330, next0 := 155160019464, footprint := 40, threats := ⟨3222011904, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77479891330, next0 := 155160019464, footprint := 87, threats := ⟨206208774339, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77484020098, next0 := 155164148232, footprint := 36, threats := ⟨3221237760, 565898, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77484020098, next0 := 155164148232, footprint := 91, threats := ⟨206209548483, 7689557, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 94659694978, next0 := 172339823112, footprint := 12, threats := ⟨798720, 33418, 8194, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 94659694978, next0 := 172339823112, footprint := 115, threats := ⟨209429987523, 8222037, 790721, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_564 : DagTree :=
  DagTree.entry 7869867073 77479826306 155159955460 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869932609, opp0 := 77479826310, next0 := 155160021000, footprint := 40, threats := ⟨3222011904, 524292, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 7869932609, opp0 := 77479826310, next0 := 155160021000, footprint := 87, threats := ⟨206208774339, 7731163, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869867077, opp0 := 77479891842, next0 := 155160021000, footprint := 40, threats := ⟨3222011904, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 7869867077, opp0 := 77479891842, next0 := 155160021000, footprint := 87, threats := ⟨206208774339, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869867077, opp0 := 77484020610, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 565898, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7869867077, opp0 := 77484020610, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 7689557, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869867077, opp0 := 94659695490, next0 := 172339824648, footprint := 12, threats := ⟨798720, 33418, 8194, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 7869867077, opp0 := 94659695490, next0 := 172339824648, footprint := 115, threats := ⟨209429987523, 8222037, 790721, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_565 : DagTree := DagTree.split p16_ent_563 163029819973 p16_ent_564

private noncomputable def p16_ent_566 : DagTree :=
  DagTree.entry 7869866049 77484019842 155164147972 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866305, opp0 := 77484019846, next0 := 155164148232, footprint := 36, threats := ⟨3221237760, 565898, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7869866305, opp0 := 77484019846, next0 := 155164148232, footprint := 91, threats := ⟨206209548483, 7689557, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77484020098, next0 := 155164148232, footprint := 36, threats := ⟨3221237760, 565898, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77484020098, next0 := 155164148232, footprint := 91, threats := ⟨206209548483, 7689557, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77484085378, next0 := 155164213512, footprint := 34, threats := ⟨3221225664, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 77484085378, next0 := 155164213512, footprint := 93, threats := ⟨206209560579, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 94663889026, next0 := 172344017160, footprint := 6, threats := ⟨12480, 33418, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 7869866053, opp0 := 94663889026, next0 := 172344017160, footprint := 121, threats := ⟨209430773763, 8222037, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_567 : DagTree :=
  DagTree.entry 8590733340 76236718083 154637713504 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p16_ent_568 : DagTree :=
  DagTree.entry 8590733378 76236718081 154637713540 []

private noncomputable def p16_sub_569 : DagTree := DagTree.split p16_ent_567 163228446844 p16_ent_568

private noncomputable def p16_sub_570 : DagTree := DagTree.split p16_ent_566 163034014021 p16_sub_569

private noncomputable def p16_sub_571 : DagTree := DagTree.split p16_sub_565 163029822533 p16_sub_570

private noncomputable def p16_sub_572 : DagTree := DagTree.split p16_sub_562 162987791143 p16_sub_571

noncomputable def p16_chunk_573 : DagTree := p16_sub_572

private noncomputable def p16_ent_574 : DagTree :=
  DagTree.entry 8590733468 76236718147 154637713696 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25770602652, opp0 := 76236718403, next0 := 171817583136, footprint := 20, threats := ⟨50343936, 17152, 64, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 25770602652, opp0 := 76236718403, next0 := 171817583136, footprint := 107, threats := ⟨209380442307, 8238303, 798851, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_575 : DagTree :=
  DagTree.entry 8590733404 76236734467 154637729952 [(4, .toTable 1)]

private noncomputable def p16_sub_576 : DagTree := DagTree.split p16_ent_574 163228447164 p16_ent_575

private noncomputable def p16_ent_577 : DagTree :=
  DagTree.entry 8590733404 76238815235 154639810720 [(4, .toTable 1)]

private noncomputable def p16_ent_578 : DagTree :=
  DagTree.entry 8591769607 76237766720 154639798408 [(0, .toTable 3)]

private noncomputable def p16_sub_579 : DagTree := DagTree.split p16_ent_577 163230544124 p16_ent_578

private noncomputable def p16_sub_580 : DagTree := DagTree.split p16_sub_576 163228463356 p16_sub_579

private noncomputable def p16_ent_581 : DagTree :=
  DagTree.entry 8591769863 76237766848 154639798792 [(0, .toTable 3)]

private noncomputable def p16_ent_582 : DagTree :=
  DagTree.entry 8591770006 76237766729 154639798816 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 76241961033, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 76241961033, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 76254543945, next0 := 154656580128, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 76254543945, next0 := 154656580128, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 93417635913, next0 := 171819672096, footprint := 24, threats := ⟨51118080, 794624, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 93417635913, next0 := 171819672096, footprint := 103, threats := ⟨209379668163, 7460831, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_sub_583 : DagTree := DagTree.split p16_ent_581 163231568655 p16_ent_582

private noncomputable def p16_ent_584 : DagTree :=
  DagTree.entry 8591770382 76237766849 154639799312 [(0, .toTable 1)]

private noncomputable def p16_ent_585 : DagTree :=
  DagTree.entry 8591770909 76237767362 154639800352 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 76241961666, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 76241961666, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 76254544578, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794754, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 76254544578, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460701, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 93417636546, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794754, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 93417636546, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460701, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_ent_586 : DagTree :=
  DagTree.entry 8591771030 76237767241 154639800352 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 76241961545, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 76241961545, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 76254544457, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 76254544457, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 93417636425, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794624, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 93417636425, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460831, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_sub_587 : DagTree := DagTree.split p16_ent_585 163231571261 p16_ent_586

private noncomputable def p16_sub_588 : DagTree := DagTree.split p16_ent_584 163231569694 p16_sub_587

private noncomputable def p16_sub_589 : DagTree := DagTree.split p16_sub_583 163231568822 p16_sub_588

private noncomputable def p16_sub_590 : DagTree := DagTree.split p16_sub_580 163231568015 p16_sub_589

noncomputable def p16_chunk_591 : DagTree := p16_sub_590

noncomputable def p16_node_592 : DagTree := DagTree.split p16_chunk_573 163228446918 p16_chunk_591

noncomputable def p16_node_593 : DagTree := DagTree.split p16_node_555 162719355815 p16_node_592

noncomputable def p16_node_594 : DagTree := DagTree.split p16_node_518 161714971061 p16_node_593

noncomputable def p16_node_595 : DagTree := DagTree.split p16_node_445 161081468609 p16_node_594

noncomputable def p16_node_596 : DagTree := DagTree.split p16_node_296 158936706619 p16_node_595

private noncomputable def p16_ent_597 : DagTree :=
  DagTree.entry 8591771406 76237766865 154639800352 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76241961169, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76241961169, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76254544081, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76254544081, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 93417636049, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 93417636049, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_ent_598 : DagTree :=
  DagTree.entry 8591771414 76237766857 154639800352 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76237770953, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76237770953, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 76241961161, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 76241961161, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 76254544073, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 76254544073, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 93417636041, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 93417636041, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p16_sub_599 : DagTree := DagTree.split p16_ent_597 163231571758 p16_ent_598

private noncomputable def p16_ent_600 : DagTree :=
  DagTree.entry 8591771418 76237766853 154639800352 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76241961157, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76241961157, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76254544069, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76254544069, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 93417636037, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 93417636037, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_ent_601 : DagTree :=
  DagTree.entry 8591769755 76237770820 154639802656 [(2, .toTable 2)]

private noncomputable def p16_sub_602 : DagTree := DagTree.split p16_ent_600 163231571770 p16_ent_601

private noncomputable def p16_sub_603 : DagTree := DagTree.split p16_sub_599 163231571766 p16_sub_602

private noncomputable def p16_ent_604 : DagTree :=
  DagTree.entry 8591773850 76237766725 154639802656 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_605 : DagTree :=
  DagTree.entry 8591773963 76237766852 154639802896 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p16_sub_606 : DagTree := DagTree.split p16_ent_604 163231576506 p16_ent_605

private noncomputable def p16_ent_607 : DagTree :=
  DagTree.entry 8591786139 76237779012 154639827232 [(2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 76241973316, next0 := 154644021792, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 76241973316, next0 := 154644021792, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 76254556228, next0 := 154656604704, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 76254556228, next0 := 154656604704, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 93417648196, next0 := 171819696672, footprint := 24, threats := ⟨51118080, 799296, 270400, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 93417648196, next0 := 171819696672, footprint := 103, threats := ⟨209379668163, 7456159, 528515, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_ent_608 : DagTree :=
  DagTree.entry 8591786071 76237811720 154639859872 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980375, opp0 := 76237877256, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595980375, opp0 := 76237877256, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980375, opp0 := 76254588936, next0 := 154660831392, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595980375, opp0 := 76254588936, next0 := 154660831392, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980375, opp0 := 93417680904, next0 := 171823923360, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595980375, opp0 := 93417680904, next0 := 171823923360, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p16_sub_609 : DagTree := DagTree.split p16_ent_607 163231613371 p16_ent_608

private noncomputable def p16_sub_610 : DagTree := DagTree.split p16_sub_606 163231576859 p16_sub_609

private noncomputable def p16_sub_611 : DagTree := DagTree.split p16_sub_603 163231572411 p16_sub_610

noncomputable def p16_chunk_612 : DagTree := p16_sub_611

private noncomputable def p16_ent_613 : DagTree :=
  DagTree.entry 8591786075 76237811716 154639859872 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980379, opp0 := 76254588932, next0 := 154660831392, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595980379, opp0 := 76254588932, next0 := 154660831392, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p16_ent_614 : DagTree :=
  DagTree.entry 8591786077 76237811714 154639859872 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 76237877250, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 76237877250, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 76254588930, next0 := 154660831392, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 76254588930, next0 := 154660831392, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 93417680898, next0 := 171823923360, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 93417680898, next0 := 171823923360, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_sub_615 : DagTree := DagTree.split p16_ent_613 163231645947 p16_ent_614

private noncomputable def p16_ent_616 : DagTree :=
  DagTree.entry 8591786331 76237811844 154639860256 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_617 : DagTree :=
  DagTree.entry 8591786395 76237811780 154639860256 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_618 : DagTree := DagTree.split p16_ent_616 163231646587 p16_ent_617

private noncomputable def p16_sub_619 : DagTree := DagTree.split p16_sub_615 163231645949 p16_sub_618

private noncomputable def p16_ent_620 : DagTree :=
  DagTree.entry 8591786443 76237811732 154639860256 [(1, .toTable 1)]

private noncomputable def p16_ent_621 : DagTree :=
  DagTree.entry 8591787467 76237812244 154639861792 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 76237877780, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 76237877780, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 76242006548, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 76242006548, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 76254589460, next0 := 154656704544, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 76254589460, next0 := 154656704544, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 93417681428, next0 := 171819796512, footprint := 24, threats := ⟨51118080, 799232, 270336, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 93417681428, next0 := 171819796512, footprint := 103, threats := ⟨209379668163, 7456223, 528579, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_622 : DagTree := DagTree.split p16_ent_620 163231646699 p16_ent_621

private noncomputable def p16_ent_623 : DagTree :=
  DagTree.entry 8591819155 76237779020 154639860256 []

private noncomputable def p16_ent_624 : DagTree :=
  DagTree.entry 8591824022 76237775689 154639861792 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596018326, opp0 := 76237841225, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596018326, opp0 := 76237841225, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 76241969993, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 76241969993, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 93417644873, next0 := 171819796512, footprint := 24, threats := ⟨51118080, 794624, 270400, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 93417644873, next0 := 171819796512, footprint := 103, threats := ⟨209379668163, 7460831, 528515, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_625 : DagTree :=
  DagTree.entry 8593367053 76236230658 154639859792 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p16_sub_626 : DagTree := DagTree.split p16_ent_624 163231685814 p16_ent_625

private noncomputable def p16_sub_627 : DagTree := DagTree.split p16_ent_623 163231679411 p16_sub_626

private noncomputable def p16_sub_628 : DagTree := DagTree.split p16_sub_622 163231649259 p16_sub_627

private noncomputable def p16_sub_629 : DagTree := DagTree.split p16_sub_619 163231646651 p16_sub_628

noncomputable def p16_chunk_630 : DagTree := p16_sub_629

noncomputable def p16_node_631 : DagTree := DagTree.split p16_chunk_612 163231645943 p16_chunk_630

private noncomputable def p16_ent_632 : DagTree :=
  DagTree.entry 8593367069 76236296194 154639925344 [(3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 93416165378, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 93416165378, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p16_ent_633 : DagTree :=
  DagTree.entry 8591786199 76242006024 154644054304 []

private noncomputable def p16_sub_634 : DagTree := DagTree.split p16_ent_632 163233292413 p16_ent_633

private noncomputable def p16_ent_635 : DagTree :=
  DagTree.entry 8591818966 76241973257 154644054304 []

private noncomputable def p16_ent_636 : DagTree :=
  DagTree.entry 8593367069 76240424962 154644054112 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 93420294146, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 93420294146, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p16_sub_637 : DagTree := DagTree.split p16_ent_635 163235873270 p16_ent_636

private noncomputable def p16_sub_638 : DagTree := DagTree.split p16_sub_634 163235840503 p16_sub_637

private noncomputable def p16_ent_639 : DagTree :=
  DagTree.entry 8593400129 76240457856 154644120066 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146032353601, opp0 := 76257235072, next0 := 292099850754, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146032353601, opp0 := 76257235072, next0 := 292099850754, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p16_ent_640 : DagTree :=
  DagTree.entry 8595963911 76237766728 154643992720 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 76237766744, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 76237766744, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 76237770824, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 76237770824, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 93417635912, next0 := 171823866000, footprint := 17, threats := ⟨50331651, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 93417635912, next0 := 171823866000, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_641 : DagTree := DagTree.split p16_ent_639 163237520195 p16_ent_640

private noncomputable def p16_ent_642 : DagTree :=
  DagTree.entry 8595963915 76237766724 154643992720 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 76237766740, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 76237766740, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741131, opp0 := 76237770820, next0 := 154660774032, footprint := 33, threats := ⟨3221225475, 2129928, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8612741131, opp0 := 76237770820, next0 := 154660774032, footprint := 94, threats := ⟨206209560768, 6125527, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 93417635908, next0 := 171823866000, footprint := 17, threats := ⟨50331651, 520, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 93417635908, next0 := 171823866000, footprint := 110, threats := ⟨209380454592, 8254935, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_643 : DagTree :=
  DagTree.entry 8595964167 76237766856 154643993104 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968263, opp0 := 76237766872, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968263, opp0 := 76237766872, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76237770952, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76237770952, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76254544072, next0 := 154660770336, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76254544072, next0 := 154660770336, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 93417636040, next0 := 171823862304, footprint := 20, threats := ⟨50343936, 520, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 93417636040, next0 := 171823862304, footprint := 107, threats := ⟨209380442307, 8254935, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_644 : DagTree :=
  DagTree.entry 8595964691 76237766860 154643993632 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 76237767884, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 76237767884, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 76237770956, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 76237770956, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 76254544076, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 76254544076, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 93417636044, next0 := 171823863840, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 93417636044, next0 := 171823863840, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_645 : DagTree := DagTree.split p16_ent_643 163239957271 p16_ent_644

private noncomputable def p16_sub_646 : DagTree := DagTree.split p16_ent_642 163239956635 p16_sub_645

private noncomputable def p16_sub_647 : DagTree := DagTree.split p16_sub_641 163239956631 p16_sub_646

private noncomputable def p16_sub_648 : DagTree := DagTree.split p16_sub_638 163237421181 p16_sub_647

noncomputable def p16_chunk_649 : DagTree := p16_sub_648

private noncomputable def p16_ent_650 : DagTree :=
  DagTree.entry 8595964694 76237766857 154643993632 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 76237767881, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 76237767881, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76237770953, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76237770953, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76254544073, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76254544073, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 93417636041, next0 := 171823863840, footprint := 20, threats := ⟨50343936, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 93417636041, next0 := 171823863840, footprint := 107, threats := ⟨209380442307, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_ent_651 : DagTree :=
  DagTree.entry 8595964698 76237766853 154643993632 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968794, opp0 := 76237767877, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968794, opp0 := 76237767877, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965722, opp0 := 76254544069, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595965722, opp0 := 76254544069, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965722, opp0 := 93417636037, next0 := 171823863840, footprint := 20, threats := ⟨50343936, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595965722, opp0 := 93417636037, next0 := 171823863840, footprint := 107, threats := ⟨209380442307, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_sub_652 : DagTree := DagTree.split p16_ent_650 163239958326 p16_ent_651

private noncomputable def p16_ent_653 : DagTree :=
  DagTree.entry 8595997469 76237795522 154644055072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 76237796546, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 76237796546, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 76237861058, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 76237861058, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 76254572738, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 76254572738, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 93417664706, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 93417664706, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_ent_654 : DagTree :=
  DagTree.entry 8595980379 76237877252 154644119712 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980635, opp0 := 76237877380, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595980635, opp0 := 76237877380, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 213676830724, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 213676830724, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_655 : DagTree := DagTree.split p16_ent_653 163240052541 p16_ent_654

private noncomputable def p16_sub_656 : DagTree := DagTree.split p16_sub_652 163239958330 p16_sub_655

private noncomputable def p16_ent_657 : DagTree :=
  DagTree.entry 8590733326 76253495297 154654490704 [(0, .toTable 1)]

private noncomputable def p16_ent_658 : DagTree :=
  DagTree.entry 8590733390 76253495313 154654490784 []

private noncomputable def p16_sub_659 : DagTree := DagTree.split p16_ent_657 163245224030 p16_ent_658

private noncomputable def p16_ent_660 : DagTree :=
  DagTree.entry 8590733404 76253495299 154654490784 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p16_ent_661 : DagTree :=
  DagTree.entry 8590733532 76253511683 154654507296 []

private noncomputable def p16_ent_662 : DagTree :=
  DagTree.entry 8590766172 76253511683 154654539936 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590766300, opp0 := 76253577219, next0 := 154654605600, footprint := 34, threats := ⟨3221225664, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8590766300, opp0 := 76253577219, next0 := 154654605600, footprint := 93, threats := ⟨206209560579, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590766300, opp0 := 93433380867, next0 := 171834409248, footprint := 6, threats := ⟨12480, 0, 1, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8590766300, opp0 := 93433380867, next0 := 171834409248, footprint := 121, threats := ⟨209430773763, 8255455, 798914, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p16_sub_663 : DagTree := DagTree.split p16_ent_661 163245240828 p16_ent_662

private noncomputable def p16_sub_664 : DagTree := DagTree.split p16_ent_660 163245224188 p16_sub_663

private noncomputable def p16_sub_665 : DagTree := DagTree.split p16_sub_659 163245224174 p16_sub_664

private noncomputable def p16_sub_666 : DagTree := DagTree.split p16_sub_656 163240100091 p16_sub_665

noncomputable def p16_chunk_667 : DagTree := p16_sub_666

noncomputable def p16_node_668 : DagTree := DagTree.split p16_chunk_649 163239958323 p16_chunk_667

noncomputable def p16_node_669 : DagTree := DagTree.split p16_node_631 163233226845 p16_node_668

private noncomputable def p16_ent_670 : DagTree :=
  DagTree.entry 8590733532 76255592451 154656588064 []

private noncomputable def p16_ent_671 : DagTree :=
  DagTree.entry 8592846854 76253495305 154656604240 [(2, .toTable 4)]

private noncomputable def p16_sub_672 : DagTree := DagTree.split p16_ent_670 163247321596 p16_ent_671

private noncomputable def p16_ent_673 : DagTree :=
  DagTree.entry 8593367069 76253007874 154656637024 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toTable 6), (5, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (6, .toTable 4)]

private noncomputable def p16_ent_674 : DagTree :=
  DagTree.entry 8608063938 76238311425 154656637444 []

private noncomputable def p16_sub_675 : DagTree := DagTree.split p16_ent_673 163250004093 p16_ent_674

private noncomputable def p16_sub_676 : DagTree := DagTree.split p16_sub_672 163249451094 p16_sub_675

private noncomputable def p16_ent_677 : DagTree :=
  DagTree.entry 8624304156 76253528067 154688094304 [(4, .toTable 3)]

private noncomputable def p16_ent_678 : DagTree :=
  DagTree.entry 8624812108 76252971011 154688045200 [(0, .toTable 2), (2, .toTable 3), (3, .toTable 4), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p16_sub_679 : DagTree := DagTree.split p16_ent_677 163312398460 p16_ent_678

private noncomputable def p16_ent_680 : DagTree :=
  DagTree.entry 8624812748 76252971283 154688046112 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921612, opp0 := 76252987667, next0 := 154755171360, footprint := 34, threats := ⟨3221225664, 2130432, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8691921612, opp0 := 76252987667, next0 := 154755171360, footprint := 93, threats := ⟨206209560579, 6125023, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p16_ent_681 : DagTree :=
  DagTree.entry 8624828492 76252971027 154688061600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691937356, opp0 := 76253003795, next0 := 154755203232, footprint := 36, threats := ⟨3221237760, 2129922, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8691937356, opp0 := 76253003795, next0 := 154755203232, footprint := 91, threats := ⟨206209548483, 6125533, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_682 : DagTree :=
  DagTree.entry 8626401286 76253528073 154690191440 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p16_sub_683 : DagTree := DagTree.split p16_ent_681 163312890092 p16_ent_682

private noncomputable def p16_sub_684 : DagTree := DagTree.split p16_ent_680 163312858860 p16_sub_683

private noncomputable def p16_sub_685 : DagTree := DagTree.split p16_sub_679 163312857308 p16_sub_684

private noncomputable def p16_sub_686 : DagTree := DagTree.split p16_sub_676 163264701382 p16_sub_685

noncomputable def p16_chunk_687 : DagTree := p16_sub_686

private noncomputable def p16_ent_688 : DagTree :=
  DagTree.entry 8626909260 76252987395 154690158736 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103564, opp0 := 76252987411, next0 := 154694353056, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8631103564, opp0 := 76252987411, next0 := 154694353056, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103564, opp0 := 93432856579, next0 := 171874222224, footprint := 17, threats := ⟨50331651, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 8631103564, opp0 := 93432856579, next0 := 171874222224, footprint := 110, threats := ⟨209380454592, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_ent_689 : DagTree :=
  DagTree.entry 8626401308 76320636931 154757300320 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595612, opp0 := 76320702467, next0 := 154761560160, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8630595612, opp0 := 76320702467, next0 := 154761560160, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595612, opp0 := 93500506115, next0 := 171941363808, footprint := 6, threats := ⟨12480, 16640, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8630595612, opp0 := 93500506115, next0 := 171941363808, footprint := 121, threats := ⟨209430773763, 8238815, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p16_sub_690 : DagTree := DagTree.split p16_ent_688 163317067996 p16_ent_689

private noncomputable def p16_ent_691 : DagTree :=
  DagTree.entry 8626909212 76320079875 154757251168 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 76320079939, next0 := 154761445536, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 76320079939, next0 := 154761445536, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 76320096259, next0 := 154761461856, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 76320096259, next0 := 154761461856, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 93499949059, next0 := 171941314656, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 93499949059, next0 := 171941314656, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_ent_692 : DagTree :=
  DagTree.entry 8626918082 76320088321 154757268484 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631112386, opp0 := 76320088325, next0 := 154761462792, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8631112386, opp0 := 76320088325, next0 := 154761462792, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631112386, opp0 := 76320089345, next0 := 154761463812, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8631112386, opp0 := 76320089345, next0 := 154761463812, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631112386, opp0 := 93499957505, next0 := 171941331972, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8631112386, opp0 := 93499957505, next0 := 171941331972, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_693 : DagTree := DagTree.split p16_ent_691 163384160380 p16_ent_692

private noncomputable def p16_sub_694 : DagTree := DagTree.split p16_sub_690 163383701628 p16_sub_693

private noncomputable def p16_ent_695 : DagTree :=
  DagTree.entry 8626401372 76324831235 154761494688 []

private noncomputable def p16_ent_696 : DagTree :=
  DagTree.entry 8643674316 76303306755 154757243152 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868620, opp0 := 76303306771, next0 := 154761437472, footprint := 34, threats := ⟨3221225664, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647868620, opp0 := 76303306771, next0 := 154761437472, footprint := 93, threats := ⟨206209560579, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868620, opp0 := 76303307011, next0 := 154761437712, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8647868620, opp0 := 76303307011, next0 := 154761437712, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868620, opp0 := 93483175939, next0 := 171941306640, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8647868620, opp0 := 93483175939, next0 := 171941306640, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_697 : DagTree := DagTree.split p16_ent_695 163387896060 p16_ent_696

private noncomputable def p16_ent_698 : DagTree :=
  DagTree.entry 8643674332 76303307011 154757243424 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76303307523, next0 := 154761438240, footprint := 34, threats := ⟨3221225664, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76303307523, next0 := 154761438240, footprint := 93, threats := ⟨206209560579, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76303315203, next0 := 154761445920, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76303315203, next0 := 154761445920, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76437524739, next0 := 154895655456, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76437524739, next0 := 154895655456, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 213742260483, next0 := 292200391200, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 213742260483, next0 := 292200391200, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_699 : DagTree :=
  DagTree.entry 8643674562 76303307265 154757243908 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868866, opp0 := 76303307269, next0 := 154761438216, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647868866, opp0 := 76303307269, next0 := 154761438216, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868866, opp0 := 76303308289, next0 := 154761439236, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8647868866, opp0 := 76303308289, next0 := 154761439236, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868866, opp0 := 93483176449, next0 := 171941307396, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8647868866, opp0 := 93483176449, next0 := 171941307396, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_700 : DagTree :=
  DagTree.entry 8643674566 76303308289 154757244936 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 76303308297, next0 := 154761439248, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 76303308297, next0 := 154761439248, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777892294, opp0 := 76307502593, next0 := 154895656968, footprint := 48, threats := ⟨3271557120, 532480, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777892294, opp0 := 76307502593, next0 := 154895656968, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 76437526017, next0 := 154895656968, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 76437526017, next0 := 154895656968, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 213742261761, next0 := 292200392712, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 213742261761, next0 := 292200392712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_701 : DagTree := DagTree.split p16_ent_699 163400918470 p16_ent_700

private noncomputable def p16_sub_702 : DagTree := DagTree.split p16_ent_698 163400917756 p16_sub_701

private noncomputable def p16_sub_703 : DagTree := DagTree.split p16_sub_697 163400917468 p16_sub_702

private noncomputable def p16_sub_704 : DagTree := DagTree.split p16_sub_694 163384186566 p16_sub_703

noncomputable def p16_chunk_705 : DagTree := p16_sub_704

noncomputable def p16_node_706 : DagTree := DagTree.split p16_chunk_687 163316592726 p16_chunk_705

private noncomputable def p16_ent_707 : DagTree :=
  DagTree.entry 8643675356 76303307523 154757244960 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647869660, opp0 := 76303315715, next0 := 154761447456, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 8647869660, opp0 := 76303315715, next0 := 154761447456, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647869660, opp0 := 76437525251, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8647869660, opp0 := 76437525251, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647869660, opp0 := 213742260995, next0 := 292200392736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647869660, opp0 := 213742260995, next0 := 292200392736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_708 : DagTree :=
  DagTree.entry 8643674572 76303314947 154757251600 []

private noncomputable def p16_sub_709 : DagTree := DagTree.split p16_ent_707 163400920316 p16_ent_708

private noncomputable def p16_ent_710 : DagTree :=
  DagTree.entry 8643674566 76303315457 154757252104 [(2, .toTable 2)]

private noncomputable def p16_ent_711 : DagTree :=
  DagTree.entry 8643698690 76303306753 154757267524 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892994, opp0 := 76303306757, next0 := 154761461832, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647892994, opp0 := 76303306757, next0 := 154761461832, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892994, opp0 := 76303306817, next0 := 154761461892, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8647892994, opp0 := 76303306817, next0 := 154761461892, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892994, opp0 := 93483175937, next0 := 171941331012, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8647892994, opp0 := 93483175937, next0 := 171941331012, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_712 : DagTree := DagTree.split p16_ent_710 163400926670 p16_ent_711

private noncomputable def p16_sub_713 : DagTree := DagTree.split p16_sub_709 163400926172 p16_sub_712

private noncomputable def p16_ent_714 : DagTree :=
  DagTree.entry 8643698698 76303306757 154757267536 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893002, opp0 := 76303306773, next0 := 154761461856, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647893002, opp0 := 76303306773, next0 := 154761461856, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893002, opp0 := 76303306821, next0 := 154761461904, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8647893002, opp0 := 76303306821, next0 := 154761461904, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893002, opp0 := 93483175941, next0 := 171941331024, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8647893002, opp0 := 93483175941, next0 := 171941331024, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_715 : DagTree :=
  DagTree.entry 8643698714 76303306821 154757267616 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303339589, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303339589, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916442, opp0 := 76307501125, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777916442, opp0 := 76307501125, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76437524549, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76437524549, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 213742260293, next0 := 292200415392, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 213742260293, next0 := 292200415392, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_716 : DagTree := DagTree.split p16_ent_714 163400966234 p16_ent_715

private noncomputable def p16_ent_717 : DagTree :=
  DagTree.entry 8643698689 76303339520 154757300290 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 76303405056, next0 := 154761560130, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 76303405056, next0 := 154761560130, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 93483208704, next0 := 171941363778, footprint := 6, threats := ⟨12480, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 93483208704, next0 := 171941363778, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_718 : DagTree :=
  DagTree.entry 8643698694 76303339521 154757300296 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 76303339585, next0 := 154761494664, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 76303339585, next0 := 154761494664, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 76303405057, next0 := 154761560136, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 76303405057, next0 := 154761560136, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 93483208705, next0 := 171941363784, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 93483208705, next0 := 171941363784, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_719 : DagTree :=
  DagTree.entry 8643698710 76303339529 154757300320 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303339593, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303339593, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303405065, next0 := 154761560160, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303405065, next0 := 154761560160, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 93483208713, next0 := 171941363808, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 93483208713, next0 := 171941363808, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_720 : DagTree := DagTree.split p16_ent_718 163400998990 p16_ent_719

private noncomputable def p16_sub_721 : DagTree := DagTree.split p16_ent_717 163400998979 p16_sub_720

private noncomputable def p16_sub_722 : DagTree := DagTree.split p16_sub_716 163400966330 p16_sub_721

private noncomputable def p16_sub_723 : DagTree := DagTree.split p16_sub_713 163400966214 p16_sub_722

noncomputable def p16_chunk_724 : DagTree := p16_sub_723

private noncomputable def p16_ent_725 : DagTree :=
  DagTree.entry 8643698714 76303339525 154757300320 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303339589, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303339589, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303405061, next0 := 154761560160, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303405061, next0 := 154761560160, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 93483208709, next0 := 171941363808, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 93483208709, next0 := 171941363808, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_726 : DagTree :=
  DagTree.entry 8643707334 76303331841 154757301256 []

private noncomputable def p16_sub_727 : DagTree := DagTree.split p16_ent_725 163400999034 p16_ent_726

private noncomputable def p16_ent_728 : DagTree :=
  DagTree.entry 8643674572 76307501059 154761437712 []

private noncomputable def p16_ent_729 : DagTree :=
  DagTree.entry 8643674566 76307501569 154761438216 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777892294, opp0 := 76307502593, next0 := 154895656968, footprint := 48, threats := ⟨3271557120, 532480, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777892294, opp0 := 76307502593, next0 := 154895656968, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777892294, opp0 := 93487370753, next0 := 172075525128, footprint := 18, threats := ⟨50331840, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8777892294, opp0 := 93487370753, next0 := 172075525128, footprint := 109, threats := ⟨209380454403, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p16_sub_730 : DagTree := DagTree.split p16_ent_728 163405112284 p16_ent_729

private noncomputable def p16_sub_731 : DagTree := DagTree.split p16_sub_727 163401008590 p16_sub_730

private noncomputable def p16_ent_732 : DagTree :=
  DagTree.entry 8643698694 76307501057 154761461832 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916422, opp0 := 76307501121, next0 := 154895679624, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777916422, opp0 := 76307501121, next0 := 154895679624, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 17))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916422, opp0 := 93487370241, next0 := 172075548744, footprint := 18, threats := ⟨50331840, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8777916422, opp0 := 93487370241, next0 := 172075548744, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_733 : DagTree :=
  DagTree.entry 8643698710 76307501065 154761461856 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916438, opp0 := 76307501129, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777916438, opp0 := 76307501129, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916438, opp0 := 93487370249, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8777916438, opp0 := 93487370249, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_734 : DagTree := DagTree.split p16_ent_732 163405160526 p16_ent_733

private noncomputable def p16_ent_735 : DagTree :=
  DagTree.entry 8643698714 76307501061 154761461856 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916442, opp0 := 76307501125, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777916442, opp0 := 76307501125, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777916442, opp0 := 93487370245, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8777916442, opp0 := 93487370245, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_736 : DagTree :=
  DagTree.entry 8643699350 76307501385 154761462816 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777917078, opp0 := 76307502409, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777917078, opp0 := 76307502409, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777917078, opp0 := 93487370569, next0 := 172075549728, footprint := 18, threats := ⟨50331840, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8777917078, opp0 := 93487370569, next0 := 172075549728, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_737 : DagTree :=
  DagTree.entry 8643700374 76307534153 154761496608 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777918102, opp0 := 76307599689, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777918102, opp0 := 76307599689, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777918102, opp0 := 93487403337, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 598016, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8777918102, opp0 := 93487403337, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 7657439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_sub_738 : DagTree := DagTree.split p16_ent_736 163405162166 p16_ent_737

private noncomputable def p16_sub_739 : DagTree := DagTree.split p16_ent_735 163405160570 p16_sub_738

private noncomputable def p16_sub_740 : DagTree := DagTree.split p16_sub_734 163405160566 p16_sub_739

private noncomputable def p16_sub_741 : DagTree := DagTree.split p16_sub_731 163405112782 p16_sub_740

noncomputable def p16_chunk_742 : DagTree := p16_sub_741

noncomputable def p16_node_743 : DagTree := DagTree.split p16_chunk_724 163400999030 p16_chunk_742

noncomputable def p16_node_744 : DagTree := DagTree.split p16_node_706 163400919502 p16_node_743

noncomputable def p16_node_745 : DagTree := DagTree.split p16_node_669 163245306108 p16_node_744

private noncomputable def p16_ent_746 : DagTree :=
  DagTree.entry 8691920972 76255068163 154757251216 [(4, .toTable 2)]

private noncomputable def p16_ent_747 : DagTree :=
  DagTree.entry 8691921612 76255068435 154757252128 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_748 : DagTree := DagTree.split p16_ent_746 163449172188 p16_ent_747

private noncomputable def p16_ent_749 : DagTree :=
  DagTree.entry 8694046723 76252991552 154757300356 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_ent_750 : DagTree :=
  DagTree.entry 8694046733 76252991554 154757300368 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_sub_751 : DagTree := DagTree.split p16_ent_749 163451347079 p16_ent_750

private noncomputable def p16_sub_752 : DagTree := DagTree.split p16_sub_748 163449173740 p16_sub_751

private noncomputable def p16_ent_753 : DagTree :=
  DagTree.entry 8692514845 76258783234 154761560160 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826732573, opp0 := 76258783298, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8826732573, opp0 := 76258783298, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826732573, opp0 := 93438652418, next0 := 172075647072, footprint := 18, threats := ⟨50331840, 512, 2, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8826732573, opp0 := 93438652418, next0 := 172075647072, footprint := 109, threats := ⟨209380454403, 8254943, 798913, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_ent_754 : DagTree :=
  DagTree.entry 8692547595 76258750484 154761560160 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826765323, opp0 := 76258750548, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8826765323, opp0 := 76258750548, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826765323, opp0 := 93438619668, next0 := 172075647072, footprint := 18, threats := ⟨50331840, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8826765323, opp0 := 93438619668, next0 := 172075647072, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_sub_755 : DagTree := DagTree.split p16_ent_753 163454075005 p16_ent_754

private noncomputable def p16_ent_756 : DagTree :=
  DagTree.entry 8708726978 76238311681 154757300740 [(4, .toTable 3)]

private noncomputable def p16_ent_757 : DagTree :=
  DagTree.entry 8708727105 76238311554 154757300740 [(4, .toTable 4)]

private noncomputable def p16_sub_758 : DagTree := DagTree.split p16_ent_756 163466027718 p16_ent_757

private noncomputable def p16_sub_759 : DagTree := DagTree.split p16_sub_755 163454107755 p16_sub_758

private noncomputable def p16_sub_760 : DagTree := DagTree.split p16_sub_752 163451347101 p16_sub_759

noncomputable def p16_chunk_761 : DagTree := p16_sub_760

private noncomputable def p16_ent_762 : DagTree :=
  DagTree.entry 8708792514 76242505985 154761560580 [(4, .toMirror 6)]

private noncomputable def p16_ent_763 : DagTree :=
  DagTree.entry 8708792770 76242507265 154761562116 [(4, .toMirror 6)]

private noncomputable def p16_sub_764 : DagTree := DagTree.split p16_ent_762 163470353094 p16_ent_763

private noncomputable def p16_ent_765 : DagTree :=
  DagTree.entry 8631103516 76454297603 154895663200 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631119900, opp0 := 76454297667, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8631119900, opp0 := 76454297667, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 76454313987, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 76454313987, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 76722733059, next0 := 155164098720, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 76722733059, next0 := 155164098720, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 93634166787, next0 := 172075532448, footprint := 20, threats := ⟨50343936, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 93634166787, next0 := 172075532448, footprint := 107, threats := ⟨209380442307, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_ent_766 : DagTree :=
  DagTree.entry 8691937356 76389285891 154891485328 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_767 : DagTree := DagTree.split p16_ent_765 163526766716 p16_ent_766

private noncomputable def p16_sub_768 : DagTree := DagTree.split p16_sub_764 163470354886 p16_sub_767

private noncomputable def p16_ent_769 : DagTree :=
  DagTree.entry 8694013981 76387209218 154891485280 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208285, opp0 := 76387209282, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8698208285, opp0 := 76387209282, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208285, opp0 := 76655644674, next0 := 155164115040, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8698208285, opp0 := 76655644674, next0 := 155164115040, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208285, opp0 := 93567078402, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8698208285, opp0 := 93567078402, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p16_ent_770 : DagTree :=
  DagTree.entry 8698208285 76387241986 154895712352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698273821, opp0 := 76387242050, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8698273821, opp0 := 76387242050, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 76387307522, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 76387307522, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 76655677442, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 76655677442, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 93567111170, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 93567111170, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_sub_771 : DagTree := DagTree.split p16_ent_769 163585499261 p16_ent_770

private noncomputable def p16_ent_772 : DagTree :=
  DagTree.entry 8708694720 76372513024 154891469825 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toMirror 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_773 : DagTree :=
  DagTree.entry 8712921282 76372529409 154895712772 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 76372594945, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 76372594945, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 76640964865, next0 := 155164148232, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 76640964865, next0 := 155164148232, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 93552398593, next0 := 172075581960, footprint := 20, threats := ⟨50343936, 533000, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 93552398593, next0 := 172075581960, footprint := 107, threats := ⟨209380442307, 7722455, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_ent_774 : DagTree :=
  DagTree.entry 8761122839 76324278280 154895663200 []

private noncomputable def p16_sub_775 : DagTree := DagTree.split p16_ent_773 163608634054 p16_ent_774

private noncomputable def p16_sub_776 : DagTree := DagTree.split p16_ent_772 163600164545 p16_sub_775

private noncomputable def p16_sub_777 : DagTree := DagTree.split p16_sub_771 163593920637 p16_sub_776

private noncomputable def p16_sub_778 : DagTree := DagTree.split p16_sub_768 163583422684 p16_sub_777

noncomputable def p16_chunk_779 : DagTree := p16_sub_778

noncomputable def p16_node_780 : DagTree := DagTree.split p16_chunk_761 163466027845 p16_chunk_779

private noncomputable def p16_ent_781 : DagTree :=
  DagTree.entry 8761122843 76324278276 154895663200 []

private noncomputable def p16_ent_782 : DagTree :=
  DagTree.entry 8761122845 76324278274 154895663200 []

private noncomputable def p16_sub_783 : DagTree := DagTree.split p16_ent_781 163656786043 p16_ent_782

private noncomputable def p16_ent_784 : DagTree :=
  DagTree.entry 8761126940 76324274179 154895663200 []

private noncomputable def p16_ent_785 : DagTree :=
  DagTree.entry 8777892034 76303314945 154891469060 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 1))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_sub_786 : DagTree := DagTree.split p16_ent_784 163656790140 p16_ent_785

private noncomputable def p16_sub_787 : DagTree := DagTree.split p16_sub_783 163656786045 p16_sub_786

private noncomputable def p16_ent_788 : DagTree :=
  DagTree.entry 8777892042 76303314949 154891469072 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_789 : DagTree :=
  DagTree.entry 8777892060 76303315203 154891469344 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782086364, opp0 := 76571750659, next0 := 155164099104, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 8782086364, opp0 := 76571750659, next0 := 155164099104, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782086364, opp0 := 93483184387, next0 := 172075532832, footprint := 20, threats := ⟨50343936, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 8782086364, opp0 := 93483184387, next0 := 172075532832, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_790 : DagTree := DagTree.split p16_ent_788 163669361114 p16_ent_789

private noncomputable def p16_ent_791 : DagTree :=
  DagTree.entry 8777916422 76303339585 154891518088 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 93483208769, next0 := 172071452808, footprint := 24, threats := ⟨51118080, 790593, 262144, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 93483208769, next0 := 172071452808, footprint := 103, threats := ⟨209379668163, 7464862, 536771, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_792 : DagTree :=
  DagTree.entry 8777892060 76307501315 154895655456 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_793 : DagTree :=
  DagTree.entry 8777893084 76307501827 154895656992 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_794 : DagTree := DagTree.split p16_ent_792 163673547516 p16_ent_793

private noncomputable def p16_sub_795 : DagTree := DagTree.split p16_ent_791 163669434510 p16_sub_794

private noncomputable def p16_sub_796 : DagTree := DagTree.split p16_sub_790 163669361404 p16_sub_795

private noncomputable def p16_sub_797 : DagTree := DagTree.split p16_sub_787 163669361094 p16_sub_796

noncomputable def p16_chunk_798 : DagTree := p16_sub_797

private noncomputable def p16_ent_799 : DagTree :=
  DagTree.entry 8777908444 76571750659 155159921184 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 76571783427, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 76571783427, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_800 : DagTree :=
  DagTree.entry 8828229276 76525609283 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_801 : DagTree := DagTree.split p16_ent_799 163937829628 p16_ent_800

private noncomputable def p16_ent_802 : DagTree :=
  DagTree.entry 8912110812 76437525251 155159898144 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351064284, opp0 := 76441719555, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351064284, opp0 := 76441719555, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305116, opp0 := 213876478723, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305116, opp0 := 213876478723, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_803 : DagTree :=
  DagTree.entry 8912111044 76437524995 155159898120 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305348, opp0 := 76437525003, next0 := 155164092432, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8916305348, opp0 := 76437525003, next0 := 155164092432, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351064516, opp0 := 76441719299, next0 := 292603045896, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351064516, opp0 := 76441719299, next0 := 292603045896, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305348, opp0 := 213876478467, next0 := 292603045896, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305348, opp0 := 213876478467, next0 := 292603045896, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_804 : DagTree := DagTree.split p16_ent_802 164072008956 p16_ent_803

private noncomputable def p16_sub_805 : DagTree := DagTree.split p16_sub_801 163992329916 p16_sub_804

private noncomputable def p16_ent_806 : DagTree :=
  DagTree.entry 8912111060 76437525003 155159898144 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351064532, opp0 := 76441719307, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351064532, opp0 := 76441719307, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305364, opp0 := 213876478475, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305364, opp0 := 213876478475, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_807 : DagTree :=
  DagTree.entry 8912134150 76437557249 155159953480 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 76437622785, next0 := 155164213320, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 76437622785, next0 := 155164213320, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 93617426433, next0 := 172344016968, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 93617426433, next0 := 172344016968, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_808 : DagTree := DagTree.split p16_ent_806 164072009204 p16_ent_807

private noncomputable def p16_ent_809 : DagTree :=
  DagTree.entry 8912134166 76437557257 155159953504 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 76437622793, next0 := 155164213344, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 76437622793, next0 := 155164213344, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 93617426441, next0 := 172344016992, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 93617426441, next0 := 172344016992, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_810 : DagTree :=
  DagTree.entry 8912134170 76437557253 155159953504 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 76437622789, next0 := 155164213344, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 76437622789, next0 := 155164213344, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 93617426437, next0 := 172344016992, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 93617426437, next0 := 172344016992, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_811 : DagTree :=
  DagTree.entry 8966742017 76387209282 155164213380 [(5, .toTable 1)]

private noncomputable def p16_sub_812 : DagTree := DagTree.split p16_ent_810 164072087674 p16_ent_811

private noncomputable def p16_sub_813 : DagTree := DagTree.split p16_ent_809 164072087670 p16_sub_812

private noncomputable def p16_sub_814 : DagTree := DagTree.split p16_sub_808 164072087630 p16_sub_813

private noncomputable def p16_sub_815 : DagTree := DagTree.split p16_sub_805 164072009164 p16_sub_814

noncomputable def p16_chunk_816 : DagTree := p16_sub_815

noncomputable def p16_node_817 : DagTree := DagTree.split p16_chunk_798 163673550076 p16_chunk_816

noncomputable def p16_node_818 : DagTree := DagTree.split p16_node_780 163656786039 p16_node_817

private noncomputable def p16_ent_819 : DagTree :=
  DagTree.entry 8977162305 76372529280 155159953666 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356609, opp0 := 76372529536, next0 := 155164148226, footprint := 36, threats := ⟨3221237760, 2130442, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8981356609, opp0 := 76372529536, next0 := 155164148226, footprint := 91, threats := ⟨206209548483, 6125013, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356609, opp0 := 76372594816, next0 := 155164213506, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8981356609, opp0 := 76372594816, next0 := 155164213506, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356609, opp0 := 93552398464, next0 := 172344017154, footprint := 6, threats := ⟨12480, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8981356609, opp0 := 93552398464, next0 := 172344017154, footprint := 121, threats := ⟨209430773763, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_820 : DagTree :=
  DagTree.entry 8977162561 76372529282 155159953924 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 76372594818, next0 := 155164213764, footprint := 33, threats := ⟨3221225475, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 76372594818, next0 := 155164213764, footprint := 94, threats := ⟨206209560768, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 93552398466, next0 := 172344017412, footprint := 5, threats := ⟨12291, 522, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 93552398466, next0 := 172344017412, footprint := 122, threats := ⟨209430773952, 8254933, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_821 : DagTree := DagTree.split p16_ent_819 164137115971 p16_ent_820

private noncomputable def p16_ent_822 : DagTree :=
  DagTree.entry 9700648471 75250536904 154761447456 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 164))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9834866199, opp0 := 92430406088, next0 := 172075534368, footprint := 20, threats := ⟨50343936, 598144, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 9834866199, opp0 := 92430406088, next0 := 172075534368, footprint := 107, threats := ⟨209380442307, 7657311, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_823 : DagTree :=
  DagTree.entry 9834865026 75514777665 155159904772 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_824 : DagTree := DagTree.split p16_ent_822 164462095927 p16_ent_823

private noncomputable def p16_sub_825 : DagTree := DagTree.split p16_sub_821 164137116485 p16_sub_824

private noncomputable def p16_ent_826 : DagTree :=
  DagTree.entry 9834869388 75518968131 155164099600 [(5, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_827 : DagTree :=
  DagTree.entry 9834869404 75518969155 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_828 : DagTree := DagTree.split p16_ent_826 164998968988 p16_ent_827

private noncomputable def p16_ent_829 : DagTree :=
  DagTree.entry 9834870412 75518968147 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_830 : DagTree :=
  DagTree.entry 9834870420 75518968139 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_831 : DagTree :=
  DagTree.entry 9834870424 75518968135 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_832 : DagTree := DagTree.split p16_ent_830 164998971060 p16_ent_831

private noncomputable def p16_sub_833 : DagTree := DagTree.split p16_ent_829 164998971052 p16_sub_832

private noncomputable def p16_sub_834 : DagTree := DagTree.split p16_sub_828 164998970044 p16_sub_833

private noncomputable def p16_sub_835 : DagTree := DagTree.split p16_sub_825 164994769798 p16_sub_834

noncomputable def p16_chunk_836 : DagTree := p16_sub_835

private noncomputable def p16_ent_837 : DagTree :=
  DagTree.entry 9901971076 75451867459 155164100616 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_838 : DagTree :=
  DagTree.entry 9901971092 75451867467 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_839 : DagTree := DagTree.split p16_ent_837 165066071692 p16_ent_838

private noncomputable def p16_ent_840 : DagTree :=
  DagTree.entry 9901971096 75451867463 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_841 : DagTree :=
  DagTree.entry 9906229272 75447721991 155164213344 [(1, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147345182744, opp0 := 92627591175, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 147345182744, opp0 := 92627591175, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27086098456, opp0 := 212886675463, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 27086098456, opp0 := 212886675463, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_842 : DagTree := DagTree.split p16_ent_840 165066071736 p16_ent_841

private noncomputable def p16_sub_843 : DagTree := DagTree.split p16_sub_839 165066071732 p16_sub_842

private noncomputable def p16_ent_844 : DagTree :=
  DagTree.entry 9906229380 75447722051 155164213512 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9906229892, opp0 := 75447722307, next0 := 155164214280, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 9906229892, opp0 := 75447722307, next0 := 155164214280, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147345182852, opp0 := 92627591235, next0 := 309783036168, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 147345182852, opp0 := 92627591235, next0 := 309783036168, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27086098564, opp0 := 212886675523, next0 := 309783036168, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 27086098564, opp0 := 212886675523, next0 := 309783036168, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_845 : DagTree :=
  DagTree.entry 9906229396 75447722059 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9906229908, opp0 := 75447722315, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 9906229908, opp0 := 75447722315, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147345182868, opp0 := 92627591243, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 147345182868, opp0 := 92627591243, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27086098580, opp0 := 212886675531, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 27086098580, opp0 := 212886675531, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_846 : DagTree := DagTree.split p16_ent_844 165070442892 p16_ent_845

private noncomputable def p16_ent_847 : DagTree :=
  DagTree.entry 9906229400 75447722055 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9906229912, opp0 := 75447722311, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 9906229912, opp0 := 75447722311, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147345182872, opp0 := 92627591239, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 147345182872, opp0 := 92627591239, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27086098584, opp0 := 212886675527, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 27086098584, opp0 := 212886675527, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_848 : DagTree :=
  DagTree.entry 9985859608 75363782663 155159904352 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9990053912, opp0 := 75363782727, next0 := 155164098720, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 9990053912, opp0 := 75363782727, next0 := 155164098720, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9990053912, opp0 := 92543651847, next0 := 172343967840, footprint := 6, threats := ⟨12480, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 9990053912, opp0 := 92543651847, next0 := 172343967840, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_849 : DagTree :=
  DagTree.entry 10757678656 74092958080 154660898817 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10757678658, opp0 := 74092958081, next0 := 154660898820, footprint := 33, threats := ⟨3221225475, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10757678658, opp0 := 74092958081, next0 := 154660898820, footprint := 94, threats := ⟨206209560768, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p16_sub_850 : DagTree := DagTree.split p16_ent_848 165145763960 p16_ent_849

private noncomputable def p16_sub_851 : DagTree := DagTree.split p16_ent_847 165070442936 p16_sub_850

private noncomputable def p16_sub_852 : DagTree := DagTree.split p16_sub_846 165070442932 p16_sub_851

private noncomputable def p16_sub_853 : DagTree := DagTree.split p16_sub_843 165070442616 p16_sub_852

noncomputable def p16_chunk_854 : DagTree := p16_sub_853

noncomputable def p16_node_855 : DagTree := DagTree.split p16_chunk_836 164998971064 p16_chunk_854

private noncomputable def p16_ent_856 : DagTree :=
  DagTree.entry 10757694528 74092942208 154660898817 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10757694530, opp0 := 74092942209, next0 := 154660898820, footprint := 33, threats := ⟨3221225475, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10757694530, opp0 := 74092942209, next0 := 154660898820, footprint := 94, threats := ⟨206209560768, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p16_ent_857 : DagTree :=
  DagTree.entry 10789094083 74090902784 154690258948 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288387, opp0 := 74090902788, next0 := 154694453256, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10793288387, opp0 := 74090902788, next0 := 154694453256, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288387, opp0 := 74158011648, next0 := 154761562116, footprint := 33, threats := ⟨3221225475, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10793288387, opp0 := 74158011648, next0 := 154761562116, footprint := 94, threats := ⟨206209560768, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288387, opp0 := 91270771968, next0 := 171874322436, footprint := 17, threats := ⟨50331651, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 10793288387, opp0 := 91270771968, next0 := 171874322436, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_858 : DagTree := DagTree.split p16_ent_856 165418593345 p16_ent_857

private noncomputable def p16_ent_859 : DagTree :=
  DagTree.entry 10789601411 74090328140 154690191632 [(6, .toTable 4)]

private noncomputable def p16_ent_860 : DagTree :=
  DagTree.entry 10789601427 74090393676 154690257184 [(6, .toTable 4)]

private noncomputable def p16_sub_861 : DagTree := DagTree.split p16_ent_859 165479793043 p16_ent_860

private noncomputable def p16_sub_862 : DagTree := DagTree.split p16_sub_858 165479353031 p16_sub_861

private noncomputable def p16_ent_863 : DagTree :=
  DagTree.entry 10793795650 74090328077 154694385808 [(6, .toExpr 4 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_ent_864 : DagTree :=
  DagTree.entry 10793795666 74090393613 154694451360 [(6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860904530, opp0 := 211529347085, next0 := 292200513696, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10860904530, opp0 := 211529347085, next0 := 292200513696, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_865 : DagTree := DagTree.split p16_ent_863 165488181458 p16_ent_864

private noncomputable def p16_ent_866 : DagTree :=
  DagTree.entry 10789060812 74157920259 154757243152 [(0, .toTable 1), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p16_ent_867 : DagTree :=
  DagTree.entry 10789061068 74157920275 154757243424 []

private noncomputable def p16_ent_868 : DagTree :=
  DagTree.entry 10789061068 74157928451 154757251600 []

private noncomputable def p16_sub_869 : DagTree := DagTree.split p16_ent_867 165546304492 p16_ent_868

private noncomputable def p16_sub_870 : DagTree := DagTree.split p16_ent_866 165546303964 p16_sub_869

private noncomputable def p16_sub_871 : DagTree := DagTree.split p16_sub_865 165488247026 p16_sub_870

private noncomputable def p16_sub_872 : DagTree := DagTree.split p16_sub_862 165479858611 p16_sub_871

noncomputable def p16_chunk_873 : DagTree := p16_sub_872

private noncomputable def p16_ent_874 : DagTree :=
  DagTree.entry 10789093571 74158010368 154757366020 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 74158010372, next0 := 154761560328, footprint := 34, threats := ⟨3221225664, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 74158010372, next0 := 154761560328, footprint := 93, threats := ⟨206209560579, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 74158010624, next0 := 154761560580, footprint := 33, threats := ⟨3221225475, 2097152, 4096, 2162704⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 74158010624, next0 := 154761560580, footprint := 94, threats := ⟨206209560768, 6158303, 794819, 4228616⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 91337879552, next0 := 171941429508, footprint := 3, threats := ⟨195, 2, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 91337879552, next0 := 171941429508, footprint := 124, threats := ⟨209430786048, 8255453, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_ent_875 : DagTree :=
  DagTree.entry 10789061068 74162114563 154761437712 []

private noncomputable def p16_sub_876 : DagTree := DagTree.split p16_ent_874 165546459591 p16_ent_875

private noncomputable def p16_ent_877 : DagTree :=
  DagTree.entry 10789093575 74162204672 154761560328 [(0, .toTable 0)]

private noncomputable def p16_ent_878 : DagTree :=
  DagTree.entry 10789093591 74162204680 154761560352 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923311319, opp0 := 74162204936, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10923311319, opp0 := 74162204936, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148228047063, opp0 := 91342073864, next0 := 309380383008, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 148228047063, opp0 := 91342073864, next0 := 309380383008, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_sub_879 : DagTree := DagTree.split p16_ent_877 165550653903 p16_ent_878

private noncomputable def p16_sub_880 : DagTree := DagTree.split p16_sub_876 165550498780 p16_sub_879

private noncomputable def p16_ent_881 : DagTree :=
  DagTree.entry 10793255116 74157920515 154761437712 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793255628, opp0 := 74157920531, next0 := 154761438240, footprint := 34, threats := ⟨3221225664, 2130434, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10793255628, opp0 := 74157920531, next0 := 154761438240, footprint := 93, threats := ⟨206209560579, 6125021, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793255628, opp0 := 91337789699, next0 := 171941307408, footprint := 3, threats := ⟨195, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 10793255628, opp0 := 91337789699, next0 := 171941307408, footprint := 124, threats := ⟨209430786048, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_882 : DagTree :=
  DagTree.entry 10772337370 74308920581 154891520032 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 74308986117, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 74308986117, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 74577356037, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 74577356037, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 91488789765, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 91488789765, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_883 : DagTree := DagTree.split p16_ent_881 165554692828 p16_ent_882

private noncomputable def p16_ent_884 : DagTree :=
  DagTree.entry 10789061068 74292137987 154891461136 []

private noncomputable def p16_ent_885 : DagTree :=
  DagTree.entry 10789070272 74292138497 154891470850 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 5))), (3, .toMirror 6), (4, .toTable 3), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p16_ent_886 : DagTree :=
  DagTree.entry 10789093827 74292228096 154891584004 []

private noncomputable def p16_sub_887 : DagTree := DagTree.split p16_ent_885 165680541122 p16_ent_886

private noncomputable def p16_sub_888 : DagTree := DagTree.split p16_ent_884 165680522204 p16_sub_887

private noncomputable def p16_sub_889 : DagTree := DagTree.split p16_sub_883 165663857402 p16_sub_888

private noncomputable def p16_sub_890 : DagTree := DagTree.split p16_sub_880 165550653943 p16_sub_889

noncomputable def p16_chunk_891 : DagTree := p16_sub_890

noncomputable def p16_node_892 : DagTree := DagTree.split p16_chunk_873 165546312668 p16_chunk_891

noncomputable def p16_node_893 : DagTree := DagTree.split p16_node_855 165418577473 p16_node_892

noncomputable def p16_node_894 : DagTree := DagTree.split p16_node_818 164130955397 p16_node_893

noncomputable def p16_node_895 : DagTree := DagTree.split p16_node_745 163405196982 p16_node_894

private noncomputable def p16_ent_896 : DagTree :=
  DagTree.entry 10826842311 74258608392 154895712784 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10826842327, opp0 := 74258673928, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10826842327, opp0 := 74258673928, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10826842327, opp0 := 74527043848, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 2662920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 10826842327, opp0 := 74527043848, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 5592535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10826842327, opp0 := 91438477576, next0 := 172075581984, footprint := 20, threats := ⟨50343936, 520, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 10826842327, opp0 := 91438477576, next0 := 172075581984, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_897 : DagTree :=
  DagTree.entry 10860396993 74225055234 154895714308 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860462529, opp0 := 74225055238, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10860462529, opp0 := 74225055238, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 74225120770, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 74225120770, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 74493490690, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 74493490690, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 91404924418, next0 := 172075583496, footprint := 20, threats := ⟨50343936, 520, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 91404924418, next0 := 172075583496, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_sub_898 : DagTree := DagTree.split p16_ent_896 165722555095 p16_ent_897

private noncomputable def p16_ent_899 : DagTree :=
  DagTree.entry 10923279808 74157928961 154891470850 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923296192, opp0 := 74162123265, next0 := 154895681538, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10923296192, opp0 := 74162123265, next0 := 154895681538, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923296192, opp0 := 74426364417, next0 := 155159922690, footprint := 40, threats := ⟨3222011904, 0, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 10923296192, opp0 := 74426364417, next0 := 155159922690, footprint := 87, threats := ⟨206208774339, 8255455, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923296192, opp0 := 91337798145, next0 := 172071356418, footprint := 24, threats := ⟨51118080, 266752, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 10923296192, opp0 := 91337798145, next0 := 172071356418, footprint := 103, threats := ⟨209379668163, 7988703, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_ent_900 : DagTree :=
  DagTree.entry 10923294924 74157928707 154891485712 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 74157928723, next0 := 154895680032, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 74157928723, next0 := 154895680032, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 74426364163, next0 := 155164115472, footprint := 33, threats := ⟨3221225475, 8, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 74426364163, next0 := 155164115472, footprint := 94, threats := ⟨206209560768, 8255447, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 91337797891, next0 := 172075549200, footprint := 17, threats := ⟨50331651, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 91337797891, next0 := 172075549200, footprint := 110, threats := ⟨209380454592, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_901 : DagTree := DagTree.split p16_ent_899 165814750658 p16_ent_900

private noncomputable def p16_sub_902 : DagTree := DagTree.split p16_sub_898 165756111301 p16_sub_901

private noncomputable def p16_ent_903 : DagTree :=
  DagTree.entry 10923327692 74157928723 154891518496 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927521996, opp0 := 74157994259, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10927521996, opp0 := 74157994259, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74162123027, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74162123027, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74426364179, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 0, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74426364179, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 8255455, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 91337797907, next0 := 172071453216, footprint := 24, threats := ⟨51118080, 266240, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 91337797907, next0 := 172071453216, footprint := 103, threats := ⟨209379668163, 7989215, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_904 : DagTree :=
  DagTree.entry 10923327692 74162123011 154895712784 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74162123027, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74162123027, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923327708, opp0 := 74162188547, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10923327708, opp0 := 74162188547, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923327708, opp0 := 74430558467, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 65536, 4098, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 10923327708, opp0 := 74430558467, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 8189919, 794817, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923327708, opp0 := 91341992195, next0 := 172075581984, footprint := 20, threats := ⟨50343936, 66048, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 10923327708, opp0 := 91341992195, next0 := 172075581984, footprint := 107, threats := ⟨209380442307, 8189407, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_sub_905 : DagTree := DagTree.split p16_ent_903 165814846188 p16_ent_904

private noncomputable def p16_ent_906 : DagTree :=
  DagTree.entry 10793264576 74560573953 155164100610 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 5)))]

private noncomputable def p16_ent_907 : DagTree :=
  DagTree.entry 10975712920 74378125639 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_908 : DagTree := DagTree.split p16_ent_906 165957365186 p16_ent_907

private noncomputable def p16_sub_909 : DagTree := DagTree.split p16_sub_905 165819040476 p16_sub_908

private noncomputable def p16_sub_910 : DagTree := DagTree.split p16_sub_902 165814780636 p16_sub_909

noncomputable def p16_chunk_911 : DagTree := p16_sub_910

private noncomputable def p16_ent_912 : DagTree :=
  DagTree.entry 10979901512 74373922951 155164086544 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_913 : DagTree :=
  DagTree.entry 10979901528 74373923207 155164086816 [(1, .toTable 1), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_sub_914 : DagTree := DagTree.split p16_ent_912 166143988056 p16_ent_913

private noncomputable def p16_ent_915 : DagTree :=
  DagTree.entry 10979901768 74373922967 155164086816 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_916 : DagTree :=
  DagTree.entry 10979902552 74373923719 155164088352 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_917 : DagTree := DagTree.split p16_ent_915 166143988584 p16_ent_916

private noncomputable def p16_sub_918 : DagTree := DagTree.split p16_sub_914 166143988344 p16_sub_917

private noncomputable def p16_ent_919 : DagTree :=
  DagTree.entry 10979902792 74373923479 155164088352 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_920 : DagTree :=
  DagTree.entry 11812471196 73033843267 154656576544 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 73033844291, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 73033844291, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 90213712451, next0 := 171840640032, footprint := 6, threats := ⟨12480, 642, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 90213712451, next0 := 171840640032, footprint := 121, threats := ⟨209430773763, 8254813, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p16_sub_921 : DagTree := DagTree.split p16_ent_919 166143991144 p16_ent_920

private noncomputable def p16_ent_922 : DagTree :=
  DagTree.entry 11812472220 73038037571 154660771872 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28992341404, opp0 := 73071592003, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 512, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 28992341404, opp0 := 73071592003, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11846026652, opp0 := 90217906755, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 66048, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 11846026652, opp0 := 90217906755, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8189407, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_ent_923 : DagTree :=
  DagTree.entry 11812472220 73067397699 154690132000 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28992341404, opp0 := 73071592003, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 512, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 28992341404, opp0 := 73071592003, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816666524, opp0 := 90247266883, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 11816666524, opp0 := 90247266883, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_ent_924 : DagTree :=
  DagTree.entry 11813016718 73066914641 154690193440 [(4, .toTable 4)]

private noncomputable def p16_sub_925 : DagTree := DagTree.split p16_ent_923 166502604220 p16_ent_924

private noncomputable def p16_sub_926 : DagTree := DagTree.split p16_ent_922 166473244092 p16_sub_925

private noncomputable def p16_sub_927 : DagTree := DagTree.split p16_sub_921 166469047740 p16_sub_926

private noncomputable def p16_sub_928 : DagTree := DagTree.split p16_sub_918 166143990904 p16_sub_927

noncomputable def p16_chunk_929 : DagTree := p16_sub_928

noncomputable def p16_node_930 : DagTree := DagTree.split p16_chunk_911 166139813560 p16_chunk_929

private noncomputable def p16_ent_931 : DagTree :=
  DagTree.entry 11813016778 73066914581 154690193440 [(4, .toTable 4)]

private noncomputable def p16_ent_932 : DagTree :=
  DagTree.entry 11813082266 73071108933 154694453280 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299994, opp0 := 73138217797, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11947299994, opp0 := 73138217797, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_933 : DagTree := DagTree.split p16_ent_931 166503210218 p16_ent_932

private noncomputable def p16_ent_934 : DagTree :=
  DagTree.entry 11829289025 73050640514 154690191620 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toTable 3), (2, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p16_ent_935 : DagTree :=
  DagTree.entry 11829289025 73050640768 154690191874 [(0, .toTable 3), (1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833483329, opp0 := 73050706304, next0 := 154694451714, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11833483329, opp0 := 73050706304, next0 := 154694451714, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toMirror 6), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833483329, opp0 := 90230509952, next0 := 171874255362, footprint := 20, threats := ⟨50343936, 650, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 11833483329, opp0 := 90230509952, next0 := 171874255362, footprint := 107, threats := ⟨209380442307, 8254805, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_sub_936 : DagTree := DagTree.split p16_ent_934 166519480645 p16_ent_935

private noncomputable def p16_sub_937 : DagTree := DagTree.split p16_sub_933 166507535546 p16_sub_936

private noncomputable def p16_ent_938 : DagTree :=
  DagTree.entry 11829290049 73050641280 154690193410 [(0, .toTable 3), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833484353, opp0 := 73050706816, next0 := 154694453250, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11833484353, opp0 := 73050706816, next0 := 154694453250, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toMirror 6), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833484353, opp0 := 90230510464, next0 := 171874256898, footprint := 20, threats := ⟨50343936, 650, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 11833484353, opp0 := 90230510464, next0 := 171874256898, footprint := 107, threats := ⟨209380442307, 8254805, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_ent_939 : DagTree :=
  DagTree.entry 11833483329 73050640770 154694386180 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833483333, opp0 := 73050706306, next0 := 154694451720, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11833483333, opp0 := 73050706306, next0 := 154694451720, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833483333, opp0 := 90230509954, next0 := 171874255368, footprint := 20, threats := ⟨50343936, 650, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 11833483333, opp0 := 90230509954, next0 := 171874255368, footprint := 107, threats := ⟨209380442307, 8254805, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_sub_940 : DagTree := DagTree.split p16_ent_938 166519483459 p16_ent_939

private noncomputable def p16_ent_941 : DagTree :=
  DagTree.entry 11833484353 73050641282 154694387716 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833549889, opp0 := 73050641286, next0 := 154694453256, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11833549889, opp0 := 73050641286, next0 := 154694453256, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833484357, opp0 := 73050706818, next0 := 154694453256, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11833484357, opp0 := 73050706818, next0 := 154694453256, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833484357, opp0 := 90230510466, next0 := 171874256904, footprint := 20, threats := ⟨50343936, 650, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 11833484357, opp0 := 90230510466, next0 := 171874256904, footprint := 107, threats := ⟨209380442307, 8254805, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p16_ent_942 : DagTree :=
  DagTree.entry 11846045703 73235177544 154891485328 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p16_ent_943 : DagTree :=
  DagTree.entry 11946689948 73134506563 154891458592 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73138700867, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73138700867, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73402942019, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73402942019, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 90314375747, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 0, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 90314375747, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 8255455, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p16_sub_944 : DagTree := DagTree.split p16_ent_942 166737531031 p16_ent_943

private noncomputable def p16_sub_945 : DagTree := DagTree.split p16_ent_941 166527872069 p16_sub_944

private noncomputable def p16_sub_946 : DagTree := DagTree.split p16_sub_940 166527869509 p16_sub_945

private noncomputable def p16_sub_947 : DagTree := DagTree.split p16_sub_937 166519480899 p16_sub_946

noncomputable def p16_chunk_948 : DagTree := p16_sub_947

private noncomputable def p16_ent_949 : DagTree :=
  DagTree.entry 11947234446 73134023505 154891520032 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11951428750, opp0 := 73134089041, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11951428750, opp0 := 73134089041, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 73138217809, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 73138217809, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 73402458961, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 73402458961, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 90313892689, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 512, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 90313892689, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 8254943, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_ent_950 : DagTree :=
  DagTree.entry 11947234506 73134023445 154891520032 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11951428810, opp0 := 73134088981, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11951428810, opp0 := 73134088981, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 73138217749, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 73138217749, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 73402458901, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 73402458901, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 90313892629, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 512, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 90313892629, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 8254943, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_951 : DagTree := DagTree.split p16_ent_949 166838754478 p16_ent_950

private noncomputable def p16_ent_952 : DagTree :=
  DagTree.entry 11850248195 73503637696 155164147972 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p16_ent_953 : DagTree :=
  DagTree.entry 11850248203 73503637700 155164147984 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p16_sub_954 : DagTree := DagTree.split p16_ent_952 167014396167 p16_ent_953

private noncomputable def p16_sub_955 : DagTree := DagTree.split p16_sub_951 166838754538 p16_sub_954

private noncomputable def p16_ent_956 : DagTree :=
  DagTree.entry 11850248199 73503703232 155164213512 []

private noncomputable def p16_ent_957 : DagTree :=
  DagTree.entry 12118683654 73235267777 155164213512 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 73235268033, next0 := 155164214280, footprint := 34, threats := ⟨3221225664, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 73235268033, next0 := 155164214280, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_958 : DagTree := DagTree.split p16_ent_956 167014461711 p16_ent_957

private noncomputable def p16_ent_959 : DagTree :=
  DagTree.entry 12903519507 71947002572 154660784160 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12903552275, opp0 := 71947018956, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 12903552275, opp0 := 71947018956, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p16_ent_960 : DagTree :=
  DagTree.entry 12903523603 71946998476 154660784160 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12903556371, opp0 := 71947014860, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 12903556371, opp0 := 71947014860, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p16_ent_961 : DagTree :=
  DagTree.entry 12970632467 71980552908 154761447456 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12970665235, opp0 := 71980569292, next0 := 154761496608, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 12970665235, opp0 := 71980569292, next0 := 154761496608, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_962 : DagTree := DagTree.split p16_ent_960 167564307763 p16_ent_961

private noncomputable def p16_sub_963 : DagTree := DagTree.split p16_ent_959 167564303667 p16_sub_962

private noncomputable def p16_sub_964 : DagTree := DagTree.split p16_sub_958 167282897166 p16_sub_963

private noncomputable def p16_sub_965 : DagTree := DagTree.split p16_sub_955 167014396187 p16_sub_964

noncomputable def p16_chunk_966 : DagTree := p16_sub_965

noncomputable def p16_node_967 : DagTree := DagTree.split p16_chunk_948 166838148540 p16_chunk_966

noncomputable def p16_node_968 : DagTree := DagTree.split p16_node_930 166503210158 p16_node_967

private noncomputable def p16_ent_969 : DagTree :=
  DagTree.entry 13003663040 72081789184 154895714305 [(0, .toTable 0), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p16_ent_970 : DagTree :=
  DagTree.entry 13003663042 72081789185 154895714308 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13003728578, opp0 := 72081789189, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 557056, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 13003728578, opp0 := 72081789189, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 7698399, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13003663046, opp0 := 72081854721, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 622592, 4096, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 13003663046, opp0 := 72081854721, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 7632863, 794819, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13003663046, opp0 := 72350224641, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 98304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 13003663046, opp0 := 72350224641, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 8157151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13003663046, opp0 := 89261658369, next0 := 172075583496, footprint := 20, threats := ⟨50343936, 598016, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 13003663046, opp0 := 89261658369, next0 := 172075583496, footprint := 107, threats := ⟨209380442307, 7657439, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_971 : DagTree := DagTree.split p16_ent_969 167899377345 p16_ent_970

private noncomputable def p16_ent_972 : DagTree :=
  DagTree.entry 13003728576 72350224640 155164215297 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13003728578, opp0 := 72350224641, next0 := 155164215300, footprint := 33, threats := ⟨3221225475, 32768, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 13003728578, opp0 := 72350224641, next0 := 155164215300, footprint := 94, threats := ⟨206209560768, 8222687, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150442682048, opp0 := 89530093824, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 4194304, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 150442682048, opp0 := 89530093824, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 4061151, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_973 : DagTree :=
  DagTree.entry 13272098496 72081854720 155164215297 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13272098498, opp0 := 72081854721, next0 := 155164215300, footprint := 33, threats := ⟨3221225475, 32768, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 13272098498, opp0 := 72081854721, next0 := 155164215300, footprint := 94, threats := ⟨206209560768, 8222687, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150711051968, opp0 := 89261723904, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 150711051968, opp0 := 89261723904, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_974 : DagTree := DagTree.split p16_ent_972 168167943873 p16_ent_973

private noncomputable def p16_sub_975 : DagTree := DagTree.split p16_sub_971 167899377350 p16_sub_974

private noncomputable def p16_ent_976 : DagTree :=
  DagTree.entry 14076878856 71004327943 154891468880 [(0, .toTable 1), (2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (3, .toTable 5), (4, .toTable 3), (5, .toTable 3), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p16_ent_977 : DagTree :=
  DagTree.entry 14076878920 71004327959 154891468960 []

private noncomputable def p16_sub_978 : DagTree := DagTree.split p16_ent_976 168968347736 p16_ent_977

private noncomputable def p16_ent_979 : DagTree :=
  DagTree.entry 14076878852 71272763395 155159904328 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p16_ent_980 : DagTree :=
  DagTree.entry 14076878868 71272763403 155159904352 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (3, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p16_ent_981 : DagTree :=
  DagTree.entry 14076878860 71276957699 155164098640 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 71276957715, next0 := 155164115040, footprint := 34, threats := ⟨3221225664, 2130432, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 71276957715, next0 := 155164115040, footprint := 93, threats := ⟨206209560579, 6125023, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88456826883, next0 := 172343984208, footprint := 3, threats := ⟨195, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88456826883, next0 := 172343984208, footprint := 124, threats := ⟨209430786048, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p16_sub_982 : DagTree := DagTree.split p16_ent_980 169236783220 p16_ent_981

private noncomputable def p16_sub_983 : DagTree := DagTree.split p16_ent_979 169236783180 p16_sub_982

private noncomputable def p16_sub_984 : DagTree := DagTree.split p16_sub_978 168968347880 p16_sub_983

private noncomputable def p16_sub_985 : DagTree := DagTree.split p16_sub_975 168436313793 p16_sub_984

noncomputable def p16_chunk_986 : DagTree := p16_sub_985

private noncomputable def p16_ent_987 : DagTree :=
  DagTree.entry 14076895252 71276957707 155164115040 [(2, .toTable 2), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_988 : DagTree :=
  DagTree.entry 14076960788 71276990475 155164213344 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_989 : DagTree := DagTree.split p16_ent_987 169241010292 p16_ent_988

private noncomputable def p16_ent_990 : DagTree :=
  DagTree.entry 14081073160 71272763399 155164098640 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 71272763415, next0 := 155164115040, footprint := 34, threats := ⟨3221225664, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 71272763415, next0 := 155164115040, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 88452632583, next0 := 172343984208, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 88452632583, next0 := 172343984208, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p16_ent_991 : DagTree :=
  DagTree.entry 15033721921 69793780610 154637764612 [(5, .toTable 4)]

private noncomputable def p16_sub_992 : DagTree := DagTree.split p16_ent_990 169245171800 p16_ent_991

private noncomputable def p16_sub_993 : DagTree := DagTree.split p16_sub_989 169241174132 p16_sub_992

private noncomputable def p16_ent_994 : DagTree :=
  DagTree.entry 15033721921 69793846144 154637830146 [(5, .toTable 4)]

private noncomputable def p16_ent_995 : DagTree :=
  DagTree.entry 15033721923 69795943296 154639927300 [(5, .toTable 4)]

private noncomputable def p16_sub_996 : DagTree := DagTree.split p16_ent_994 169671552067 p16_ent_995

private noncomputable def p16_ent_997 : DagTree :=
  DagTree.entry 15033787458 69795877761 154639927300 [(5, .toTable 4)]

private noncomputable def p16_ent_998 : DagTree :=
  DagTree.entry 15033721923 69800072064 154644056068 [(5, .toTable 4)]

private noncomputable def p16_ent_999 : DagTree :=
  DagTree.entry 15037916225 69795877762 154644056068 [(5, .toTable 4)]

private noncomputable def p16_sub_1000 : DagTree := DagTree.split p16_ent_998 169677777991 p16_ent_999

private noncomputable def p16_sub_1001 : DagTree := DagTree.split p16_ent_997 169673714758 p16_sub_1000

private noncomputable def p16_sub_1002 : DagTree := DagTree.split p16_sub_996 169673649223 p16_sub_1001

private noncomputable def p16_sub_1003 : DagTree := DagTree.split p16_sub_993 169671486533 p16_sub_1002

noncomputable def p16_chunk_1004 : DagTree := p16_sub_1003

noncomputable def p16_node_1005 : DagTree := DagTree.split p16_chunk_986 169240977500 p16_chunk_1004

private noncomputable def p16_ent_1006 : DagTree :=
  DagTree.entry 15037916225 69795943296 154644121602 [(5, .toTable 4)]

private noncomputable def p16_ent_1007 : DagTree :=
  DagTree.entry 15054685376 69795951360 154660898817 [(5, .toTable 4)]

private noncomputable def p16_sub_1008 : DagTree := DagTree.split p16_ent_1006 169682037827 p16_ent_1007

private noncomputable def p16_ent_1009 : DagTree :=
  DagTree.entry 15054750912 69795885827 154660898820 [(5, .toTable 4)]

private noncomputable def p16_ent_1010 : DagTree :=
  DagTree.entry 3260290432 98803647040 171874199553 [(0, .toTable 4), (2, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 4)]

private noncomputable def p16_sub_1011 : DagTree := DagTree.split p16_ent_1009 169715649732 p16_ent_1010

private noncomputable def p16_sub_1012 : DagTree := DagTree.split p16_sub_1008 169715584193 p16_sub_1011

private noncomputable def p16_ent_1013 : DagTree :=
  DagTree.entry 3260306816 98803655232 171874224129 []

private noncomputable def p16_ent_1014 : DagTree :=
  DagTree.entry 3327399296 98803647041 171941308418 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 98803647043, next0 := 172075526148, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 98803647043, next0 := 172075526148, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 236242600513, next0 := 309514479618, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 236242600513, next0 := 309514479618, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1015 : DagTree := DagTree.split p16_ent_1013 175134530945 p16_ent_1014

private noncomputable def p16_ent_1016 : DagTree :=
  DagTree.entry 3293844366 98971419713 172075526160 []

private noncomputable def p16_ent_1017 : DagTree :=
  DagTree.entry 3293852566 98971419721 172075534368 []

private noncomputable def p16_ent_1018 : DagTree :=
  DagTree.entry 3595834752 98937864769 172343961602 [(0, .toMirror 6), (6, .toTable 0)]

private noncomputable def p16_sub_1019 : DagTree := DagTree.split p16_ent_1017 175369386934 p16_ent_1018

private noncomputable def p16_sub_1020 : DagTree := DagTree.split p16_ent_1016 175369370526 p16_sub_1019

private noncomputable def p16_sub_1021 : DagTree := DagTree.split p16_sub_1015 175268707714 p16_sub_1020

private noncomputable def p16_sub_1022 : DagTree := DagTree.split p16_sub_1012 175134489985 p16_sub_1021

noncomputable def p16_chunk_1023 : DagTree := p16_sub_1022

private noncomputable def p16_ent_1024 : DagTree :=
  DagTree.entry 4399050830 97862041729 172071354640 []

private noncomputable def p16_ent_1025 : DagTree :=
  DagTree.entry 4399083606 97862041737 172071387424 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2)]

private noncomputable def p16_sub_1026 : DagTree := DagTree.split p16_ent_1024 176470405470 p16_ent_1025

private noncomputable def p16_ent_1027 : DagTree :=
  DagTree.entry 4399083732 97862041611 172071387424 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2)]

private noncomputable def p16_ent_1028 : DagTree :=
  DagTree.entry 4399084118 97862041993 172071388192 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 97862043017, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 786688, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 97862043017, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 7468767, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1029 : DagTree := DagTree.split p16_ent_1027 176470471156 p16_ent_1028

private noncomputable def p16_sub_1030 : DagTree := DagTree.split p16_sub_1026 176470471030 p16_sub_1029

private noncomputable def p16_ent_1031 : DagTree :=
  DagTree.entry 4399084244 97862041867 172071388192 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 97862042891, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 786688, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 97862042891, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 7468767, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1032 : DagTree :=
  DagTree.entry 4399145045 97862045706 172071452832 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 1)]

private noncomputable def p16_sub_1033 : DagTree := DagTree.split p16_ent_1031 176470472436 p16_ent_1032

private noncomputable def p16_ent_1034 : DagTree :=
  DagTree.entry 4399145111 97866240072 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145623, opp0 := 97866240328, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399145623, opp0 := 97866240328, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098583, opp0 := 98134675528, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098583, opp0 := 98134675528, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1035 : DagTree :=
  DagTree.entry 4399145173 97866240010 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145685, opp0 := 97866240266, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399145685, opp0 := 97866240266, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098645, opp0 := 98134675466, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098645, opp0 := 98134675466, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1036 : DagTree :=
  DagTree.entry 4399149142 97866236041 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 97866236297, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 97866236297, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102614, opp0 := 98134671497, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102614, opp0 := 98134671497, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1037 : DagTree := DagTree.split p16_ent_1035 176474792437 p16_ent_1036

private noncomputable def p16_sub_1038 : DagTree := DagTree.split p16_ent_1034 176474792375 p16_sub_1037

private noncomputable def p16_sub_1039 : DagTree := DagTree.split p16_sub_1033 176470597877 p16_sub_1038

private noncomputable def p16_sub_1040 : DagTree := DagTree.split p16_sub_1030 176470472310 p16_sub_1039

noncomputable def p16_chunk_1041 : DagTree := p16_sub_1040

noncomputable def p16_node_1042 : DagTree := DagTree.split p16_chunk_1023 175939796354 p16_chunk_1041

noncomputable def p16_node_1043 : DagTree := DagTree.split p16_node_1005 169681972293 p16_node_1042

noncomputable def p16_node_1044 : DagTree := DagTree.split p16_node_968 167732079923 p16_node_1043

private noncomputable def p16_ent_1045 : DagTree :=
  DagTree.entry 4399149268 97866235915 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 97866236171, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 97866236171, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102740, opp0 := 98134671371, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102740, opp0 := 98134671371, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1046 : DagTree :=
  DagTree.entry 4403277910 97862107273 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403278422, opp0 := 97862107529, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403278422, opp0 := 97862107529, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1047 : DagTree := DagTree.split p16_ent_1045 176474796532 p16_ent_1046

private noncomputable def p16_ent_1048 : DagTree :=
  DagTree.entry 4403278036 97862107147 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403278548, opp0 := 97862107403, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403278548, opp0 := 97862107403, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842231508, opp0 := 98130542603, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842231508, opp0 := 98130542603, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1049 : DagTree :=
  DagTree.entry 4403310678 97862074505 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403311190, opp0 := 97862074761, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403311190, opp0 := 97862074761, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842264150, opp0 := 98130509961, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842264150, opp0 := 98130509961, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1050 : DagTree := DagTree.split p16_ent_1048 176478925300 p16_ent_1049

private noncomputable def p16_sub_1051 : DagTree := DagTree.split p16_sub_1047 176478925174 p16_sub_1050

private noncomputable def p16_ent_1052 : DagTree :=
  DagTree.entry 4403310804 97862074379 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403311316, opp0 := 97862074635, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403311316, opp0 := 97862074635, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842264276, opp0 := 98130509835, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842264276, opp0 := 98130509835, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1053 : DagTree :=
  DagTree.entry 4403339287 97862045896 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339799, opp0 := 97862046152, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403339799, opp0 := 97862046152, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1054 : DagTree := DagTree.split p16_ent_1052 176478958068 p16_ent_1053

private noncomputable def p16_ent_1055 : DagTree :=
  DagTree.entry 4403339349 97862045834 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339861, opp0 := 97862046090, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403339861, opp0 := 97862046090, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292821, opp0 := 98130481290, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292821, opp0 := 98130481290, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1056 : DagTree :=
  DagTree.entry 4403339413 97862045770 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339925, opp0 := 97862046026, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403339925, opp0 := 97862046026, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292885, opp0 := 98130481226, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292885, opp0 := 98130481226, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1057 : DagTree := DagTree.split p16_ent_1055 176478986613 p16_ent_1056

private noncomputable def p16_sub_1058 : DagTree := DagTree.split p16_sub_1054 176478986551 p16_sub_1057

private noncomputable def p16_sub_1059 : DagTree := DagTree.split p16_sub_1051 176478957942 p16_sub_1058

noncomputable def p16_chunk_1060 : DagTree := p16_sub_1059

private noncomputable def p16_ent_1061 : DagTree :=
  DagTree.entry 4403339461 97862045722 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339973, opp0 := 97862045978, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403339973, opp0 := 97862045978, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292933, opp0 := 98130481178, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292933, opp0 := 98130481178, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1062 : DagTree :=
  DagTree.entry 4403343444 97862041739 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403343956, opp0 := 97862041995, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403343956, opp0 := 97862041995, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842296916, opp0 := 98130477195, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842296916, opp0 := 98130477195, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1063 : DagTree := DagTree.split p16_ent_1061 176478986725 p16_ent_1062

private noncomputable def p16_ent_1064 : DagTree :=
  DagTree.entry 4399145173 98130481162 172339888416 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145685, opp0 := 98130481418, next0 := 172339889184, footprint := 10, threats := ⟨786624, 266304, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399145685, opp0 := 98130481418, next0 := 172339889184, footprint := 117, threats := ⟨209429999619, 7989151, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098645, opp0 := 98134675466, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098645, opp0 := 98134675466, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1065 : DagTree :=
  DagTree.entry 4399149142 98130477193 172339888416 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 98130477449, next0 := 172339889184, footprint := 10, threats := ⟨786624, 262144, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399149654, opp0 := 98130477449, next0 := 172339889184, footprint := 117, threats := ⟨209429999619, 7993311, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102614, opp0 := 98134671497, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102614, opp0 := 98134671497, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1066 : DagTree := DagTree.split p16_ent_1064 176739033589 p16_ent_1065

private noncomputable def p16_sub_1067 : DagTree := DagTree.split p16_sub_1063 176478990708 p16_sub_1066

private noncomputable def p16_ent_1068 : DagTree :=
  DagTree.entry 4399149268 98130477067 172339888416 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 98130477323, next0 := 172339889184, footprint := 10, threats := ⟨786624, 262144, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399149780, opp0 := 98130477323, next0 := 172339889184, footprint := 117, threats := ⟨209429999619, 7993311, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102740, opp0 := 98134671371, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102740, opp0 := 98134671371, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1069 : DagTree :=
  DagTree.entry 4530720919 97998905416 172339888416 [(3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_sub_1070 : DagTree := DagTree.split p16_ent_1068 176739037684 p16_ent_1069

private noncomputable def p16_ent_1071 : DagTree :=
  DagTree.entry 6464742592 95565648640 171840653313 [(0, .toTable 2), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464775360, opp0 := 95565665024, next0 := 171840702465, footprint := 5, threats := ⟨12291, 33288, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6464775360, opp0 := 95565665024, next0 := 171840702465, footprint := 122, threats := ⟨209430773952, 8222167, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 2)]

private noncomputable def p16_ent_1072 : DagTree :=
  DagTree.entry 6464758976 95565648641 171840669698 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 95565648643, next0 := 171840702468, footprint := 5, threats := ⟨12291, 8, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 95565648643, next0 := 171840702468, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 233004602113, next0 := 309279655938, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 233004602113, next0 := 309279655938, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1073 : DagTree :=
  DagTree.entry 6464816321 95565689600 171840768002 [(0, .toMirror 6), (6, .toTable 0)]

private noncomputable def p16_sub_1074 : DagTree := DagTree.split p16_ent_1072 178305428674 p16_ent_1073

private noncomputable def p16_sub_1075 : DagTree := DagTree.split p16_ent_1071 178305395905 p16_sub_1074

private noncomputable def p16_sub_1076 : DagTree := DagTree.split p16_sub_1070 176870609335 p16_sub_1075

private noncomputable def p16_sub_1077 : DagTree := DagTree.split p16_sub_1067 176739037558 p16_sub_1076

noncomputable def p16_chunk_1078 : DagTree := p16_sub_1077

noncomputable def p16_node_1079 : DagTree := DagTree.split p16_chunk_1060 176478986677 p16_chunk_1078

private noncomputable def p16_ent_1080 : DagTree :=
  DagTree.entry 6464824512 95565681409 171840768002 [(0, .toMirror 6), (6, .toTable 0)]

private noncomputable def p16_ent_1081 : DagTree :=
  DagTree.entry 6531851456 95599203072 171941316609 []

private noncomputable def p16_sub_1082 : DagTree := DagTree.split p16_ent_1080 178305592514 p16_ent_1081

private noncomputable def p16_ent_1083 : DagTree :=
  DagTree.entry 6546563085 95714627586 172071452752 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563149, opp0 := 95714627602, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 331776, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563149, opp0 := 95714627602, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 7923679, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 95714627650, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 331840, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6546563101, opp0 := 95714627650, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 7923615, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6814998541, opp0 := 95718821890, next0 := 172344082512, footprint := 3, threats := ⟨195, 16, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6814998541, opp0 := 95718821890, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 95983063042, next0 := 172344082512, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6550757389, opp0 := 95983063042, next0 := 172344082512, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1084 : DagTree :=
  DagTree.entry 6546563157 95714627594 172071452832 [(1, .toTable 3), (3, .toTable 4), (4, .toTable 3)]

private noncomputable def p16_sub_1085 : DagTree := DagTree.split p16_ent_1083 178618015837 p16_ent_1084

private noncomputable def p16_sub_1086 : DagTree := DagTree.split p16_sub_1082 178473168065 p16_sub_1085

private noncomputable def p16_ent_1087 : DagTree :=
  DagTree.entry 6550753436 95714631747 172075647264 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_1088 : DagTree :=
  DagTree.entry 6550757399 95714627784 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757911, opp0 := 95714628040, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6550757911, opp0 := 95714628040, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1089 : DagTree := DagTree.split p16_ent_1087 178626400700 p16_ent_1088

private noncomputable def p16_ent_1090 : DagTree :=
  DagTree.entry 6550757461 95714627722 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550757973, opp0 := 95714627978, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6550757973, opp0 := 95714627978, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710933, opp0 := 95983063178, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710933, opp0 := 95983063178, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1091 : DagTree :=
  DagTree.entry 6550757525 95714627658 172075647264 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6550758037, opp0 := 95714627914, next0 := 172075648032, footprint := 18, threats := ⟨50331840, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6550758037, opp0 := 95714627914, next0 := 172075648032, footprint := 109, threats := ⟨209380454403, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710997, opp0 := 95983063114, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710997, opp0 := 95983063114, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1092 : DagTree :=
  DagTree.entry 6550757461 95983063050 172344082592 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143989710933, opp0 := 95983063178, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 143989710933, opp0 := 95983063178, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1093 : DagTree := DagTree.split p16_ent_1091 178626404789 p16_ent_1092

private noncomputable def p16_sub_1094 : DagTree := DagTree.split p16_ent_1090 178626404725 p16_sub_1093

private noncomputable def p16_sub_1095 : DagTree := DagTree.split p16_sub_1089 178626404663 p16_sub_1094

private noncomputable def p16_sub_1096 : DagTree := DagTree.split p16_sub_1086 178618015989 p16_sub_1095

noncomputable def p16_chunk_1097 : DagTree := p16_sub_1096

private noncomputable def p16_ent_1098 : DagTree :=
  DagTree.entry 6814998551 95718821960 172344082592 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 144253952023, opp0 := 95718822088, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 144253952023, opp0 := 95718822088, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1099 : DagTree :=
  DagTree.entry 6814998613 95718821898 172344082592 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 144253952085, opp0 := 95718822026, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 144253952085, opp0 := 95718822026, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1100 : DagTree := DagTree.split p16_ent_1098 179159081143 p16_ent_1099

private noncomputable def p16_ent_1101 : DagTree :=
  DagTree.entry 7551070849 94579982656 171941315586 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p16_ent_1102 : DagTree :=
  DagTree.entry 7555256471 94978449480 172343968032 [(1, .toTable 1), (6, .toTable 1)]

private noncomputable def p16_sub_1103 : DagTree := DagTree.split p16_ent_1101 179492386435 p16_ent_1102

private noncomputable def p16_sub_1104 : DagTree := DagTree.split p16_sub_1100 179159081205 p16_sub_1103

private noncomputable def p16_ent_1105 : DagTree :=
  DagTree.entry 7555256983 94978449736 172343968800 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_1106 : DagTree :=
  DagTree.entry 7819497623 94714208328 172343968032 [(1, .toTable 1), (6, .toTable 1)]

private noncomputable def p16_sub_1107 : DagTree := DagTree.split p16_ent_1105 179899225783 p16_ent_1106

private noncomputable def p16_ent_1108 : DagTree :=
  DagTree.entry 7819498135 94714208584 172343968800 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_1109 : DagTree :=
  DagTree.entry 7823691783 94710014024 172343967888 [(0, .toTable 6), (1, .toTable 0), (6, .toTable 0)]

private noncomputable def p16_ent_1110 : DagTree :=
  DagTree.entry 7823691799 94710014152 172343968032 [(1, .toTable 1), (6, .toTable 1)]

private noncomputable def p16_sub_1111 : DagTree := DagTree.split p16_ent_1109 180167659671 p16_ent_1110

private noncomputable def p16_sub_1112 : DagTree := DagTree.split p16_ent_1108 180163466935 p16_sub_1111

private noncomputable def p16_sub_1113 : DagTree := DagTree.split p16_sub_1107 180163465655 p16_sub_1112

private noncomputable def p16_sub_1114 : DagTree := DagTree.split p16_sub_1104 179899224503 p16_sub_1113

noncomputable def p16_chunk_1115 : DagTree := p16_sub_1114

noncomputable def p16_node_1116 : DagTree := DagTree.split p16_chunk_1097 178894840053 p16_chunk_1115

noncomputable def p16_node_1117 : DagTree := DagTree.split p16_node_1079 178305584323 p16_node_1116

private noncomputable def p16_ent_1118 : DagTree :=
  DagTree.entry 7823692311 94710014408 172343968800 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p16_ent_1119 : DagTree :=
  DagTree.entry 7953740288 94579982784 172343985153 [(2, .toTable 2)]

private noncomputable def p16_sub_1120 : DagTree := DagTree.split p16_ent_1118 180167661111 p16_ent_1119

private noncomputable def p16_ent_1121 : DagTree :=
  DagTree.entry 7953805824 94580015552 172344083457 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953805826, opp0 := 94580015553, next0 := 172344083460, footprint := 3, threats := ⟨195, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 7953805826, opp0 := 94580015553, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145392759296, opp0 := 94580016576, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 145392759296, opp0 := 94580016576, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953806848, opp0 := 232018969024, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7953806848, opp0 := 232018969024, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1122 : DagTree :=
  DagTree.entry 8590733404 93416587267 171817582752 [(4, .toTable 1)]

private noncomputable def p16_sub_1123 : DagTree := DagTree.split p16_ent_1121 180297889281 p16_ent_1122

private noncomputable def p16_sub_1124 : DagTree := DagTree.split p16_sub_1120 180297725441 p16_sub_1123

private noncomputable def p16_ent_1125 : DagTree :=
  DagTree.entry 8593367069 93416099842 171819728992 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 93416165378, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 93416165378, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 93420294146, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 93420294146, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (6, .toTable 1)]

private noncomputable def p16_ent_1126 : DagTree :=
  DagTree.entry 8595980379 93417680900 171823923360 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980635, opp0 := 93417681028, next0 := 171823923744, footprint := 20, threats := ⟨50343936, 512, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595980635, opp0 := 93417681028, next0 := 171823923744, footprint := 107, threats := ⟨209380442307, 8254943, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 230856634372, next0 := 309279654048, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 230856634372, next0 := 309279654048, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1127 : DagTree := DagTree.split p16_ent_1125 180413096061 p16_ent_1126

private noncomputable def p16_ent_1128 : DagTree :=
  DagTree.entry 8590733532 93433364483 171834360096 []

private noncomputable def p16_ent_1129 : DagTree :=
  DagTree.entry 8624828492 93432840195 171867930768 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691937356, opp0 := 93432872963, next0 := 171935072400, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 8691937356, opp0 := 93432872963, next0 := 171935072400, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1130 : DagTree :=
  DagTree.entry 8692514909 93438652418 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 93572870146, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 93572870146, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_sub_1131 : DagTree := DagTree.split p16_ent_1129 180492759260 p16_ent_1130

private noncomputable def p16_sub_1132 : DagTree := DagTree.split p16_ent_1128 180425093628 p16_sub_1131

private noncomputable def p16_sub_1133 : DagTree := DagTree.split p16_sub_1127 180419903739 p16_sub_1132

private noncomputable def p16_sub_1134 : DagTree := DagTree.split p16_sub_1124 180408316156 p16_sub_1133

noncomputable def p16_chunk_1135 : DagTree := p16_sub_1134

private noncomputable def p16_ent_1136 : DagTree :=
  DagTree.entry 8692547659 93438619668 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 93572837396, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 93572837396, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p16_ent_1137 : DagTree :=
  DagTree.entry 8708710465 93422358528 171941331074 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147663937, opp0 := 93556576256, next0 := 309514502274, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147663937, opp0 := 93556576256, next0 := 309514502274, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1138 : DagTree := DagTree.split p16_ent_1136 180633977067 p16_ent_1137

private noncomputable def p16_ent_1139 : DagTree :=
  DagTree.entry 8708710469 93422358530 171941331080 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147663941, opp0 := 93556576258, next0 := 309514502280, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147663941, opp0 := 93556576258, next0 := 309514502280, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1140 : DagTree :=
  DagTree.entry 8708710485 93422358538 171941331104 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147663957, opp0 := 93556576266, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147663957, opp0 := 93556576266, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1141 : DagTree := DagTree.split p16_ent_1139 180650041549 p16_ent_1140

private noncomputable def p16_sub_1142 : DagTree := DagTree.split p16_sub_1138 180650041539 p16_sub_1141

private noncomputable def p16_ent_1143 : DagTree :=
  DagTree.entry 8708776001 93422391296 171941429378 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147729473, opp0 := 93556609024, next0 := 309514600578, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147729473, opp0 := 93556609024, next0 := 309514600578, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1144 : DagTree :=
  DagTree.entry 8708776005 93422391298 171941429384 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147729477, opp0 := 93556609026, next0 := 309514600584, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147729477, opp0 := 93556609026, next0 := 309514600584, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1145 : DagTree := DagTree.split p16_ent_1143 180650205379 p16_ent_1144

private noncomputable def p16_ent_1146 : DagTree :=
  DagTree.entry 8708776021 93422391306 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147729493, opp0 := 93556609034, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147729493, opp0 := 93556609034, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1147 : DagTree :=
  DagTree.entry 8708793025 93422376192 171941431298 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147746497, opp0 := 93556593920, next0 := 309514602498, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147746497, opp0 := 93556593920, next0 := 309514602498, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1148 : DagTree :=
  DagTree.entry 8708793029 93422376194 171941431304 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147746501, opp0 := 93556593922, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147746501, opp0 := 93556593922, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1149 : DagTree := DagTree.split p16_ent_1147 180650224323 p16_ent_1148

private noncomputable def p16_sub_1150 : DagTree := DagTree.split p16_ent_1146 180650205429 p16_sub_1149

private noncomputable def p16_sub_1151 : DagTree := DagTree.split p16_sub_1145 180650205389 p16_sub_1150

private noncomputable def p16_sub_1152 : DagTree := DagTree.split p16_sub_1142 180650041589 p16_sub_1151

noncomputable def p16_chunk_1153 : DagTree := p16_sub_1152

noncomputable def p16_node_1154 : DagTree := DagTree.split p16_chunk_1135 180633944317 p16_chunk_1153

private noncomputable def p16_ent_1155 : DagTree :=
  DagTree.entry 8708793030 93422376193 171941431304 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147746502, opp0 := 93556593921, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147746502, opp0 := 93556593921, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1156 : DagTree :=
  DagTree.entry 8708793045 93422376202 171941431328 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147746517, opp0 := 93556593930, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147746517, opp0 := 93556593930, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1157 : DagTree := DagTree.split p16_ent_1155 180650224334 p16_ent_1156

private noncomputable def p16_ent_1158 : DagTree :=
  DagTree.entry 8708793046 93422376201 171941431328 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147746518, opp0 := 93556593929, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147746518, opp0 := 93556593929, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1159 : DagTree :=
  DagTree.entry 8966742145 93567078466 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8966742657, opp0 := 93567078722, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8966742657, opp0 := 93567078722, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p16_sub_1160 : DagTree := DagTree.split p16_ent_1158 180650224374 p16_ent_1159

private noncomputable def p16_sub_1161 : DagTree := DagTree.split p16_sub_1157 180650224373 p16_sub_1160

private noncomputable def p16_ent_1162 : DagTree :=
  DagTree.entry 8966742153 93567078470 172344082704 []

private noncomputable def p16_ent_1163 : DagTree :=
  DagTree.entry 9765740609 92365426688 171941429378 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147204694081, opp0 := 92499644416, next0 := 309514600578, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147204694081, opp0 := 92499644416, next0 := 309514600578, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1164 : DagTree := DagTree.split p16_ent_1162 181310824857 p16_ent_1163

private noncomputable def p16_ent_1165 : DagTree :=
  DagTree.entry 9765740613 92365426690 171941429384 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147204694085, opp0 := 92499644418, next0 := 309514600584, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147204694085, opp0 := 92499644418, next0 := 309514600584, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1166 : DagTree :=
  DagTree.entry 9765740629 92365426698 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147204694101, opp0 := 92499644426, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147204694101, opp0 := 92499644426, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1167 : DagTree :=
  DagTree.entry 10791233088 91272827264 171874322433 []

private noncomputable def p16_sub_1168 : DagTree := DagTree.split p16_ent_1166 181707170037 p16_ent_1167

private noncomputable def p16_sub_1169 : DagTree := DagTree.split p16_ent_1165 181707169997 p16_sub_1168

private noncomputable def p16_sub_1170 : DagTree := DagTree.split p16_sub_1164 181707169987 p16_sub_1169

private noncomputable def p16_sub_1171 : DagTree := DagTree.split p16_sub_1161 181310824837 p16_sub_1170

noncomputable def p16_chunk_1172 : DagTree := p16_sub_1171

private noncomputable def p16_ent_1173 : DagTree :=
  DagTree.entry 10791248960 91272811392 171874322433 []

private noncomputable def p16_ent_1174 : DagTree :=
  DagTree.entry 10793861202 91270197389 171874320672 [(6, .toTable 4)]

private noncomputable def p16_sub_1175 : DagTree := DagTree.split p16_ent_1173 182665571393 p16_ent_1174

private noncomputable def p16_ent_1176 : DagTree :=
  DagTree.entry 10789061068 91337789443 171937112592 []

private noncomputable def p16_ent_1177 : DagTree :=
  DagTree.entry 10793264576 91472007681 172075534338 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 5)))]

private noncomputable def p16_sub_1178 : DagTree := DagTree.split p16_ent_1176 182726173660 p16_ent_1177

private noncomputable def p16_sub_1179 : DagTree := DagTree.split p16_sub_1175 182668181874 p16_sub_1178

private noncomputable def p16_ent_1180 : DagTree :=
  DagTree.entry 11850248199 90683506880 172344017160 []

private noncomputable def p16_ent_1181 : DagTree :=
  DagTree.entry 11850313731 90683506880 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314243, opp0 := 90683507136, next0 := 172344083460, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 11850314243, opp0 := 90683507136, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p16_sub_1182 : DagTree := DagTree.split p16_ent_1180 184194265359 p16_ent_1181

private noncomputable def p16_ent_1183 : DagTree :=
  DagTree.entry 11850313739 90683506884 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314251, opp0 := 90683507140, next0 := 172344083472, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 11850314251, opp0 := 90683507140, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_ent_1184 : DagTree :=
  DagTree.entry 12118749186 90415071425 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749698, opp0 := 90415071681, next0 := 172344083460, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 12118749698, opp0 := 90415071681, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p16_ent_1185 : DagTree :=
  DagTree.entry 12118749194 90415071429 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749706, opp0 := 90415071685, next0 := 172344083472, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 12118749706, opp0 := 90415071685, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p16_sub_1186 : DagTree := DagTree.split p16_ent_1184 184462831878 p16_ent_1185

private noncomputable def p16_sub_1187 : DagTree := DagTree.split p16_ent_1183 184194396443 p16_sub_1186

private noncomputable def p16_sub_1188 : DagTree := DagTree.split p16_sub_1182 184194396423 p16_sub_1187

private noncomputable def p16_sub_1189 : DagTree := DagTree.split p16_sub_1179 182868798914 p16_sub_1188

noncomputable def p16_chunk_1190 : DagTree := p16_sub_1189

noncomputable def p16_node_1191 : DagTree := DagTree.split p16_chunk_1172 182665555521 p16_chunk_1190

noncomputable def p16_node_1192 : DagTree := DagTree.split p16_node_1154 180650224333 p16_node_1191

noncomputable def p16_node_1193 : DagTree := DagTree.split p16_node_1117 180167659831 p16_node_1192

noncomputable def p16_node_1194 : DagTree := DagTree.split p16_node_1044 176474796406 p16_node_1193

noncomputable def p16_node_1195 : DagTree := DagTree.split p16_node_895 165680677831 p16_node_1194

noncomputable def p16_node_1196 : DagTree := DagTree.split p16_node_596 163231571382 p16_node_1195

noncomputable def part_16 : DagTree := p16_node_1196

end LeanC4PL.Exports.B7x5Draw1
