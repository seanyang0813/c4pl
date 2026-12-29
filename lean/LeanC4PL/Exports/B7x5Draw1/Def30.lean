import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p30_ent_0 : DagTree :=
  DagTree.entry 555144192028 483218444291 1108172898400 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483222638595, next0 := 1108177092768, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483222638595, next0 := 1108177092768, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483285553155, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483285553155, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 1582730072067, next0 := 2207684526240, footprint := 24, threats := ⟨51118080, 557056, 528513, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 1582730072067, next0 := 2207684526240, footprint := 103, threats := ⟨209379668163, 7698399, 270402, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1 : DagTree :=
  DagTree.entry 555144192028 483222622211 1108177076320 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144208412, opp0 := 483222622275, next0 := 1108177092768, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 555144208412, opp0 := 483222622275, next0 := 1108177092768, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483222638595, next0 := 1108177092768, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483222638595, next0 := 1108177092768, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483289731075, next0 := 1108244185248, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483289731075, next0 := 1108244185248, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 1582734249987, next0 := 2207688704160, footprint := 20, threats := ⟨50343936, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 1582734249987, next0 := 2207688704160, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_2 : DagTree := DagTree.split p30_ent_0 1663317090428 p30_ent_1

private noncomputable def p30_ent_3 : DagTree :=
  DagTree.entry 555144192028 483285536771 1108239990880 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144208412, opp0 := 483285536835, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654209, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 555144208412, opp0 := 483285536835, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601246, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483285553155, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483285553155, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483289731075, next0 := 1108244185248, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 483289731075, next0 := 1108244185248, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 1582797164547, next0 := 2207751618720, footprint := 12, threats := ⟨798720, 565378, 528385, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 555144192092, opp0 := 1582797164547, next0 := 2207751618720, footprint := 115, threats := ⟨209429987523, 7690077, 270530, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_4 : DagTree :=
  DagTree.entry 555412627484 483419754499 1108642644064 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555412643868, opp0 := 483419754563, next0 := 1108642660512, footprint := 72, threats := ⟨206159216640, 2654209, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 555412643868, opp0 := 483419754563, next0 := 1108642660512, footprint := 55, threats := ⟨3271569603, 5601246, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555412627548, opp0 := 483419770883, next0 := 1108642660512, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 555412627548, opp0 := 483419770883, next0 := 1108642660512, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555412627548, opp0 := 483423948803, next0 := 1108646838432, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 555412627548, opp0 := 483423948803, next0 := 1108646838432, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555412627548, opp0 := 1582931382275, next0 := 2208154271904, footprint := 12, threats := ⟨798720, 565378, 528385, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 555412627548, opp0 := 1582931382275, next0 := 2208154271904, footprint := 115, threats := ⟨209429987523, 7690077, 270530, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_5 : DagTree := DagTree.split p30_ent_3 1663384182908 p30_ent_4

private noncomputable def p30_sub_6 : DagTree := DagTree.split p30_sub_2 1663321268348 p30_sub_5

private noncomputable def p30_ent_7 : DagTree :=
  DagTree.entry 556199601227 482110641028 1108120504336 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 556199666763, opp0 := 482110641044, next0 := 1108120569888, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 556199666763, opp0 := 482110641044, next0 := 1108120569888, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 556199601243, opp0 := 482110706564, next0 := 1108120569888, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 556199601243, opp0 := 482110706564, next0 := 1108120569888, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 556199601243, opp0 := 1581622268804, next0 := 2207632132128, footprint := 20, threats := ⟨50343936, 33408, 528512, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 556199601243, opp0 := 1581622268804, next0 := 2207632132128, footprint := 107, threats := ⟨209380442307, 8222047, 270403, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_8 : DagTree :=
  DagTree.entry 556216893587 482112221260 1108139376928 []

private noncomputable def p30_sub_9 : DagTree := DagTree.split p30_ent_7 1664320105563 p30_ent_8

private noncomputable def p30_ent_10 : DagTree :=
  DagTree.entry 556216959123 482116415564 1108143636768 []

private noncomputable def p30_ent_11 : DagTree :=
  DagTree.entry 556221087826 482112221197 1108143571104 []

private noncomputable def p30_sub_12 : DagTree := DagTree.split p30_ent_10 1664360595891 p30_ent_11

private noncomputable def p30_sub_13 : DagTree := DagTree.split p30_sub_9 1664356270515 p30_sub_12

private noncomputable def p30_sub_14 : DagTree := DagTree.split p30_sub_6 1664055271548 p30_sub_13

noncomputable def p30_chunk_15 : DagTree := p30_sub_14

private noncomputable def p30_ent_16 : DagTree :=
  DagTree.entry 556221087891 482112286796 1108143636768 []

private noncomputable def p30_ent_17 : DagTree :=
  DagTree.entry 556221087954 482112286733 1108143636768 []

private noncomputable def p30_sub_18 : DagTree := DagTree.split p30_ent_16 1664364724659 p30_ent_17

private noncomputable def p30_ent_19 : DagTree :=
  DagTree.entry 557273863386 481093067525 1108177192992 []

private noncomputable def p30_ent_20 : DagTree :=
  DagTree.entry 557273928906 481093002005 1108177192992 []

private noncomputable def p30_sub_21 : DagTree := DagTree.split p30_ent_19 1665451056378 p30_ent_20

private noncomputable def p30_sub_22 : DagTree := DagTree.split p30_sub_18 1664364724722 p30_sub_21

private noncomputable def p30_ent_23 : DagTree :=
  DagTree.entry 552007377495 495012303240 1116829942816 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_24 : DagTree :=
  DagTree.entry 552022081757 494997696514 1116830040352 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_25 : DagTree := DagTree.split p30_ent_23 1668837320311 p30_ent_24

private noncomputable def p30_ent_26 : DagTree :=
  DagTree.entry 554052622102 492849594569 1116712478752 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 554069399318, opp0 := 492853788873, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 554069399318, opp0 := 492853788873, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 554056816406, opp0 := 510029463753, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 554056816406, opp0 := 510029463753, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 554056816406, opp0 := 1592361222345, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 554056816406, opp0 := 1592361222345, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_27 : DagTree :=
  DagTree.entry 555144192092 491808378883 1116762833056 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555211300956, opp0 := 491812573187, next0 := 1116834136224, footprint := 96, threats := ⟨209379655680, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 555211300956, opp0 := 491812573187, next0 := 1116834136224, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555148386396, opp0 := 508988248067, next0 := 1133946896544, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 555148386396, opp0 := 508988248067, next0 := 1133946896544, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555148386396, opp0 := 1591320006659, next0 := 2216278655136, footprint := 48, threats := ⟨3271557120, 1064960, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 555148386396, opp0 := 1591320006659, next0 := 2216278655136, footprint := 79, threats := ⟨206159229123, 7190495, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_28 : DagTree :=
  DagTree.entry 555144192092 491812556803 1116767010976 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555211300956, opp0 := 491812573187, next0 := 1116834136224, footprint := 96, threats := ⟨209379655680, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 555211300956, opp0 := 491812573187, next0 := 1116834136224, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144208476, opp0 := 491879665667, next0 := 1116834136224, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 555144208476, opp0 := 491879665667, next0 := 1116834136224, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144208476, opp0 := 508992425987, next0 := 1133946896544, footprint := 80, threats := ⟨206208761856, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 555144208476, opp0 := 508992425987, next0 := 1133946896544, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555144208476, opp0 := 1591324184579, next0 := 2216278655136, footprint := 48, threats := ⟨3271557120, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 555144208476, opp0 := 1591324184579, next0 := 2216278655136, footprint := 79, threats := ⟨206159229123, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_29 : DagTree := DagTree.split p30_ent_27 1671907025148 p30_ent_28

private noncomputable def p30_sub_30 : DagTree := DagTree.split p30_ent_26 1670765100854 p30_sub_29

private noncomputable def p30_sub_31 : DagTree := DagTree.split p30_sub_25 1668852122109 p30_sub_30

private noncomputable def p30_sub_32 : DagTree := DagTree.split p30_sub_22 1665451121898 p30_sub_31

noncomputable def p30_chunk_33 : DagTree := p30_sub_32

noncomputable def p30_node_34 : DagTree := DagTree.split p30_chunk_15 1664364658930 p30_chunk_33

private noncomputable def p30_ent_35 : DagTree :=
  DagTree.entry 557357244629 489800945674 1116968452384 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 574537113813, opp0 := 490069381130, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 2098176, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 574537113813, opp0 := 490069381130, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 6157279, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 557357244885, opp0 := 1589312573450, next0 := 2216480080416, footprint := 48, threats := ⟨3271557120, 4784128, 528384, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 557357244885, opp0 := 1589312573450, next0 := 2216480080416, footprint := 79, threats := ⟨206159229123, 3471327, 270531, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_36 : DagTree :=
  DagTree.entry 557357244630 489800945673 1116968452384 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 574537113814, opp0 := 490069381129, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 2098176, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 574537113814, opp0 := 490069381129, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 6157279, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 557357244886, opp0 := 1589312573449, next0 := 2216480080416, footprint := 48, threats := ⟨3271557120, 4784128, 528384, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 557357244886, opp0 := 1589312573449, next0 := 2216480080416, footprint := 79, threats := ⟨206159229123, 3471327, 270531, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_37 : DagTree := DagTree.split p30_ent_35 1674325697013 p30_ent_36

private noncomputable def p30_ent_38 : DagTree :=
  DagTree.entry 558347589398 488554627273 1116712478752 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558364366614, opp0 := 488558821577, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558364366614, opp0 := 488558821577, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 488571404489, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 488571404489, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 505734496457, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 505734496457, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 1588066255049, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 1588066255049, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_39 : DagTree :=
  DagTree.entry 558347703438 488554636113 1116712601632 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558364480654, opp0 := 488558830417, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558364480654, opp0 := 488558830417, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351897742, opp0 := 505734505297, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558351897742, opp0 := 505734505297, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351897742, opp0 := 1588066263889, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558351897742, opp0 := 1588066263889, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_40 : DagTree := DagTree.split p30_ent_38 1675060068150 p30_ent_39

private noncomputable def p30_sub_41 : DagTree := DagTree.split p30_sub_37 1674325697014 p30_sub_40

private noncomputable def p30_ent_42 : DagTree :=
  DagTree.entry 558351779606 488554627273 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558368556822, opp0 := 488554631369, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558368556822, opp0 := 488554631369, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 488571404489, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 488571404489, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 505734496457, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 505734496457, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 1588066255049, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558351783702, opp0 := 1588066255049, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_43 : DagTree :=
  DagTree.entry 558351779610 488554627269 1116716668960 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783706, opp0 := 488571404485, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558351783706, opp0 := 488571404485, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783706, opp0 := 505734496453, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558351783706, opp0 := 505734496453, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558351783706, opp0 := 1588066255045, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558351783706, opp0 := 1588066255045, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_44 : DagTree := DagTree.split p30_ent_42 1675068448566 p30_ent_43

private noncomputable def p30_ent_45 : DagTree :=
  DagTree.entry 558351794267 488554672132 1116716728480 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558368571483, opp0 := 488554737668, next0 := 1116733571232, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558368571483, opp0 := 488554737668, next0 := 1116733571232, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558368571483, opp0 := 505734541316, next0 := 1133913374880, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 558368571483, opp0 := 505734541316, next0 := 1133913374880, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558368571483, opp0 := 1588066299908, next0 := 2216245133472, footprint := 36, threats := ⟨3221237760, 32768, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 558368571483, opp0 := 1588066299908, next0 := 2216245133472, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_46 : DagTree :=
  DagTree.entry 558380626010 488569831429 1116760719520 [(2, .toTable 4), (3, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p30_ent_47 : DagTree :=
  DagTree.entry 558380626012 488569831427 1116760719520 [(2, .toTable 4), (3, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p30_sub_48 : DagTree := DagTree.split p30_ent_46 1675141345530 p30_ent_47

private noncomputable def p30_sub_49 : DagTree := DagTree.split p30_ent_45 1675068522747 p30_sub_48

private noncomputable def p30_sub_50 : DagTree := DagTree.split p30_sub_44 1675068448570 p30_sub_49

private noncomputable def p30_sub_51 : DagTree := DagTree.split p30_sub_41 1675060305070 p30_sub_50

noncomputable def p30_chunk_52 : DagTree := p30_sub_51

private noncomputable def p30_ent_53 : DagTree :=
  DagTree.entry 558380626638 488569848081 1116760736800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735502, opp0 := 488569849105, next0 := 1116827846688, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558447735502, opp0 := 488569849105, next0 := 1116827846688, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735502, opp0 := 505749717265, next0 := 1134007714848, footprint := 66, threats := ⟨206158430400, 512, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 558447735502, opp0 := 505749717265, next0 := 1134007714848, footprint := 61, threats := ⟨3272355843, 8254943, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735502, opp0 := 1588081475857, next0 := 2216339473440, footprint := 34, threats := ⟨3221225664, 33280, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 558447735502, opp0 := 1588081475857, next0 := 2216339473440, footprint := 93, threats := ⟨206209560579, 8222175, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_54 : DagTree :=
  DagTree.entry 558380626650 488569848069 1116760736800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735514, opp0 := 488569849093, next0 := 1116827846688, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558447735514, opp0 := 488569849093, next0 := 1116827846688, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735514, opp0 := 505749717253, next0 := 1134007714848, footprint := 66, threats := ⟨206158430400, 512, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 558447735514, opp0 := 505749717253, next0 := 1134007714848, footprint := 61, threats := ⟨3272355843, 8254943, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735514, opp0 := 1588081475845, next0 := 2216339473440, footprint := 34, threats := ⟨3221225664, 33280, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 558447735514, opp0 := 1588081475845, next0 := 2216339473440, footprint := 93, threats := ⟨206209560579, 8222175, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_55 : DagTree := DagTree.split p30_ent_53 1675141363438 p30_ent_54

private noncomputable def p30_ent_56 : DagTree :=
  DagTree.entry 558380626652 488569848067 1116760736800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735516, opp0 := 488569849091, next0 := 1116827846688, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558447735516, opp0 := 488569849091, next0 := 1116827846688, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735516, opp0 := 505749717251, next0 := 1134007714848, footprint := 66, threats := ⟨206158430400, 512, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 558447735516, opp0 := 505749717251, next0 := 1134007714848, footprint := 61, threats := ⟨3272355843, 8254943, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447735516, opp0 := 1588081475843, next0 := 2216339473440, footprint := 34, threats := ⟨3221225664, 33280, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 558447735516, opp0 := 1588081475843, next0 := 2216339473440, footprint := 93, threats := ⟨206209560579, 8222175, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_57 : DagTree :=
  DagTree.entry 558380627662 488569880849 1116760770592 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447736526, opp0 := 488569946385, next0 := 1116827944992, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558447736526, opp0 := 488569946385, next0 := 1116827944992, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447736526, opp0 := 505749750033, next0 := 1134007748640, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 558447736526, opp0 := 505749750033, next0 := 1134007748640, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447736526, opp0 := 1588081508625, next0 := 2216339507232, footprint := 36, threats := ⟨3221237760, 32768, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 558447736526, opp0 := 1588081508625, next0 := 2216339507232, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_58 : DagTree := DagTree.split p30_ent_56 1675141363452 p30_ent_57

private noncomputable def p30_sub_59 : DagTree := DagTree.split p30_sub_55 1675141363450 p30_sub_58

private noncomputable def p30_ent_60 : DagTree :=
  DagTree.entry 558380627674 488569880837 1116760770592 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447736538, opp0 := 488569946373, next0 := 1116827944992, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558447736538, opp0 := 488569946373, next0 := 1116827944992, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447736538, opp0 := 505749750021, next0 := 1134007748640, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 558447736538, opp0 := 505749750021, next0 := 1134007748640, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447736538, opp0 := 1588081508613, next0 := 2216339507232, footprint := 36, threats := ⟨3221237760, 32768, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 558447736538, opp0 := 1588081508613, next0 := 2216339507232, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_61 : DagTree :=
  DagTree.entry 558380658902 488569913353 1116760834336 [(1, .toTable 1), (3, .toTable 4), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p30_sub_62 : DagTree := DagTree.split p30_ent_60 1675141398266 p30_ent_61

private noncomputable def p30_ent_63 : DagTree :=
  DagTree.entry 558380659414 488569913609 1116760835104 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447768278, opp0 := 488569914633, next0 := 1116827944992, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558447768278, opp0 := 488569914633, next0 := 1116827944992, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_64 : DagTree :=
  DagTree.entry 558382723150 488569847937 1116762833168 []

private noncomputable def p30_ent_65 : DagTree :=
  DagTree.entry 558382723150 488569880577 1116762865808 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p30_sub_66 : DagTree := DagTree.split p30_ent_64 1675145556318 p30_ent_65

private noncomputable def p30_sub_67 : DagTree := DagTree.split p30_ent_63 1675141494518 p30_sub_66

private noncomputable def p30_sub_68 : DagTree := DagTree.split p30_sub_62 1675141493238 p30_sub_67

private noncomputable def p30_sub_69 : DagTree := DagTree.split p30_sub_59 1675141398254 p30_sub_68

noncomputable def p30_chunk_70 : DagTree := p30_sub_69

noncomputable def p30_node_71 : DagTree := DagTree.split p30_chunk_52 1675141345532 p30_chunk_70

noncomputable def p30_node_72 : DagTree := DagTree.split p30_node_34 1671911203068 p30_node_71

private noncomputable def p30_ent_73 : DagTree :=
  DagTree.entry 558382723150 488574042113 1116767027344 [(0, .toTable 2)]

private noncomputable def p30_ent_74 : DagTree :=
  DagTree.entry 558382755918 488574042129 1116767060128 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p30_sub_75 : DagTree := DagTree.split p30_ent_73 1675149750494 p30_ent_74

private noncomputable def p30_ent_76 : DagTree :=
  DagTree.entry 558386917462 488569847945 1116767027488 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898545238, opp0 := 505749717129, next0 := 2233458524448, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898545238, opp0 := 505749717129, next0 := 2233458524448, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566786646, opp0 := 1588081475721, next0 := 2233458524448, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566786646, opp0 := 1588081475721, next0 := 2233458524448, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_77 : DagTree :=
  DagTree.entry 558386917588 488569847819 1116767027488 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898545364, opp0 := 505749717003, next0 := 2233458524448, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898545364, opp0 := 505749717003, next0 := 2233458524448, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566786772, opp0 := 1588081475595, next0 := 2233458524448, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566786772, opp0 := 1588081475595, next0 := 2233458524448, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_78 : DagTree := DagTree.split p30_ent_76 1675153944950 p30_ent_77

private noncomputable def p30_sub_79 : DagTree := DagTree.split p30_sub_75 1675149816046 p30_sub_78

private noncomputable def p30_ent_80 : DagTree :=
  DagTree.entry 558386917462 488569880585 1116767060128 [(1, .toTable 2), (2, .toTable 5), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p30_ent_81 : DagTree :=
  DagTree.entry 558386917590 488569946121 1116767125792 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898545366, opp0 := 505749815305, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898545366, opp0 := 505749815305, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566786774, opp0 := 1588081573897, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566786774, opp0 := 1588081573897, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_82 : DagTree := DagTree.split p30_ent_80 1675153977590 p30_ent_81

private noncomputable def p30_ent_83 : DagTree :=
  DagTree.entry 558386982998 488569880713 1116767125792 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898610774, opp0 := 505749749897, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898610774, opp0 := 505749749897, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566852182, opp0 := 1588081508489, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566852182, opp0 := 1588081508489, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_84 : DagTree :=
  DagTree.entry 558386983124 488569880587 1116767125792 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898610900, opp0 := 505749749771, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898610900, opp0 := 505749749771, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566852308, opp0 := 1588081508363, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566852308, opp0 := 1588081508363, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_85 : DagTree := DagTree.split p30_ent_83 1675154108790 p30_ent_84

private noncomputable def p30_sub_86 : DagTree := DagTree.split p30_sub_82 1675154043382 p30_sub_85

private noncomputable def p30_sub_87 : DagTree := DagTree.split p30_sub_79 1675153945076 p30_sub_86

noncomputable def p30_chunk_88 : DagTree := p30_sub_87

private noncomputable def p30_ent_89 : DagTree :=
  DagTree.entry 558387015764 488569847947 1116767125792 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898643540, opp0 := 505749717131, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898643540, opp0 := 505749717131, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566884948, opp0 := 1588081475723, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566884948, opp0 := 1588081475723, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_90 : DagTree :=
  DagTree.entry 558399488732 488620167427 1116829918240 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_sub_91 : DagTree := DagTree.split p30_ent_89 1675154141556 p30_ent_90

private noncomputable def p30_ent_92 : DagTree :=
  DagTree.entry 558399512598 488620167177 1116829941856 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_93 : DagTree :=
  DagTree.entry 558399512602 488620167173 1116829941856 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_sub_94 : DagTree := DagTree.split p30_ent_92 1675229454454 p30_ent_93

private noncomputable def p30_sub_95 : DagTree := DagTree.split p30_sub_91 1675229406972 p30_sub_94

private noncomputable def p30_ent_96 : DagTree :=
  DagTree.entry 558399513238 488620167497 1116829942816 []

private noncomputable def p30_ent_97 : DagTree :=
  DagTree.entry 558447734874 488569847813 1116827844768 [(4, .toTable 1)]

private noncomputable def p30_sub_98 : DagTree := DagTree.split p30_ent_96 1675229456054 p30_ent_97

private noncomputable def p30_ent_99 : DagTree :=
  DagTree.entry 558447734876 488569847811 1116827844768 [(4, .toTable 1)]

private noncomputable def p30_ent_100 : DagTree :=
  DagTree.entry 558447734874 488571928581 1116829925536 [(4, .toTable 3)]

private noncomputable def p30_ent_101 : DagTree :=
  DagTree.entry 558447734876 488571928579 1116829925536 [(4, .toTable 3)]

private noncomputable def p30_sub_102 : DagTree := DagTree.split p30_ent_100 1675277660410 p30_ent_101

private noncomputable def p30_sub_103 : DagTree := DagTree.split p30_ent_99 1675275579644 p30_sub_102

private noncomputable def p30_sub_104 : DagTree := DagTree.split p30_sub_98 1675275579642 p30_sub_103

private noncomputable def p30_sub_105 : DagTree := DagTree.split p30_sub_95 1675229454458 p30_sub_104

noncomputable def p30_chunk_106 : DagTree := p30_sub_105

noncomputable def p30_node_107 : DagTree := DagTree.split p30_chunk_88 1675154108916 p30_chunk_106

private noncomputable def p30_ent_108 : DagTree :=
  DagTree.entry 558447735502 488571945233 1116829942816 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_109 : DagTree :=
  DagTree.entry 558447735514 488571945221 1116829942816 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_110 : DagTree := DagTree.split p30_ent_108 1675277678318 p30_ent_109

private noncomputable def p30_ent_111 : DagTree :=
  DagTree.entry 558447735516 488571945219 1116829942816 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_112 : DagTree :=
  DagTree.entry 558447736526 488571978001 1116829976608 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_113 : DagTree := DagTree.split p30_ent_111 1675277678332 p30_ent_112

private noncomputable def p30_sub_114 : DagTree := DagTree.split p30_sub_110 1675277678330 p30_sub_113

private noncomputable def p30_ent_115 : DagTree :=
  DagTree.entry 558447736538 488571977989 1116829976608 [(4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_116 : DagTree :=
  DagTree.entry 558447767766 488572010505 1116830040352 [(4, .toTable 3)]

private noncomputable def p30_sub_117 : DagTree := DagTree.split p30_ent_115 1675277713146 p30_ent_116

private noncomputable def p30_ent_118 : DagTree :=
  DagTree.entry 558447734862 488704065537 1116962062480 [(0, .toTable 1)]

private noncomputable def p30_ent_119 : DagTree :=
  DagTree.entry 558447734990 488704065553 1116962062624 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p30_ent_120 : DagTree :=
  DagTree.entry 558447735002 488704065541 1116962062624 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p30_sub_121 : DagTree := DagTree.split p30_ent_119 1675409797614 p30_ent_120

private noncomputable def p30_sub_122 : DagTree := DagTree.split p30_ent_118 1675409797342 p30_sub_121

private noncomputable def p30_sub_123 : DagTree := DagTree.split p30_sub_117 1675277808118 p30_sub_122

private noncomputable def p30_sub_124 : DagTree := DagTree.split p30_sub_114 1675277713134 p30_sub_123

noncomputable def p30_chunk_125 : DagTree := p30_sub_124

private noncomputable def p30_ent_126 : DagTree :=
  DagTree.entry 558447735004 488704065539 1116962062624 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p30_ent_127 : DagTree :=
  DagTree.entry 558451929178 488706146309 1116968337568 [(2, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558451945562, opp0 := 488974581765, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558451945562, opp0 := 488974581765, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558451945562, opp0 := 505886015493, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558451945562, opp0 := 505886015493, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558451945562, opp0 := 1588217774085, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 557056, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558451945562, opp0 := 1588217774085, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 7698399, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_128 : DagTree := DagTree.split p30_ent_126 1675409797628 p30_ent_127

private noncomputable def p30_ent_129 : DagTree :=
  DagTree.entry 558451929180 488706146307 1116968337568 [(2, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558451945564, opp0 := 488974581763, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558451945564, opp0 := 488974581763, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558451945564, opp0 := 505886015491, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558451945564, opp0 := 505886015491, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558451945564, opp0 := 1588217774083, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 557056, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558451945564, opp0 := 1588217774083, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 7698399, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_130 : DagTree :=
  DagTree.entry 558451929306 488706162693 1116968354080 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_131 : DagTree := DagTree.split p30_ent_129 1675420266748 p30_ent_130

private noncomputable def p30_sub_132 : DagTree := DagTree.split p30_sub_128 1675420266746 p30_sub_131

private noncomputable def p30_ent_133 : DagTree :=
  DagTree.entry 558451929308 488706162691 1116968354080 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_134 : DagTree :=
  DagTree.entry 558451929294 488706195457 1116968386832 []

private noncomputable def p30_sub_135 : DagTree := DagTree.split p30_ent_133 1675420283388 p30_ent_134

private noncomputable def p30_ent_136 : DagTree :=
  DagTree.entry 558451962070 488706228233 1116968452384 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_137 : DagTree :=
  DagTree.entry 558454022173 488704069634 1116968353888 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558454022237, opp0 := 488972505090, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 558454022237, opp0 := 488972505090, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558454022237, opp0 := 505883938818, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558454022237, opp0 := 505883938818, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558454022237, opp0 := 1588215697410, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558454022237, opp0 := 1588215697410, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_138 : DagTree :=
  DagTree.entry 558451929294 488974598145 1117236789520 []

private noncomputable def p30_sub_139 : DagTree := DagTree.split p30_ent_137 1675422376061 p30_ent_138

private noncomputable def p30_sub_140 : DagTree := DagTree.split p30_ent_136 1675420414454 p30_sub_139

private noncomputable def p30_sub_141 : DagTree := DagTree.split p30_sub_135 1675420316126 p30_sub_140

private noncomputable def p30_sub_142 : DagTree := DagTree.split p30_sub_132 1675420283386 p30_sub_141

noncomputable def p30_chunk_143 : DagTree := p30_sub_142

noncomputable def p30_node_144 : DagTree := DagTree.split p30_chunk_125 1675409797626 p30_chunk_143

noncomputable def p30_node_145 : DagTree := DagTree.split p30_node_107 1675277660412 p30_node_144

noncomputable def p30_node_146 : DagTree := DagTree.split p30_node_72 1675145588958 p30_node_145

private noncomputable def p30_ent_147 : DagTree :=
  DagTree.entry 560513474634 486443388933 1116767125648 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p30_ent_148 : DagTree :=
  DagTree.entry 560516124813 486440739666 1116767126560 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_149 : DagTree := DagTree.split p30_ent_147 1677280600282 p30_ent_148

private noncomputable def p30_ent_150 : DagTree :=
  DagTree.entry 560528151254 486491563273 1116829976608 [(2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toExpr 4 (C4Expr.staticThreat (.safePairs 133317))), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_151 : DagTree :=
  DagTree.entry 560528151258 486491563269 1116829976608 [(2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toExpr 4 (C4Expr.staticThreat (.safePairs 133317))), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_152 : DagTree := DagTree.split p30_ent_150 1677358127862 p30_ent_151

private noncomputable def p30_sub_153 : DagTree := DagTree.split p30_sub_149 1677283251373 p30_sub_152

private noncomputable def p30_ent_154 : DagTree :=
  DagTree.entry 560544907485 486474870786 1116830040352 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_155 : DagTree :=
  DagTree.entry 560679125207 486479065096 1116968452384 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 577858994391, opp0 := 486747500552, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 1024, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 577858994391, opp0 := 486747500552, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 8254431, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 560679125463, opp0 := 1585990692872, next0 := 2216480080416, footprint := 48, threats := ⟨3271557120, 4792320, 528384, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 560679125463, opp0 := 1585990692872, next0 := 2216480080416, footprint := 79, threats := ⟨206159229123, 3463135, 270531, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_156 : DagTree := DagTree.split p30_ent_154 1677374947837 p30_ent_155

private noncomputable def p30_ent_157 : DagTree :=
  DagTree.entry 560679125213 486479065090 1116968452384 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 577858994397, opp0 := 486747500546, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 1026, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 577858994397, opp0 := 486747500546, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 8254429, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 560679125469, opp0 := 1585990692866, next0 := 2216480080416, footprint := 48, threats := ⟨3271557120, 4792320, 528384, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 560679125469, opp0 := 1585990692866, next0 := 2216480080416, footprint := 79, threats := ⟨206159229123, 3463135, 270531, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_158 : DagTree :=
  DagTree.entry 561568286108 485350703683 1116729251872 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 561572480412, opp0 := 502530572867, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 561572480412, opp0 := 502530572867, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 561572480412, opp0 := 1584862331459, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 565760, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 561572480412, opp0 := 1584862331459, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 7689695, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_159 : DagTree := DagTree.split p30_ent_157 1677647577597 p30_ent_158

private noncomputable def p30_sub_160 : DagTree := DagTree.split p30_sub_156 1677647577591 p30_sub_159

private noncomputable def p30_sub_161 : DagTree := DagTree.split p30_sub_153 1677358127866 p30_sub_160

noncomputable def p30_chunk_162 : DagTree := p30_sub_161

private noncomputable def p30_ent_163 : DagTree :=
  DagTree.entry 561568290204 485354897987 1116733450272 []

private noncomputable def p30_ent_164 : DagTree :=
  DagTree.entry 561568290204 485384258115 1116762810400 []

private noncomputable def p30_sub_165 : DagTree := DagTree.split p30_ent_163 1678301740476 p30_ent_164

private noncomputable def p30_ent_166 : DagTree :=
  DagTree.entry 561568896202 485383774997 1116762933280 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p30_ent_167 : DagTree :=
  DagTree.entry 561568830682 485387969285 1116767062048 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p30_sub_168 : DagTree := DagTree.split p30_ent_166 1678331829482 p30_ent_167

private noncomputable def p30_sub_169 : DagTree := DagTree.split p30_sub_165 1678331100604 p30_sub_168

private noncomputable def p30_ent_170 : DagTree :=
  DagTree.entry 562659333395 484263854796 1116733450272 []

private noncomputable def p30_ent_171 : DagTree :=
  DagTree.entry 558380642394 505749700613 1133940605088 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447751258, opp0 := 505749733381, next0 := 1134007746720, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 558447751258, opp0 := 505749733381, next0 := 1134007746720, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_172 : DagTree := DagTree.split p30_ent_170 1679392783667 p30_ent_171

private noncomputable def p30_ent_173 : DagTree :=
  DagTree.entry 558380642396 505749700611 1133940605088 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447751260, opp0 := 505749733379, next0 := 1134007746720, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 558447751260, opp0 := 505749733379, next0 := 1134007746720, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_174 : DagTree :=
  DagTree.entry 558382723150 505749716993 1133942702224 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558386917454, opp0 := 505749717009, next0 := 1133946896544, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 558386917454, opp0 := 505749717009, next0 := 1133946896544, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_175 : DagTree :=
  DagTree.entry 558386982998 505749749769 1133946994848 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1657898610774, opp0 := 505749749897, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1657898610774, opp0 := 505749749897, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558386983126, opp0 := 1605261377545, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 558386983126, opp0 := 1605261377545, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_176 : DagTree := DagTree.split p30_ent_174 1692325425374 p30_ent_175

private noncomputable def p30_sub_177 : DagTree := DagTree.split p30_ent_173 1692321247484 p30_sub_176

private noncomputable def p30_sub_178 : DagTree := DagTree.split p30_sub_172 1692321247482 p30_sub_177

private noncomputable def p30_sub_179 : DagTree := DagTree.split p30_sub_169 1678335892730 p30_sub_178

noncomputable def p30_chunk_180 : DagTree := p30_sub_179

noncomputable def p30_node_181 : DagTree := DagTree.split p30_chunk_162 1678297537980 p30_chunk_180

private noncomputable def p30_ent_182 : DagTree :=
  DagTree.entry 558451929294 505886031873 1134148223248 []

private noncomputable def p30_ent_183 : DagTree :=
  DagTree.entry 562659341587 501443723980 1133913327648 []

private noncomputable def p30_sub_184 : DagTree := DagTree.split p30_ent_182 1692600152542 p30_ent_183

private noncomputable def p30_ent_185 : DagTree :=
  DagTree.entry 568050593868 496086073347 1133946929296 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568050659404, opp0 := 496086073363, next0 := 1133946994848, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 568050659404, opp0 := 496086073363, next0 := 1133946994848, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568050593884, opp0 := 496086138883, next0 := 1133946994848, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 568050593884, opp0 := 496086138883, next0 := 1133946994848, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568117702732, opp0 := 1595597701123, next0 := 2233525665936, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 568117702732, opp0 := 1595597701123, next0 := 2233525665936, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_186 : DagTree :=
  DagTree.entry 568050659412 496086073355 1133946994848 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1667562287188, opp0 := 496086073483, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1667562287188, opp0 := 496086073483, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p30_sub_187 : DagTree := DagTree.split p30_ent_185 1701997523164 p30_ent_186

private noncomputable def p30_sub_188 : DagTree := DagTree.split p30_sub_184 1696572669235 p30_sub_187

private noncomputable def p30_ent_189 : DagTree :=
  DagTree.entry 568096202780 496103329795 1134009794656 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568100397084, opp0 := 496103329859, next0 := 1134013989024, footprint := 68, threats := ⟨206158442496, 0, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 568100397084, opp0 := 496103329859, next0 := 1134013989024, footprint := 59, threats := ⟨3272343747, 8255455, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568100397084, opp0 := 496103346179, next0 := 1134014005344, footprint := 66, threats := ⟨206158430400, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 568100397084, opp0 := 496103346179, next0 := 1134014005344, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568100397084, opp0 := 1595614957571, next0 := 2233525616736, footprint := 6, threats := ⟨12480, 0, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 568100397084, opp0 := 1595614957571, next0 := 2233525616736, footprint := 121, threats := ⟨209430773763, 8255455, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_190 : DagTree :=
  DagTree.entry 568230420508 496103346179 1134144028768 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496107540483, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496107540483, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496371781635, next0 := 1134412464288, footprint := 72, threats := ⟨206159216640, 524288, 262273, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496371781635, next0 := 1134412464288, footprint := 55, threats := ⟨3271569603, 7731167, 536642, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 1595614973955, next0 := 2233655656608, footprint := 24, threats := ⟨51118080, 1622016, 528513, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 1595614973955, next0 := 2233655656608, footprint := 103, threats := ⟨209379668163, 6633439, 270402, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_191 : DagTree := DagTree.split p30_ent_189 1702105997436 p30_ent_190

private noncomputable def p30_ent_192 : DagTree :=
  DagTree.entry 568230420508 496107524099 1134148206688 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230436892, opp0 := 496107524163, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 568230436892, opp0 := 496107524163, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496107540483, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496107540483, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496375959555, next0 := 1134416642208, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 496375959555, next0 := 1134416642208, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 1595619151875, next0 := 2233659834528, footprint := 20, threats := ⟨50343936, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 568230420572, opp0 := 1595619151875, next0 := 2233659834528, footprint := 107, threats := ⟨209380442307, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_193 : DagTree :=
  DagTree.entry 571249276179 492853789388 1133913327648 [(4, .toTable 4)]

private noncomputable def p30_ent_194 : DagTree :=
  DagTree.entry 571253466387 492849599180 1133913327648 [(4, .toTable 4)]

private noncomputable def p30_sub_195 : DagTree := DagTree.split p30_ent_193 1705162603827 p30_ent_194

private noncomputable def p30_sub_196 : DagTree := DagTree.split p30_ent_192 1702378627196 p30_sub_195

private noncomputable def p30_sub_197 : DagTree := DagTree.split p30_sub_191 1702374449276 p30_sub_196

private noncomputable def p30_sub_198 : DagTree := DagTree.split p30_sub_188 1701997654260 p30_sub_197

noncomputable def p30_chunk_199 : DagTree := p30_sub_198

private noncomputable def p30_ent_200 : DagTree :=
  DagTree.entry 571316385043 492887343820 1134013990944 []

private noncomputable def p30_ent_201 : DagTree :=
  DagTree.entry 571320575251 492883153612 1134013990944 []

private noncomputable def p30_sub_202 : DagTree := DagTree.split p30_ent_200 1705330375987 p30_ent_201

private noncomputable def p30_ent_203 : DagTree :=
  DagTree.entry 575566786646 488569946121 1133946994848 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1675078414422, opp0 := 488569946249, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1675078414422, opp0 := 488569946249, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566786774, opp0 := 1588081573897, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566786774, opp0 := 1588081573897, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_204 : DagTree :=
  DagTree.entry 579839202579 484263862988 1133913327648 []

private noncomputable def p30_sub_205 : DagTree := DagTree.split p30_ent_203 1709513781494 p30_ent_204

private noncomputable def p30_sub_206 : DagTree := DagTree.split p30_sub_202 1705334566195 p30_sub_205

private noncomputable def p30_ent_207 : DagTree :=
  DagTree.entry 579839206675 484263858892 1133913327648 [(4, .toTable 4)]

private noncomputable def p30_ent_208 : DagTree :=
  DagTree.entry 579906315539 484297413324 1134013990944 []

private noncomputable def p30_sub_209 : DagTree := DagTree.split p30_ent_207 1713752534323 p30_ent_208

private noncomputable def p30_ent_210 : DagTree :=
  DagTree.entry 618646478877 412405518402 1100862259360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618914914333, opp0 := 412405583938, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 618914914333, opp0 := 412405583938, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 412673953858, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 412673953858, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 413479260226, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 413479260226, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 1511917146178, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 1511917146178, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_211 : DagTree :=
  DagTree.entry 618531143900 415607828739 1103949234720 [(5, .toTable 5)]

private noncomputable def p30_ent_212 : DagTree :=
  DagTree.entry 618531209948 415607862531 1103949334560 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_213 : DagTree := DagTree.split p30_ent_211 1722480378620 p30_ent_212

private noncomputable def p30_sub_214 : DagTree := DagTree.split p30_ent_210 1719508738237 p30_sub_213

private noncomputable def p30_sub_215 : DagTree := DagTree.split p30_sub_209 1713920306483 p30_sub_214

private noncomputable def p30_sub_216 : DagTree := DagTree.split p30_sub_206 1713752530227 p30_sub_215

noncomputable def p30_chunk_217 : DagTree := p30_sub_216

noncomputable def p30_node_218 : DagTree := DagTree.split p30_chunk_199 1705166794035 p30_chunk_217

noncomputable def p30_node_219 : DagTree := DagTree.split p30_node_181 1692333977846 p30_node_218

private noncomputable def p30_ent_220 : DagTree :=
  DagTree.entry 618531136204 415742038275 1104083436560 [(5, .toTable 5)]

private noncomputable def p30_ent_221 : DagTree :=
  DagTree.entry 618665428426 415876297237 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_222 : DagTree := DagTree.split p30_ent_220 1722614572764 p30_ent_221

private noncomputable def p30_ent_223 : DagTree :=
  DagTree.entry 618799571660 415742039299 1104351873040 [(5, .toTable 5)]

private noncomputable def p30_ent_224 : DagTree :=
  DagTree.entry 618799571676 415742055683 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 420037022979, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 420037022979, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_225 : DagTree := DagTree.split p30_ent_223 1723151444700 p30_ent_224

private noncomputable def p30_sub_226 : DagTree := DagTree.split p30_sub_222 1723017416170 p30_sub_225

private noncomputable def p30_ent_227 : DagTree :=
  DagTree.entry 618799579868 415742047491 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389514460, opp0 := 420037014787, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627389514460, opp0 := 420037014787, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_228 : DagTree :=
  DagTree.entry 618799588044 415742039315 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389522636, opp0 := 420037006611, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627389522636, opp0 := 420037006611, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_229 : DagTree := DagTree.split p30_ent_227 1723151469308 p30_ent_228

private noncomputable def p30_ent_230 : DagTree :=
  DagTree.entry 618799637212 415742088451 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_231 : DagTree :=
  DagTree.entry 618799645404 415742080259 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_232 : DagTree :=
  DagTree.entry 618799653580 415742072083 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_233 : DagTree := DagTree.split p30_ent_231 1723151633148 p30_ent_232

private noncomputable def p30_sub_234 : DagTree := DagTree.split p30_ent_230 1723151624956 p30_sub_233

private noncomputable def p30_sub_235 : DagTree := DagTree.split p30_sub_229 1723151477484 p30_sub_234

private noncomputable def p30_sub_236 : DagTree := DagTree.split p30_sub_226 1723151461116 p30_sub_235

noncomputable def p30_chunk_237 : DagTree := p30_sub_236

private noncomputable def p30_ent_238 : DagTree :=
  DagTree.entry 618919110294 415622615369 1104351987744 []

private noncomputable def p30_ent_239 : DagTree :=
  DagTree.entry 618919191061 415622534602 1104351987744 []

private noncomputable def p30_sub_240 : DagTree := DagTree.split p30_ent_238 1723271098038 p30_ent_239

private noncomputable def p30_ent_241 : DagTree :=
  DagTree.entry 618933797068 415607828755 1104351887904 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627523731660, opp0 := 419902796051, next0 := 1117236789792, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627523731660, opp0 := 419902796051, next0 := 1117236789792, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_242 : DagTree :=
  DagTree.entry 618933797084 415607830275 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627523731676, opp0 := 419902797571, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627523731676, opp0 := 419902797571, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_243 : DagTree := DagTree.split p30_ent_241 1723285684972 p30_ent_242

private noncomputable def p30_sub_244 : DagTree := DagTree.split p30_sub_240 1723271178805 p30_sub_243

private noncomputable def p30_ent_245 : DagTree :=
  DagTree.entry 618933862620 415607863043 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_246 : DagTree :=
  DagTree.entry 618933863116 415607862547 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_247 : DagTree := DagTree.split p30_ent_245 1723285850364 p30_ent_246

private noncomputable def p30_ent_248 : DagTree :=
  DagTree.entry 618935910614 415605815049 1104351987744 []

private noncomputable def p30_ent_249 : DagTree :=
  DagTree.entry 619588178583 414953547080 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_250 : DagTree :=
  DagTree.entry 620793962525 413479260226 1104083484832 []

private noncomputable def p30_sub_251 : DagTree := DagTree.split p30_ent_249 1723940166327 p30_ent_250

private noncomputable def p30_sub_252 : DagTree := DagTree.split p30_ent_248 1723287898358 p30_sub_251

private noncomputable def p30_sub_253 : DagTree := DagTree.split p30_sub_247 1723285850860 p30_sub_252

private noncomputable def p30_sub_254 : DagTree := DagTree.split p30_sub_244 1723285686524 p30_sub_253

noncomputable def p30_chunk_255 : DagTree := p30_sub_254

noncomputable def p30_node_256 : DagTree := DagTree.split p30_chunk_237 1723151641324 p30_chunk_255

private noncomputable def p30_ent_257 : DagTree :=
  DagTree.entry 620794028061 413747695682 1104351985824 []

private noncomputable def p30_ent_258 : DagTree :=
  DagTree.entry 620798222998 413743502665 1104351987744 []

private noncomputable def p30_sub_259 : DagTree := DagTree.split p30_ent_257 1725146013885 p30_ent_258

private noncomputable def p30_ent_260 : DagTree :=
  DagTree.entry 620812862165 413728863498 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_261 : DagTree :=
  DagTree.entry 621062397981 413479325762 1104351985824 []

private noncomputable def p30_sub_262 : DagTree := DagTree.split p30_ent_260 1725164849909 p30_ent_261

private noncomputable def p30_sub_263 : DagTree := DagTree.split p30_sub_259 1725150210742 p30_sub_262

private noncomputable def p30_ent_264 : DagTree :=
  DagTree.entry 621066592918 413475132745 1104351987744 []

private noncomputable def p30_ent_265 : DagTree :=
  DagTree.entry 621066609173 413475116490 1104351987744 []

private noncomputable def p30_sub_266 : DagTree := DagTree.split p30_ent_264 1725418580662 p30_ent_265

private noncomputable def p30_ent_267 : DagTree :=
  DagTree.entry 621066610196 413475115467 1104351987744 []

private noncomputable def p30_ent_268 : DagTree :=
  DagTree.entry 621066674708 413475050955 1104351987744 []

private noncomputable def p30_ent_269 : DagTree :=
  DagTree.entry 622004105748 412537619915 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_270 : DagTree := DagTree.split p30_ent_268 1725418662452 p30_ent_269

private noncomputable def p30_sub_271 : DagTree := DagTree.split p30_ent_267 1725418597940 p30_sub_270

private noncomputable def p30_sub_272 : DagTree := DagTree.split p30_sub_266 1725418596917 p30_sub_271

private noncomputable def p30_sub_273 : DagTree := DagTree.split p30_sub_263 1725414383805 p30_sub_272

noncomputable def p30_chunk_274 : DagTree := p30_sub_273

private noncomputable def p30_ent_275 : DagTree :=
  DagTree.entry 622004105752 412537619911 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_276 : DagTree :=
  DagTree.entry 627121078492 419902796035 1116834136608 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 2 (C4Expr.staticThreat (.safePairs 129))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627121079004, opp0 := 437082665219, next0 := 1134014006304, footprint := 66, threats := ⟨206158430400, 514, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 627121079004, opp0 := 437082665219, next0 := 1134014006304, footprint := 61, threats := ⟨3272355843, 8254941, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627121079004, opp0 := 1519414423811, next0 := 2216345764896, footprint := 34, threats := ⟨3221225664, 33282, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 627121079004, opp0 := 1519414423811, next0 := 2216345764896, footprint := 93, threats := ⟨206209560579, 8222173, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_277 : DagTree := DagTree.split p30_ent_275 1726356093496 p30_ent_276

private noncomputable def p30_ent_278 : DagTree :=
  DagTree.entry 627121070796 420037005571 1116968338448 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_ent_279 : DagTree :=
  DagTree.entry 627389506252 420037006595 1117236774928 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389522636, opp0 := 420037006611, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627389522636, opp0 := 420037006611, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 420037022979, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 420037022979, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 437216875779, next0 := 1134416644128, footprint := 68, threats := ⟨206158442496, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 437216875779, next0 := 1134416644128, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 1519548634371, next0 := 2216748402720, footprint := 36, threats := ⟨3221237760, 32768, 528384, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 627389506268, opp0 := 1519548634371, next0 := 2216748402720, footprint := 91, threats := ⟨206209548483, 8222687, 270531, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_280 : DagTree := DagTree.split p30_ent_278 1744089409244 p30_ent_279

private noncomputable def p30_sub_281 : DagTree := DagTree.split p30_sub_277 1743955215100 p30_sub_280

private noncomputable def p30_ent_282 : DagTree :=
  DagTree.entry 687199772758 343600631945 1100610666784 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 5)]

private noncomputable def p30_ent_283 : DagTree :=
  DagTree.entry 687231737947 343820259332 1100862259360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687500173403, opp0 := 343820324868, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687500173403, opp0 := 343820324868, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344088694788, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344088694788, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344894001156, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344894001156, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 1443331887108, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 1443331887108, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_284 : DagTree := DagTree.split p30_ent_282 1787810439542 p30_ent_283

private noncomputable def p30_ent_285 : DagTree :=
  DagTree.entry 687231737949 343820259330 1100862259360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687500173405, opp0 := 343820324866, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687500173405, opp0 := 343820324866, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344088694786, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344088694786, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344894001154, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344894001154, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 1443331887106, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 1443331887106, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_286 : DagTree :=
  DagTree.entry 687231804059 343820259652 1100862325792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687500239515, opp0 := 343820260676, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687500239515, opp0 := 343820260676, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344088695108, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344088695108, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344894001476, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344894001476, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 1443331887428, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 1443331887428, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_287 : DagTree :=
  DagTree.entry 687262708444 344863031555 1101936002080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687262773980, opp0 := 344863032579, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687262773980, opp0 := 344863032579, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687262709468, opp0 := 344863097091, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687262709468, opp0 := 344863097091, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687262709468, opp0 := 345131467011, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 2129920, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 687262709468, opp0 := 345131467011, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687262709468, opp0 := 1444374659331, next0 := 2201447630880, footprint := 20, threats := ⟨50343936, 33024, 2, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 687262709468, opp0 := 1444374659331, next0 := 2201447630880, footprint := 107, threats := ⟨209380442307, 8222431, 798913, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_288 : DagTree := DagTree.split p30_ent_286 1788094129851 p30_ent_287

private noncomputable def p30_sub_289 : DagTree := DagTree.split p30_ent_285 1788093997309 p30_sub_288

private noncomputable def p30_sub_290 : DagTree := DagTree.split p30_sub_284 1788093997307 p30_sub_289

private noncomputable def p30_sub_291 : DagTree := DagTree.split p30_sub_281 1744626281180 p30_sub_290

noncomputable def p30_chunk_292 : DagTree := p30_sub_291

noncomputable def p30_node_293 : DagTree := DagTree.split p30_chunk_274 1726356093492 p30_chunk_292

noncomputable def p30_node_294 : DagTree := DagTree.split p30_node_256 1724877447357 p30_node_293

noncomputable def p30_node_295 : DagTree := DagTree.split p30_node_219 1722480544508 p30_node_294

noncomputable def p30_node_296 : DagTree := DagTree.split p30_node_146 1675688718814 p30_node_295

private noncomputable def p30_ent_297 : DagTree :=
  DagTree.entry 687433061020 344961066307 1102204389408 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_ent_298 : DagTree :=
  DagTree.entry 687433062028 344961065299 1102204389408 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_sub_299 : DagTree := DagTree.split p30_ent_297 1789637450428 p30_ent_298

private noncomputable def p30_ent_300 : DagTree :=
  DagTree.entry 687433062036 344961065291 1102204389408 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_ent_301 : DagTree :=
  DagTree.entry 688305496599 343820243400 1101936002080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 688305562135, opp0 := 343820244424, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 688305562135, opp0 := 343820244424, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 688305497623, opp0 := 343820308936, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 688305497623, opp0 := 343820308936, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 688305497623, opp0 := 344088678856, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 688305497623, opp0 := 344088678856, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 688305497623, opp0 := 1443331871176, next0 := 2201447630880, footprint := 20, threats := ⟨50343936, 8320, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 688305497623, opp0 := 1443331871176, next0 := 2201447630880, footprint := 107, threats := ⟨209380442307, 8247135, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_302 : DagTree := DagTree.split p30_ent_300 1789637451444 p30_ent_301

private noncomputable def p30_sub_303 : DagTree := DagTree.split p30_sub_299 1789637451436 p30_sub_302

private noncomputable def p30_ent_304 : DagTree :=
  DagTree.entry 688341648534 344052466505 1102204377120 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 692636615830, opp0 := 346199950153, next0 := 1108646828064, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 692636615830, opp0 := 346199950153, next0 := 1108646828064, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p30_ent_305 : DagTree :=
  DagTree.entry 688471671958 343922443081 1102204377120 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 692766639254, opp0 := 346069926729, next0 := 1108646828064, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 692766639254, opp0 := 346069926729, next0 := 1108646828064, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p30_sub_306 : DagTree := DagTree.split p30_ent_304 1790546025654 p30_ent_305

private noncomputable def p30_ent_307 : DagTree :=
  DagTree.entry 688506802836 343887324491 1102204389408 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_ent_308 : DagTree :=
  DagTree.entry 688506802840 343887324487 1102204389408 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_sub_309 : DagTree := DagTree.split p30_ent_307 1790711192244 p30_ent_308

private noncomputable def p30_sub_310 : DagTree := DagTree.split p30_sub_306 1790676049078 p30_sub_309

private noncomputable def p30_sub_311 : DagTree := DagTree.split p30_sub_303 1790241498679 p30_sub_310

noncomputable def p30_chunk_312 : DagTree := p30_sub_311

private noncomputable def p30_ent_313 : DagTree :=
  DagTree.entry 688605889686 343788225353 1102204377120 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 692900856982, opp0 := 345935709001, next0 := 1108646828064, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 692900856982, opp0 := 345935709001, next0 := 1108646828064, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p30_ent_314 : DagTree :=
  DagTree.entry 687236014286 347305709841 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_315 : DagTree := DagTree.split p30_ent_313 1790810266806 p30_ent_314

private noncomputable def p30_ent_316 : DagTree :=
  DagTree.entry 687236014294 347305709833 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_317 : DagTree :=
  DagTree.entry 687236014298 347305709829 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_318 : DagTree := DagTree.split p30_ent_316 1791588000502 p30_ent_317

private noncomputable def p30_sub_319 : DagTree := DagTree.split p30_sub_315 1791588000494 p30_sub_318

private noncomputable def p30_ent_320 : DagTree :=
  DagTree.entry 687248531670 347293094153 1104351887904 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 695838466262, opp0 := 351588061449, next0 := 1117236789792, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 695838466262, opp0 := 351588061449, next0 := 1117236789792, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_321 : DagTree :=
  DagTree.entry 687248597198 347293126929 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_sub_322 : DagTree := DagTree.split p30_ent_320 1791600419574 p30_ent_321

private noncomputable def p30_ent_323 : DagTree :=
  DagTree.entry 687248597206 347293126921 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_ent_324 : DagTree :=
  DagTree.entry 687248597210 347293126917 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_ent_325 : DagTree :=
  DagTree.entry 687252725966 347288998161 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_326 : DagTree := DagTree.split p30_ent_324 1791600583418 p30_ent_325

private noncomputable def p30_sub_327 : DagTree := DagTree.split p30_ent_323 1791600583414 p30_sub_326

private noncomputable def p30_sub_328 : DagTree := DagTree.split p30_sub_322 1791600583406 p30_sub_327

private noncomputable def p30_sub_329 : DagTree := DagTree.split p30_sub_319 1791588000506 p30_sub_328

noncomputable def p30_chunk_330 : DagTree := p30_sub_329

noncomputable def p30_node_331 : DagTree := DagTree.split p30_chunk_312 1790711192248 p30_chunk_330

private noncomputable def p30_ent_332 : DagTree :=
  DagTree.entry 687252725974 347288998153 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_333 : DagTree :=
  DagTree.entry 687252725978 347288998149 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_334 : DagTree := DagTree.split p30_ent_332 1791604712182 p30_ent_333

private noncomputable def p30_ent_335 : DagTree :=
  DagTree.entry 687252775644 347288950019 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_336 : DagTree :=
  DagTree.entry 687366022811 347175702852 1104351987744 []

private noncomputable def p30_sub_337 : DagTree := DagTree.split p30_ent_335 1791604763388 p30_ent_336

private noncomputable def p30_sub_338 : DagTree := DagTree.split p30_sub_334 1791604712186 p30_sub_337

private noncomputable def p30_ent_339 : DagTree :=
  DagTree.entry 687366039190 347175686473 1104351987744 []

private noncomputable def p30_ent_340 : DagTree :=
  DagTree.entry 687382749850 347158909253 1104351921184 []

private noncomputable def p30_sub_341 : DagTree := DagTree.split p30_ent_339 1791718026934 p30_ent_340

private noncomputable def p30_ent_342 : DagTree :=
  DagTree.entry 687382750870 347158974793 1104351987744 []

private noncomputable def p30_ent_343 : DagTree :=
  DagTree.entry 687382750874 347158974789 1104351987744 []

private noncomputable def p30_ent_344 : DagTree :=
  DagTree.entry 687382807758 347158917905 1104351987744 []

private noncomputable def p30_sub_345 : DagTree := DagTree.split p30_ent_343 1791734738618 p30_ent_344

private noncomputable def p30_sub_346 : DagTree := DagTree.split p30_ent_342 1791734738614 p30_sub_345

private noncomputable def p30_sub_347 : DagTree := DagTree.split p30_sub_341 1791734671034 p30_sub_346

private noncomputable def p30_sub_348 : DagTree := DagTree.split p30_sub_338 1791718010555 p30_sub_347

noncomputable def p30_chunk_349 : DagTree := p30_sub_348

private noncomputable def p30_ent_350 : DagTree :=
  DagTree.entry 687382807770 347158917893 1104351987744 []

private noncomputable def p30_ent_351 : DagTree :=
  DagTree.entry 687382814862 347158909265 1104351986208 []

private noncomputable def p30_sub_352 : DagTree := DagTree.split p30_ent_350 1791734795514 p30_ent_351

private noncomputable def p30_ent_353 : DagTree :=
  DagTree.entry 687382814870 347158909257 1104351986208 []

private noncomputable def p30_ent_354 : DagTree :=
  DagTree.entry 687382814874 347158909253 1104351986208 []

private noncomputable def p30_sub_355 : DagTree := DagTree.split p30_ent_353 1791734801078 p30_ent_354

private noncomputable def p30_sub_356 : DagTree := DagTree.split p30_sub_352 1791734801070 p30_sub_355

private noncomputable def p30_ent_357 : DagTree :=
  DagTree.entry 687382815386 347158910277 1104351987744 []

private noncomputable def p30_ent_358 : DagTree :=
  DagTree.entry 687382815894 347158909769 1104351987744 []

private noncomputable def p30_sub_359 : DagTree := DagTree.split p30_ent_357 1791734803130 p30_ent_358

private noncomputable def p30_ent_360 : DagTree :=
  DagTree.entry 687382815898 347158909765 1104351987744 []

private noncomputable def p30_ent_361 : DagTree :=
  DagTree.entry 687382816270 347158909393 1104351987744 []

private noncomputable def p30_ent_362 : DagTree :=
  DagTree.entry 687382816278 347158909385 1104351987744 []

private noncomputable def p30_sub_363 : DagTree := DagTree.split p30_ent_361 1791734804014 p30_ent_362

private noncomputable def p30_sub_364 : DagTree := DagTree.split p30_ent_360 1791734803642 p30_sub_363

private noncomputable def p30_sub_365 : DagTree := DagTree.split p30_sub_359 1791734803638 p30_sub_364

private noncomputable def p30_sub_366 : DagTree := DagTree.split p30_sub_356 1791734801082 p30_sub_365

noncomputable def p30_chunk_367 : DagTree := p30_sub_366

noncomputable def p30_node_368 : DagTree := DagTree.split p30_chunk_349 1791734795502 p30_chunk_367

noncomputable def p30_node_369 : DagTree := DagTree.split p30_node_331 1791604712174 p30_node_368

private noncomputable def p30_ent_370 : DagTree :=
  DagTree.entry 687382839510 347158886153 1104351987744 []

private noncomputable def p30_ent_371 : DagTree :=
  DagTree.entry 687382839514 347158886149 1104351987744 []

private noncomputable def p30_sub_372 : DagTree := DagTree.split p30_ent_370 1791734827254 p30_ent_371

private noncomputable def p30_ent_373 : DagTree :=
  DagTree.entry 687382839754 347158885909 1104351987744 []

private noncomputable def p30_ent_374 : DagTree :=
  DagTree.entry 687500238939 347041484804 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 696090173531, opp0 := 351336452100, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 696090173531, opp0 := 351336452100, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_375 : DagTree := DagTree.split p30_ent_373 1791734827498 p30_ent_374

private noncomputable def p30_sub_376 : DagTree := DagTree.split p30_sub_372 1791734827258 p30_sub_375

private noncomputable def p30_ent_377 : DagTree :=
  DagTree.entry 687500238941 347041484802 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 696090173533, opp0 := 351336452098, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 696090173533, opp0 := 351336452098, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_378 : DagTree :=
  DagTree.entry 687500240539 347041485124 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_379 : DagTree := DagTree.split p30_ent_377 1791852224765 p30_ent_378

private noncomputable def p30_ent_380 : DagTree :=
  DagTree.entry 687516950998 347024676361 1104351889440 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_381 : DagTree :=
  DagTree.entry 687521145052 347020482307 1104351889440 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_382 : DagTree :=
  DagTree.entry 687521194578 347020531085 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_383 : DagTree := DagTree.split p30_ent_381 1791873034492 p30_ent_382

private noncomputable def p30_sub_384 : DagTree := DagTree.split p30_ent_380 1791868840438 p30_sub_383

private noncomputable def p30_sub_385 : DagTree := DagTree.split p30_sub_379 1791852228283 p30_sub_384

private noncomputable def p30_sub_386 : DagTree := DagTree.split p30_sub_376 1791852224763 p30_sub_385

noncomputable def p30_chunk_387 : DagTree := p30_sub_386

private noncomputable def p30_ent_388 : DagTree :=
  DagTree.entry 687634457243 346907268420 1104351987744 []

private noncomputable def p30_ent_389 : DagTree :=
  DagTree.entry 687634458254 346907267409 1104351987744 []

private noncomputable def p30_sub_390 : DagTree := DagTree.split p30_ent_388 1791986444987 p30_ent_389

private noncomputable def p30_ent_391 : DagTree :=
  DagTree.entry 687634458266 346907267397 1104351987744 []

private noncomputable def p30_ent_392 : DagTree :=
  DagTree.entry 687651250702 346890474961 1104351987744 []

private noncomputable def p30_sub_393 : DagTree := DagTree.split p30_ent_391 1791986446010 p30_ent_392

private noncomputable def p30_sub_394 : DagTree := DagTree.split p30_sub_390 1791986445998 p30_sub_393

private noncomputable def p30_ent_395 : DagTree :=
  DagTree.entry 688305562135 345833510344 1103949334560 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_ent_396 : DagTree :=
  DagTree.entry 688322256920 345946722311 1104079241312 [(5, .toTable 5)]

private noncomputable def p30_sub_397 : DagTree := DagTree.split p30_ent_395 1792254896695 p30_ent_396

private noncomputable def p30_ent_398 : DagTree :=
  DagTree.entry 688573997591 345967728072 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_399 : DagTree :=
  DagTree.entry 689393926871 344745145608 1103949334560 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 697983861463, opp0 := 349040112904, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 697983861463, opp0 := 349040112904, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_400 : DagTree :=
  DagTree.entry 689379287131 345162436612 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 697969221723, opp0 := 349457403908, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 697969221723, opp0 := 349457403908, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_401 : DagTree := DagTree.split p30_ent_399 1793343261431 p30_ent_400

private noncomputable def p30_sub_402 : DagTree := DagTree.split p30_ent_398 1792925985335 p30_sub_401

private noncomputable def p30_sub_403 : DagTree := DagTree.split p30_sub_397 1792401498232 p30_sub_402

private noncomputable def p30_sub_404 : DagTree := DagTree.split p30_sub_394 1792003238446 p30_sub_403

noncomputable def p30_chunk_405 : DagTree := p30_sub_404

noncomputable def p30_node_406 : DagTree := DagTree.split p30_chunk_387 1791873182322 p30_chunk_405

private noncomputable def p30_ent_407 : DagTree :=
  DagTree.entry 689379287133 345162436610 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 697969221725, opp0 := 349457403906, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 697969221725, opp0 := 349457403906, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_408 : DagTree :=
  DagTree.entry 689379288731 345162436932 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_sub_409 : DagTree := DagTree.split p30_ent_407 1793731272957 p30_ent_408

private noncomputable def p30_ent_410 : DagTree :=
  DagTree.entry 689381332686 345160392977 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_411 : DagTree :=
  DagTree.entry 689381332694 345160392969 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_412 : DagTree := DagTree.split p30_ent_410 1793733320430 p30_ent_411

private noncomputable def p30_sub_413 : DagTree := DagTree.split p30_sub_409 1793731276475 p30_sub_412

private noncomputable def p30_ent_414 : DagTree :=
  DagTree.entry 689381397143 345160328520 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_415 : DagTree :=
  DagTree.entry 689381398218 345160327445 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_416 : DagTree := DagTree.split p30_ent_414 1793733384887 p30_ent_415

private noncomputable def p30_ent_417 : DagTree :=
  DagTree.entry 689383432398 345158291729 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_418 : DagTree :=
  DagTree.entry 689383432406 345158291721 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_419 : DagTree :=
  DagTree.entry 689383432410 345158291717 1104351986208 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_420 : DagTree := DagTree.split p30_ent_418 1793735418614 p30_ent_419

private noncomputable def p30_sub_421 : DagTree := DagTree.split p30_ent_417 1793735418606 p30_sub_420

private noncomputable def p30_sub_422 : DagTree := DagTree.split p30_sub_416 1793733385962 p30_sub_421

private noncomputable def p30_sub_423 : DagTree := DagTree.split p30_sub_413 1793733320438 p30_sub_422

noncomputable def p30_chunk_424 : DagTree := p30_sub_423

private noncomputable def p30_ent_425 : DagTree :=
  DagTree.entry 689398121175 345143604488 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_426 : DagTree :=
  DagTree.entry 689410192092 345131467011 1104351921184 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 689410257628, opp0 := 345131468035, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 689410257628, opp0 := 345131468035, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 689410193116, opp0 := 345131532547, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 689410193116, opp0 := 345131532547, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 689410193116, opp0 := 1444643094787, next0 := 2203863549984, footprint := 36, threats := ⟨3221237760, 4292608, 8194, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 689410193116, opp0 := 1444643094787, next0 := 2203863549984, footprint := 91, threats := ⟨206209548483, 3962847, 790721, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_427 : DagTree := DagTree.split p30_ent_425 1793750108919 p30_ent_426

private noncomputable def p30_ent_428 : DagTree :=
  DagTree.entry 689513505435 345028220228 1104351987744 []

private noncomputable def p30_ent_429 : DagTree :=
  DagTree.entry 689513506446 345028219217 1104351987744 []

private noncomputable def p30_sub_430 : DagTree := DagTree.split p30_ent_428 1793865493179 p30_ent_429

private noncomputable def p30_sub_431 : DagTree := DagTree.split p30_sub_427 1793762113276 p30_sub_430

private noncomputable def p30_ent_432 : DagTree :=
  DagTree.entry 689513521294 345028202833 1104351986208 []

private noncomputable def p30_ent_433 : DagTree :=
  DagTree.entry 689513521814 345028203849 1104351987744 []

private noncomputable def p30_sub_434 : DagTree := DagTree.split p30_ent_432 1793865507502 p30_ent_433

private noncomputable def p30_ent_435 : DagTree :=
  DagTree.entry 689528226508 345013499155 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_ent_436 : DagTree :=
  DagTree.entry 689530323146 345011402517 1104351987744 []

private noncomputable def p30_ent_437 : DagTree :=
  DagTree.entry 689647657051 344894066692 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 698237591643, opp0 := 349189033988, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 698237591643, opp0 := 349189033988, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_438 : DagTree := DagTree.split p30_ent_436 1793882310890 p30_ent_437

private noncomputable def p30_sub_439 : DagTree := DagTree.split p30_ent_435 1793880214252 p30_sub_438

private noncomputable def p30_sub_440 : DagTree := DagTree.split p30_sub_434 1793865509558 p30_sub_439

private noncomputable def p30_sub_441 : DagTree := DagTree.split p30_sub_431 1793865494190 p30_sub_440

noncomputable def p30_chunk_442 : DagTree := p30_sub_441

noncomputable def p30_node_443 : DagTree := DagTree.split p30_chunk_424 1793735418618 p30_chunk_442

noncomputable def p30_node_444 : DagTree := DagTree.split p30_node_406 1793731272955 p30_node_443

noncomputable def p30_node_445 : DagTree := DagTree.split p30_node_369 1791734804022 p30_node_444

private noncomputable def p30_ent_446 : DagTree :=
  DagTree.entry 689647657053 344894066690 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 698237591645, opp0 := 349189033986, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 698237591645, opp0 := 349189033986, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_447 : DagTree :=
  DagTree.entry 689647723163 344894002500 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_448 : DagTree := DagTree.split p30_ent_446 1793999642877 p30_ent_447

private noncomputable def p30_ent_449 : DagTree :=
  DagTree.entry 689649766423 344891957320 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 698239701015, opp0 := 349186924616, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 698239701015, opp0 := 349186924616, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_450 : DagTree :=
  DagTree.entry 689662362327 344879363336 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_451 : DagTree := DagTree.split p30_ent_449 1794001752247 p30_ent_450

private noncomputable def p30_sub_452 : DagTree := DagTree.split p30_sub_448 1793999710907 p30_sub_451

private noncomputable def p30_ent_453 : DagTree :=
  DagTree.entry 689666556629 344875169034 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_454 : DagTree :=
  DagTree.entry 689781876378 344759849285 1104351987744 []

private noncomputable def p30_sub_455 : DagTree := DagTree.split p30_ent_453 1794018544373 p30_ent_454

private noncomputable def p30_ent_456 : DagTree :=
  DagTree.entry 689781940878 344759784785 1104351987744 []

private noncomputable def p30_ent_457 : DagTree :=
  DagTree.entry 689796595916 344745128211 1104351986208 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 698386530508, opp0 := 349040095507, next0 := 1117236888096, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 698386530508, opp0 := 349040095507, next0 := 1117236888096, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_458 : DagTree := DagTree.split p30_ent_456 1794133928622 p30_ent_457

private noncomputable def p30_sub_459 : DagTree := DagTree.split p30_sub_455 1794133864122 p30_sub_458

private noncomputable def p30_sub_460 : DagTree := DagTree.split p30_sub_452 1794014350071 p30_sub_459

noncomputable def p30_chunk_461 : DagTree := p30_sub_460

private noncomputable def p30_ent_462 : DagTree :=
  DagTree.entry 689798676694 344743048969 1104351987744 []

private noncomputable def p30_ent_463 : DagTree :=
  DagTree.entry 689798742226 344742983437 1104351987744 []

private noncomputable def p30_sub_464 : DagTree := DagTree.split p30_ent_462 1794150664438 p30_ent_463

private noncomputable def p30_ent_465 : DagTree :=
  DagTree.entry 690453045783 344088679880 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p30_ent_466 : DagTree :=
  DagTree.entry 690455081495 344086644168 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_467 : DagTree := DagTree.split p30_ent_465 1794805033527 p30_ent_466

private noncomputable def p30_sub_468 : DagTree := DagTree.split p30_sub_464 1794150729970 p30_sub_467

private noncomputable def p30_ent_469 : DagTree :=
  DagTree.entry 690455081499 344086644164 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_470 : DagTree :=
  DagTree.entry 690455082507 344086643156 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_471 : DagTree := DagTree.split p30_ent_469 1794807069243 p30_ent_470

private noncomputable def p30_ent_472 : DagTree :=
  DagTree.entry 690455082517 344086643146 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_473 : DagTree :=
  DagTree.entry 690455147019 344086578644 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_474 : DagTree :=
  DagTree.entry 690455147029 344086578634 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_475 : DagTree := DagTree.split p30_ent_473 1794807134763 p30_ent_474

private noncomputable def p30_sub_476 : DagTree := DagTree.split p30_ent_472 1794807070261 p30_sub_475

private noncomputable def p30_sub_477 : DagTree := DagTree.split p30_sub_471 1794807070251 p30_sub_476

private noncomputable def p30_sub_478 : DagTree := DagTree.split p30_sub_468 1794807069239 p30_sub_477

noncomputable def p30_chunk_479 : DagTree := p30_sub_478

noncomputable def p30_node_480 : DagTree := DagTree.split p30_chunk_461 1794148582124 p30_chunk_479

private noncomputable def p30_ent_481 : DagTree :=
  DagTree.entry 690455148042 344086577621 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_482 : DagTree :=
  DagTree.entry 690455148044 344086577619 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_483 : DagTree := DagTree.split p30_ent_481 1794807135786 p30_ent_482

private noncomputable def p30_ent_484 : DagTree :=
  DagTree.entry 690723516942 343818208721 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_485 : DagTree :=
  DagTree.entry 690723516950 343818208713 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_486 : DagTree := DagTree.split p30_ent_484 1795075504686 p30_ent_485

private noncomputable def p30_sub_487 : DagTree := DagTree.split p30_sub_483 1794807135788 p30_sub_486

private noncomputable def p30_ent_488 : DagTree :=
  DagTree.entry 690723516954 343818208709 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_489 : DagTree :=
  DagTree.entry 690723517962 343818207701 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_490 : DagTree := DagTree.split p30_ent_488 1795075504698 p30_ent_489

private noncomputable def p30_ent_491 : DagTree :=
  DagTree.entry 690723517972 343818207691 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_492 : DagTree :=
  DagTree.entry 690723582474 343818143189 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_493 : DagTree :=
  DagTree.entry 690723582476 343818143187 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_494 : DagTree := DagTree.split p30_ent_492 1795075570218 p30_ent_493

private noncomputable def p30_sub_495 : DagTree := DagTree.split p30_ent_491 1795075505716 p30_sub_494

private noncomputable def p30_sub_496 : DagTree := DagTree.split p30_sub_490 1795075505706 p30_sub_495

private noncomputable def p30_sub_497 : DagTree := DagTree.split p30_sub_487 1795075504694 p30_sub_496

noncomputable def p30_chunk_498 : DagTree := p30_sub_497

private noncomputable def p30_ent_499 : DagTree :=
  DagTree.entry 691495773459 346837488332 1108143523872 [(4, .toTable 4)]

private noncomputable def p30_ent_500 : DagTree :=
  DagTree.entry 691562882323 346871042764 1108244187168 []

private noncomputable def p30_sub_501 : DagTree := DagTree.split p30_ent_499 1799639297331 p30_ent_500

private noncomputable def p30_ent_502 : DagTree :=
  DagTree.entry 692569587794 345763786893 1108143636768 []

private noncomputable def p30_ent_503 : DagTree :=
  DagTree.entry 692582105235 345751269452 1108143636768 []

private noncomputable def p30_sub_504 : DagTree := DagTree.split p30_ent_502 1800713224562 p30_ent_503

private noncomputable def p30_sub_505 : DagTree := DagTree.split p30_sub_501 1799807069491 p30_sub_504

private noncomputable def p30_ent_506 : DagTree :=
  DagTree.entry 693722940691 353435124428 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 693991376147, opp0 := 353435128524, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 693991376147, opp0 := 353435128524, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 693722944787, opp0 := 353703559884, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 693722944787, opp0 := 353703559884, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 693722944787, opp0 := 370614993612, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 693722944787, opp0 := 370614993612, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 693722944787, opp0 := 1452946752204, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 693722944787, opp0 := 1452946752204, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_507 : DagTree :=
  DagTree.entry 696912191512 350241689607 1116964143200 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_sub_508 : DagTree := DagTree.split p30_ent_506 1810691267891 p30_ent_507

private noncomputable def p30_ent_509 : DagTree :=
  DagTree.entry 696912191576 350245883911 1116968337568 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 696912207960, opp0 := 350514319367, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 696912207960, opp0 := 350514319367, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 696912207960, opp0 := 367425753095, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 696912207960, opp0 := 367425753095, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 696912207960, opp0 := 1449757511687, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 696912207960, opp0 := 1449757511687, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_510 : DagTree :=
  DagTree.entry 691508360467 372594705100 1133913327648 [(4, .toTable 4)]

private noncomputable def p30_ent_511 : DagTree :=
  DagTree.entry 691575469331 372628259532 1134013990944 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 691575502099, opp0 := 372628275916, next0 := 1134014040096, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 691575502099, opp0 := 372628275916, next0 := 1134014040096, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_512 : DagTree := DagTree.split p30_ent_510 1825421688115 p30_ent_511

private noncomputable def p30_sub_513 : DagTree := DagTree.split p30_ent_509 1813880529144 p30_sub_512

private noncomputable def p30_sub_514 : DagTree := DagTree.split p30_sub_508 1813876334712 p30_sub_513

private noncomputable def p30_sub_515 : DagTree := DagTree.split p30_sub_505 1800725742003 p30_sub_514

noncomputable def p30_chunk_516 : DagTree := p30_sub_515

noncomputable def p30_node_517 : DagTree := DagTree.split p30_chunk_498 1795075570220 p30_chunk_516

noncomputable def p30_node_518 : DagTree := DagTree.split p30_node_480 1794807134773 p30_node_517

private noncomputable def p30_ent_519 : DagTree :=
  DagTree.entry 692582170771 371521007692 1133913440544 []

private noncomputable def p30_ent_520 : DagTree :=
  DagTree.entry 700098286867 364004778700 1133913327648 []

private noncomputable def p30_sub_521 : DagTree := DagTree.split p30_ent_519 1826495611315 p30_ent_520

private noncomputable def p30_ent_522 : DagTree :=
  DagTree.entry 700098290963 364004774604 1133913327648 [(4, .toTable 4)]

private noncomputable def p30_ent_523 : DagTree :=
  DagTree.entry 700165399827 364038329036 1134013990944 []

private noncomputable def p30_sub_524 : DagTree := DagTree.split p30_ent_522 1834011618611 p30_ent_523

private noncomputable def p30_sub_525 : DagTree := DagTree.split p30_sub_521 1834011614515 p30_sub_524

private noncomputable def p30_ent_526 : DagTree :=
  DagTree.entry 708675642643 355427422924 1133913327648 [(4, .toTable 4)]

private noncomputable def p30_ent_527 : DagTree :=
  DagTree.entry 708742751507 355460977356 1134013990944 []

private noncomputable def p30_sub_528 : DagTree := DagTree.split p30_ent_526 1842588970291 p30_ent_527

private noncomputable def p30_ent_529 : DagTree :=
  DagTree.entry 709749456978 354353721485 1133913440544 []

private noncomputable def p30_ent_530 : DagTree :=
  DagTree.entry 709761974419 354341204044 1133913440544 []

private noncomputable def p30_ent_531 : DagTree :=
  DagTree.entry 755951214621 275100782658 1100862259360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 756219650077, opp0 := 275100848194, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 756219650077, opp0 := 275100848194, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 275369218114, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 275369218114, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 276174524482, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 276174524482, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 1374612410434, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 755951280157, opp0 := 1374612410434, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_532 : DagTree := DagTree.split p30_ent_530 1843675414963 p30_ent_531

private noncomputable def p30_sub_533 : DagTree := DagTree.split p30_ent_529 1843662897522 p30_sub_532

private noncomputable def p30_sub_534 : DagTree := DagTree.split p30_sub_528 1842756742451 p30_sub_533

private noncomputable def p30_sub_535 : DagTree := DagTree.split p30_sub_525 1834179390771 p30_sub_534

noncomputable def p30_chunk_536 : DagTree := p30_sub_535

private noncomputable def p30_ent_537 : DagTree :=
  DagTree.entry 755970089676 278303085843 1104083437600 [(5, .toTable 5)]

private noncomputable def p30_ent_538 : DagTree :=
  DagTree.entry 755970089676 278571521283 1104351873040 [(5, .toTable 5)]

private noncomputable def p30_sub_539 : DagTree := DagTree.split p30_ent_537 1860053527276 p30_ent_538

private noncomputable def p30_ent_540 : DagTree :=
  DagTree.entry 755970089692 278571537667 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 282866504963, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 282866504963, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_541 : DagTree :=
  DagTree.entry 755970106060 278571521299 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 282866488595, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 282866488595, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_542 : DagTree := DagTree.split p30_ent_540 1860321979132 p30_ent_541

private noncomputable def p30_sub_543 : DagTree := DagTree.split p30_sub_539 1860321962716 p30_sub_542

private noncomputable def p30_ent_544 : DagTree :=
  DagTree.entry 755970155228 278571570435 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_545 : DagTree :=
  DagTree.entry 755970156236 278571569427 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_546 : DagTree := DagTree.split p30_ent_544 1860322142972 p30_ent_545

private noncomputable def p30_ent_547 : DagTree :=
  DagTree.entry 755970164428 278571561235 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_548 : DagTree :=
  DagTree.entry 755970171596 278571554067 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_549 : DagTree :=
  DagTree.entry 756238525132 278303102227 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764828459724, opp0 := 282598069523, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764828459724, opp0 := 282598069523, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_550 : DagTree := DagTree.split p30_ent_548 1860322159340 p30_ent_549

private noncomputable def p30_sub_551 : DagTree := DagTree.split p30_ent_547 1860322152172 p30_sub_550

private noncomputable def p30_sub_552 : DagTree := DagTree.split p30_sub_546 1860322143980 p30_sub_551

private noncomputable def p30_sub_553 : DagTree := DagTree.split p30_sub_543 1860321995500 p30_sub_552

noncomputable def p30_chunk_554 : DagTree := p30_sub_553

noncomputable def p30_node_555 : DagTree := DagTree.split p30_chunk_536 1856813473981 p30_chunk_554

private noncomputable def p30_ent_556 : DagTree :=
  DagTree.entry 756238533324 278303094035 1104351889440 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764828467916, opp0 := 282598061331, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764828467916, opp0 := 282598061331, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_557 : DagTree :=
  DagTree.entry 756238590668 278303134995 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_sub_558 : DagTree := DagTree.split p30_ent_556 1860590422764 p30_ent_557

private noncomputable def p30_ent_559 : DagTree :=
  DagTree.entry 756238598860 278303126803 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_560 : DagTree :=
  DagTree.entry 757022937111 277518786632 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 765612871703, opp0 := 281813753928, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 6324224, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 765612871703, opp0 := 281813753928, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 1931231, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_561 : DagTree := DagTree.split p30_ent_559 1860590586604 p30_ent_560

private noncomputable def p30_sub_562 : DagTree := DagTree.split p30_sub_558 1860590578412 p30_sub_561

private noncomputable def p30_ent_563 : DagTree :=
  DagTree.entry 758098698269 276040372290 1103949332640 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766688632861, opp0 := 280335339586, next0 := 1116834234528, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 766688632861, opp0 := 280335339586, next0 := 1116834234528, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_564 : DagTree :=
  DagTree.entry 758098698269 276174524482 1104083484832 [(5, .toTable 5)]

private noncomputable def p30_sub_565 : DagTree := DagTree.split p30_ent_563 1862048030909 p30_ent_564

private noncomputable def p30_ent_566 : DagTree :=
  DagTree.entry 758098763805 276442959938 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 280737927234, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 280737927234, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_567 : DagTree :=
  DagTree.entry 758367133725 276174590018 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766957068317, opp0 := 280469557314, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 766957068317, opp0 := 280469557314, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_568 : DagTree :=
  DagTree.entry 760232034386 278101340301 1108143636768 []

private noncomputable def p30_sub_569 : DagTree := DagTree.split p30_ent_567 1862719119549 p30_ent_568

private noncomputable def p30_sub_570 : DagTree := DagTree.split p30_ent_566 1862450749629 p30_sub_569

private noncomputable def p30_sub_571 : DagTree := DagTree.split p30_sub_565 1862182183101 p30_sub_570

private noncomputable def p30_sub_572 : DagTree := DagTree.split p30_sub_562 1861374922935 p30_sub_571

noncomputable def p30_chunk_573 : DagTree := p30_sub_572

private noncomputable def p30_ent_574 : DagTree :=
  DagTree.entry 760211046412 286691164227 1116712472720 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p30_ent_575 : DagTree :=
  DagTree.entry 760211046428 286691164355 1116712472864 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p30_sub_576 : DagTree := DagTree.split p30_ent_574 1876923519132 p30_ent_575

private noncomputable def p30_ent_577 : DagTree :=
  DagTree.entry 760211046540 286691164243 1116712472864 [(1, .toTable 3), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p30_ent_578 : DagTree :=
  DagTree.entry 760211046548 286691164235 1116712472864 [(1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p30_sub_579 : DagTree := DagTree.split p30_ent_577 1876923519404 p30_ent_578

private noncomputable def p30_sub_580 : DagTree := DagTree.split p30_sub_576 1876923519292 p30_sub_579

private noncomputable def p30_ent_581 : DagTree :=
  DagTree.entry 760211046940 286691164611 1116712473632 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_ent_582 : DagTree :=
  DagTree.entry 760211046412 286691168259 1116712476752 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 0), (3, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_sub_583 : DagTree := DagTree.split p30_ent_581 1876923520572 p30_ent_582

private noncomputable def p30_ent_584 : DagTree :=
  DagTree.entry 760211046484 286691168267 1116712476832 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823700, opp0 := 286695362571, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227823700, opp0 := 286695362571, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_ent_585 : DagTree :=
  DagTree.entry 760211046604 286691168531 1116712477216 [(1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 3)]

private noncomputable def p30_ent_586 : DagTree :=
  DagTree.entry 760211046612 286691168523 1116712477216 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p30_sub_587 : DagTree := DagTree.split p30_ent_585 1876923523820 p30_ent_586

private noncomputable def p30_sub_588 : DagTree := DagTree.split p30_ent_584 1876923523316 p30_sub_587

private noncomputable def p30_sub_589 : DagTree := DagTree.split p30_sub_583 1876923523164 p30_sub_588

private noncomputable def p30_sub_590 : DagTree := DagTree.split p30_sub_580 1876923519412 p30_sub_589

noncomputable def p30_chunk_591 : DagTree := p30_sub_590

noncomputable def p30_node_592 : DagTree := DagTree.split p30_chunk_573 1868375671154 p30_chunk_591

noncomputable def p30_node_593 : DagTree := DagTree.split p30_node_555 1860590414572 p30_node_592

noncomputable def p30_node_594 : DagTree := DagTree.split p30_node_518 1825589460275 p30_node_593

noncomputable def p30_node_595 : DagTree := DagTree.split p30_node_445 1793999642875 p30_node_594

noncomputable def p30_node_596 : DagTree := DagTree.split p30_node_296 1789198710524 p30_node_595

private noncomputable def p30_ent_597 : DagTree :=
  DagTree.entry 760211046740 286691168395 1116712477216 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823956, opp0 := 286695362699, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227823956, opp0 := 286695362699, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215241044, opp0 := 303871037579, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215241044, opp0 := 303871037579, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215241044, opp0 := 1386202796171, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215241044, opp0 := 1386202796171, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_598 : DagTree :=
  DagTree.entry 760211047316 286691169355 1116712478752 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824532, opp0 := 286695363659, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227824532, opp0 := 286695363659, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215241620, opp0 := 303871038539, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215241620, opp0 := 303871038539, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215241620, opp0 := 1386202797131, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215241620, opp0 := 1386202797131, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_599 : DagTree := DagTree.split p30_ent_597 1876923523956 p30_ent_598

private noncomputable def p30_ent_600 : DagTree :=
  DagTree.entry 760211047636 286691169035 1116712478752 [(2, .toTable 3), (3, .toTable 4), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p30_ent_601 : DagTree :=
  DagTree.entry 760211051036 286691165635 1116712478752 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227828252, opp0 := 286695359939, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227828252, opp0 := 286695359939, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215245340, opp0 := 303871034819, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215245340, opp0 := 303871034819, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215245340, opp0 := 1386202793411, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215245340, opp0 := 1386202793411, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_602 : DagTree := DagTree.split p30_ent_600 1876923526388 p30_ent_601

private noncomputable def p30_sub_603 : DagTree := DagTree.split p30_sub_599 1876923526068 p30_sub_602

private noncomputable def p30_ent_604 : DagTree :=
  DagTree.entry 760211046428 286691176451 1116712484960 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p30_ent_605 : DagTree :=
  DagTree.entry 760211046556 286691176515 1116712485152 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_sub_606 : DagTree := DagTree.split p30_ent_604 1876923531388 p30_ent_605

private noncomputable def p30_ent_607 : DagTree :=
  DagTree.entry 760211046612 286691176459 1116712485152 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_ent_608 : DagTree :=
  DagTree.entry 760211047068 286691176771 1116712485920 [(2, .toTable 2)]

private noncomputable def p30_sub_609 : DagTree := DagTree.split p30_ent_607 1876923531764 p30_ent_608

private noncomputable def p30_sub_610 : DagTree := DagTree.split p30_sub_606 1876923531708 p30_sub_609

private noncomputable def p30_sub_611 : DagTree := DagTree.split p30_sub_603 1876923529788 p30_sub_610

noncomputable def p30_chunk_612 : DagTree := p30_sub_611

private noncomputable def p30_ent_613 : DagTree :=
  DagTree.entry 760211047116 286691176723 1116712485920 [(1, .toTable 4), (2, .toTable 2), (3, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p30_ent_614 : DagTree :=
  DagTree.entry 760211047124 286691176715 1116712485920 [(2, .toTable 2)]

private noncomputable def p30_sub_615 : DagTree := DagTree.split p30_ent_613 1876923533036 p30_ent_614

private noncomputable def p30_ent_616 : DagTree :=
  DagTree.entry 760211079196 286691192835 1116712534112 [(1, .toTable 1), (2, .toTable 6), (3, .toTable 6), (5, .toTable 6), (6, .toTable 3)]

private noncomputable def p30_ent_617 : DagTree :=
  DagTree.entry 760211079324 286691192899 1116712534304 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_sub_618 : DagTree := DagTree.split p30_ent_616 1876923613308 p30_ent_617

private noncomputable def p30_sub_619 : DagTree := DagTree.split p30_sub_615 1876923533044 p30_sub_618

private noncomputable def p30_ent_620 : DagTree :=
  DagTree.entry 760211079380 286691192843 1116712534304 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_ent_621 : DagTree :=
  DagTree.entry 760211079836 286691193155 1116712535072 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_sub_622 : DagTree := DagTree.split p30_ent_620 1876923613684 p30_ent_621

private noncomputable def p30_ent_623 : DagTree :=
  DagTree.entry 760211079884 286691193107 1116712535072 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_ent_624 : DagTree :=
  DagTree.entry 760211079892 286691193099 1116712535072 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_ent_625 : DagTree :=
  DagTree.entry 760211080908 286691258643 1116712601632 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227858124, opp0 := 286695452947, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227858124, opp0 := 286695452947, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 303871127827, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 303871127827, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 1386202886419, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 1386202886419, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_626 : DagTree := DagTree.split p30_ent_624 1876923614964 p30_ent_625

private noncomputable def p30_sub_627 : DagTree := DagTree.split p30_ent_623 1876923614956 p30_sub_626

private noncomputable def p30_sub_628 : DagTree := DagTree.split p30_sub_622 1876923614908 p30_sub_627

private noncomputable def p30_sub_629 : DagTree := DagTree.split p30_sub_619 1876923613628 p30_sub_628

noncomputable def p30_chunk_630 : DagTree := p30_sub_629

noncomputable def p30_node_631 : DagTree := DagTree.split p30_chunk_612 1876923532988 p30_chunk_630

private noncomputable def p30_ent_632 : DagTree :=
  DagTree.entry 760211145420 286691194131 1116712601632 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922636, opp0 := 286695388435, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227922636, opp0 := 286695388435, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215339724, opp0 := 303871063315, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215339724, opp0 := 303871063315, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215339724, opp0 := 1386202821907, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215339724, opp0 := 1386202821907, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_633 : DagTree :=
  DagTree.entry 760211046428 286695358531 1116716667040 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823644, opp0 := 286695362627, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227823644, opp0 := 286695362627, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722674204, opp0 := 303875227715, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 98816, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1859722674204, opp0 := 303875227715, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 8156639, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777390915612, opp0 := 1386206986307, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 33280, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 777390915612, opp0 := 1386206986307, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_634 : DagTree := DagTree.split p30_ent_632 1876923747052 p30_ent_633

private noncomputable def p30_ent_635 : DagTree :=
  DagTree.entry 760211046556 286695358787 1116716667424 [(1, .toTable 4), (2, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722674332, opp0 := 303875227971, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 98816, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1859722674332, opp0 := 303875227971, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 8156639, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777390915740, opp0 := 1386206986563, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 33280, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 777390915740, opp0 := 1386206986563, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 8222175, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_636 : DagTree :=
  DagTree.entry 760211047316 286695359563 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824532, opp0 := 286695363659, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227824532, opp0 := 286695363659, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051412, opp0 := 303875228747, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211051412, opp0 := 303875228747, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051412, opp0 := 1386206987339, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211051412, opp0 := 1386206987339, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_637 : DagTree := DagTree.split p30_ent_635 1876927713980 p30_ent_636

private noncomputable def p30_sub_638 : DagTree := DagTree.split p30_sub_634 1876927713468 p30_sub_637

private noncomputable def p30_ent_639 : DagTree :=
  DagTree.entry 760211047964 286695358915 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825180, opp0 := 286695363011, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227825180, opp0 := 286695363011, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 303875228099, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 303875228099, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1386206986691, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1386206986691, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_640 : DagTree :=
  DagTree.entry 760211046476 286695362563 1116716671120 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 286695362579, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 286695362579, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toTable 1), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 303875231747, next0 := 1133913317520, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 303875231747, next0 := 1133913317520, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 1386206990339, next0 := 2216245076112, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 1386206990339, next0 := 2216245076112, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_641 : DagTree := DagTree.split p30_ent_639 1876927716924 p30_ent_640

private noncomputable def p30_ent_642 : DagTree :=
  DagTree.entry 760211046492 286695362691 1116716671264 [(1, .toTable 4), (2, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211046748, opp0 := 303875231875, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211046748, opp0 := 303875231875, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211046748, opp0 := 1386206990467, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211046748, opp0 := 1386206990467, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_643 : DagTree :=
  DagTree.entry 760211046868 286695363083 1116716672032 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824084, opp0 := 286695364107, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227824084, opp0 := 286695364107, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303875232267, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303875232267, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 1386206990859, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 1386206990859, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_644 : DagTree :=
  DagTree.entry 760211047116 286695362835 1116716672032 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 286695363859, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 286695363859, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 303875232019, next0 := 1133913318432, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 303875232019, next0 := 1133913318432, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 1386206990611, next0 := 2216245077024, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 1386206990611, next0 := 2216245077024, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_645 : DagTree := DagTree.split p30_ent_643 1876927718900 p30_ent_644

private noncomputable def p30_sub_646 : DagTree := DagTree.split p30_ent_642 1876927717756 p30_sub_645

private noncomputable def p30_sub_647 : DagTree := DagTree.split p30_sub_641 1876927717596 p30_sub_646

private noncomputable def p30_sub_648 : DagTree := DagTree.split p30_sub_638 1876927716276 p30_sub_647

noncomputable def p30_chunk_649 : DagTree := p30_sub_648

private noncomputable def p30_ent_650 : DagTree :=
  DagTree.entry 760211047124 286695362827 1116716672032 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824340, opp0 := 286695363851, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227824340, opp0 := 286695363851, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303875232011, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303875232011, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 1386206990603, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 1386206990603, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_651 : DagTree :=
  DagTree.entry 760211046604 286695370755 1116716679440 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_sub_652 : DagTree := DagTree.split p30_ent_650 1876927719156 p30_ent_651

private noncomputable def p30_ent_653 : DagTree :=
  DagTree.entry 760211046812 286695370819 1116716679712 [(2, .toTable 2)]

private noncomputable def p30_ent_654 : DagTree :=
  DagTree.entry 760211046860 286695370771 1116716679712 []

private noncomputable def p30_sub_655 : DagTree := DagTree.split p30_ent_653 1876927726524 p30_ent_654

private noncomputable def p30_sub_656 : DagTree := DagTree.split p30_sub_652 1876927726044 p30_sub_655

private noncomputable def p30_ent_657 : DagTree :=
  DagTree.entry 760211046868 286695370763 1116716679712 []

private noncomputable def p30_ent_658 : DagTree :=
  DagTree.entry 760211062876 286695370883 1116716695840 []

private noncomputable def p30_sub_659 : DagTree := DagTree.split p30_ent_657 1876927726580 p30_ent_658

private noncomputable def p30_ent_660 : DagTree :=
  DagTree.entry 760211079372 286695387139 1116716728592 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p30_ent_661 : DagTree :=
  DagTree.entry 760211079580 286695387203 1116716728864 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227856796, opp0 := 286695452739, next0 := 1116733571616, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227856796, opp0 := 286695452739, next0 := 1116733571616, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 303875256387, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 303875256387, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1386207014979, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1386207014979, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_662 : DagTree :=
  DagTree.entry 760211079628 286695387155 1116716728864 [(1, .toTable 1)]

private noncomputable def p30_sub_663 : DagTree := DagTree.split p30_ent_661 1876927808444 p30_ent_662

private noncomputable def p30_sub_664 : DagTree := DagTree.split p30_ent_660 1876927807964 p30_sub_663

private noncomputable def p30_sub_665 : DagTree := DagTree.split p30_sub_659 1876927758716 p30_sub_664

private noncomputable def p30_sub_666 : DagTree := DagTree.split p30_sub_656 1876927726572 p30_sub_665

noncomputable def p30_chunk_667 : DagTree := p30_sub_666

noncomputable def p30_node_668 : DagTree := DagTree.split p30_chunk_649 1876927719148 p30_chunk_667

noncomputable def p30_node_669 : DagTree := DagTree.split p30_node_631 1876923682540 p30_node_668

private noncomputable def p30_ent_670 : DagTree :=
  DagTree.entry 760211080652 286695387667 1116716730400 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227857868, opp0 := 286695453203, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227857868, opp0 := 286695453203, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 303875256851, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 303875256851, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 1386207015443, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 1386207015443, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_671 : DagTree :=
  DagTree.entry 760211080908 286695387411 1116716730400 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227858124, opp0 := 286695452947, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227858124, opp0 := 286695452947, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 303875256595, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 303875256595, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1386207015187, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1386207015187, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_672 : DagTree := DagTree.split p30_ent_670 1876927811052 p30_ent_671

private noncomputable def p30_ent_673 : DagTree :=
  DagTree.entry 760211079388 286695452675 1116716794144 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227856604, opp0 := 286695452931, next0 := 1116733571616, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227856604, opp0 := 286695452931, next0 := 1116733571616, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 303875321859, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6356992, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 303875321859, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1898463, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1386207080451, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 4259840, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1386207080451, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 3995615, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_674 : DagTree :=
  DagTree.entry 760215240728 286691164231 1116716667040 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_sub_675 : DagTree := DagTree.split p30_ent_673 1876927873532 p30_ent_674

private noncomputable def p30_sub_676 : DagTree := DagTree.split p30_sub_672 1876927811308 p30_sub_675

private noncomputable def p30_ent_677 : DagTree :=
  DagTree.entry 760215240844 286691164499 1116716667424 [(1, .toTable 1), (2, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726868620, opp0 := 303871033683, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 33280, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1859726868620, opp0 := 303871033683, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777395110028, opp0 := 1386202792275, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 33280, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 777395110028, opp0 := 1386202792275, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_678 : DagTree :=
  DagTree.entry 760215241868 286691165011 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232019084, opp0 := 286691169107, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760232019084, opp0 := 286691169107, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726869644, opp0 := 303871034195, next0 := 2233408165920, footprint := 20, threats := ⟨50343936, 33280, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1859726869644, opp0 := 303871034195, next0 := 2233408165920, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777395111052, opp0 := 1386202792787, next0 := 2233408165920, footprint := 20, threats := ⟨50343936, 33280, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 777395111052, opp0 := 1386202792787, next0 := 2233408165920, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_679 : DagTree := DagTree.split p30_ent_677 1876931908268 p30_ent_678

private noncomputable def p30_ent_680 : DagTree :=
  DagTree.entry 760215240908 286691169043 1116716672032 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 286691170067, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 286691170067, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 303871038227, next0 := 1133913318432, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 303871038227, next0 := 1133913318432, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 1386202796819, next0 := 2216245077024, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 1386202796819, next0 := 2216245077024, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_681 : DagTree :=
  DagTree.entry 760215241932 286691177235 1116716681248 [(2, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215258316, opp0 := 303871046419, next0 := 1133896566816, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215258316, opp0 := 303871046419, next0 := 1133896566816, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215258316, opp0 := 1386202805011, next0 := 2216228325408, footprint := 48, threats := ⟨3271557120, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215258316, opp0 := 1386202805011, next0 := 2216228325408, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_682 : DagTree :=
  DagTree.entry 760215241940 286691177227 1116716681248 [(2, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726869716, opp0 := 303871046411, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 33288, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1859726869716, opp0 := 303871046411, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777395111124, opp0 := 1386202805003, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 33288, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 777395111124, opp0 := 1386202805003, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_683 : DagTree := DagTree.split p30_ent_681 1876931923180 p30_ent_682

private noncomputable def p30_sub_684 : DagTree := DagTree.split p30_ent_680 1876931912940 p30_sub_683

private noncomputable def p30_sub_685 : DagTree := DagTree.split p30_sub_679 1876931910828 p30_sub_684

private noncomputable def p30_sub_686 : DagTree := DagTree.split p30_sub_676 1876931907768 p30_sub_685

noncomputable def p30_chunk_687 : DagTree := p30_sub_686

private noncomputable def p30_ent_688 : DagTree :=
  DagTree.entry 760215274700 286691193619 1116716730400 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232051916, opp0 := 286691259155, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760232051916, opp0 := 286691259155, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215340236, opp0 := 303871062803, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215340236, opp0 := 303871062803, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215340236, opp0 := 1386202821395, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215340236, opp0 := 1386202821395, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_689 : DagTree :=
  DagTree.entry 760215274708 286691193611 1116716730400 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232051924, opp0 := 286691259147, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760232051924, opp0 := 286691259147, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_690 : DagTree := DagTree.split p30_ent_688 1876932005100 p30_ent_689

private noncomputable def p30_ent_691 : DagTree :=
  DagTree.entry 760211046412 286707941379 1116729249872 [(4, .toTable 0)]

private noncomputable def p30_ent_692 : DagTree :=
  DagTree.entry 760211046740 286707941515 1116729250336 [(4, .toTable 1)]

private noncomputable def p30_sub_693 : DagTree := DagTree.split p30_ent_691 1876940296284 p30_ent_692

private noncomputable def p30_sub_694 : DagTree := DagTree.split p30_sub_690 1876932005108 p30_sub_693

private noncomputable def p30_ent_695 : DagTree :=
  DagTree.entry 760211047764 286707942027 1116729251872 [(4, .toTable 2)]

private noncomputable def p30_ent_696 : DagTree :=
  DagTree.entry 760211047964 286707941827 1116729251872 [(4, .toTable 2)]

private noncomputable def p30_sub_697 : DagTree := DagTree.split p30_ent_695 1876940299636 p30_ent_696

private noncomputable def p30_ent_698 : DagTree :=
  DagTree.entry 760211046476 286712135683 1116733444240 [(4, .toTable 0)]

private noncomputable def p30_ent_699 : DagTree :=
  DagTree.entry 760211046492 286712135811 1116733444384 [(4, .toTable 4)]

private noncomputable def p30_ent_700 : DagTree :=
  DagTree.entry 760211047116 286712135955 1116733445152 [(4, .toTable 4)]

private noncomputable def p30_sub_701 : DagTree := DagTree.split p30_ent_699 1876944490876 p30_ent_700

private noncomputable def p30_sub_702 : DagTree := DagTree.split p30_ent_698 1876944490716 p30_sub_701

private noncomputable def p30_sub_703 : DagTree := DagTree.split p30_sub_697 1876940299836 p30_sub_702

private noncomputable def p30_sub_704 : DagTree := DagTree.split p30_sub_694 1876940297076 p30_sub_703

noncomputable def p30_chunk_705 : DagTree := p30_sub_704

noncomputable def p30_node_706 : DagTree := DagTree.split p30_chunk_687 1876931923188 p30_chunk_705

private noncomputable def p30_ent_707 : DagTree :=
  DagTree.entry 760211050588 286712136067 1116733448736 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 286745690499, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 286745690499, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_708 : DagTree :=
  DagTree.entry 760215240728 286707941383 1116733444192 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_sub_709 : DagTree := DagTree.split p30_ent_707 1876944499324 p30_ent_708

private noncomputable def p30_ent_710 : DagTree :=
  DagTree.entry 760227823764 286691164491 1116729250336 [(4, .toTable 4)]

private noncomputable def p30_ent_711 : DagTree :=
  DagTree.entry 760227824332 286691177747 1116729264160 []

private noncomputable def p30_sub_712 : DagTree := DagTree.split p30_ent_710 1876957074100 p30_ent_711

private noncomputable def p30_sub_713 : DagTree := DagTree.split p30_sub_709 1876948684920 p30_sub_712

private noncomputable def p30_ent_714 : DagTree :=
  DagTree.entry 760227823764 286695358539 1116733444384 [(4, .toTable 4)]

private noncomputable def p30_ent_715 : DagTree :=
  DagTree.entry 760227823772 286695359299 1116733445152 [(4, .toTable 4)]

private noncomputable def p30_sub_716 : DagTree := DagTree.split p30_ent_714 1876961268148 p30_ent_715

private noncomputable def p30_ent_717 : DagTree :=
  DagTree.entry 760227823708 286695362947 1116733448736 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 286728917379, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 286728917379, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_718 : DagTree :=
  DagTree.entry 760227823772 286695362883 1116733448736 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932636, opp0 := 286728917315, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294932636, opp0 := 286728917315, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_719 : DagTree :=
  DagTree.entry 760227824852 286695363339 1116733450272 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294933716, opp0 := 286728917771, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294933716, opp0 := 286728917771, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_720 : DagTree := DagTree.split p30_ent_718 1876961272508 p30_ent_719

private noncomputable def p30_sub_721 : DagTree := DagTree.split p30_ent_717 1876961272444 p30_sub_720

private noncomputable def p30_sub_722 : DagTree := DagTree.split p30_sub_716 1876961268924 p30_sub_721

private noncomputable def p30_sub_723 : DagTree := DagTree.split p30_sub_713 1876957088492 p30_sub_722

noncomputable def p30_chunk_724 : DagTree := p30_sub_723

private noncomputable def p30_ent_725 : DagTree :=
  DagTree.entry 760227823644 286695370755 1116733456480 [(4, .toTable 2)]

private noncomputable def p30_ent_726 : DagTree :=
  DagTree.entry 760227823820 286695371011 1116733456912 [(4, .toTable 1)]

private noncomputable def p30_sub_727 : DagTree := DagTree.split p30_ent_725 1876961280124 p30_ent_726

private noncomputable def p30_ent_728 : DagTree :=
  DagTree.entry 760227824332 286695371027 1116733457440 []

private noncomputable def p30_ent_729 : DagTree :=
  DagTree.entry 760211046428 286741495811 1116762804320 [(1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p30_sub_730 : DagTree := DagTree.split p30_ent_728 1876961281772 p30_ent_729

private noncomputable def p30_sub_731 : DagTree := DagTree.split p30_sub_727 1876961280732 p30_sub_730

private noncomputable def p30_ent_732 : DagTree :=
  DagTree.entry 760211047252 286741495947 1116762805280 [(1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p30_ent_733 : DagTree :=
  DagTree.entry 760211051860 286741496459 1116762810400 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160724, opp0 := 286745690763, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160724, opp0 := 286745690763, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215246164, opp0 := 303921365643, next0 := 1133946873888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 760215246164, opp0 := 303921365643, next0 := 1133946873888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215246164, opp0 := 1386253124235, next0 := 2216278632480, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 760215246164, opp0 := 1386253124235, next0 := 2216278632480, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_734 : DagTree := DagTree.split p30_ent_732 1876973852532 p30_ent_733

private noncomputable def p30_ent_735 : DagTree :=
  DagTree.entry 760211052060 286741496259 1116762810400 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160924, opp0 := 286745690563, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160924, opp0 := 286745690563, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215246364, opp0 := 303921365443, next0 := 1133946873888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 760215246364, opp0 := 303921365443, next0 := 1133946873888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215246364, opp0 := 1386253124035, next0 := 2216278632480, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 760215246364, opp0 := 1386253124035, next0 := 2216278632480, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_736 : DagTree :=
  DagTree.entry 760211046492 286745690115 1116766998688 [(1, .toTable 4), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 286745694211, next0 := 1116834111648, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 286745694211, next0 := 1116834111648, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 303925559299, next0 := 1134013976736, footprint := 68, threats := ⟨206158442496, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 303925559299, next0 := 1134013976736, footprint := 59, threats := ⟨3272343747, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1386257317891, next0 := 2216345735328, footprint := 36, threats := ⟨3221237760, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1386257317891, next0 := 2216345735328, footprint := 91, threats := ⟨206209548483, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_737 : DagTree :=
  DagTree.entry 760227824332 286728925443 1116767011856 [(2, .toTable 2)]

private noncomputable def p30_sub_738 : DagTree := DagTree.split p30_ent_736 1876978045180 p30_ent_737

private noncomputable def p30_sub_739 : DagTree := DagTree.split p30_ent_735 1876973862460 p30_sub_738

private noncomputable def p30_sub_740 : DagTree := DagTree.split p30_sub_734 1876973862260 p30_sub_739

private noncomputable def p30_sub_741 : DagTree := DagTree.split p30_sub_731 1876973850748 p30_sub_740

noncomputable def p30_chunk_742 : DagTree := p30_sub_741

noncomputable def p30_node_743 : DagTree := DagTree.split p30_chunk_724 1876961275124 p30_chunk_742

noncomputable def p30_node_744 : DagTree := DagTree.split p30_node_706 1876944492268 p30_node_743

noncomputable def p30_node_745 : DagTree := DagTree.split p30_node_669 1876927808492 p30_node_744

private noncomputable def p30_ent_746 : DagTree :=
  DagTree.entry 760227840028 286728925187 1116767027296 [(4, .toTable 4)]

private noncomputable def p30_ent_747 : DagTree :=
  DagTree.entry 760227857100 286728941827 1116767061008 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 4), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p30_sub_748 : DagTree := DagTree.split p30_ent_746 1876994867324 p30_ent_747

private noncomputable def p30_ent_749 : DagTree :=
  DagTree.entry 760227857116 286728942851 1116767062048 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 286729008387, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 286729008387, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 286796051715, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 286796051715, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 303908812035, next0 := 1133946996768, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 303908812035, next0 := 1133946996768, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 1386240570627, next0 := 2216278755360, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 1386240570627, next0 := 2216278755360, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_750 : DagTree :=
  DagTree.entry 760227858124 286728941843 1116767062048 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294966988, opp0 := 286729007379, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294966988, opp0 := 286729007379, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227923660, opp0 := 286796050707, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227923660, opp0 := 286796050707, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227923660, opp0 := 303908811027, next0 := 1133946996768, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760227923660, opp0 := 303908811027, next0 := 1133946996768, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227923660, opp0 := 1386240569619, next0 := 2216278755360, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760227923660, opp0 := 1386240569619, next0 := 2216278755360, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_751 : DagTree := DagTree.split p30_ent_749 1876994919164 p30_ent_750

private noncomputable def p30_sub_752 : DagTree := DagTree.split p30_sub_748 1876994918108 p30_sub_751

private noncomputable def p30_ent_753 : DagTree :=
  DagTree.entry 760278155292 286741495875 1116829913248 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 286745690179, next0 := 1116834111648, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 286745690179, next0 := 1116834111648, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 303921365059, next0 := 1134009786528, footprint := 72, threats := ⟨206159216640, 2891906, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 303921365059, next0 := 1134009786528, footprint := 55, threats := ⟨3271569603, 5363549, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 1386253123651, next0 := 2216341545120, footprint := 40, threats := ⟨3222011904, 8322, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 1386253123651, next0 := 2216341545120, footprint := 87, threats := ⟨206208774339, 8247133, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_754 : DagTree :=
  DagTree.entry 760278156116 286741496971 1116829915168 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282350420, opp0 := 286741501067, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282350420, opp0 := 286741501067, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 286745691275, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 286745691275, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 303921366155, next0 := 1134009788448, footprint := 72, threats := ⟨206159216640, 2891906, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 303921366155, next0 := 1134009788448, footprint := 55, threats := ⟨3271569603, 5363549, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 1386253124747, next0 := 2216341547040, footprint := 40, threats := ⟨3222011904, 8322, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 1386253124747, next0 := 2216341547040, footprint := 87, threats := ⟨206208774339, 8247133, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_755 : DagTree := DagTree.split p30_ent_753 1877108068540 p30_ent_754

private noncomputable def p30_ent_756 : DagTree :=
  DagTree.entry 760278155356 286745690243 1116834107680 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 286745690499, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 286745690499, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 286745694339, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 286745694339, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 303925559427, next0 := 1134013977120, footprint := 68, threats := ⟨206158442496, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 303925559427, next0 := 1134013977120, footprint := 59, threats := ⟨3272343747, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 1386257318019, next0 := 2216345735712, footprint := 36, threats := ⟨3221237760, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 1386257318019, next0 := 2216345735712, footprint := 91, threats := ⟨206209548483, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_757 : DagTree :=
  DagTree.entry 760278155980 286745690387 1116834108448 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160076, opp0 := 286745691411, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160076, opp0 := 286745691411, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 286745694483, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 286745694483, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 303925559571, next0 := 1134013978656, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 303925559571, next0 := 1134013978656, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 1386257318163, next0 := 2216345737248, footprint := 36, threats := ⟨3221237760, 32768, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 1386257318163, next0 := 2216345737248, footprint := 91, threats := ⟨206209548483, 8222687, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_758 : DagTree := DagTree.split p30_ent_756 1877112263036 p30_ent_757

private noncomputable def p30_sub_759 : DagTree := DagTree.split p30_sub_755 1877108071284 p30_sub_758

private noncomputable def p30_sub_760 : DagTree := DagTree.split p30_sub_752 1876994920172 p30_sub_759

noncomputable def p30_chunk_761 : DagTree := p30_sub_760

private noncomputable def p30_ent_762 : DagTree :=
  DagTree.entry 760278156116 286745690251 1116834108448 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 286745691275, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 286745691275, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 286745694347, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 286745694347, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 303925559435, next0 := 1134013978656, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 303925559435, next0 := 1134013978656, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1386257318027, next0 := 2216345737248, footprint := 36, threats := ⟨3221237760, 32768, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1386257318027, next0 := 2216345737248, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_763 : DagTree :=
  DagTree.entry 760294932628 286724718923 1116829913632 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 286728913227, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 286728913227, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 303904588107, next0 := 1134009786912, footprint := 72, threats := ⟨206159216640, 2629632, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 303904588107, next0 := 1134009786912, footprint := 55, threats := ⟨3271569603, 5625823, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 1386236346699, next0 := 2216341545504, footprint := 40, threats := ⟨3222011904, 8192, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 1386236346699, next0 := 2216341545504, footprint := 87, threats := ⟨206208774339, 8247263, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_764 : DagTree := DagTree.split p30_ent_762 1877112264564 p30_ent_763

private noncomputable def p30_ent_765 : DagTree :=
  DagTree.entry 760294932628 286728912971 1116834107680 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 286728913227, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 286728913227, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 286728917067, next0 := 1116834112032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 286728917067, next0 := 1116834112032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 303908782155, next0 := 1134013977120, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 303908782155, next0 := 1134013977120, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1386240540747, next0 := 2216345735712, footprint := 36, threats := ⟨3221237760, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1386240540747, next0 := 2216345735712, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_766 : DagTree :=
  DagTree.entry 760294932636 286728913731 1116834108448 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936732, opp0 := 286728914755, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294936732, opp0 := 286728914755, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294933660, opp0 := 286728917827, next0 := 1116834113568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294933660, opp0 := 286728917827, next0 := 1116834113568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294933660, opp0 := 303908782915, next0 := 1134013978656, footprint := 68, threats := ⟨206158442496, 2130432, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760294933660, opp0 := 303908782915, next0 := 1134013978656, footprint := 59, threats := ⟨3272343747, 6125023, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294933660, opp0 := 1386240541507, next0 := 2216345737248, footprint := 36, threats := ⟨3221237760, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760294933660, opp0 := 1386240541507, next0 := 2216345737248, footprint := 91, threats := ⟨206209548483, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_767 : DagTree := DagTree.split p30_ent_765 1877129040308 p30_ent_766

private noncomputable def p30_sub_768 : DagTree := DagTree.split p30_sub_764 1877124846260 p30_sub_767

private noncomputable def p30_ent_769 : DagTree :=
  DagTree.entry 760294965964 286729007363 1116834235408 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294966988, opp0 := 286729007379, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294966988, opp0 := 286729007379, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 286729008387, next0 := 1116834236448, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 286729008387, next0 := 1116834236448, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 303908876547, next0 := 1134014104608, footprint := 66, threats := ⟨206158430400, 2097152, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 303908876547, next0 := 1134014104608, footprint := 61, threats := ⟨3272355843, 6158303, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 1386240635139, next0 := 2216345863200, footprint := 34, threats := ⟨3221225664, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 1386240635139, next0 := 2216345863200, footprint := 93, threats := ⟨206209560579, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_770 : DagTree :=
  DagTree.entry 760278155420 286875713603 1116964131104 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_sub_771 : DagTree := DagTree.split p30_ent_769 1877129201372 p30_ent_770

private noncomputable def p30_ent_772 : DagTree :=
  DagTree.entry 760278155476 286875713547 1116964131104 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_773 : DagTree :=
  DagTree.entry 760278155932 286875713859 1116964131872 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_774 : DagTree :=
  DagTree.entry 760278155980 286875713811 1116964131872 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_sub_775 : DagTree := DagTree.split p30_ent_773 1877242287804 p30_ent_774

private noncomputable def p30_sub_776 : DagTree := DagTree.split p30_ent_772 1877242286580 p30_sub_775

private noncomputable def p30_sub_777 : DagTree := DagTree.split p30_sub_771 1877242286524 p30_sub_776

private noncomputable def p30_sub_778 : DagTree := DagTree.split p30_sub_768 1877129041084 p30_sub_777

noncomputable def p30_chunk_779 : DagTree := p30_sub_778

noncomputable def p30_node_780 : DagTree := DagTree.split p30_chunk_761 1877112264428 p30_chunk_779

private noncomputable def p30_ent_781 : DagTree :=
  DagTree.entry 760278155988 286875713803 1116964131872 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_782 : DagTree :=
  DagTree.entry 760278156060 286875713731 1116964131872 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_sub_783 : DagTree := DagTree.split p30_ent_781 1877242287860 p30_ent_782

private noncomputable def p30_ent_784 : DagTree :=
  DagTree.entry 760278155356 286875717635 1116964135072 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546590812, opp0 := 286879911939, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546590812, opp0 := 286879911939, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 287144153091, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 287144153091, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 304055586819, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 304055586819, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 1386387345411, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 1386387345411, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_785 : DagTree :=
  DagTree.entry 760278160028 286875714883 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546595484, opp0 := 286879909187, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546595484, opp0 := 286879909187, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354332, opp0 := 287144150339, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354332, opp0 := 287144150339, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354332, opp0 := 304055584067, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354332, opp0 := 304055584067, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354332, opp0 := 1386387342659, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354332, opp0 := 1386387342659, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_786 : DagTree := DagTree.split p30_ent_784 1877242290428 p30_ent_785

private noncomputable def p30_sub_787 : DagTree := DagTree.split p30_sub_783 1877242287932 p30_sub_786

private noncomputable def p30_ent_788 : DagTree :=
  DagTree.entry 760278160076 286875714835 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546595532, opp0 := 286879909139, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546595532, opp0 := 286879909139, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354380, opp0 := 287144150291, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354380, opp0 := 287144150291, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354380, opp0 := 304055584019, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354380, opp0 := 304055584019, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354380, opp0 := 1386387342611, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354380, opp0 := 1386387342611, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_789 : DagTree :=
  DagTree.entry 760278160084 286875714827 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546595540, opp0 := 286879909131, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546595540, opp0 := 286879909131, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354388, opp0 := 287144150283, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354388, opp0 := 287144150283, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354388, opp0 := 304055584011, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354388, opp0 := 304055584011, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354388, opp0 := 1386387342603, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354388, opp0 := 1386387342603, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_790 : DagTree := DagTree.split p30_ent_788 1877242297068 p30_ent_789

private noncomputable def p30_ent_791 : DagTree :=
  DagTree.entry 760278160156 286875714755 1116964136992 []

private noncomputable def p30_ent_792 : DagTree :=
  DagTree.entry 760278160212 286875714699 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546595668, opp0 := 286879909003, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546595668, opp0 := 286879909003, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354516, opp0 := 287144150155, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354516, opp0 := 287144150155, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354516, opp0 := 304055583883, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354516, opp0 := 304055583883, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354516, opp0 := 1386387342475, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354516, opp0 := 1386387342475, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_793 : DagTree :=
  DagTree.entry 760278160276 286875714635 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546595732, opp0 := 286879908939, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546595732, opp0 := 286879908939, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354580, opp0 := 287144150091, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354580, opp0 := 287144150091, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354580, opp0 := 304055583819, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354580, opp0 := 304055583819, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354580, opp0 := 1386387342411, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354580, opp0 := 1386387342411, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_794 : DagTree := DagTree.split p30_ent_792 1877242297204 p30_ent_793

private noncomputable def p30_sub_795 : DagTree := DagTree.split p30_ent_791 1877242297148 p30_sub_794

private noncomputable def p30_sub_796 : DagTree := DagTree.split p30_sub_790 1877242297076 p30_sub_795

private noncomputable def p30_sub_797 : DagTree := DagTree.split p30_sub_787 1877242297020 p30_sub_796

noncomputable def p30_chunk_798 : DagTree := p30_sub_797

private noncomputable def p30_ent_799 : DagTree :=
  DagTree.entry 760278160588 286875714323 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546596044, opp0 := 286879908627, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546596044, opp0 := 286879908627, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354892, opp0 := 287144149779, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354892, opp0 := 287144149779, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354892, opp0 := 304055583507, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354892, opp0 := 304055583507, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354892, opp0 := 1386387342099, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354892, opp0 := 1386387342099, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_800 : DagTree :=
  DagTree.entry 760278160596 286875714315 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546596052, opp0 := 286879908619, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546596052, opp0 := 286879908619, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354900, opp0 := 287144149771, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282354900, opp0 := 287144149771, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354900, opp0 := 304055583499, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282354900, opp0 := 304055583499, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282354900, opp0 := 1386387342091, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282354900, opp0 := 1386387342091, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_801 : DagTree := DagTree.split p30_ent_799 1877242297580 p30_ent_800

private noncomputable def p30_ent_802 : DagTree :=
  DagTree.entry 760278161044 286875713867 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546596500, opp0 := 286879908171, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546596500, opp0 := 286879908171, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282355348, opp0 := 287144149323, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282355348, opp0 := 287144149323, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282355348, opp0 := 304055583051, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282355348, opp0 := 304055583051, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282355348, opp0 := 1386387341643, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282355348, opp0 := 1386387341643, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_803 : DagTree :=
  DagTree.entry 760278155356 286879907843 1116968325280 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546590812, opp0 := 286879911939, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546590812, opp0 := 286879911939, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 287148343299, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 287148343299, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 304059777027, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 304059777027, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1386391535619, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1386391535619, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_804 : DagTree := DagTree.split p30_ent_802 1877242298036 p30_ent_803

private noncomputable def p30_sub_805 : DagTree := DagTree.split p30_sub_801 1877242297588 p30_sub_804

private noncomputable def p30_ent_806 : DagTree :=
  DagTree.entry 760278155612 286879907971 1116968325664 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 287148343427, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 287148343427, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 304059777155, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 304059777155, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1386391535747, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1386391535747, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_807 : DagTree :=
  DagTree.entry 760278155676 286879907907 1116968325664 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 287148343363, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 287148343363, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304059777091, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304059777091, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 1386391535683, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 1386391535683, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_808 : DagTree := DagTree.split p30_ent_806 1877246481276 p30_ent_807

private noncomputable def p30_ent_809 : DagTree :=
  DagTree.entry 760278155732 286879907851 1116968325664 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_810 : DagTree :=
  DagTree.entry 760278156636 286879908483 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 287148343939, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 287148343939, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 304059777667, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 304059777667, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1386391536259, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1386391536259, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_811 : DagTree :=
  DagTree.entry 760278156756 286879908363 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546592212, opp0 := 286879912459, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546592212, opp0 := 286879912459, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160852, opp0 := 287148343819, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278160852, opp0 := 287148343819, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160852, opp0 := 304059777547, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278160852, opp0 := 304059777547, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160852, opp0 := 1386391536139, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278160852, opp0 := 1386391536139, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_812 : DagTree := DagTree.split p30_ent_810 1877246483836 p30_ent_811

private noncomputable def p30_sub_813 : DagTree := DagTree.split p30_ent_809 1877246481396 p30_sub_812

private noncomputable def p30_sub_814 : DagTree := DagTree.split p30_sub_808 1877246481340 p30_sub_813

private noncomputable def p30_sub_815 : DagTree := DagTree.split p30_sub_805 1877246480636 p30_sub_814

noncomputable def p30_chunk_816 : DagTree := p30_sub_815

noncomputable def p30_node_817 : DagTree := DagTree.split p30_chunk_798 1877242297268 p30_chunk_816

noncomputable def p30_node_818 : DagTree := DagTree.split p30_node_780 1877242287852 p30_node_817

private noncomputable def p30_ent_819 : DagTree :=
  DagTree.entry 760278156956 286879908163 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546592412, opp0 := 286879912259, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546592412, opp0 := 286879912259, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 287148343619, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 287148343619, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304059777347, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304059777347, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 1386391535939, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 1386391535939, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_820 : DagTree :=
  DagTree.entry 760278157004 286879908115 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546592460, opp0 := 286879912211, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546592460, opp0 := 286879912211, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 287148343571, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 287148343571, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304059777299, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304059777299, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 1386391535891, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 1386391535891, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_821 : DagTree := DagTree.split p30_ent_819 1877246484156 p30_ent_820

private noncomputable def p30_ent_822 : DagTree :=
  DagTree.entry 760278157012 286879908107 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546592468, opp0 := 286879912203, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546592468, opp0 := 286879912203, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 287148343563, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 287148343563, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304059777291, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304059777291, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 1386391535883, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 1386391535883, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_823 : DagTree :=
  DagTree.entry 760278157084 286879908035 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 287148343491, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 287148343491, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304059777219, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304059777219, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386391535811, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386391535811, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_824 : DagTree := DagTree.split p30_ent_822 1877246484212 p30_ent_823

private noncomputable def p30_sub_825 : DagTree := DagTree.split p30_sub_821 1877246484204 p30_sub_824

private noncomputable def p30_ent_826 : DagTree :=
  DagTree.entry 760278157140 286879907979 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546592596, opp0 := 286879912075, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546592596, opp0 := 286879912075, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 287148343435, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 287148343435, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 304059777163, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 304059777163, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1386391535755, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1386391535755, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_827 : DagTree :=
  DagTree.entry 760278200524 286879924499 1116968387104 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760546635980, opp0 := 286879990035, next0 := 1117236888096, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760546635980, opp0 := 286879990035, next0 := 1117236888096, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.safePairs 197))), (5, .toExpr 2 (C4Expr.staticThreat (.safePairs 196))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 66724)))]

private noncomputable def p30_sub_828 : DagTree := DagTree.split p30_ent_826 1877246484340 p30_ent_827

private noncomputable def p30_ent_829 : DagTree :=
  DagTree.entry 760282349656 286875713543 1116968325280 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_830 : DagTree :=
  DagTree.entry 760294932632 286858936391 1116964131104 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_831 : DagTree :=
  DagTree.entry 760294933140 286858936651 1116964131872 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_sub_832 : DagTree := DagTree.split p30_ent_830 1877259063736 p30_ent_831

private noncomputable def p30_sub_833 : DagTree := DagTree.split p30_ent_829 1877250674936 p30_sub_832

private noncomputable def p30_sub_834 : DagTree := DagTree.split p30_sub_828 1877246587628 p30_sub_833

private noncomputable def p30_sub_835 : DagTree := DagTree.split p30_sub_825 1877246484284 p30_sub_834

noncomputable def p30_chunk_836 : DagTree := p30_sub_835

private noncomputable def p30_ent_837 : DagTree :=
  DagTree.entry 760294933144 286858936647 1116964131872 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p30_ent_838 : DagTree :=
  DagTree.entry 760294933272 286858936519 1116964131872 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_sub_839 : DagTree := DagTree.split p30_ent_837 1877259065016 p30_ent_838

private noncomputable def p30_ent_840 : DagTree :=
  DagTree.entry 760294936596 286858936395 1116964135072 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563372052, opp0 := 286863130699, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563372052, opp0 := 286863130699, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299130900, opp0 := 287127371851, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760299130900, opp0 := 287127371851, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299130900, opp0 := 304038805579, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760299130900, opp0 := 304038805579, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299130900, opp0 := 1386370564171, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760299130900, opp0 := 1386370564171, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_841 : DagTree :=
  DagTree.entry 760294936600 286858936391 1116964135072 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563372056, opp0 := 286863130695, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563372056, opp0 := 286863130695, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299130904, opp0 := 287127371847, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760299130904, opp0 := 287127371847, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299130904, opp0 := 304038805575, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760299130904, opp0 := 304038805575, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299130904, opp0 := 1386370564167, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760299130904, opp0 := 1386370564167, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_842 : DagTree := DagTree.split p30_ent_840 1877259071668 p30_ent_841

private noncomputable def p30_sub_843 : DagTree := DagTree.split p30_sub_839 1877259065144 p30_sub_842

private noncomputable def p30_ent_844 : DagTree :=
  DagTree.entry 760294937236 286858937675 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563372692, opp0 := 286863131979, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563372692, opp0 := 286863131979, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299131540, opp0 := 287127373131, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760299131540, opp0 := 287127373131, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299131540, opp0 := 304038806859, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760299131540, opp0 := 304038806859, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299131540, opp0 := 1386370565451, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760299131540, opp0 := 1386370565451, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_845 : DagTree :=
  DagTree.entry 760294937240 286858937671 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563372696, opp0 := 286863131975, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563372696, opp0 := 286863131975, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299131544, opp0 := 287127373127, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760299131544, opp0 := 287127373127, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299131544, opp0 := 304038806855, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760299131544, opp0 := 304038806855, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299131544, opp0 := 1386370565447, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760299131544, opp0 := 1386370565447, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_846 : DagTree := DagTree.split p30_ent_844 1877259074228 p30_ent_845

private noncomputable def p30_ent_847 : DagTree :=
  DagTree.entry 760294937368 286858937543 1116964136992 []

private noncomputable def p30_ent_848 : DagTree :=
  DagTree.entry 760294932884 286863130699 1116968325664 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563368340, opp0 := 286863134795, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563368340, opp0 := 286863134795, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936980, opp0 := 287131566155, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294936980, opp0 := 287131566155, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936980, opp0 := 304042999883, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294936980, opp0 := 304042999883, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936980, opp0 := 1386374758475, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294936980, opp0 := 1386374758475, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_849 : DagTree :=
  DagTree.entry 760294932888 286863130695 1116968325664 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 287131566151, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 287131566151, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 304042999879, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 304042999879, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 1386374758471, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 1386374758471, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_850 : DagTree := DagTree.split p30_ent_848 1877263258548 p30_ent_849

private noncomputable def p30_sub_851 : DagTree := DagTree.split p30_ent_847 1877259074360 p30_sub_850

private noncomputable def p30_sub_852 : DagTree := DagTree.split p30_sub_846 1877259074232 p30_sub_851

private noncomputable def p30_sub_853 : DagTree := DagTree.split p30_sub_843 1877259071672 p30_sub_852

noncomputable def p30_chunk_854 : DagTree := p30_sub_853

noncomputable def p30_node_855 : DagTree := DagTree.split p30_chunk_836 1877259065012 p30_chunk_854

private noncomputable def p30_ent_856 : DagTree :=
  DagTree.entry 760294933660 286863131459 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563369116, opp0 := 286863135555, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563369116, opp0 := 286863135555, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294937756, opp0 := 287131566915, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294937756, opp0 := 287131566915, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294937756, opp0 := 304043000643, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294937756, opp0 := 304043000643, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294937756, opp0 := 1386374759235, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294937756, opp0 := 1386374759235, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_857 : DagTree :=
  DagTree.entry 760294933908 286863131211 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563369364, opp0 := 286863135307, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563369364, opp0 := 286863135307, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938004, opp0 := 287131566667, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294938004, opp0 := 287131566667, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938004, opp0 := 304043000395, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938004, opp0 := 304043000395, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938004, opp0 := 1386374758987, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294938004, opp0 := 1386374758987, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_858 : DagTree := DagTree.split p30_ent_856 1877263260860 p30_ent_857

private noncomputable def p30_ent_859 : DagTree :=
  DagTree.entry 760294934164 286863130955 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563369620, opp0 := 286863135051, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563369620, opp0 := 286863135051, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 287131566411, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 287131566411, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 304043000139, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 304043000139, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 1386374758731, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 1386374758731, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_860 : DagTree :=
  DagTree.entry 760294934168 286863130951 1116968327200 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563369624, opp0 := 286863135047, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563369624, opp0 := 286863135047, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 287131566407, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 287131566407, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 304043000135, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 304043000135, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 1386374758727, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 1386374758727, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_861 : DagTree := DagTree.split p30_ent_859 1877263261364 p30_ent_860

private noncomputable def p30_sub_862 : DagTree := DagTree.split p30_sub_858 1877263261108 p30_sub_861

private noncomputable def p30_ent_863 : DagTree :=
  DagTree.entry 760294934296 286863130823 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 287131566279, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 287131566279, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304043000007, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304043000007, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386374758599, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386374758599, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_864 : DagTree :=
  DagTree.entry 760294932508 286863134723 1116968329312 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760563367964, opp0 := 286863134787, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760563367964, opp0 := 286863134787, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 287131570179, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 287131570179, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 304043003907, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 304043003907, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 1386374762499, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294932572, opp0 := 1386374762499, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_865 : DagTree := DagTree.split p30_ent_863 1877263261496 p30_ent_864

private noncomputable def p30_ent_866 : DagTree :=
  DagTree.entry 760345264156 286808604675 1116964130912 [(3, .toTable 1)]

private noncomputable def p30_ent_867 : DagTree :=
  DagTree.entry 760345264980 286808604811 1116964131872 [(3, .toTable 1)]

private noncomputable def p30_ent_868 : DagTree :=
  DagTree.entry 760345269588 286808605323 1116964136992 []

private noncomputable def p30_sub_869 : DagTree := DagTree.split p30_ent_867 1877309396852 p30_ent_868

private noncomputable def p30_sub_870 : DagTree := DagTree.split p30_ent_866 1877309395068 p30_sub_869

private noncomputable def p30_sub_871 : DagTree := DagTree.split p30_sub_865 1877263261820 p30_sub_870

private noncomputable def p30_sub_872 : DagTree := DagTree.split p30_sub_862 1877263261368 p30_sub_871

noncomputable def p30_chunk_873 : DagTree := p30_sub_872

private noncomputable def p30_ent_874 : DagTree :=
  DagTree.entry 760345269788 286808605123 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760613705244, opp0 := 286812799427, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760613705244, opp0 := 286812799427, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_875 : DagTree :=
  DagTree.entry 760345264220 286812798979 1116968325280 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 287081234435, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 287081234435, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 303992668163, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 303992668163, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 1386324426755, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 4227072, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 1386324426755, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_876 : DagTree := DagTree.split p30_ent_874 1877309406780 p30_ent_875

private noncomputable def p30_ent_877 : DagTree :=
  DagTree.entry 760345264476 286812799107 1116968325664 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268572, opp0 := 287081234563, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760345268572, opp0 := 287081234563, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268572, opp0 := 303992668291, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760345268572, opp0 := 303992668291, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268572, opp0 := 1386324426883, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760345268572, opp0 := 1386324426883, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_878 : DagTree :=
  DagTree.entry 760345265500 286812799619 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345269596, opp0 := 287081235075, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760345269596, opp0 := 287081235075, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345269596, opp0 := 303992668803, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760345269596, opp0 := 303992668803, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345269596, opp0 := 1386324427395, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760345269596, opp0 := 1386324427395, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_879 : DagTree := DagTree.split p30_ent_877 1877313590140 p30_ent_878

private noncomputable def p30_sub_880 : DagTree := DagTree.split p30_sub_876 1877313589500 p30_sub_879

private noncomputable def p30_ent_881 : DagTree :=
  DagTree.entry 760345266004 286812799115 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345270100, opp0 := 287081234571, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760345270100, opp0 := 287081234571, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345270100, opp0 := 303992668299, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760345270100, opp0 := 303992668299, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345270100, opp0 := 1386324426891, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760345270100, opp0 := 1386324426891, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_882 : DagTree :=
  DagTree.entry 760362057756 286796034051 1116968353888 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760630493212, opp0 := 286796034115, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760630493212, opp0 := 286796034115, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 287064469507, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 287064469507, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 303975903235, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 303975903235, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 1386307661827, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 4227072, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 1386307661827, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_883 : DagTree := DagTree.split p30_ent_881 1877313593204 p30_ent_882

private noncomputable def p30_ent_884 : DagTree :=
  DagTree.entry 760362123292 286796066819 1116968452192 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760630558748, opp0 := 286796066883, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760630558748, opp0 := 286796066883, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362123356, opp0 := 287064502275, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760362123356, opp0 := 287064502275, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362123356, opp0 := 303975936003, next0 := 1134148321440, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760362123356, opp0 := 303975936003, next0 := 1134148321440, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362123356, opp0 := 1386307694595, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 4227072, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760362123356, opp0 := 1386307694595, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_885 : DagTree :=
  DagTree.entry 760278155676 287144149059 1117232566816 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 287148343363, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 287148343363, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304324018243, next0 := 1134412440096, footprint := 72, threats := ⟨206159216640, 7086080, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304324018243, next0 := 1134412440096, footprint := 55, threats := ⟨3271569603, 1169375, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 1386655776835, next0 := 2216744198688, footprint := 40, threats := ⟨3222011904, 4202496, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 1386655776835, next0 := 2216744198688, footprint := 87, threats := ⟨206208774339, 4052959, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_886 : DagTree :=
  DagTree.entry 760278156956 287144149315 1117232568352 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351260, opp0 := 287144153411, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282351260, opp0 := 287144153411, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 287148343619, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 287148343619, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304324018499, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086080, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304324018499, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169375, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 1386655777091, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202496, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 1386655777091, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052959, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_887 : DagTree := DagTree.split p30_ent_885 1877510722492 p30_ent_886

private noncomputable def p30_sub_888 : DagTree := DagTree.split p30_ent_884 1877330575484 p30_sub_887

private noncomputable def p30_sub_889 : DagTree := DagTree.split p30_sub_883 1877330411644 p30_sub_888

private noncomputable def p30_sub_890 : DagTree := DagTree.split p30_sub_880 1877313592700 p30_sub_889

noncomputable def p30_chunk_891 : DagTree := p30_sub_890

noncomputable def p30_node_892 : DagTree := DagTree.split p30_chunk_873 1877309406580 p30_chunk_891

noncomputable def p30_node_893 : DagTree := DagTree.split p30_node_855 1877263258552 p30_node_892

noncomputable def p30_node_894 : DagTree := DagTree.split p30_node_818 1877246483956 p30_node_893

noncomputable def p30_node_895 : DagTree := DagTree.split p30_node_745 1876994836188 p30_node_894

private noncomputable def p30_ent_896 : DagTree :=
  DagTree.entry 760278157004 287144149267 1117232568352 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351308, opp0 := 287144153363, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282351308, opp0 := 287144153363, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 287148343571, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 287148343571, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304324018451, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086080, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304324018451, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169375, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 1386655777043, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202496, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 1386655777043, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052959, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_897 : DagTree :=
  DagTree.entry 760278157012 287144149259 1117232568352 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351316, opp0 := 287144153355, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760282351316, opp0 := 287144153355, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 287148343563, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 287148343563, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304324018443, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086080, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304324018443, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169375, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 1386655777035, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202496, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 1386655777035, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052959, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_898 : DagTree := DagTree.split p30_ent_896 1877510725356 p30_ent_897

private noncomputable def p30_ent_899 : DagTree :=
  DagTree.entry 760278157084 287144149187 1117232568352 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 287148343491, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 287148343491, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304324018371, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086210, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304324018371, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169245, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386655776963, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202626, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386655776963, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052829, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_900 : DagTree :=
  DagTree.entry 760294934296 287127371975 1117232568352 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 287131566279, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 287131566279, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304307241159, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 6824066, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304307241159, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1431389, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386638999751, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202626, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386638999751, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052829, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_901 : DagTree := DagTree.split p30_ent_899 1877510725436 p30_ent_900

private noncomputable def p30_sub_902 : DagTree := DagTree.split p30_sub_898 1877510725364 p30_sub_901

private noncomputable def p30_ent_903 : DagTree :=
  DagTree.entry 764560024268 282598053139 1116968339488 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764828459724, opp0 := 282598069523, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764828459724, opp0 := 282598069523, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 282866488595, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 282866488595, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 299777922323, next0 := 1134148225056, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 299777922323, next0 := 1134148225056, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 1382109680915, next0 := 2216479983648, footprint := 48, threats := ⟨3271557120, 32768, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 1382109680915, next0 := 2216479983648, footprint := 79, threats := ⟨206159229123, 8222687, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_904 : DagTree :=
  DagTree.entry 764560024268 282866488579 1117236774928 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 282866488595, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764560040652, opp0 := 282866488595, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 282866504963, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 282866504963, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 300046357763, next0 := 1134416644128, footprint := 68, threats := ⟨206158442496, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 300046357763, next0 := 1134416644128, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 1382378116355, next0 := 2216748402720, footprint := 36, threats := ⟨3221237760, 32768, 528384, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 764560024284, opp0 := 1382378116355, next0 := 2216748402720, footprint := 91, threats := ⟨206209548483, 8222687, 270531, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_905 : DagTree := DagTree.split p30_ent_903 1881528363756 p30_ent_904

private noncomputable def p30_ent_906 : DagTree :=
  DagTree.entry 766688632861 280469491778 1116968386720 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766957068317, opp0 := 280469557314, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 766957068317, opp0 := 280469557314, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 280737927234, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 280737927234, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 297649360962, next0 := 1134148321440, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 297649360962, next0 := 1134148321440, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 1379981119554, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 766688698397, opp0 := 1379981119554, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_907 : DagTree :=
  DagTree.entry 760211046428 303871033411 1133892341920 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722674204, opp0 := 303875227715, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 98816, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1859722674204, opp0 := 303875227715, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 8156639, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215240732, opp0 := 1403382661187, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 33280, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760215240732, opp0 := 1403382661187, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_908 : DagTree := DagTree.split p30_ent_906 1883657019581 p30_ent_907

private noncomputable def p30_sub_909 : DagTree := DagTree.split p30_sub_905 1881796799196 p30_sub_908

private noncomputable def p30_sub_910 : DagTree := DagTree.split p30_sub_902 1877527502648 p30_sub_909

noncomputable def p30_chunk_911 : DagTree := p30_sub_910

private noncomputable def p30_ent_912 : DagTree :=
  DagTree.entry 760211047964 303871033795 1133892343840 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215242268, opp0 := 303871037891, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215242268, opp0 := 303871037891, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 303875228099, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 303875228099, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1403382661571, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 4202626, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1403382661571, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 4052829, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_913 : DagTree :=
  DagTree.entry 760211046476 303871037443 1133892346000 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 303875231747, next0 := 1133913317520, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 760227823692, opp0 := 303875231747, next0 := 1133913317520, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_sub_914 : DagTree := DagTree.split p30_ent_912 1894103391804 p30_ent_913

private noncomputable def p30_ent_915 : DagTree :=
  DagTree.entry 760211046868 303871037963 1133892346912 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215241172, opp0 := 303871038987, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215241172, opp0 := 303871038987, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303875232267, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303875232267, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 1403382665739, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 4206592, 536576, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 1403382665739, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 4048863, 262339, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_916 : DagTree :=
  DagTree.entry 760211047116 303871037715 1133892346912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 4), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 303875232019, next0 := 1133913318432, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760227824332, opp0 := 303875232019, next0 := 1133913318432, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p30_sub_917 : DagTree := DagTree.split p30_ent_915 1894103393780 p30_ent_916

private noncomputable def p30_sub_918 : DagTree := DagTree.split p30_sub_914 1894103392476 p30_sub_917

private noncomputable def p30_ent_919 : DagTree :=
  DagTree.entry 760211047124 303871037707 1133892346912 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215241428, opp0 := 303871038731, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215241428, opp0 := 303871038731, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303875232011, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303875232011, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 1403382665483, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 4206592, 536576, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 1403382665483, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 4048863, 262339, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_920 : DagTree :=
  DagTree.entry 760211046604 303871045635 1133892354320 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (3, .toTable 1), (6, .toTable 1)]

private noncomputable def p30_sub_921 : DagTree := DagTree.split p30_ent_919 1894103394036 p30_ent_920

private noncomputable def p30_ent_922 : DagTree :=
  DagTree.entry 760211046620 303871045891 1133892354592 [(1, .toTable 4), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722674396, opp0 := 303875240195, next0 := 2233408176672, footprint := 20, threats := ⟨50343936, 98816, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1859722674396, opp0 := 303875240195, next0 := 2233408176672, footprint := 107, threats := ⟨209380442307, 8156639, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215240924, opp0 := 1403382673667, next0 := 2233408176672, footprint := 20, threats := ⟨50343936, 33280, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 760215240924, opp0 := 1403382673667, next0 := 2233408176672, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_923 : DagTree :=
  DagTree.entry 760211046812 303871045699 1133892354592 [(2, .toTable 2)]

private noncomputable def p30_ent_924 : DagTree :=
  DagTree.entry 760211046860 303871045651 1133892354592 []

private noncomputable def p30_sub_925 : DagTree := DagTree.split p30_ent_923 1894103401404 p30_ent_924

private noncomputable def p30_sub_926 : DagTree := DagTree.split p30_ent_922 1894103401212 p30_sub_925

private noncomputable def p30_sub_927 : DagTree := DagTree.split p30_sub_921 1894103400924 p30_sub_926

private noncomputable def p30_sub_928 : DagTree := DagTree.split p30_sub_918 1894103394028 p30_sub_927

noncomputable def p30_chunk_929 : DagTree := p30_sub_928

noncomputable def p30_node_930 : DagTree := DagTree.split p30_chunk_911 1894103388348 p30_chunk_929

private noncomputable def p30_ent_931 : DagTree :=
  DagTree.entry 760211046868 303871045643 1133892354592 []

private noncomputable def p30_ent_932 : DagTree :=
  DagTree.entry 760211079372 303871062019 1133892403472 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toTable 0), (3, .toTable 0), (6, .toTable 0)]

private noncomputable def p30_sub_933 : DagTree := DagTree.split p30_ent_931 1894103401460 p30_ent_932

private noncomputable def p30_ent_934 : DagTree :=
  DagTree.entry 760211079388 303871062275 1133892403744 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215273692, opp0 := 303871127811, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215273692, opp0 := 303871127811, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 303875256579, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 303875256579, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 1403382690051, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 4206848, 536576, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 1403382690051, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 4048607, 262339, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_935 : DagTree :=
  DagTree.entry 760211079580 303871062083 1133892403744 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 303871127619, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 303871127619, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 303875256387, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 303875256387, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1403382689859, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 4206657, 536640, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1403382689859, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 4048798, 262275, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_936 : DagTree := DagTree.split p30_ent_934 1894103483132 p30_ent_935

private noncomputable def p30_sub_937 : DagTree := DagTree.split p30_sub_933 1894103482844 p30_sub_936

private noncomputable def p30_ent_938 : DagTree :=
  DagTree.entry 760211079628 303871062035 1133892403744 [(1, .toTable 1)]

private noncomputable def p30_ent_939 : DagTree :=
  DagTree.entry 760211080652 303871062547 1133892405280 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215274956, opp0 := 303871128083, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215274956, opp0 := 303871128083, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 303875256851, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 303875256851, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 1403382690323, next0 := 2233404098592, footprint := 24, threats := ⟨51118080, 4206592, 536576, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211146188, opp0 := 1403382690323, next0 := 2233404098592, footprint := 103, threats := ⟨209379668163, 4048863, 262339, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_940 : DagTree := DagTree.split p30_ent_938 1894103483372 p30_ent_939

private noncomputable def p30_ent_941 : DagTree :=
  DagTree.entry 760211080908 303871062291 1133892405280 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 303871127827, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 303871127827, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 303875256595, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 303875256595, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1403382690067, next0 := 2233404098592, footprint := 24, threats := ⟨51118080, 4206848, 536576, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1403382690067, next0 := 2233404098592, footprint := 103, threats := ⟨209379668163, 4048607, 262339, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_942 : DagTree :=
  DagTree.entry 760211079388 303871127555 1133892469024 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215273692, opp0 := 303871127811, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760215273692, opp0 := 303871127811, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 303875321859, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6356992, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 303875321859, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1898463, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403382755331, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 4272128, 536576, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403382755331, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 3983327, 262339, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_943 : DagTree :=
  DagTree.entry 760211046492 303875231747 1133896540320 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211046748, opp0 := 303875231875, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211046748, opp0 := 303875231875, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211062876, opp0 := 303875239939, next0 := 1133896564896, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211062876, opp0 := 303875239939, next0 := 1133896564896, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_sub_944 : DagTree := DagTree.split p30_ent_942 1894103548412 p30_ent_943

private noncomputable def p30_sub_945 : DagTree := DagTree.split p30_ent_941 1894103486188 p30_sub_944

private noncomputable def p30_sub_946 : DagTree := DagTree.split p30_sub_940 1894103485932 p30_sub_945

private noncomputable def p30_sub_947 : DagTree := DagTree.split p30_sub_937 1894103483324 p30_sub_946

noncomputable def p30_chunk_948 : DagTree := p30_sub_947

private noncomputable def p30_ent_949 : DagTree :=
  DagTree.entry 760211048140 303875232019 1133896542240 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722675916, opp0 := 303875240211, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 98304, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1859722675916, opp0 := 303875240211, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8157151, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211056332, opp0 := 1403386859795, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 4292608, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 760211056332, opp0 := 1403386859795, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 3962847, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_950 : DagTree :=
  DagTree.entry 760211046860 303875239939 1133896548880 []

private noncomputable def p30_sub_951 : DagTree := DagTree.split p30_ent_949 1894107590380 p30_ent_950

private noncomputable def p30_ent_952 : DagTree :=
  DagTree.entry 760211079388 303875256323 1133896597792 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 303875256579, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 303875256579, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 303875321859, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 6356992, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 303875321859, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 1898463, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403386884099, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 4293120, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403386884099, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 3962335, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_953 : DagTree :=
  DagTree.entry 760215241940 303871038219 1133896542240 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726869716, opp0 := 303871046411, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 33288, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1859726869716, opp0 := 303871046411, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215250132, opp0 := 1403382665995, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 33288, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 760215250132, opp0 := 1403382665995, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_954 : DagTree := DagTree.split p30_ent_952 1894107677180 p30_ent_953

private noncomputable def p30_sub_955 : DagTree := DagTree.split p30_sub_951 1894107595740 p30_sub_954

private noncomputable def p30_ent_956 : DagTree :=
  DagTree.entry 760211046476 303887810563 1133909119120 [(4, .toTable 0)]

private noncomputable def p30_ent_957 : DagTree :=
  DagTree.entry 760211046492 303887810691 1133909119264 [(4, .toTable 4)]

private noncomputable def p30_sub_958 : DagTree := DagTree.split p30_ent_956 1894120165596 p30_ent_957

private noncomputable def p30_ent_959 : DagTree :=
  DagTree.entry 760211050588 303887810947 1133909123616 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 303921365379, next0 := 1134009786912, footprint := 72, threats := ⟨206159216640, 2891906, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 303921365379, next0 := 1134009786912, footprint := 55, threats := ⟨3271569603, 5363549, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_960 : DagTree :=
  DagTree.entry 760211046492 303892004867 1133913313440 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 303925559299, next0 := 1134013976736, footprint := 68, threats := ⟨206158442496, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 303925559299, next0 := 1134013976736, footprint := 59, threats := ⟨3272343747, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_961 : DagTree :=
  DagTree.entry 760211048140 303892005139 1133913315360 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 303925559571, next0 := 1134013978656, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278157004, opp0 := 303925559571, next0 := 1134013978656, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_962 : DagTree := DagTree.split p30_ent_960 1894124359932 p30_ent_961

private noncomputable def p30_sub_963 : DagTree := DagTree.split p30_ent_959 1894120174204 p30_sub_962

private noncomputable def p30_sub_964 : DagTree := DagTree.split p30_sub_958 1894120165756 p30_sub_963

private noncomputable def p30_sub_965 : DagTree := DagTree.split p30_sub_955 1894111784180 p30_sub_964

noncomputable def p30_chunk_966 : DagTree := p30_sub_965

noncomputable def p30_node_967 : DagTree := DagTree.split p30_chunk_948 1894107586812 p30_chunk_966

noncomputable def p30_node_968 : DagTree := DagTree.split p30_node_930 1894103401452 p30_node_967

private noncomputable def p30_ent_969 : DagTree :=
  DagTree.entry 760227823764 303871033419 1133909119264 [(4, .toTable 4)]

private noncomputable def p30_ent_970 : DagTree :=
  DagTree.entry 760227823644 303871045635 1133909131360 [(4, .toTable 2)]

private noncomputable def p30_sub_971 : DagTree := DagTree.split p30_ent_969 1894136943028 p30_ent_970

private noncomputable def p30_ent_972 : DagTree :=
  DagTree.entry 760227823836 303871046403 1133909132320 [(4, .toTable 4)]

private noncomputable def p30_ent_973 : DagTree :=
  DagTree.entry 760227824332 303871045907 1133909132320 []

private noncomputable def p30_sub_974 : DagTree := DagTree.split p30_ent_972 1894136956156 p30_ent_973

private noncomputable def p30_sub_975 : DagTree := DagTree.split p30_sub_971 1894136955004 p30_sub_974

private noncomputable def p30_ent_976 : DagTree :=
  DagTree.entry 760211046492 303921364995 1133942673568 [(1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 303925559299, next0 := 1134013976736, footprint := 68, threats := ⟨206158442496, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 303925559299, next0 := 1134013976736, footprint := 59, threats := ⟨3272343747, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1403432992771, next0 := 2233521410208, footprint := 12, threats := ⟨798720, 45698, 8193, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1403432992771, next0 := 2233521410208, footprint := 115, threats := ⟨209429987523, 8209757, 790722, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_977 : DagTree :=
  DagTree.entry 760227825300 303904588107 1133942675488 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232019604, opp0 := 303904592203, next0 := 1133946873888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760232019604, opp0 := 303904592203, next0 := 1133946873888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227829396, opp0 := 303908782411, next0 := 1133946873888, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760227829396, opp0 := 303908782411, next0 := 1133946873888, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227829396, opp0 := 303971696971, next0 := 1134009788448, footprint := 72, threats := ⟨206159216640, 2629632, 532544, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760227829396, opp0 := 303971696971, next0 := 1134009788448, footprint := 55, threats := ⟨3271569603, 5625823, 266371, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227829396, opp0 := 1403416215883, next0 := 2233454307360, footprint := 24, threats := ⟨51118080, 4202496, 532544, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760227829396, opp0 := 1403416215883, next0 := 2233454307360, footprint := 103, threats := ⟨209379668163, 4052959, 266371, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_978 : DagTree := DagTree.split p30_ent_976 1894153720060 p30_ent_977

private noncomputable def p30_ent_979 : DagTree :=
  DagTree.entry 760227840028 303904600067 1133942702176 [(4, .toTable 4)]

private noncomputable def p30_ent_980 : DagTree :=
  DagTree.entry 760227857116 303908811011 1133946930208 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 303908812035, next0 := 1133946996768, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 303908812035, next0 := 1133946996768, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 303908876547, next0 := 1134014104608, footprint := 66, threats := ⟨206158430400, 2097152, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 303908876547, next0 := 1134014104608, footprint := 61, threats := ⟨3272355843, 6158303, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 303975919875, next0 := 1134014104608, footprint := 66, threats := ⟨206158430400, 2097152, 1, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 303975919875, next0 := 1134014104608, footprint := 61, threats := ⟨3272355843, 6158303, 798914, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227858140, opp0 := 1403420438787, next0 := 2233458559008, footprint := 20, threats := ⟨50343936, 4292608, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760227858140, opp0 := 1403420438787, next0 := 2233458559008, footprint := 107, threats := ⟨209380442307, 3962847, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_981 : DagTree :=
  DagTree.entry 760278155356 303921365123 1134009782560 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 303921365379, next0 := 1134009786912, footprint := 72, threats := ⟨206159216640, 2891906, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 303921365379, next0 := 1134009786912, footprint := 55, threats := ⟨3271569603, 5363549, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 303921369219, next0 := 1134009786912, footprint := 72, threats := ⟨206159216640, 2896002, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 303921369219, next0 := 1134009786912, footprint := 55, threats := ⟨3271569603, 5359453, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 303925559427, next0 := 1134013977120, footprint := 68, threats := ⟨206158442496, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 303925559427, next0 := 1134013977120, footprint := 59, threats := ⟨3272343747, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 1403432992899, next0 := 2233521410592, footprint := 12, threats := ⟨798720, 45698, 8193, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760278155612, opp0 := 1403432992899, next0 := 2233521410592, footprint := 115, threats := ⟨209429987523, 8209757, 790722, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_982 : DagTree := DagTree.split p30_ent_980 1894174787324 p30_ent_981

private noncomputable def p30_sub_983 : DagTree := DagTree.split p30_ent_979 1894170542204 p30_sub_982

private noncomputable def p30_sub_984 : DagTree := DagTree.split p30_sub_978 1894170500788 p30_sub_983

private noncomputable def p30_sub_985 : DagTree := DagTree.split p30_sub_975 1894136956652 p30_sub_984

noncomputable def p30_chunk_986 : DagTree := p30_sub_985

private noncomputable def p30_ent_987 : DagTree :=
  DagTree.entry 760278156116 303921365131 1134009783328 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 303921366155, next0 := 1134009788448, footprint := 72, threats := ⟨206159216640, 2891906, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 303921366155, next0 := 1134009788448, footprint := 55, threats := ⟨3271569603, 5363549, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 303921369227, next0 := 1134009788448, footprint := 72, threats := ⟨206159216640, 2896002, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 303921369227, next0 := 1134009788448, footprint := 55, threats := ⟨3271569603, 5359453, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 303925559435, next0 := 1134013978656, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 303925559435, next0 := 1134013978656, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1403432992907, next0 := 2233521412128, footprint := 12, threats := ⟨798720, 45186, 8193, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1403432992907, next0 := 2233521412128, footprint := 115, threats := ⟨209429987523, 8210269, 790722, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_988 : DagTree :=
  DagTree.entry 760294932628 303904587851 1134009782560 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 303904588107, next0 := 1134009786912, footprint := 72, threats := ⟨206159216640, 2629632, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 303904588107, next0 := 1134009786912, footprint := 55, threats := ⟨3271569603, 5625823, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 303904591947, next0 := 1134009786912, footprint := 72, threats := ⟨206159216640, 2629633, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 303904591947, next0 := 1134009786912, footprint := 55, threats := ⟨3271569603, 5625822, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 303908782155, next0 := 1134013977120, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 303908782155, next0 := 1134013977120, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1403416215627, next0 := 2233521410592, footprint := 12, threats := ⟨798720, 41481, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1403416215627, next0 := 2233521410592, footprint := 115, threats := ⟨209429987523, 8213974, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_989 : DagTree := DagTree.split p30_ent_987 1894287939444 p30_ent_988

private noncomputable def p30_ent_990 : DagTree :=
  DagTree.entry 760294932700 303904600835 1134009795616 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_ent_991 : DagTree :=
  DagTree.entry 760278155612 304055582851 1134144000544 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 304059777155, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 304059777155, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 304324018307, next0 := 1134412440096, footprint := 72, threats := ⟨206159216640, 7086210, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 304324018307, next0 := 1134412440096, footprint := 55, threats := ⟨3271569603, 1169245, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1403567210627, next0 := 2233655632416, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1403567210627, next0 := 2233655632416, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_992 : DagTree := DagTree.split p30_ent_990 1894304728316 p30_ent_991

private noncomputable def p30_sub_993 : DagTree := DagTree.split p30_sub_989 1894304715188 p30_sub_992

private noncomputable def p30_ent_994 : DagTree :=
  DagTree.entry 760278155676 304055582787 1134144000544 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304059777091, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304059777091, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304324018243, next0 := 1134412440096, footprint := 72, threats := ⟨206159216640, 7086080, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 304324018243, next0 := 1134412440096, footprint := 55, threats := ⟨3271569603, 1169375, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 1403567210563, next0 := 2233655632416, footprint := 24, threats := ⟨51118080, 4202496, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278159772, opp0 := 1403567210563, next0 := 2233655632416, footprint := 103, threats := ⟨209379668163, 4052959, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_995 : DagTree :=
  DagTree.entry 760278156636 304055583363 1134144002080 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 304059777667, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 304059777667, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 304324018819, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086210, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 304324018819, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169245, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1403567211139, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1403567211139, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_996 : DagTree := DagTree.split p30_ent_994 1894422156220 p30_ent_995

private noncomputable def p30_ent_997 : DagTree :=
  DagTree.entry 760278156956 304055583043 1134144002080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351260, opp0 := 304055587139, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282351260, opp0 := 304055587139, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304059777347, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304059777347, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304324018499, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086080, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 304324018499, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169375, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 1403567210819, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202496, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161052, opp0 := 1403567210819, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052959, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_998 : DagTree :=
  DagTree.entry 760278157004 304055582995 1134144002080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351308, opp0 := 304055587091, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282351308, opp0 := 304055587091, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304059777299, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304059777299, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304324018451, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086080, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 304324018451, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169375, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 1403567210771, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202496, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161100, opp0 := 1403567210771, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052959, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_999 : DagTree :=
  DagTree.entry 760278157012 304055582987 1134144002080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351316, opp0 := 304055587083, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282351316, opp0 := 304055587083, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304059777291, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304059777291, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304324018443, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086080, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 304324018443, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169375, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 1403567210763, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202496, 532480, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161108, opp0 := 1403567210763, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052959, 266435, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1000 : DagTree := DagTree.split p30_ent_998 1894422159084 p30_ent_999

private noncomputable def p30_sub_1001 : DagTree := DagTree.split p30_ent_997 1894422159036 p30_sub_1000

private noncomputable def p30_sub_1002 : DagTree := DagTree.split p30_sub_996 1894422158716 p30_sub_1001

private noncomputable def p30_sub_1003 : DagTree := DagTree.split p30_sub_993 1894422156156 p30_sub_1002

noncomputable def p30_chunk_1004 : DagTree := p30_sub_1003

noncomputable def p30_node_1005 : DagTree := DagTree.split p30_chunk_986 1894287937916 p30_chunk_1004

private noncomputable def p30_ent_1006 : DagTree :=
  DagTree.entry 760278157084 304055582915 1134144002080 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304059777219, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304059777219, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304324018371, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086210, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 304324018371, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169245, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1403567210691, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1403567210691, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1007 : DagTree :=
  DagTree.entry 760278157140 304055582859 1134144002080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351444, opp0 := 304055586955, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760282351444, opp0 := 304055586955, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 304059777163, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 304059777163, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 304324018315, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 7086210, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 304324018315, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1169245, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1403567210635, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1403567210635, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1008 : DagTree := DagTree.split p30_ent_1006 1894422159164 p30_ent_1007

private noncomputable def p30_ent_1009 : DagTree :=
  DagTree.entry 760294932888 304038805575 1134144000544 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 304042999879, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 304042999879, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 304307241031, next0 := 1134412440096, footprint := 72, threats := ⟨206159216640, 6823936, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 304307241031, next0 := 1134412440096, footprint := 55, threats := ⟨3271569603, 1431519, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 1403550433351, next0 := 2233655632416, footprint := 24, threats := ⟨51118080, 4202496, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760294936984, opp0 := 1403550433351, next0 := 2233655632416, footprint := 103, threats := ⟨209379668163, 4052959, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1010 : DagTree :=
  DagTree.entry 760294934164 304038805835 1134144002080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299128468, opp0 := 304038809931, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760299128468, opp0 := 304038809931, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 304043000139, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 304043000139, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 304307241291, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 6823936, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 304307241291, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1431519, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 1403550433611, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202496, 532544, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760294938260, opp0 := 1403550433611, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052959, 266371, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1011 : DagTree := DagTree.split p30_ent_1009 1894438933432 p30_ent_1010

private noncomputable def p30_sub_1012 : DagTree := DagTree.split p30_sub_1008 1894422159220 p30_sub_1011

private noncomputable def p30_ent_1013 : DagTree :=
  DagTree.entry 760294934168 304038805831 1134144002080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760299128472, opp0 := 304038809927, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760299128472, opp0 := 304038809927, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 304043000135, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 304043000135, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 304307241287, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 6823936, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 304307241287, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1431519, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 1403550433607, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202496, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760294938264, opp0 := 1403550433607, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052959, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1014 : DagTree :=
  DagTree.entry 760294934296 304038805703 1134144002080 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304043000007, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304043000007, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304307241159, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 6824066, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 304307241159, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 1431389, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1403550433479, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1403550433479, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1015 : DagTree := DagTree.split p30_ent_1013 1894438936248 p30_ent_1014

private noncomputable def p30_ent_1016 : DagTree :=
  DagTree.entry 760345264220 303988473859 1134144000160 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 303992668163, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760345268316, opp0 := 303992668163, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1017 : DagTree :=
  DagTree.entry 760362057756 303971708931 1134144028768 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 303975903235, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 303975903235, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1018 : DagTree :=
  DagTree.entry 768821985300 295281192971 1133913440352 [(4, .toTable 4)]

private noncomputable def p30_sub_1019 : DagTree := DagTree.split p30_ent_1017 1894506086524 p30_ent_1018

private noncomputable def p30_sub_1020 : DagTree := DagTree.split p30_ent_1016 1894489264380 p30_sub_1019

private noncomputable def p30_sub_1021 : DagTree := DagTree.split p30_sub_1015 1894438936376 p30_sub_1020

private noncomputable def p30_sub_1022 : DagTree := DagTree.split p30_sub_1012 1894438936244 p30_sub_1021

noncomputable def p30_chunk_1023 : DagTree := p30_sub_1022

private noncomputable def p30_ent_1024 : DagTree :=
  DagTree.entry 768889094164 295314747403 1134014103648 []

private noncomputable def p30_ent_1025 : DagTree :=
  DagTree.entry 774269829528 290063908935 1134144000544 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 774269833624, opp0 := 290068103239, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 2629632, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 774269833624, opp0 := 290068103239, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 5625823, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 774269833624, opp0 := 290332344391, next0 := 1134412440096, footprint := 72, threats := ⟨206159216640, 2097152, 64, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 774269833624, opp0 := 290332344391, next0 := 1134412440096, footprint := 55, threats := ⟨3271569603, 6158303, 798851, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 774269833624, opp0 := 1389575536711, next0 := 2233655632416, footprint := 24, threats := ⟨51118080, 1056768, 524352, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 774269833624, opp0 := 1389575536711, next0 := 2233655632416, footprint := 103, threats := ⟨209379668163, 7198687, 274563, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1026 : DagTree := DagTree.split p30_ent_1024 1902903197812 p30_ent_1025

private noncomputable def p30_ent_1027 : DagTree :=
  DagTree.entry 774269830552 290063909447 1134144002080 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 774269834648, opp0 := 290068103751, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 2629632, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 774269834648, opp0 := 290068103751, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 5625823, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 774269834648, opp0 := 290332344903, next0 := 1134412441632, footprint := 72, threats := ⟨206159216640, 2097152, 64, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 774269834648, opp0 := 290332344903, next0 := 1134412441632, footprint := 55, threats := ⟨3271569603, 6158303, 798851, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 774269834648, opp0 := 1389575537223, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 1056768, 524352, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 774269834648, opp0 := 1389575537223, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 7198687, 274563, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1028 : DagTree :=
  DagTree.entry 777411903570 286691274893 1133913440544 []

private noncomputable def p30_sub_1029 : DagTree := DagTree.split p30_ent_1027 1908413832632 p30_ent_1028

private noncomputable def p30_sub_1030 : DagTree := DagTree.split p30_sub_1026 1908413830072 p30_sub_1029

private noncomputable def p30_ent_1031 : DagTree :=
  DagTree.entry 785985077268 278118101003 1133913440352 [(4, .toTable 4)]

private noncomputable def p30_ent_1032 : DagTree :=
  DagTree.entry 786052186132 278151655435 1134014103648 []

private noncomputable def p30_sub_1033 : DagTree := DagTree.split p30_ent_1031 1919898517620 p30_ent_1032

private noncomputable def p30_ent_1034 : DagTree :=
  DagTree.entry 824701661916 207419884803 1101931808800 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824705856220, opp0 := 207419950339, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 824705856220, opp0 := 207419950339, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 207424079107, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 207424079107, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 207688320259, next0 := 1102200309792, footprint := 72, threats := ⟨206159216640, 2883584, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 207688320259, next0 := 1102200309792, footprint := 55, threats := ⟨3271569603, 5371871, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 1306931512579, next0 := 2201443502112, footprint := 24, threats := ⟨51118080, 786688, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 1306931512579, next0 := 2201443502112, footprint := 103, threats := ⟨209379668163, 7468767, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1035 : DagTree :=
  DagTree.entry 824701661916 207419949315 1101931873312 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824705856220, opp0 := 207419950339, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 824705856220, opp0 := 207419950339, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207424143619, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207424143619, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207688384771, next0 := 1102200309792, footprint := 72, threats := ⟨206159216640, 2883584, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207688384771, next0 := 1102200309792, footprint := 55, threats := ⟨3271569603, 5371871, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 1306931577091, next0 := 2201443502112, footprint := 24, threats := ⟨51118080, 786688, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 1306931577091, next0 := 2201443502112, footprint := 103, threats := ⟨209379668163, 7468767, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1036 : DagTree :=
  DagTree.entry 824701661916 207424078083 1101936002080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 207424079107, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 824701727452, opp0 := 207424079107, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207424143619, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207424143619, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207692513539, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 2129920, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 207692513539, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 1306935705859, next0 := 2201447630880, footprint := 20, threats := ⟨50343936, 33024, 2, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 824701662940, opp0 := 1306935705859, next0 := 2201447630880, footprint := 107, threats := ⟨209380442307, 8222431, 798913, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1037 : DagTree := DagTree.split p30_ent_1035 1926633535228 p30_ent_1036

private noncomputable def p30_sub_1038 : DagTree := DagTree.split p30_ent_1034 1926633470716 p30_sub_1037

private noncomputable def p30_sub_1039 : DagTree := DagTree.split p30_sub_1033 1920066289780 p30_sub_1038

private noncomputable def p30_sub_1040 : DagTree := DagTree.split p30_sub_1030 1911325344114 p30_sub_1039

noncomputable def p30_chunk_1041 : DagTree := p30_sub_1040

noncomputable def p30_node_1042 : DagTree := DagTree.split p30_chunk_1023 1902735425652 p30_chunk_1041

noncomputable def p30_node_1043 : DagTree := DagTree.split p30_node_1005 1894422159092 p30_node_1042

noncomputable def p30_node_1044 : DagTree := DagTree.split p30_node_968 1894124363500 p30_node_1043

private noncomputable def p30_ent_1045 : DagTree :=
  DagTree.entry 824691729116 209849996547 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p30_ent_1046 : DagTree :=
  DagTree.entry 825882861710 208658797393 1104351921184 []

private noncomputable def p30_sub_1047 : DagTree := DagTree.split p30_ent_1045 1929043716860 p30_ent_1046

private noncomputable def p30_ent_1048 : DagTree :=
  DagTree.entry 825895510040 208646213703 1104351985824 []

private noncomputable def p30_ent_1049 : DagTree :=
  DagTree.entry 828996629212 209571561731 1108378453024 [(5, .toExpr 1 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p30_sub_1050 : DagTree := DagTree.split p30_ent_1048 1930247495864 p30_ent_1049

private noncomputable def p30_sub_1051 : DagTree := DagTree.split p30_sub_1047 1930234782894 p30_sub_1050

private noncomputable def p30_ent_1052 : DagTree :=
  DagTree.entry 893457276945 137590525966 1100858064992 [(1, .toMirror 6), (2, .toMirror 6), (3, .toMirror 6), (4, .toMirror 6), (6, .toTable 1)]

private noncomputable def p30_ent_1053 : DagTree :=
  DagTree.entry 138564346072 1995012837383 2203387445536 [(1, .toTable 1)]

private noncomputable def p30_sub_1054 : DagTree := DagTree.split p30_ent_1052 1994315341937 p30_ent_1053

private noncomputable def p30_ent_1055 : DagTree :=
  DagTree.entry 138564346584 1995012837639 2203387446304 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138631455448, opp0 := 1995012838663, next0 := 2203454556192, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138631455448, opp0 := 1995012838663, next0 := 2203454556192, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toTable 2)]

private noncomputable def p30_ent_1056 : DagTree :=
  DagTree.entry 138631455448 1995014934791 2203456652320 [(4, .toTable 2)]

private noncomputable def p30_sub_1057 : DagTree := DagTree.split p30_ent_1055 2341951792888 p30_ent_1056

private noncomputable def p30_sub_1058 : DagTree := DagTree.split p30_sub_1054 2341951791608 p30_sub_1057

private noncomputable def p30_sub_1059 : DagTree := DagTree.split p30_sub_1051 1937375082236 p30_sub_1058

noncomputable def p30_chunk_1060 : DagTree := p30_sub_1059

private noncomputable def p30_ent_1061 : DagTree :=
  DagTree.entry 138585837575 1995198955584 2203595055240 [(0, .toTable 1)]

private noncomputable def p30_ent_1062 : DagTree :=
  DagTree.entry 138585837595 1995198955588 2203595055264 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 1)]

private noncomputable def p30_sub_1063 : DagTree := DagTree.split p30_ent_1061 2342180892815 p30_ent_1062

private noncomputable def p30_ent_1064 : DagTree :=
  DagTree.entry 138585837703 1995198955592 2203595055376 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p30_ent_1065 : DagTree :=
  DagTree.entry 138585837831 1995198955712 2203595055624 [(0, .toTable 2)]

private noncomputable def p30_sub_1066 : DagTree := DagTree.split p30_ent_1064 2342180893079 p30_ent_1065

private noncomputable def p30_sub_1067 : DagTree := DagTree.split p30_sub_1063 2342180892859 p30_sub_1066

private noncomputable def p30_ent_1068 : DagTree :=
  DagTree.entry 138585837851 1995198955716 2203595055648 []

private noncomputable def p30_ent_1069 : DagTree :=
  DagTree.entry 138585846023 1995198955720 2203595063824 []

private noncomputable def p30_sub_1070 : DagTree := DagTree.split p30_ent_1068 2342180893499 p30_ent_1069

private noncomputable def p30_ent_1071 : DagTree :=
  DagTree.entry 138585853979 1995198963780 2203595079840 []

private noncomputable def p30_ent_1072 : DagTree :=
  DagTree.entry 138631471832 1995149152519 2203590886432 []

private noncomputable def p30_ent_1073 : DagTree :=
  DagTree.entry 138585837723 1995467391044 2203863490848 [(2, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p30_sub_1074 : DagTree := DagTree.split p30_ent_1072 2342222358264 p30_ent_1073

private noncomputable def p30_sub_1075 : DagTree := DagTree.split p30_ent_1071 2342180933819 p30_sub_1074

private noncomputable def p30_sub_1076 : DagTree := DagTree.split p30_sub_1070 2342180909847 p30_sub_1075

private noncomputable def p30_sub_1077 : DagTree := DagTree.split p30_sub_1067 2342180893455 p30_sub_1076

noncomputable def p30_chunk_1078 : DagTree := p30_sub_1077

noncomputable def p30_node_1079 : DagTree := DagTree.split p30_chunk_1060 2342088107768 p30_chunk_1078

private noncomputable def p30_ent_1080 : DagTree :=
  DagTree.entry 138564362968 1999307804935 2207682429984 [(2, .toTable 4)]

private noncomputable def p30_ent_1081 : DagTree :=
  DagTree.entry 138631471832 1999307837703 2207749571616 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p30_sub_1082 : DagTree := DagTree.split p30_ent_1080 2346246792952 p30_ent_1081

private noncomputable def p30_ent_1083 : DagTree :=
  DagTree.entry 150365024342 1996103401609 2216278688032 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 167544893526, opp0 := 1996103467145, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 167544893526, opp0 := 1996103467145, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150365089878, opp0 := 2013283270793, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 150365089878, opp0 := 2013283270793, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1084 : DagTree :=
  DagTree.entry 150365089876 1996103401483 2216278753440 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 167544959060, opp0 := 1996103401611, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 167544959060, opp0 := 1996103401611, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150365090004, opp0 := 2013283270667, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 150365090004, opp0 := 2013283270667, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1085 : DagTree := DagTree.split p30_ent_1083 2366643712374 p30_ent_1084

private noncomputable def p30_sub_1086 : DagTree := DagTree.split p30_sub_1082 2346381043448 p30_sub_1085

private noncomputable def p30_ent_1087 : DagTree :=
  DagTree.entry 145428361354 2018689761349 2233928384784 []

private noncomputable def p30_ent_1088 : DagTree :=
  DagTree.entry 206244151768 1927402229767 2203456643616 []

private noncomputable def p30_sub_1089 : DagTree := DagTree.split p30_ent_1087 2379356746138 p30_ent_1088

private noncomputable def p30_ent_1090 : DagTree :=
  DagTree.entry 207336251421 1926712840194 2203859353696 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336316957, opp0 := 1926712840258, next0 := 2203859419296, footprint := 40, threats := ⟨3222011904, 6328384, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 207336316957, opp0 := 1926712840258, next0 := 2203859419296, footprint := 87, threats := ⟨206208774339, 1927071, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336251485, opp0 := 1926712905730, next0 := 2203859419296, footprint := 40, threats := ⟨3222011904, 6393856, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 207336251485, opp0 := 1926712905730, next0 := 2203859419296, footprint := 87, threats := ⟨206208774339, 1861599, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336251485, opp0 := 1926717034498, next0 := 2203863548064, footprint := 36, threats := ⟨3221237760, 4259842, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 207336251485, opp0 := 1926717034498, next0 := 2203863548064, footprint := 91, threats := ⟨206209548483, 3995613, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336251485, opp0 := 1931007807490, next0 := 2208154321056, footprint := 12, threats := ⟨798720, 2129922, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 207336251485, opp0 := 1931007807490, next0 := 2208154321056, footprint := 115, threats := ⟨209429987523, 6125533, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1091 : DagTree :=
  DagTree.entry 208643297610 1925409931397 2203863491088 []

private noncomputable def p30_ent_1092 : DagTree :=
  DagTree.entry 208643298634 1925409931909 2203863492624 []

private noncomputable def p30_sub_1093 : DagTree := DagTree.split p30_ent_1091 2412506788698 p30_ent_1092

private noncomputable def p30_sub_1094 : DagTree := DagTree.split p30_ent_1090 2411195605117 p30_sub_1093

private noncomputable def p30_sub_1095 : DagTree := DagTree.split p30_sub_1089 2409700795384 p30_sub_1094

private noncomputable def p30_sub_1096 : DagTree := DagTree.split p30_sub_1086 2366643843316 p30_sub_1095

noncomputable def p30_chunk_1097 : DagTree := p30_sub_1096

private noncomputable def p30_ent_1098 : DagTree :=
  DagTree.entry 210455232972 1927368675347 2207634170400 []

private noncomputable def p30_ent_1099 : DagTree :=
  DagTree.entry 210455236676 1927368671235 2207634169992 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171268, opp0 := 1927385448451, next0 := 2216240881800, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171268, opp0 := 1927385448451, next0 := 2216240881800, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_sub_1100 : DagTree := DagTree.split p30_ent_1098 2418089403372 p30_ent_1099

private noncomputable def p30_ent_1101 : DagTree :=
  DagTree.entry 210455241420 1927368675603 2207634179104 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toTable 4)]

private noncomputable def p30_ent_1102 : DagTree :=
  DagTree.entry 210455232980 1927372865547 2207638360608 [(1, .toTable 1)]

private noncomputable def p30_sub_1103 : DagTree := DagTree.split p30_ent_1101 2418089420524 p30_ent_1102

private noncomputable def p30_sub_1104 : DagTree := DagTree.split p30_sub_1100 2418089406668 p30_sub_1103

private noncomputable def p30_ent_1105 : DagTree :=
  DagTree.entry 210455234004 1927372866059 2207638362144 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168596, opp0 := 1927372870155, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045168596, opp0 := 1927372870155, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168596, opp0 := 1927389643275, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168596, opp0 := 1927389643275, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p30_ent_1106 : DagTree :=
  DagTree.entry 210455234260 1927372865803 2207638362144 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168852, opp0 := 1927372869899, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045168852, opp0 := 1927372869899, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168852, opp0 := 1927389643019, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168852, opp0 := 1927389643019, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p30_sub_1107 : DagTree := DagTree.split p30_ent_1105 2418093596148 p30_ent_1106

private noncomputable def p30_ent_1108 : DagTree :=
  DagTree.entry 210459430984 1927368671239 2207638364304 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049365576, opp0 := 1927385448455, next0 := 2216245076112, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 219049365576, opp0 := 1927385448455, next0 := 2216245076112, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1109 : DagTree :=
  DagTree.entry 210455232980 1927385448459 2207650943520 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_ent_1110 : DagTree :=
  DagTree.entry 210455234332 1927385448643 2207650945056 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 1927389642947, next0 := 2207688693792, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 1927389642947, next0 := 2207688693792, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2)]

private noncomputable def p30_sub_1111 : DagTree := DagTree.split p30_ent_1109 2418106176500 p30_ent_1110

private noncomputable def p30_sub_1112 : DagTree := DagTree.split p30_ent_1108 2418097795288 p30_sub_1111

private noncomputable def p30_sub_1113 : DagTree := DagTree.split p30_sub_1107 2418093596404 p30_sub_1112

private noncomputable def p30_sub_1114 : DagTree := DagTree.split p30_sub_1104 2418093593588 p30_sub_1113

noncomputable def p30_chunk_1115 : DagTree := p30_sub_1114

noncomputable def p30_node_1116 : DagTree := DagTree.split p30_chunk_1097 2412506791258 p30_chunk_1115

noncomputable def p30_node_1117 : DagTree := DagTree.split p30_node_1079 2342449328571 p30_node_1116

private noncomputable def p30_ent_1118 : DagTree :=
  DagTree.entry 210472013844 1927368671243 2207650947168 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061948436, opp0 := 1927368671307, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061948436, opp0 := 1927368671307, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p30_ent_1119 : DagTree :=
  DagTree.entry 210472018636 1927368676627 2207650957344 []

private noncomputable def p30_sub_1120 : DagTree := DagTree.split p30_ent_1118 2418122961012 p30_ent_1119

private noncomputable def p30_ent_1121 : DagTree :=
  DagTree.entry 210472018636 1927368691987 2207650972704 [(4, .toTable 4)]

private noncomputable def p30_ent_1122 : DagTree :=
  DagTree.entry 210472018636 1927372869907 2207655150624 []

private noncomputable def p30_sub_1123 : DagTree := DagTree.split p30_ent_1121 2418122991340 p30_ent_1122

private noncomputable def p30_sub_1124 : DagTree := DagTree.split p30_sub_1120 2418122975980 p30_sub_1123

private noncomputable def p30_ent_1125 : DagTree :=
  DagTree.entry 210488788692 1927389643019 2207688693792 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623006420, opp0 := 1927456751883, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210623006420, opp0 := 1927456751883, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p30_ent_1126 : DagTree :=
  DagTree.entry 210505564308 1927368671307 2207684497696 [(1, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p30_sub_1127 : DagTree := DagTree.split p30_ent_1125 2418177482484 p30_ent_1126

private noncomputable def p30_ent_1128 : DagTree :=
  DagTree.entry 210505564564 1927372865611 2207688692256 [(1, .toTable 1), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639782292, opp0 := 1927439974475, next0 := 2207890018848, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639782292, opp0 := 1927439974475, next0 := 2207890018848, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p30_ent_1129 : DagTree :=
  DagTree.entry 210505565588 1927372866123 2207688693792 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639783316, opp0 := 1927439974987, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639783316, opp0 := 1927439974987, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p30_ent_1130 : DagTree :=
  DagTree.entry 210505565844 1927372865867 2207688693792 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639783572, opp0 := 1927439974731, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639783572, opp0 := 1927439974731, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p30_sub_1131 : DagTree := DagTree.split p30_ent_1129 2418194259380 p30_ent_1130

private noncomputable def p30_sub_1132 : DagTree := DagTree.split p30_ent_1128 2418194256820 p30_sub_1131

private noncomputable def p30_sub_1133 : DagTree := DagTree.split p30_sub_1127 2418190062004 p30_sub_1132

private noncomputable def p30_sub_1134 : DagTree := DagTree.split p30_sub_1124 2418127169260 p30_sub_1133

noncomputable def p30_chunk_1135 : DagTree := p30_sub_1134

private noncomputable def p30_ent_1136 : DagTree :=
  DagTree.entry 210505564564 1927435780171 2207751606816 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639782292, opp0 := 1927439974475, next0 := 2207890018848, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639782292, opp0 := 1927439974475, next0 := 2207890018848, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_ent_1137 : DagTree :=
  DagTree.entry 210505565588 1927435780683 2207751608352 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639783316, opp0 := 1927439974987, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639783316, opp0 := 1927439974987, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_sub_1138 : DagTree := DagTree.split p30_ent_1136 2418257171380 p30_ent_1137

private noncomputable def p30_ent_1139 : DagTree :=
  DagTree.entry 210522341468 1927419002883 2207751606432 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 1927419006979, next0 := 2207885828256, footprint := 24, threats := ⟨51118080, 2109570, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 1927419006979, next0 := 2207885828256, footprint := 103, threats := ⟨209379668163, 6145885, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 1927423197187, next0 := 2207890018464, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 1927423197187, next0 := 2207890018464, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_ent_1140 : DagTree :=
  DagTree.entry 210522341724 1927419003011 2207751606816 [(1, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559452, opp0 := 1927423197315, next0 := 2207890018848, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559452, opp0 := 1927423197315, next0 := 2207890018848, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_sub_1141 : DagTree := DagTree.split p30_ent_1139 2418273947900 p30_ent_1140

private noncomputable def p30_sub_1142 : DagTree := DagTree.split p30_sub_1138 2418257173940 p30_sub_1141

private noncomputable def p30_ent_1143 : DagTree :=
  DagTree.entry 210522341788 1927419002947 2207751606816 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559516, opp0 := 1927423197251, next0 := 2207890018848, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559516, opp0 := 1927423197251, next0 := 2207890018848, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_ent_1144 : DagTree :=
  DagTree.entry 210522341844 1927419002891 2207751606816 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p30_sub_1145 : DagTree := DagTree.split p30_ent_1143 2418273948604 p30_ent_1144

private noncomputable def p30_ent_1146 : DagTree :=
  DagTree.entry 210522343252 1927419003019 2207751608352 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560980, opp0 := 1927419007115, next0 := 2207885830176, footprint := 24, threats := ⟨51118080, 2109570, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560980, opp0 := 1927419007115, next0 := 2207885830176, footprint := 103, threats := ⟨209379668163, 6145885, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560980, opp0 := 1927423197323, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560980, opp0 := 1927423197323, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_ent_1147 : DagTree :=
  DagTree.entry 210522345820 1927419003523 2207751611424 []

private noncomputable def p30_ent_1148 : DagTree :=
  DagTree.entry 210539118996 1927402225739 2207751606816 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336724, opp0 := 1927402229835, next0 := 2207885828640, footprint := 24, threats := ⟨51118080, 2109505, 528448, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673336724, opp0 := 1927402229835, next0 := 2207885828640, footprint := 103, threats := ⟨209379668163, 6145950, 270467, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336724, opp0 := 1927406420043, next0 := 2207890018848, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673336724, opp0 := 1927406420043, next0 := 2207890018848, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_sub_1149 : DagTree := DagTree.split p30_ent_1147 2418273957244 p30_ent_1148

private noncomputable def p30_sub_1150 : DagTree := DagTree.split p30_ent_1146 2418273951604 p30_sub_1149

private noncomputable def p30_sub_1151 : DagTree := DagTree.split p30_sub_1145 2418273948660 p30_sub_1150

private noncomputable def p30_sub_1152 : DagTree := DagTree.split p30_sub_1142 2418273948540 p30_sub_1151

noncomputable def p30_chunk_1153 : DagTree := p30_sub_1152

noncomputable def p30_node_1154 : DagTree := DagTree.split p30_chunk_1135 2418194259636 p30_chunk_1153

private noncomputable def p30_ent_1155 : DagTree :=
  DagTree.entry 210539120276 1927402225995 2207751608352 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 1927402230091, next0 := 2207885830176, footprint := 24, threats := ⟨51118080, 2109505, 528448, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 1927402230091, next0 := 2207885830176, footprint := 103, threats := ⟨209379668163, 6145950, 270467, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 1927406420299, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 1927406420299, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p30_ent_1156 : DagTree :=
  DagTree.entry 210539127500 1927402246419 2207751636000 [(4, .toTable 5)]

private noncomputable def p30_sub_1157 : DagTree := DagTree.split p30_ent_1155 2418290728628 p30_ent_1156

private noncomputable def p30_ent_1158 : DagTree :=
  DagTree.entry 210455238100 1935962800651 2216228300832 [(4, .toTable 4)]

private noncomputable def p30_ent_1159 : DagTree :=
  DagTree.entry 210455238356 1935962800395 2216228300832 [(4, .toTable 4)]

private noncomputable def p30_sub_1160 : DagTree := DagTree.split p30_ent_1158 2426683538932 p30_ent_1159

private noncomputable def p30_sub_1161 : DagTree := DagTree.split p30_sub_1157 2418290763500 p30_sub_1160

private noncomputable def p30_ent_1162 : DagTree :=
  DagTree.entry 210455232988 1935975387139 2216240882208 []

private noncomputable def p30_ent_1163 : DagTree :=
  DagTree.entry 210455238092 1935975383571 2216240883744 []

private noncomputable def p30_sub_1164 : DagTree := DagTree.split p30_ent_1162 2426696115196 p30_ent_1163

private noncomputable def p30_ent_1165 : DagTree :=
  DagTree.entry 210455238428 1935975383235 2216240883744 []

private noncomputable def p30_ent_1166 : DagTree :=
  DagTree.entry 210455238476 1935975383187 2216240883744 []

private noncomputable def p30_ent_1167 : DagTree :=
  DagTree.entry 210455244956 1935975383107 2216240890144 []

private noncomputable def p30_sub_1168 : DagTree := DagTree.split p30_ent_1166 2426696122220 p30_ent_1167

private noncomputable def p30_sub_1169 : DagTree := DagTree.split p30_ent_1165 2426696122172 p30_sub_1168

private noncomputable def p30_sub_1170 : DagTree := DagTree.split p30_sub_1164 2426696121836 p30_sub_1169

private noncomputable def p30_sub_1171 : DagTree := DagTree.split p30_sub_1161 2426683539188 p30_sub_1170

noncomputable def p30_chunk_1172 : DagTree := p30_sub_1171

private noncomputable def p30_ent_1173 : DagTree :=
  DagTree.entry 210455234396 1935979577475 2216245073952 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635103580, opp0 := 1936013131907, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635103580, opp0 := 1936013131907, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p30_ent_1174 : DagTree :=
  DagTree.entry 210472018636 1935958610195 2216240890912 []

private noncomputable def p30_sub_1175 : DagTree := DagTree.split p30_ent_1173 2426700308348 p30_ent_1174

private noncomputable def p30_ent_1176 : DagTree :=
  DagTree.entry 210488787164 1935979577347 2216278626592 [(1, .toTable 1), (4, .toTable 4), (5, .toTable 1)]

private noncomputable def p30_ent_1177 : DagTree :=
  DagTree.entry 210488787676 1935979577603 2216278627360 [(1, .toTable 2), (4, .toTable 4), (5, .toTable 2)]

private noncomputable def p30_sub_1178 : DagTree := DagTree.split p30_ent_1176 2426767413756 p30_ent_1177

private noncomputable def p30_sub_1179 : DagTree := DagTree.split p30_sub_1175 2426712909548 p30_sub_1178

private noncomputable def p30_ent_1180 : DagTree :=
  DagTree.entry 210488791772 1935979578627 2216278632480 []

private noncomputable def p30_ent_1181 : DagTree :=
  DagTree.entry 210488792532 1935979577867 2216278632480 []

private noncomputable def p30_sub_1182 : DagTree := DagTree.split p30_ent_1180 2426767424252 p30_ent_1181

private noncomputable def p30_ent_1183 : DagTree :=
  DagTree.entry 210488792732 1935979577667 2216278632480 []

private noncomputable def p30_ent_1184 : DagTree :=
  DagTree.entry 210488792788 1935979577611 2216278632480 []

private noncomputable def p30_ent_1185 : DagTree :=
  DagTree.entry 210505564244 1935958605835 2216274432160 [(2, .toTable 1)]

private noncomputable def p30_sub_1186 : DagTree := DagTree.split p30_ent_1184 2426767425268 p30_ent_1185

private noncomputable def p30_sub_1187 : DagTree := DagTree.split p30_ent_1183 2426767425212 p30_sub_1186

private noncomputable def p30_sub_1188 : DagTree := DagTree.split p30_sub_1182 2426767425012 p30_sub_1187

private noncomputable def p30_sub_1189 : DagTree := DagTree.split p30_sub_1179 2426767415036 p30_sub_1188

noncomputable def p30_chunk_1190 : DagTree := p30_sub_1189

noncomputable def p30_node_1191 : DagTree := DagTree.split p30_chunk_1172 2426696135100 p30_chunk_1190

noncomputable def p30_node_1192 : DagTree := DagTree.split p30_node_1154 2418290725812 p30_node_1191

noncomputable def p30_node_1193 : DagTree := DagTree.split p30_node_1117 2418106179388 p30_node_1192

noncomputable def p30_node_1194 : DagTree := DagTree.split p30_node_1044 1926637663996 p30_node_1193

noncomputable def p30_node_1195 : DagTree := DagTree.split p30_node_895 1877510725308 p30_node_1194

noncomputable def p30_node_1196 : DagTree := DagTree.split p30_node_596 1876923523828 p30_node_1195

noncomputable def part_30 : DagTree := p30_node_1196

end LeanC4PL.Exports.B7x5Draw1
