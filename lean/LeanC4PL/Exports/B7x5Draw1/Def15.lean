import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p15_ent_0 : DagTree :=
  DagTree.entry 2155111488 69793780608 141759154177 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 69793780609, next0 := 141759219714, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 69793780609, next0 := 141759219714, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155111489, opp0 := 69793846144, next0 := 141759219714, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155111489, opp0 := 69793846144, next0 := 141759219714, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155111489, opp0 := 69810557824, next0 := 141775931394, footprint := 36, threats := ⟨3221237760, 532610, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2155111489, opp0 := 69810557824, next0 := 141775931394, footprint := 91, threats := ⟨206209548483, 7722845, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155111489, opp0 := 74088747904, next0 := 146054121474, footprint := 20, threats := ⟨50343936, 130, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2155111489, opp0 := 74088747904, next0 := 146054121474, footprint := 107, threats := ⟨209380442307, 8255325, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1 : DagTree :=
  DagTree.entry 2148329030 69813211521 141771802632 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152523334, opp0 := 69846765953, next0 := 141809551368, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152523334, opp0 := 69846765953, next0 := 141809551368, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_2 : DagTree := DagTree.split p15_ent_0 143914265665 p15_ent_1

private noncomputable def p15_ent_3 : DagTree :=
  DagTree.entry 2148852803 69812622208 141771737092 []

private noncomputable def p15_ent_4 : DagTree :=
  DagTree.entry 2150990016 69810548736 141771800833 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (3, .toTable 4), (5, .toMirror 5), (6, .toTable 3)]

private noncomputable def p15_sub_5 : DagTree := DagTree.split p15_ent_3 143920589895 p15_ent_4

private noncomputable def p15_sub_6 : DagTree := DagTree.split p15_sub_2 143920131662 p15_sub_5

private noncomputable def p15_ent_7 : DagTree :=
  DagTree.entry 2155126850 69810540673 141775929604 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_8 : DagTree :=
  DagTree.entry 2155159622 69810573441 141775995144 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155160134, opp0 := 69810573697, next0 := 141775995912, footprint := 34, threats := ⟨3221225664, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2155160134, opp0 := 69810573697, next0 := 141775995912, footprint := 93, threats := ⟨206209560579, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_sub_9 : DagTree := DagTree.split p15_ent_7 143931056454 p15_ent_8

private noncomputable def p15_ent_10 : DagTree :=
  DagTree.entry 2155159638 69810573449 141775995168 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155160150, opp0 := 69810573705, next0 := 141775995936, footprint := 34, threats := ⟨3221225664, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2155160150, opp0 := 69810573705, next0 := 141775995936, footprint := 93, threats := ⟨206209560579, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p15_ent_11 : DagTree :=
  DagTree.entry 2165604544 69793771520 141769638145 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 25))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 25))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 25))), (3, .toMirror 5), (4, .toTable 1), (5, .toMirror 5), (6, .toExpr 0 (C4Expr.staticThreat (.steady 25)))]

private noncomputable def p15_sub_12 : DagTree := DagTree.split p15_ent_10 143931154806 p15_ent_11

private noncomputable def p15_sub_13 : DagTree := DagTree.split p15_sub_9 143931154766 p15_sub_12

private noncomputable def p15_sub_14 : DagTree := DagTree.split p15_sub_6 143922790849 p15_sub_13

noncomputable def p15_chunk_15 : DagTree := p15_sub_14

private noncomputable def p15_ent_16 : DagTree :=
  DagTree.entry 2165572032 69795844608 141771678721 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (4, .toTable 4), (5, .toMirror 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_17 : DagTree :=
  DagTree.entry 2166112403 69795360844 141771735328 [(2, .toTable 3), (3, .toTable 2), (4, .toTable 4), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p15_sub_18 : DagTree := DagTree.split p15_ent_16 143937250753 p15_ent_17

private noncomputable def p15_ent_19 : DagTree :=
  DagTree.entry 2166177939 69799555148 141775995168 [(4, .toTable 4), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p15_ent_20 : DagTree :=
  DagTree.entry 2167744064 69797990784 141775996929 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167744066, opp0 := 69797990785, next0 := 141775996932, footprint := 33, threats := ⟨3221225475, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2167744066, opp0 := 69797990785, next0 := 141775996932, footprint := 94, threats := ⟨206209560768, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p15_sub_21 : DagTree := DagTree.split p15_ent_19 143942173107 p15_ent_20

private noncomputable def p15_sub_22 : DagTree := DagTree.split p15_sub_18 143937847731 p15_sub_21

private noncomputable def p15_ent_23 : DagTree :=
  DagTree.entry 2167759936 69797974912 141775996929 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167759938, opp0 := 69797974913, next0 := 141775996932, footprint := 33, threats := ⟨3221225475, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2167759938, opp0 := 69797974913, next0 := 141775996932, footprint := 94, threats := ⟨206209560768, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p15_ent_24 : DagTree :=
  DagTree.entry 2170306642 69795360781 141775929504 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p15_sub_25 : DagTree := DagTree.split p15_ent_23 143943756865 p15_ent_24

private noncomputable def p15_ent_26 : DagTree :=
  DagTree.entry 2170306707 69795426380 141775995168 [(4, .toTable 4), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p15_ent_27 : DagTree :=
  DagTree.entry 2170306770 69795426317 141775995168 [(4, .toTable 4), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p15_ent_28 : DagTree :=
  DagTree.entry 2170372178 69795360909 141775995168 [(4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p15_sub_29 : DagTree := DagTree.split p15_ent_27 143946301938 p15_ent_28

private noncomputable def p15_sub_30 : DagTree := DagTree.split p15_ent_26 143946301875 p15_sub_29

private noncomputable def p15_sub_31 : DagTree := DagTree.split p15_sub_25 143946236146 p15_sub_30

private noncomputable def p15_sub_32 : DagTree := DagTree.split p15_sub_22 143943740993 p15_sub_31

noncomputable def p15_chunk_33 : DagTree := p15_sub_32

noncomputable def p15_node_34 : DagTree := DagTree.split p15_chunk_15 143935242689 p15_chunk_33

private noncomputable def p15_ent_35 : DagTree :=
  DagTree.entry 2165604800 69827325952 141803192833 [(1, .toTable 4)]

private noncomputable def p15_ent_36 : DagTree :=
  DagTree.entry 2165612992 69829415424 141805290497 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 3), (3, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 4)]

private noncomputable def p15_sub_37 : DagTree := DagTree.split p15_ent_35 143968797633 p15_ent_36

private noncomputable def p15_ent_38 : DagTree :=
  DagTree.entry 2167701952 69827391488 141805355521 [(1, .toTable 4)]

private noncomputable def p15_ent_39 : DagTree :=
  DagTree.entry 2169806913 69829415040 141809484034 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169872449, opp0 := 69829415296, next0 := 141809549826, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169872449, opp0 := 69829415296, next0 := 141809549826, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169807169, opp0 := 69829480576, next0 := 141809549826, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169807169, opp0 := 69829480576, next0 := 141809549826, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_40 : DagTree := DagTree.split p15_ent_38 143973057473 p15_ent_39

private noncomputable def p15_sub_41 : DagTree := DagTree.split p15_sub_37 143970903489 p15_sub_40

private noncomputable def p15_ent_42 : DagTree :=
  DagTree.entry 2169807296 69829480960 141809550337 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169807297, opp0 := 69829481984, next0 := 141809551362, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169807297, opp0 := 69829481984, next0 := 141809551362, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_43 : DagTree :=
  DagTree.entry 2169872449 69829415042 141809549572 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169872705, opp0 := 69829415046, next0 := 141809549832, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169872705, opp0 := 69829415046, next0 := 141809549832, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169872453, opp0 := 69829415298, next0 := 141809549832, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169872453, opp0 := 69829415298, next0 := 141809549832, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_44 : DagTree := DagTree.split p15_ent_42 143979357633 p15_ent_43

private noncomputable def p15_ent_45 : DagTree :=
  DagTree.entry 2184454721 69810540928 141805257730 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188649025, opp0 := 69810541952, next0 := 141809453058, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188649025, opp0 := 69810541952, next0 := 141809453058, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_ent_46 : DagTree :=
  DagTree.entry 2184454725 69810540930 141805257736 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188649029, opp0 := 69810541954, next0 := 141809453064, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188649029, opp0 := 69810541954, next0 := 141809453064, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p15_ent_47 : DagTree :=
  DagTree.entry 2184454741 69810540938 141805257760 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188649045, opp0 := 69810541962, next0 := 141809453088, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188649045, opp0 := 69810541962, next0 := 141809453088, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_sub_48 : DagTree := DagTree.split p15_ent_46 143989712461 p15_ent_47

private noncomputable def p15_sub_49 : DagTree := DagTree.split p15_ent_45 143989712451 p15_sub_48

private noncomputable def p15_sub_50 : DagTree := DagTree.split p15_sub_44 143979422021 p15_sub_49

private noncomputable def p15_sub_51 : DagTree := DagTree.split p15_sub_41 143979290947 p15_sub_50

noncomputable def p15_chunk_52 : DagTree := p15_sub_51

private noncomputable def p15_ent_53 : DagTree :=
  DagTree.entry 2184487488 69810540928 141805290497 [(1, .toTable 4)]

private noncomputable def p15_ent_54 : DagTree :=
  DagTree.entry 2184478938 69810614277 141805355296 [(3, .toTable 6), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 3)]

private noncomputable def p15_sub_55 : DagTree := DagTree.split p15_ent_53 143989777985 p15_ent_54

private noncomputable def p15_ent_56 : DagTree :=
  DagTree.entry 2184544448 69810548737 141805355266 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p15_ent_57 : DagTree :=
  DagTree.entry 2184454723 69814735232 141809452036 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 4), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_sub_58 : DagTree := DagTree.split p15_ent_56 143989899714 p15_ent_57

private noncomputable def p15_sub_59 : DagTree := DagTree.split p15_sub_55 143989834234 p15_sub_58

private noncomputable def p15_ent_60 : DagTree :=
  DagTree.entry 2184487491 69814735236 141809484808 []

private noncomputable def p15_ent_61 : DagTree :=
  DagTree.entry 2184487493 69814735234 141809484808 []

private noncomputable def p15_sub_62 : DagTree := DagTree.split p15_ent_60 143993972299 p15_ent_61

private noncomputable def p15_ent_63 : DagTree :=
  DagTree.entry 2184487509 69814735242 141809484832 [(1, .toTable 4)]

private noncomputable def p15_ent_64 : DagTree :=
  DagTree.entry 2184544448 69814743040 141809549569 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p15_ent_65 : DagTree :=
  DagTree.entry 2187068691 69812097740 141809428512 []

private noncomputable def p15_sub_66 : DagTree := DagTree.split p15_ent_64 143994094017 p15_ent_65

private noncomputable def p15_sub_67 : DagTree := DagTree.split p15_ent_63 143993972341 p15_sub_66

private noncomputable def p15_sub_68 : DagTree := DagTree.split p15_sub_62 143993972301 p15_sub_67

private noncomputable def p15_sub_69 : DagTree := DagTree.split p15_sub_59 143993906759 p15_sub_68

noncomputable def p15_chunk_70 : DagTree := p15_sub_69

noncomputable def p15_node_71 : DagTree := DagTree.split p15_chunk_52 143989712501 p15_chunk_70

noncomputable def p15_node_72 : DagTree := DagTree.split p15_node_34 143946367346 p15_node_71

private noncomputable def p15_ent_73 : DagTree :=
  DagTree.entry 2188649029 69810573698 141809484808 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188714565, opp0 := 69810574722, next0 := 141809551368, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188714565, opp0 := 69810574722, next0 := 141809551368, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188650053, opp0 := 69810639234, next0 := 141809551368, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188650053, opp0 := 69810639234, next0 := 141809551368, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757893, opp0 := 74105540994, next0 := 146171560968, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2255757893, opp0 := 74105540994, next0 := 146171560968, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_74 : DagTree :=
  DagTree.entry 2188649045 69810573706 141809484832 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188714581, opp0 := 69810574730, next0 := 141809551392, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188714581, opp0 := 69810574730, next0 := 141809551392, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188650069, opp0 := 69810639242, next0 := 141809551392, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188650069, opp0 := 69810639242, next0 := 141809551392, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757909, opp0 := 74105541002, next0 := 146171560992, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2255757909, opp0 := 74105541002, next0 := 146171560992, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_75 : DagTree := DagTree.split p15_ent_73 143998133837 p15_ent_74

private noncomputable def p15_ent_76 : DagTree :=
  DagTree.entry 2188673216 69810614272 141809549569 [(0, .toTable 0), (1, .toTable 1), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 4), (6, .toMirror 5)]

private noncomputable def p15_ent_77 : DagTree :=
  DagTree.entry 2188673218 69810614273 141809549572 [(1, .toTable 1)]

private noncomputable def p15_sub_78 : DagTree := DagTree.split p15_ent_76 143998222785 p15_ent_77

private noncomputable def p15_sub_79 : DagTree := DagTree.split p15_sub_75 143998133877 p15_sub_78

private noncomputable def p15_ent_80 : DagTree :=
  DagTree.entry 2188673728 69810614528 141809550337 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188673729, opp0 := 69810615552, next0 := 141809551362, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188673729, opp0 := 69810615552, next0 := 141809551362, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_81 : DagTree :=
  DagTree.entry 2188673730 69810614529 141809550340 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188673734, opp0 := 69810615553, next0 := 141809551368, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2188673734, opp0 := 69810615553, next0 := 141809551368, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_82 : DagTree := DagTree.split p15_ent_80 143998224065 p15_ent_81

private noncomputable def p15_ent_83 : DagTree :=
  DagTree.entry 2199158977 69795934208 141805355266 [(0, .toTable 0), (1, .toTable 4), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_ent_84 : DagTree :=
  DagTree.entry 2199158981 69795934210 141805355272 [(0, .toTable 0), (1, .toTable 4), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p15_ent_85 : DagTree :=
  DagTree.entry 2199158997 69795934218 141805355296 [(1, .toTable 4), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_sub_86 : DagTree := DagTree.split p15_ent_84 144004514253 p15_ent_85

private noncomputable def p15_sub_87 : DagTree := DagTree.split p15_ent_83 144004514243 p15_sub_86

private noncomputable def p15_sub_88 : DagTree := DagTree.split p15_sub_82 143998224070 p15_sub_87

private noncomputable def p15_sub_89 : DagTree := DagTree.split p15_sub_79 143998222790 p15_sub_88

noncomputable def p15_chunk_90 : DagTree := p15_sub_89

private noncomputable def p15_ent_91 : DagTree :=
  DagTree.entry 2199159234 69795934209 141805355524 []

private noncomputable def p15_ent_92 : DagTree :=
  DagTree.entry 2199158979 69800128512 141809549572 [(0, .toTable 1), (1, .toTable 4), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_sub_93 : DagTree := DagTree.split p15_ent_91 144004514758 p15_ent_92

private noncomputable def p15_ent_94 : DagTree :=
  DagTree.entry 2199159235 69800128516 141809549832 []

private noncomputable def p15_ent_95 : DagTree :=
  DagTree.entry 2199159237 69800128514 141809549832 []

private noncomputable def p15_sub_96 : DagTree := DagTree.split p15_ent_94 144008709067 p15_ent_95

private noncomputable def p15_sub_97 : DagTree := DagTree.split p15_sub_93 144008708551 p15_sub_96

private noncomputable def p15_ent_98 : DagTree :=
  DagTree.entry 2199159238 69800128513 141809549832 []

private noncomputable def p15_ent_99 : DagTree :=
  DagTree.entry 2199159253 69800128522 141809549856 []

private noncomputable def p15_sub_100 : DagTree := DagTree.split p15_ent_98 144008709070 p15_ent_99

private noncomputable def p15_ent_101 : DagTree :=
  DagTree.entry 2199159254 69800128521 141809549856 []

private noncomputable def p15_ent_102 : DagTree :=
  DagTree.entry 2199651603 69799514828 141809428512 []

private noncomputable def p15_ent_103 : DagTree :=
  DagTree.entry 2182369474 69879734273 141872365828 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 1)]

private noncomputable def p15_sub_104 : DagTree := DagTree.split p15_ent_102 144009080115 p15_ent_103

private noncomputable def p15_sub_105 : DagTree := DagTree.split p15_ent_101 144008709110 p15_sub_104

private noncomputable def p15_sub_106 : DagTree := DagTree.split p15_sub_100 144008709109 p15_sub_105

private noncomputable def p15_sub_107 : DagTree := DagTree.split p15_sub_97 144008709069 p15_sub_106

noncomputable def p15_chunk_108 : DagTree := p15_sub_107

noncomputable def p15_node_109 : DagTree := DagTree.split p15_chunk_90 144004514293 p15_chunk_108

private noncomputable def p15_ent_110 : DagTree :=
  DagTree.entry 2182369482 69879734277 141872365840 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 4), (3, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p15_ent_111 : DagTree :=
  DagTree.entry 2182369986 69879734529 141872366596 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 4), (3, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 2)]

private noncomputable def p15_sub_112 : DagTree := DagTree.split p15_ent_110 144054735322 p15_ent_111

private noncomputable def p15_ent_113 : DagTree :=
  DagTree.entry 2182369730 69879767041 141872398852 []

private noncomputable def p15_ent_114 : DagTree :=
  DagTree.entry 2182402138 69879734405 141872398624 [(1, .toTable 4), (2, .toTable 3), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p15_sub_115 : DagTree := DagTree.split p15_ent_113 144054768582 p15_ent_114

private noncomputable def p15_sub_116 : DagTree := DagTree.split p15_sub_112 144054736582 p15_sub_115

private noncomputable def p15_ent_117 : DagTree :=
  DagTree.entry 2182402242 69879734529 141872398852 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 6), (5, .toExpr 4 (C4Expr.staticThreat (.steady 98))), (6, .toTable 1)]

private noncomputable def p15_ent_118 : DagTree :=
  DagTree.entry 2182402754 69879735553 141872400388 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3), (6, .toTable 0)]

private noncomputable def p15_sub_119 : DagTree := DagTree.split p15_ent_117 144054801094 p15_ent_118

private noncomputable def p15_ent_120 : DagTree :=
  DagTree.entry 2186580099 69879750720 141876592900 [(1, .toTable 1)]

private noncomputable def p15_ent_121 : DagTree :=
  DagTree.entry 2186580611 69879750976 141876593668 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_122 : DagTree :=
  DagTree.entry 2186596442 69879799941 141876658464 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814170, opp0 := 69879800197, next0 := 142010876448, footprint := 48, threats := ⟨3271557120, 2629760, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320814170, opp0 := 69879800197, next0 := 142010876448, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_123 : DagTree := DagTree.split p15_ent_121 144063174279 p15_ent_122

private noncomputable def p15_sub_124 : DagTree := DagTree.split p15_ent_120 144063172999 p15_sub_123

private noncomputable def p15_sub_125 : DagTree := DagTree.split p15_sub_119 144054803142 p15_sub_124

private noncomputable def p15_sub_126 : DagTree := DagTree.split p15_sub_116 144054800762 p15_sub_125

noncomputable def p15_chunk_127 : DagTree := p15_sub_126

private noncomputable def p15_ent_128 : DagTree :=
  DagTree.entry 2188664986 69877731397 141876658464 [(1, .toTable 4)]

private noncomputable def p15_ent_129 : DagTree :=
  DagTree.entry 2199126220 69862952963 141872341264 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p15_sub_130 : DagTree := DagTree.split p15_ent_128 144065323450 p15_ent_129

private noncomputable def p15_ent_131 : DagTree :=
  DagTree.entry 2199126476 69862952979 141872341536 []

private noncomputable def p15_ent_132 : DagTree :=
  DagTree.entry 2199126476 69862961155 141872349712 []

private noncomputable def p15_sub_133 : DagTree := DagTree.split p15_ent_131 144071468012 p15_ent_132

private noncomputable def p15_sub_134 : DagTree := DagTree.split p15_sub_130 144071467484 p15_sub_133

private noncomputable def p15_ent_135 : DagTree :=
  DagTree.entry 2199158979 69863043072 141872464132 [(0, .toTable 1), (1, .toTable 3), (3, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p15_ent_136 : DagTree :=
  DagTree.entry 2199159235 69863043076 141872464392 []

private noncomputable def p15_sub_137 : DagTree := DagTree.split p15_ent_135 144071623111 p15_ent_136

private noncomputable def p15_ent_138 : DagTree :=
  DagTree.entry 2199159237 69863043074 141872464392 []

private noncomputable def p15_ent_139 : DagTree :=
  DagTree.entry 2199159253 69863043082 141872464416 []

private noncomputable def p15_ent_140 : DagTree :=
  DagTree.entry 2199126476 69867147267 141876535824 []

private noncomputable def p15_sub_141 : DagTree := DagTree.split p15_ent_139 144071623669 p15_ent_140

private noncomputable def p15_sub_142 : DagTree := DagTree.split p15_ent_138 144071623629 p15_sub_141

private noncomputable def p15_sub_143 : DagTree := DagTree.split p15_sub_137 144071623627 p15_sub_142

private noncomputable def p15_sub_144 : DagTree := DagTree.split p15_sub_134 144071476188 p15_sub_143

noncomputable def p15_chunk_145 : DagTree := p15_sub_144

noncomputable def p15_node_146 : DagTree := DagTree.split p15_chunk_127 144063254906 p15_chunk_145

noncomputable def p15_node_147 : DagTree := DagTree.split p15_node_109 144054735302 p15_node_146

noncomputable def p15_node_148 : DagTree := DagTree.split p15_node_72 143996497203 p15_node_147

private noncomputable def p15_ent_149 : DagTree :=
  DagTree.entry 2199158983 69867237376 141876658440 [(0, .toTable 0)]

private noncomputable def p15_ent_150 : DagTree :=
  DagTree.entry 2199158999 69867237384 141876658464 [(1, .toTable 6), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p15_sub_151 : DagTree := DagTree.split p15_ent_149 144075817423 p15_ent_150

private noncomputable def p15_ent_152 : DagTree :=
  DagTree.entry 2199655699 69866627788 141876545568 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_ent_153 : DagTree :=
  DagTree.entry 2203353283 69863043328 141876658692 [(0, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 74158010624, next0 := 154761560580, footprint := 33, threats := ⟨3221225475, 2097152, 4096, 2162704⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10793287875, opp0 := 74158010624, next0 := 154761560580, footprint := 94, threats := ⟨206209560768, 6158303, 794819, 4228616⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_154 : DagTree := DagTree.split p15_ent_152 144076201267 p15_ent_153

private noncomputable def p15_sub_155 : DagTree := DagTree.split p15_sub_151 144075817463 p15_sub_154

private noncomputable def p15_ent_156 : DagTree :=
  DagTree.entry 2232713664 69827326464 141870302209 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 9))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 9))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 9))), (3, .toTable 4), (4, .toExpr 0 (C4Expr.staticThreat (.steady 9))), (5, .toTable 2), (6, .toExpr 0 (C4Expr.staticThreat (.steady 9)))]

private noncomputable def p15_ent_157 : DagTree :=
  DagTree.entry 2232680896 69829399040 141872342017 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_158 : DagTree := DagTree.split p15_ent_156 144103015873 p15_ent_157

private noncomputable def p15_ent_159 : DagTree :=
  DagTree.entry 2232721600 69829415168 141872398849 [(4, .toMirror 5)]

private noncomputable def p15_ent_160 : DagTree :=
  DagTree.entry 2232721856 69829415425 141872399362 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_161 : DagTree := DagTree.split p15_ent_159 144105120449 p15_ent_160

private noncomputable def p15_sub_162 : DagTree := DagTree.split p15_sub_158 144105022913 p15_sub_161

private noncomputable def p15_sub_163 : DagTree := DagTree.split p15_sub_155 144080011975 p15_sub_162

noncomputable def p15_chunk_164 : DagTree := p15_sub_163

private noncomputable def p15_ent_165 : DagTree :=
  DagTree.entry 2232721856 69829416448 141872400385 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_166 : DagTree :=
  DagTree.entry 2233221267 69828915276 141872398624 []

private noncomputable def p15_sub_167 : DagTree := DagTree.split p15_ent_165 144105122241 p15_ent_166

private noncomputable def p15_ent_168 : DagTree :=
  DagTree.entry 2234810816 69827392000 141872464897 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2234811840, opp0 := 69827392001, next0 := 141872465922, footprint := 40, threats := ⟨3222011904, 2629632, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2234811840, opp0 := 69827392001, next0 := 141872465922, footprint := 87, threats := ⟨206208774339, 5625823, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2234810817, opp0 := 69827393024, next0 := 141872465922, footprint := 40, threats := ⟨3222011904, 2629632, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2234810817, opp0 := 69827393024, next0 := 141872465922, footprint := 87, threats := ⟨206208774339, 5625823, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6529778112, opp0 := 69831586304, next0 := 146171626497, footprint := 3, threats := ⟨195, 146, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6529778112, opp0 := 69831586304, next0 := 146171626497, footprint := 124, threats := ⟨209430786048, 8255309, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239005120, opp0 := 74122359296, next0 := 146171626497, footprint := 3, threats := ⟨195, 130, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2239005120, opp0 := 74122359296, next0 := 146171626497, footprint := 124, threats := ⟨209430786048, 8255325, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p15_ent_169 : DagTree :=
  DagTree.entry 2232721856 69833609728 141876593665 [(4, .toTable 5)]

private noncomputable def p15_sub_170 : DagTree := DagTree.split p15_ent_168 144107275713 p15_ent_169

private noncomputable def p15_sub_171 : DagTree := DagTree.split p15_sub_167 144105619891 p15_sub_170

private noncomputable def p15_ent_172 : DagTree :=
  DagTree.entry 2233286803 69833109580 141876658464 []

private noncomputable def p15_ent_173 : DagTree :=
  DagTree.entry 2237415571 69828980812 141876658464 []

private noncomputable def p15_sub_174 : DagTree := DagTree.split p15_ent_172 144109945267 p15_ent_173

private noncomputable def p15_ent_175 : DagTree :=
  DagTree.entry 2237415634 69828980749 141876658464 []

private noncomputable def p15_ent_176 : DagTree :=
  DagTree.entry 2237481042 69828915341 141876658464 []

private noncomputable def p15_ent_177 : DagTree :=
  DagTree.entry 2251563585 69810573696 141872399362 []

private noncomputable def p15_sub_178 : DagTree := DagTree.split p15_ent_176 144114139506 p15_ent_177

private noncomputable def p15_sub_179 : DagTree := DagTree.split p15_ent_175 144114074098 p15_sub_178

private noncomputable def p15_sub_180 : DagTree := DagTree.split p15_sub_174 144114074035 p15_sub_179

private noncomputable def p15_sub_181 : DagTree := DagTree.split p15_sub_171 144109315521 p15_sub_180

noncomputable def p15_chunk_182 : DagTree := p15_sub_181

noncomputable def p15_node_183 : DagTree := DagTree.split p15_chunk_164 144105121218 p15_chunk_182

private noncomputable def p15_ent_184 : DagTree :=
  DagTree.entry 2251596352 69810541952 141872400385 []

private noncomputable def p15_ent_185 : DagTree :=
  DagTree.entry 2251563587 69814736256 141876561924 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546530883, opp0 := 69948953984, next0 := 146305746948, footprint := 17, threats := ⟨50331651, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6546530883, opp0 := 69948953984, next0 := 146305746948, footprint := 110, threats := ⟨209380454592, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_186 : DagTree := DagTree.split p15_ent_184 144123996737 p15_ent_185

private noncomputable def p15_ent_187 : DagTree :=
  DagTree.entry 2251563587 69814768000 141876593668 []

private noncomputable def p15_ent_188 : DagTree :=
  DagTree.entry 2251596373 69814736266 141876594720 []

private noncomputable def p15_sub_189 : DagTree := DagTree.split p15_ent_187 144128157255 p15_ent_188

private noncomputable def p15_sub_190 : DagTree := DagTree.split p15_sub_186 144128125511 p15_sub_189

private noncomputable def p15_ent_191 : DagTree :=
  DagTree.entry 2266267841 69795934464 141872464386 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_192 : DagTree :=
  DagTree.entry 2266267845 69795934466 141872464392 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_sub_193 : DagTree := DagTree.split p15_ent_191 144138732227 p15_ent_192

private noncomputable def p15_ent_194 : DagTree :=
  DagTree.entry 2266267861 69795934474 141872464416 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_195 : DagTree :=
  DagTree.entry 2266267843 69800128768 141876658692 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6561235139, opp0 := 69934346496, next0 := 146305843716, footprint := 17, threats := ⟨50331651, 0, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6561235139, opp0 := 69934346496, next0 := 146305843716, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_196 : DagTree :=
  DagTree.entry 2182369730 70013952001 142006583812 []

private noncomputable def p15_sub_197 : DagTree := DagTree.split p15_ent_195 144142926535 p15_ent_196

private noncomputable def p15_sub_198 : DagTree := DagTree.split p15_ent_194 144138732277 p15_sub_197

private noncomputable def p15_sub_199 : DagTree := DagTree.split p15_sub_193 144138732237 p15_sub_198

private noncomputable def p15_sub_200 : DagTree := DagTree.split p15_sub_190 144128191093 p15_sub_199

noncomputable def p15_chunk_201 : DagTree := p15_sub_200

private noncomputable def p15_ent_202 : DagTree :=
  DagTree.entry 2182369738 70013952005 142006583824 [(1, .toTable 2)]

private noncomputable def p15_ent_203 : DagTree :=
  DagTree.entry 2182371010 70013952257 142006585348 [(2, .toTable 3)]

private noncomputable def p15_sub_204 : DagTree := DagTree.split p15_ent_202 144188953562 p15_ent_203

private noncomputable def p15_ent_205 : DagTree :=
  DagTree.entry 2182402266 70013952261 142006616608 [(2, .toTable 3), (3, .toTable 6), (4, .toTable 3), (5, .toTable 1), (6, .toTable 3)]

private noncomputable def p15_ent_206 : DagTree :=
  DagTree.entry 2182402506 70013952517 142006617104 []

private noncomputable def p15_sub_207 : DagTree := DagTree.split p15_ent_205 144189018874 p15_ent_206

private noncomputable def p15_sub_208 : DagTree := DagTree.split p15_sub_204 144188956358 p15_sub_207

private noncomputable def p15_ent_209 : DagTree :=
  DagTree.entry 2186563607 70013952072 142010777760 [(2, .toTable 2), (4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776498199, opp0 := 74308919368, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776498199, opp0 := 74308919368, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_ent_210 : DagTree :=
  DagTree.entry 2186565314 70013985025 142010812420 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p15_sub_211 : DagTree := DagTree.split p15_ent_209 144197341367 p15_ent_210

private noncomputable def p15_ent_212 : DagTree :=
  DagTree.entry 2186596442 70013952133 142010810656 [(1, .toTable 2)]

private noncomputable def p15_ent_213 : DagTree :=
  DagTree.entry 2186596487 70013952088 142010810656 [(1, .toTable 2)]

private noncomputable def p15_ent_214 : DagTree :=
  DagTree.entry 2186597058 70013953281 142010812420 [(0, .toTable 4), (2, .toTable 0), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_sub_215 : DagTree := DagTree.split p15_ent_213 144197407143 p15_ent_214

private noncomputable def p15_sub_216 : DagTree := DagTree.split p15_ent_212 144197407098 p15_sub_215

private noncomputable def p15_sub_217 : DagTree := DagTree.split p15_sub_211 144197377734 p15_sub_216

private noncomputable def p15_sub_218 : DagTree := DagTree.split p15_sub_208 144189019610 p15_sub_217

noncomputable def p15_chunk_219 : DagTree := p15_sub_218

noncomputable def p15_node_220 : DagTree := DagTree.split p15_chunk_201 144188953542 p15_chunk_219

noncomputable def p15_node_221 : DagTree := DagTree.split p15_node_183 144123962947 p15_node_220

private noncomputable def p15_ent_222 : DagTree :=
  DagTree.entry 2186565318 70014050561 142010877960 [(0, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776499910, opp0 := 74309017857, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776499910, opp0 := 74309017857, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_223 : DagTree :=
  DagTree.entry 2186565334 70014050569 142010877984 [(4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776499926, opp0 := 74309017865, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776499926, opp0 := 74309017865, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_sub_224 : DagTree := DagTree.split p15_ent_222 144197443278 p15_ent_223

private noncomputable def p15_ent_225 : DagTree :=
  DagTree.entry 2186596570 70014017797 142010876448 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531162, opp0 := 74308985093, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776531162, opp0 := 74308985093, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_ent_226 : DagTree :=
  DagTree.entry 2186597062 70014018817 142010877960 [(0, .toTable 6), (4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531654, opp0 := 74308986113, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776531654, opp0 := 74308986113, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_227 : DagTree := DagTree.split p15_ent_225 144197473018 p15_ent_226

private noncomputable def p15_sub_228 : DagTree := DagTree.split p15_sub_224 144197443318 p15_sub_227

private noncomputable def p15_ent_229 : DagTree :=
  DagTree.entry 2186629143 70013984840 142010876064 [(4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776563735, opp0 := 74308952136, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776563735, opp0 := 74308952136, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_ent_230 : DagTree :=
  DagTree.entry 2186630850 70013985029 142010877960 [(4, .toTable 0)]

private noncomputable def p15_sub_231 : DagTree := DagTree.split p15_ent_229 144197505207 p15_ent_230

private noncomputable def p15_ent_232 : DagTree :=
  DagTree.entry 2186661978 70013952389 142010876448 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776596570, opp0 := 74308919685, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629760, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776596570, opp0 := 74308919685, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_ent_233 : DagTree :=
  DagTree.entry 2186662023 70013952344 142010876448 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776596615, opp0 := 74308919640, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10776596615, opp0 := 74308919640, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_ent_234 : DagTree :=
  DagTree.entry 2199126476 69997170691 142006559248 []

private noncomputable def p15_sub_235 : DagTree := DagTree.split p15_ent_233 144197538471 p15_ent_234

private noncomputable def p15_sub_236 : DagTree := DagTree.split p15_ent_232 144197538426 p15_sub_235

private noncomputable def p15_sub_237 : DagTree := DagTree.split p15_sub_231 144197508810 p15_sub_236

private noncomputable def p15_sub_238 : DagTree := DagTree.split p15_sub_228 144197475022 p15_sub_237

noncomputable def p15_chunk_239 : DagTree := p15_sub_238

private noncomputable def p15_ent_240 : DagTree :=
  DagTree.entry 2199135680 69997171201 142006568962 [(0, .toTable 0), (3, .toMirror 6), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p15_ent_241 : DagTree :=
  DagTree.entry 2199135684 69997171203 142006568968 []

private noncomputable def p15_sub_242 : DagTree := DagTree.split p15_ent_240 144205704642 p15_ent_241

private noncomputable def p15_ent_243 : DagTree :=
  DagTree.entry 2199159235 69997260800 142006682116 []

private noncomputable def p15_ent_244 : DagTree :=
  DagTree.entry 2199159255 70001455112 142010876448 []

private noncomputable def p15_sub_245 : DagTree := DagTree.split p15_ent_243 144205841351 p15_ent_244

private noncomputable def p15_sub_246 : DagTree := DagTree.split p15_sub_242 144205704652 p15_sub_245

private noncomputable def p15_ent_247 : DagTree :=
  DagTree.entry 2203353795 69997261056 142010876932 [(1, .toTable 0)]

private noncomputable def p15_ent_248 : DagTree :=
  DagTree.entry 2203353799 69997262080 142010877960 [(0, .toTable 4)]

private noncomputable def p15_sub_249 : DagTree := DagTree.split p15_ent_247 144214230727 p15_ent_248

private noncomputable def p15_ent_250 : DagTree :=
  DagTree.entry 2234810817 69961609728 142006682626 [(0, .toTable 3), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239005121, opp0 := 69961610752, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 532480, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2239005121, opp0 := 69961610752, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6529778113, opp0 := 69965804032, next0 := 146305844226, footprint := 18, threats := ⟨50331840, 1154, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6529778113, opp0 := 69965804032, next0 := 146305844226, footprint := 109, threats := ⟨209380454403, 8254301, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2234811841, opp0 := 70230045184, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 2695168, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2234811841, opp0 := 70230045184, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 5560287, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239005121, opp0 := 74256577024, next0 := 146305844226, footprint := 18, threats := ⟨50331840, 130, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2239005121, opp0 := 74256577024, next0 := 146305844226, footprint := 109, threats := ⟨209380454403, 8255325, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_251 : DagTree :=
  DagTree.entry 2239005121 69961609730 142010876932 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239006145, opp0 := 69961609734, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 532480, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2239006145, opp0 := 69961609734, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239005125, opp0 := 69961610754, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 532480, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2239005125, opp0 := 69961610754, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239005125, opp0 := 70230045186, next0 := 142279312392, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2239005125, opp0 := 70230045186, next0 := 142279312392, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239005125, opp0 := 74256577026, next0 := 146305844232, footprint := 18, threats := ⟨50331840, 130, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2239005125, opp0 := 74256577026, next0 := 146305844232, footprint := 109, threats := ⟨209380454403, 8255325, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_252 : DagTree :=
  DagTree.entry 2251595777 69944758274 142006616132 [(2, .toTable 5)]

private noncomputable def p15_sub_253 : DagTree := DagTree.split p15_ent_251 144249882053 p15_ent_252

private noncomputable def p15_sub_254 : DagTree := DagTree.split p15_ent_250 144241493443 p15_sub_253

private noncomputable def p15_sub_255 : DagTree := DagTree.split p15_sub_249 144214231759 p15_sub_254

private noncomputable def p15_sub_256 : DagTree := DagTree.split p15_sub_246 144210035703 p15_sub_255

noncomputable def p15_chunk_257 : DagTree := p15_sub_256

noncomputable def p15_node_258 : DagTree := DagTree.split p15_chunk_239 144205685724 p15_chunk_257

private noncomputable def p15_ent_259 : DagTree :=
  DagTree.entry 2251595777 69944758336 142006616194 [(2, .toTable 5)]

private noncomputable def p15_ent_260 : DagTree :=
  DagTree.entry 2251595797 69944758346 142006616224 [(2, .toTable 5)]

private noncomputable def p15_sub_261 : DagTree := DagTree.split p15_ent_259 144258211971 p15_ent_260

private noncomputable def p15_ent_262 : DagTree :=
  DagTree.entry 2251608072 69944745991 142006616144 []

private noncomputable def p15_ent_263 : DagTree :=
  DagTree.entry 2251608088 69948940295 142010810464 []

private noncomputable def p15_sub_264 : DagTree := DagTree.split p15_ent_262 144258224216 p15_ent_263

private noncomputable def p15_sub_265 : DagTree := DagTree.split p15_sub_261 144258212021 p15_sub_264

private noncomputable def p15_ent_266 : DagTree :=
  DagTree.entry 2283536470 69912756233 142006554784 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540566, opp0 := 69916950537, next0 := 142010753184, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283540566, opp0 := 69916950537, next0 := 142010753184, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540566, opp0 := 70181191689, next0 := 142274994336, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283540566, opp0 := 70181191689, next0 := 142274994336, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540566, opp0 := 74207723529, next0 := 146301526176, footprint := 24, threats := ⟨51118080, 2392192, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283540566, opp0 := 74207723529, next0 := 146301526176, footprint := 103, threats := ⟨209379668163, 5863263, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p15_ent_267 : DagTree :=
  DagTree.entry 2283536726 69912756361 142006555168 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540822, opp0 := 69916950665, next0 := 142010753568, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283540822, opp0 := 69916950665, next0 := 142010753568, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540822, opp0 := 70181191817, next0 := 142274994720, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283540822, opp0 := 70181191817, next0 := 142274994720, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540822, opp0 := 74207723657, next0 := 146301526560, footprint := 24, threats := ⟨51118080, 2359424, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283540822, opp0 := 74207723657, next0 := 146301526560, footprint := 103, threats := ⟨209379668163, 5896031, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p15_sub_268 : DagTree := DagTree.split p15_ent_266 144290091254 p15_ent_267

private noncomputable def p15_ent_269 : DagTree :=
  DagTree.entry 2283536790 69912756297 142006555168 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540886, opp0 := 69916950601, next0 := 142010753568, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283540886, opp0 := 69916950601, next0 := 142010753568, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540886, opp0 := 70181191753, next0 := 142274994720, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283540886, opp0 := 70181191753, next0 := 142274994720, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540886, opp0 := 74207723593, next0 := 146301526560, footprint := 24, threats := ⟨51118080, 2359296, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283540886, opp0 := 74207723593, next0 := 146301526560, footprint := 103, threats := ⟨209379668163, 5896159, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_270 : DagTree :=
  DagTree.entry 2283536794 69912756293 142006555168 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540890, opp0 := 69916950597, next0 := 142010753568, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283540890, opp0 := 69916950597, next0 := 142010753568, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540890, opp0 := 70181191749, next0 := 142274994720, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283540890, opp0 := 70181191749, next0 := 142274994720, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283540890, opp0 := 74207723589, next0 := 146301526560, footprint := 24, threats := ⟨51118080, 2392576, 262208, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283540890, opp0 := 74207723589, next0 := 146301526560, footprint := 103, threats := ⟨209379668163, 5862879, 536707, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_271 : DagTree :=
  DagTree.entry 2283537750 69912756873 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541846, opp0 := 69916951177, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283541846, opp0 := 69916951177, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541846, opp0 := 70181192329, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283541846, opp0 := 70181192329, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541846, opp0 := 74207724169, next0 := 146301528096, footprint := 24, threats := ⟨51118080, 2359424, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283541846, opp0 := 74207724169, next0 := 146301528096, footprint := 103, threats := ⟨209379668163, 5896031, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p15_sub_272 : DagTree := DagTree.split p15_ent_270 144290091962 p15_ent_271

private noncomputable def p15_sub_273 : DagTree := DagTree.split p15_ent_269 144290091958 p15_sub_272

private noncomputable def p15_sub_274 : DagTree := DagTree.split p15_sub_268 144290091894 p15_sub_273

private noncomputable def p15_sub_275 : DagTree := DagTree.split p15_sub_265 144262418552 p15_sub_274

noncomputable def p15_chunk_276 : DagTree := p15_sub_275

private noncomputable def p15_ent_277 : DagTree :=
  DagTree.entry 2283537814 69912756809 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541910, opp0 := 69916951113, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283541910, opp0 := 69916951113, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541910, opp0 := 70181192265, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283541910, opp0 := 70181192265, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541910, opp0 := 74207724105, next0 := 146301528096, footprint := 24, threats := ⟨51118080, 2359296, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283541910, opp0 := 74207724105, next0 := 146301528096, footprint := 103, threats := ⟨209379668163, 5896159, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_278 : DagTree :=
  DagTree.entry 2283538190 69912756433 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542286, opp0 := 69916950737, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283542286, opp0 := 69916950737, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542286, opp0 := 70181191889, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283542286, opp0 := 70181191889, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542286, opp0 := 74207723729, next0 := 146301528096, footprint := 24, threats := ⟨51118080, 2359424, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283542286, opp0 := 74207723729, next0 := 146301528096, footprint := 103, threats := ⟨209379668163, 5896031, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_279 : DagTree := DagTree.split p15_ent_277 144290094518 p15_ent_278

private noncomputable def p15_ent_280 : DagTree :=
  DagTree.entry 2283538202 69912756421 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542298, opp0 := 69916950725, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283542298, opp0 := 69916950725, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542298, opp0 := 70181191877, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283542298, opp0 := 70181191877, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542298, opp0 := 74207723717, next0 := 146301528096, footprint := 24, threats := ⟨51118080, 2359424, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283542298, opp0 := 74207723717, next0 := 146301528096, footprint := 103, threats := ⟨209379668163, 5896031, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_281 : DagTree :=
  DagTree.entry 2283538250 69912756373 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542346, opp0 := 69916950677, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283542346, opp0 := 69916950677, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542346, opp0 := 70181191829, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283542346, opp0 := 70181191829, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542346, opp0 := 74207723669, next0 := 146301528096, footprint := 24, threats := ⟨51118080, 2392192, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283542346, opp0 := 74207723669, next0 := 146301528096, footprint := 103, threats := ⟨209379668163, 5863263, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p15_sub_282 : DagTree := DagTree.split p15_ent_280 144290094906 p15_ent_281

private noncomputable def p15_sub_283 : DagTree := DagTree.split p15_sub_279 144290094894 p15_sub_282

private noncomputable def p15_ent_284 : DagTree :=
  DagTree.entry 2283585563 69912768580 142006616224 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287779867, opp0 := 69912834116, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287779867, opp0 := 69912834116, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651099, opp0 := 69916962884, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283651099, opp0 := 69916962884, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651099, opp0 := 70181204036, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 798912, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2283651099, opp0 := 70181204036, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 7456543, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651099, opp0 := 74207735876, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2363584, 266304, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2283651099, opp0 := 74207735876, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 5891871, 532611, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_285 : DagTree :=
  DagTree.entry 2283585691 69916962884 142010810656 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283585947, opp0 := 69917028420, next0 := 142010876448, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283585947, opp0 := 69917028420, next0 := 142010876448, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283585947, opp0 := 70185398340, next0 := 142279246368, footprint := 36, threats := ⟨3221237760, 65536, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2283585947, opp0 := 70185398340, next0 := 142279246368, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283585947, opp0 := 74211930180, next0 := 146305778208, footprint := 20, threats := ⟨50343936, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2283585947, opp0 := 74211930180, next0 := 146305778208, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_286 : DagTree := DagTree.split p15_ent_284 144290201787 p15_ent_285

private noncomputable def p15_ent_287 : DagTree :=
  DagTree.entry 2287730947 69912756416 142010749444 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287730951, opp0 := 69912760512, next0 := 142010753544, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287730951, opp0 := 69912760512, next0 := 142010753544, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287730951, opp0 := 70181191872, next0 := 142279184904, footprint := 36, threats := ⟨3221237760, 8, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287730951, opp0 := 70181191872, next0 := 142279184904, footprint := 91, threats := ⟨206209548483, 8255447, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287730951, opp0 := 74207723712, next0 := 146305716744, footprint := 20, threats := ⟨50343936, 2130440, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2287730951, opp0 := 74207723712, next0 := 146305716744, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_ent_288 : DagTree :=
  DagTree.entry 2287730955 69912756420 142010749456 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735051, opp0 := 69912756436, next0 := 142010753568, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287735051, opp0 := 69912756436, next0 := 142010753568, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287730971, opp0 := 70181191876, next0 := 142279184928, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287730971, opp0 := 70181191876, next0 := 142279184928, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287730971, opp0 := 74207723716, next0 := 146305716768, footprint := 20, threats := ⟨50343936, 2130432, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2287730971, opp0 := 74207723716, next0 := 146305716768, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_ent_289 : DagTree :=
  DagTree.entry 2287731482 69912756421 142010749984 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735578, opp0 := 69912757445, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287735578, opp0 := 69912757445, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287732506, opp0 := 70181191877, next0 := 142279186464, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287732506, opp0 := 70181191877, next0 := 142279186464, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287732506, opp0 := 74207723717, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2287732506, opp0 := 74207723717, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_sub_290 : DagTree := DagTree.split p15_ent_288 144298480411 p15_ent_289

private noncomputable def p15_sub_291 : DagTree := DagTree.split p15_ent_287 144298480391 p15_sub_290

private noncomputable def p15_sub_292 : DagTree := DagTree.split p15_sub_286 144294396347 p15_sub_291

private noncomputable def p15_sub_293 : DagTree := DagTree.split p15_sub_283 144290094954 p15_sub_292

noncomputable def p15_chunk_294 : DagTree := p15_sub_293

noncomputable def p15_node_295 : DagTree := DagTree.split p15_chunk_276 144290094454 p15_chunk_294

noncomputable def p15_node_296 : DagTree := DagTree.split p15_node_258 144258211909 p15_node_295

noncomputable def p15_node_297 : DagTree := DagTree.split p15_node_221 144197409478 p15_node_296

noncomputable def p15_node_298 : DagTree := DagTree.split p15_node_148 144075662300 p15_node_297

private noncomputable def p15_ent_299 : DagTree :=
  DagTree.entry 2316587210 69879767045 142006616336 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 98))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_300 : DagTree :=
  DagTree.entry 2316587714 69879767297 142006617092 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 96))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_301 : DagTree := DagTree.split p15_ent_299 144323203546 p15_ent_300

private noncomputable def p15_ent_302 : DagTree :=
  DagTree.entry 2316619866 69879734661 142006616608 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814170, opp0 := 69879800197, next0 := 142010876448, footprint := 48, threats := ⟨3271557120, 2629760, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320814170, opp0 := 69879800197, next0 := 142010876448, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 69883928965, next0 := 142010876448, footprint := 48, threats := ⟨3271557120, 2629760, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 69883928965, next0 := 142010876448, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 70148170117, next0 := 142275117600, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 70148170117, next0 := 142275117600, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 74174701957, next0 := 146301649440, footprint := 24, threats := ⟨51118080, 2359424, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 74174701957, next0 := 146301649440, footprint := 103, threats := ⟨209379668163, 5896031, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_303 : DagTree :=
  DagTree.entry 2316619970 69879734533 142006616584 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814274, opp0 := 69879800069, next0 := 142010876424, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320814274, opp0 := 69879800069, next0 := 142010876424, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685506, opp0 := 69883928837, next0 := 142010876424, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316685506, opp0 := 69883928837, next0 := 142010876424, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685506, opp0 := 70148169989, next0 := 142275117576, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2316685506, opp0 := 70148169989, next0 := 142275117576, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 98))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_304 : DagTree := DagTree.split p15_ent_302 144323236474 p15_ent_303

private noncomputable def p15_sub_305 : DagTree := DagTree.split p15_sub_301 144323204806 p15_sub_304

private noncomputable def p15_ent_306 : DagTree :=
  DagTree.entry 2316620482 69879735557 142006618120 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 69879801093, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 69879801093, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 69883929861, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 69883929861, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 70148171013, next0 := 142275119112, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 70148171013, next0 := 142275119112, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 74174702853, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 2359296, 262144, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 74174702853, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 5896159, 536771, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_307 : DagTree :=
  DagTree.entry 2316619970 69879800065 142006682116 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814274, opp0 := 69879800069, next0 := 142010876424, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320814274, opp0 := 69879800069, next0 := 142010876424, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 69883994369, next0 := 142010876424, footprint := 48, threats := ⟨3271557120, 2695168, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 69883994369, next0 := 142010876424, footprint := 79, threats := ⟨206159229123, 5560287, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 70148235521, next0 := 142275117576, footprint := 40, threats := ⟨3222011904, 327680, 0, 2162696⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 70148235521, next0 := 142275117576, footprint := 87, threats := ⟨206208774339, 7927775, 798915, 4228624⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 74174767361, next0 := 146301649416, footprint := 24, threats := ⟨51118080, 2359296, 262144, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 74174767361, next0 := 146301649416, footprint := 103, threats := ⟨209379668163, 5896159, 536771, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_308 : DagTree := DagTree.split p15_ent_306 144323238602 p15_ent_307

private noncomputable def p15_ent_309 : DagTree :=
  DagTree.entry 2316620482 69879801089 142006683652 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 69879801093, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 69879801093, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2585055938, opp0 := 69883995393, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 16, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2585055938, opp0 := 69883995393, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255439, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 70148236545, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 70148236545, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316620486, opp0 := 74174768385, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 2360320, 262144, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2316620486, opp0 := 74174768385, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 5895135, 536771, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_310 : DagTree :=
  DagTree.entry 2316619866 69883928709 142010810656 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 69883928965, next0 := 142010876448, footprint := 48, threats := ⟨3271557120, 2629760, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316685402, opp0 := 69883928965, next0 := 142010876448, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316620122, opp0 := 69883994245, next0 := 142010876448, footprint := 48, threats := ⟨3271557120, 2695296, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316620122, opp0 := 69883994245, next0 := 142010876448, footprint := 79, threats := ⟨206159229123, 5560159, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316620122, opp0 := 70152364165, next0 := 142279246368, footprint := 36, threats := ⟨3221237760, 65536, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2316620122, opp0 := 70152364165, next0 := 142279246368, footprint := 91, threats := ⟨206209548483, 8189919, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316620122, opp0 := 74178896005, next0 := 146305778208, footprint := 20, threats := ⟨50343936, 2130560, 4225, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2316620122, opp0 := 74178896005, next0 := 146305778208, footprint := 107, threats := ⟨209380442307, 6124895, 794690, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_311 : DagTree := DagTree.split p15_ent_309 144323304134 p15_ent_310

private noncomputable def p15_sub_312 : DagTree := DagTree.split p15_sub_308 144323302086 p15_sub_311

private noncomputable def p15_sub_313 : DagTree := DagTree.split p15_sub_305 144323236554 p15_sub_312

noncomputable def p15_chunk_314 : DagTree := p15_sub_313

private noncomputable def p15_ent_315 : DagTree :=
  DagTree.entry 2316619970 69883928833 142010810884 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316685506, opp0 := 69883928837, next0 := 142010876424, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316685506, opp0 := 69883928837, next0 := 142010876424, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 69883994369, next0 := 142010876424, footprint := 48, threats := ⟨3271557120, 2695168, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 69883994369, next0 := 142010876424, footprint := 79, threats := ⟨206159229123, 5560287, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 70152364289, next0 := 142279246344, footprint := 36, threats := ⟨3221237760, 65544, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 70152364289, next0 := 142279246344, footprint := 91, threats := ⟨206209548483, 8189911, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 74178896129, next0 := 146305778184, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2316619974, opp0 := 74178896129, next0 := 146305778184, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p15_ent_316 : DagTree :=
  DagTree.entry 2316620482 69883929857 142010812420 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 69883929861, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 69883929861, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2585055938, opp0 := 69883995393, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 16, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2585055938, opp0 := 69883995393, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255439, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 70152365313, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2316686018, opp0 := 70152365313, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316620486, opp0 := 74178897153, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2316620486, opp0 := 74178897153, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p15_sub_317 : DagTree := DagTree.split p15_ent_315 144327430854 p15_ent_316

private noncomputable def p15_ent_318 : DagTree :=
  DagTree.entry 2322882714 69877731653 142010876448 [(4, .toTable 6)]

private noncomputable def p15_ent_319 : DagTree :=
  DagTree.entry 2333343948 69862953219 142006559248 [(2, .toTable 2)]

private noncomputable def p15_sub_320 : DagTree := DagTree.split p15_ent_318 144333759162 p15_ent_319

private noncomputable def p15_sub_321 : DagTree := DagTree.split p15_sub_317 144327432902 p15_sub_320

private noncomputable def p15_ent_322 : DagTree :=
  DagTree.entry 2333345216 69862961665 142006568962 [(0, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p15_ent_323 : DagTree :=
  DagTree.entry 2333360332 69862961411 142006583824 [(0, .toTable 2), (1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p15_sub_324 : DagTree := DagTree.split p15_ent_322 144339914178 p15_ent_323

private noncomputable def p15_ent_325 : DagTree :=
  DagTree.entry 2333361600 69862961667 142006585348 []

private noncomputable def p15_ent_326 : DagTree :=
  DagTree.entry 2333393100 69862961427 142006616608 [(2, .toTable 4), (3, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p15_ent_327 : DagTree :=
  DagTree.entry 2333393100 69867155715 142010810896 [(0, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p15_sub_328 : DagTree := DagTree.split p15_ent_326 144340009708 p15_ent_327

private noncomputable def p15_sub_329 : DagTree := DagTree.split p15_ent_325 144339946948 p15_sub_328

private noncomputable def p15_sub_330 : DagTree := DagTree.split p15_sub_324 144339944156 p15_sub_329

private noncomputable def p15_sub_331 : DagTree := DagTree.split p15_sub_321 144339903196 p15_sub_330

noncomputable def p15_chunk_332 : DagTree := p15_sub_331

noncomputable def p15_node_333 : DagTree := DagTree.split p15_chunk_314 144327430522 p15_chunk_332

private noncomputable def p15_ent_334 : DagTree :=
  DagTree.entry 2337554636 69862961923 142010778640 [(0, .toTable 2), (1, .toTable 6), (2, .toTable 6), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_ent_335 : DagTree :=
  DagTree.entry 2337554636 69862994179 142010810896 [(0, .toTable 6), (1, .toTable 6), (2, .toTable 6), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p15_sub_336 : DagTree := DagTree.split p15_ent_334 144348333276 p15_ent_335

private noncomputable def p15_ent_337 : DagTree :=
  DagTree.entry 2337587404 69862961939 142010811424 [(1, .toTable 6)]

private noncomputable def p15_ent_338 : DagTree :=
  DagTree.entry 2337571011 69863043332 142010876424 [(0, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927505603, opp0 := 74158010628, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10927505603, opp0 := 74158010628, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_339 : DagTree := DagTree.split p15_ent_337 144348398828 p15_ent_338

private noncomputable def p15_sub_340 : DagTree := DagTree.split p15_sub_336 144348365532 p15_sub_339

private noncomputable def p15_ent_341 : DagTree :=
  DagTree.entry 2337571013 69863043330 142010876424 [(0, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927505605, opp0 := 74158010626, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10927505605, opp0 := 74158010626, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_342 : DagTree :=
  DagTree.entry 2337571523 69863043340 142010876944 [(1, .toTable 6)]

private noncomputable def p15_sub_343 : DagTree := DagTree.split p15_ent_341 144348447437 p15_ent_342

private noncomputable def p15_ent_344 : DagTree :=
  DagTree.entry 2337571525 69863043338 142010876944 [(1, .toTable 6)]

private noncomputable def p15_ent_345 : DagTree :=
  DagTree.entry 2337571521 69863044352 142010877954 [(0, .toMirror 6), (4, .toMirror 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927506113, opp0 := 74158011648, next0 := 154895779842, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10927506113, opp0 := 74158011648, next0 := 154895779842, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p15_ent_346 : DagTree :=
  DagTree.entry 2349609180 69850891011 142010762272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2618044636, opp0 := 69850892035, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2618044636, opp0 := 69850892035, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2349610204, opp0 := 70119326467, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2349610204, opp0 := 70119326467, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_347 : DagTree := DagTree.split p15_ent_345 144348449475 p15_ent_346

private noncomputable def p15_sub_348 : DagTree := DagTree.split p15_ent_344 144348448469 p15_sub_347

private noncomputable def p15_sub_349 : DagTree := DagTree.split p15_sub_343 144348448467 p15_sub_348

private noncomputable def p15_sub_350 : DagTree := DagTree.split p15_sub_340 144348447435 p15_sub_349

noncomputable def p15_chunk_351 : DagTree := p15_sub_350

private noncomputable def p15_ent_352 : DagTree :=
  DagTree.entry 2349641948 69850907395 142010811424 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2349707484, opp0 := 69850908419, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2349707484, opp0 := 69850908419, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2349642972, opp0 := 69850972931, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2179328, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2349642972, opp0 := 69850972931, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6076127, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2349642972, opp0 := 70119342851, next0 := 142279247904, footprint := 36, threats := ⟨3221237760, 65536, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2349642972, opp0 := 70119342851, next0 := 142279247904, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_353 : DagTree :=
  DagTree.entry 2366931392 69829423616 142006617089 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 65))), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_sub_354 : DagTree := DagTree.split p15_ent_352 144360453372 p15_ent_353

private noncomputable def p15_ent_355 : DagTree :=
  DagTree.entry 2366931393 69829424640 142006618114 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125697, opp0 := 69829490176, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125697, opp0 := 69829490176, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 69833618944, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 69833618944, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 70097860096, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 70097860096, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74124391936, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74124391936, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_356 : DagTree :=
  DagTree.entry 2366931397 69829424642 142006618120 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125701, opp0 := 69829490178, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125701, opp0 := 69829490178, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 69833618946, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 69833618946, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 70097860098, next0 := 142275119112, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 70097860098, next0 := 142275119112, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 74124391938, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 74124391938, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_sub_357 : DagTree := DagTree.split p15_ent_355 144373549507 p15_ent_356

private noncomputable def p15_sub_358 : DagTree := DagTree.split p15_sub_354 144373548481 p15_sub_357

private noncomputable def p15_ent_359 : DagTree :=
  DagTree.entry 2366931413 69829424650 142006618144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125717, opp0 := 69829490186, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125717, opp0 := 69829490186, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 69833618954, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 69833618954, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 70097860106, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 70097860106, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 74124391946, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 74124391946, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_360 : DagTree :=
  DagTree.entry 2366931393 69829489152 142006682626 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125697, opp0 := 69829490176, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125697, opp0 := 69829490176, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 69833683456, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 69833683456, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70097924608, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 598016, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70097924608, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7657439, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74124456448, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74124456448, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_sub_361 : DagTree := DagTree.split p15_ent_359 144373549557 p15_ent_360

private noncomputable def p15_ent_362 : DagTree :=
  DagTree.entry 2366931397 69829489154 142006682632 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125701, opp0 := 69829490178, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125701, opp0 := 69829490178, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 69833683458, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 69833683458, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70097924610, next0 := 142275119112, footprint := 40, threats := ⟨3222011904, 598016, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70097924610, next0 := 142275119112, footprint := 87, threats := ⟨206208774339, 7657439, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74124456450, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74124456450, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_363 : DagTree :=
  DagTree.entry 2366931413 69829489162 142006682656 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125717, opp0 := 69829490186, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371125717, opp0 := 69829490186, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 69833683466, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 69833683466, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70097924618, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 598016, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70097924618, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7657439, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74124456458, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74124456458, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_364 : DagTree :=
  DagTree.entry 2366931393 69833617920 142010811394 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 69833618944, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 69833618944, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 69833683456, next0 := 142010877954, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 69833683456, next0 := 142010877954, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70102053376, next0 := 142279247874, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70102053376, next0 := 142279247874, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74128585216, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74128585216, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_sub_365 : DagTree := DagTree.split p15_ent_363 144373614069 p15_ent_364

private noncomputable def p15_sub_366 : DagTree := DagTree.split p15_ent_362 144373614029 p15_sub_365

private noncomputable def p15_sub_367 : DagTree := DagTree.split p15_sub_361 144373614019 p15_sub_366

private noncomputable def p15_sub_368 : DagTree := DagTree.split p15_sub_358 144373549517 p15_sub_367

noncomputable def p15_chunk_369 : DagTree := p15_sub_368

noncomputable def p15_node_370 : DagTree := DagTree.split p15_chunk_351 144360371452 p15_chunk_369

noncomputable def p15_node_371 : DagTree := DagTree.split p15_node_333 144344203996 p15_node_370

private noncomputable def p15_ent_372 : DagTree :=
  DagTree.entry 2366931397 69833617922 142010811400 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 69833618946, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 69833618946, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 69833683458, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 69833683458, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70102053378, next0 := 142279247880, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70102053378, next0 := 142279247880, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74128585218, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74128585218, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_373 : DagTree :=
  DagTree.entry 2366931413 69833617930 142010811424 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 69833618954, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 69833618954, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 69833683466, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 69833683466, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70102053386, next0 := 142279247904, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70102053386, next0 := 142279247904, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74128585226, next0 := 146305779744, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74128585226, next0 := 146305779744, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_374 : DagTree := DagTree.split p15_ent_372 144377742797 p15_ent_373

private noncomputable def p15_ent_375 : DagTree :=
  DagTree.entry 2186565318 70282420481 142279247880 [(0, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776499910, opp0 := 74577387777, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 10776499910, opp0 := 74577387777, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_376 : DagTree :=
  DagTree.entry 2186565334 70282420489 142279247904 [(2, .toTable 6)]

private noncomputable def p15_sub_377 : DagTree := DagTree.split p15_ent_375 144465813198 p15_ent_376

private noncomputable def p15_sub_378 : DagTree := DagTree.split p15_sub_374 144377742837 p15_sub_377

private noncomputable def p15_ent_379 : DagTree :=
  DagTree.entry 2186596570 70282387717 142279246368 [(2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531162, opp0 := 74577355013, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 2130432, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 10776531162, opp0 := 74577355013, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 6125023, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_380 : DagTree :=
  DagTree.entry 2186565326 70282486017 142279313424 [(0, .toTable 6)]

private noncomputable def p15_sub_381 : DagTree := DagTree.split p15_ent_379 144465842938 p15_ent_380

private noncomputable def p15_ent_382 : DagTree :=
  DagTree.entry 2186597082 70282453253 142279312416 [(1, .toTable 6)]

private noncomputable def p15_ent_383 : DagTree :=
  DagTree.entry 2186630858 70282420485 142279313424 [(0, .toTable 6)]

private noncomputable def p15_ent_384 : DagTree :=
  DagTree.entry 2186662023 70282387544 142279311648 [(1, .toTable 1)]

private noncomputable def p15_sub_385 : DagTree := DagTree.split p15_ent_383 144465944282 p15_ent_384

private noncomputable def p15_sub_386 : DagTree := DagTree.split p15_ent_382 144465909498 p15_sub_385

private noncomputable def p15_sub_387 : DagTree := DagTree.split p15_sub_381 144465878750 p15_sub_386

private noncomputable def p15_sub_388 : DagTree := DagTree.split p15_sub_378 144465813238 p15_sub_387

noncomputable def p15_chunk_389 : DagTree := p15_sub_388

private noncomputable def p15_ent_390 : DagTree :=
  DagTree.entry 2186662490 70282387845 142279312416 [(1, .toTable 6)]

private noncomputable def p15_ent_391 : DagTree :=
  DagTree.entry 2186662535 70282387800 142279312416 [(1, .toTable 6)]

private noncomputable def p15_sub_392 : DagTree := DagTree.split p15_ent_390 144465974906 p15_ent_391

private noncomputable def p15_ent_393 : DagTree :=
  DagTree.entry 2203329984 70265606657 142279198722 [(0, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p15_ent_394 : DagTree :=
  DagTree.entry 2203329988 70265606659 142279198728 []

private noncomputable def p15_sub_395 : DagTree := DagTree.split p15_ent_393 144482528706 p15_ent_394

private noncomputable def p15_sub_396 : DagTree := DagTree.split p15_sub_392 144465974951 p15_sub_395

private noncomputable def p15_ent_397 : DagTree :=
  DagTree.entry 2251563021 70213193730 142275018832 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2251563085, opp0 := 70213193746, next0 := 142275018912, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2251563085, opp0 := 70213193746, next0 := 142275018912, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2251563037, opp0 := 70213193794, next0 := 142275018912, footprint := 40, threats := ⟨3222011904, 2396224, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2251563037, opp0 := 70213193794, next0 := 142275018912, footprint := 87, threats := ⟨206208774339, 5859231, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546530317, opp0 := 70217388034, next0 := 146574180432, footprint := 3, threats := ⟨195, 0, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6546530317, opp0 := 70217388034, next0 := 146574180432, footprint := 124, threats := ⟨209430786048, 8255455, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757325, opp0 := 74508161026, next0 := 146574180432, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2255757325, opp0 := 74508161026, next0 := 146574180432, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_398 : DagTree :=
  DagTree.entry 2251595797 70213193738 142275051616 [(2, .toTable 5)]

private noncomputable def p15_sub_399 : DagTree := DagTree.split p15_ent_397 144526581853 p15_ent_398

private noncomputable def p15_ent_400 : DagTree :=
  DagTree.entry 2251595925 70213193802 142275051808 [(2, .toTable 5)]

private noncomputable def p15_ent_401 : DagTree :=
  DagTree.entry 2251608088 70213181447 142275051616 []

private noncomputable def p15_ent_402 : DagTree :=
  DagTree.entry 2287730774 70181191689 142279184544 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731030, opp0 := 70181191817, next0 := 142279184928, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287731030, opp0 := 70181191817, next0 := 142279184928, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287730902, opp0 := 74476158985, next0 := 146574151968, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 2287730902, opp0 := 74476158985, next0 := 146574151968, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_403 : DagTree := DagTree.split p15_ent_401 144526659704 p15_ent_402

private noncomputable def p15_sub_404 : DagTree := DagTree.split p15_ent_400 144526647733 p15_sub_403

private noncomputable def p15_sub_405 : DagTree := DagTree.split p15_sub_399 144526647413 p15_sub_404

private noncomputable def p15_sub_406 : DagTree := DagTree.split p15_sub_396 144482528716 p15_sub_405

noncomputable def p15_chunk_407 : DagTree := p15_sub_406

noncomputable def p15_node_408 : DagTree := DagTree.split p15_chunk_389 144465973671 p15_chunk_407

private noncomputable def p15_ent_409 : DagTree :=
  DagTree.entry 2287731459 70181191872 142279185412 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287732483, opp0 := 70181191876, next0 := 142279186440, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287732483, opp0 := 70181191876, next0 := 142279186440, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731463, opp0 := 70181192896, next0 := 142279186440, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287731463, opp0 := 70181192896, next0 := 142279186440, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731463, opp0 := 70181195968, next0 := 142279189512, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2287731463, opp0 := 70181195968, next0 := 142279189512, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731463, opp0 := 74476159168, next0 := 146574152712, footprint := 6, threats := ⟨12480, 8, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2287731463, opp0 := 74476159168, next0 := 146574152712, footprint := 121, threats := ⟨209430773763, 8255447, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_ent_410 : DagTree :=
  DagTree.entry 2287731467 70181191876 142279185424 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287732491, opp0 := 70181191892, next0 := 142279186464, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287732491, opp0 := 70181191892, next0 := 142279186464, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731483, opp0 := 70181192900, next0 := 142279186464, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287731483, opp0 := 70181192900, next0 := 142279186464, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731483, opp0 := 74476159172, next0 := 146574152736, footprint := 6, threats := ⟨12480, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2287731483, opp0 := 74476159172, next0 := 146574152736, footprint := 121, threats := ⟨209430773763, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_sub_411 : DagTree := DagTree.split p15_ent_409 144566916871 p15_ent_410

private noncomputable def p15_ent_412 : DagTree :=
  DagTree.entry 2333361600 70131397121 142275020802 [(2, .toTable 2)]

private noncomputable def p15_ent_413 : DagTree :=
  DagTree.entry 2333427136 70131429889 142275119106 [(3, .toMirror 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923361728, opp0 := 74426397185, next0 := 155160020994, footprint := 40, threats := ⟨3222011904, 0, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 10923361728, opp0 := 74426397185, next0 := 155160020994, footprint := 87, threats := ⟨206208774339, 8255455, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p15_sub_414 : DagTree := DagTree.split p15_ent_412 144608382402 p15_ent_413

private noncomputable def p15_sub_415 : DagTree := DagTree.split p15_sub_411 144566916891 p15_sub_414

private noncomputable def p15_ent_416 : DagTree :=
  DagTree.entry 2333458636 70131396883 142275117600 [(3, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74426364179, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 0, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74426364179, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 8255455, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_417 : DagTree :=
  DagTree.entry 2333458636 70135591171 142279311888 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74430558467, next0 := 155164213776, footprint := 33, threats := ⟨3221225475, 0, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10923393228, opp0 := 74430558467, next0 := 155164213776, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_418 : DagTree := DagTree.split p15_ent_416 144608576236 p15_ent_417

private noncomputable def p15_ent_419 : DagTree :=
  DagTree.entry 2335555786 70133495557 142279313424 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p15_ent_420 : DagTree :=
  DagTree.entry 2335556034 70133495309 142279313424 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p15_ent_421 : DagTree :=
  DagTree.entry 2337554636 70131396867 142279213584 [(0, .toTable 6), (1, .toTable 2), (2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 74426364163, next0 := 155164115472, footprint := 33, threats := ⟨3221225475, 8, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 10927489228, opp0 := 74426364163, next0 := 155164115472, footprint := 94, threats := ⟨206209560768, 8255447, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_422 : DagTree := DagTree.split p15_ent_420 144614869458 p15_ent_421

private noncomputable def p15_sub_423 : DagTree := DagTree.split p15_ent_419 144614869210 p15_sub_422

private noncomputable def p15_sub_424 : DagTree := DagTree.split p15_sub_418 144612770524 p15_sub_423

private noncomputable def p15_sub_425 : DagTree := DagTree.split p15_sub_415 144608546242 p15_sub_424

noncomputable def p15_chunk_426 : DagTree := p15_sub_425

private noncomputable def p15_ent_427 : DagTree :=
  DagTree.entry 2337587404 70131397379 142279246864 [(1, .toTable 6)]

private noncomputable def p15_ent_428 : DagTree :=
  DagTree.entry 2337571523 70131478788 142279312392 [(1, .toTable 6)]

private noncomputable def p15_sub_429 : DagTree := DagTree.split p15_ent_427 144616834268 p15_ent_428

private noncomputable def p15_ent_430 : DagTree :=
  DagTree.entry 2337571525 70131478786 142279312392 [(1, .toTable 6)]

private noncomputable def p15_ent_431 : DagTree :=
  DagTree.entry 2339684556 70129366787 142279313424 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p15_sub_432 : DagTree := DagTree.split p15_ent_430 144616883917 p15_ent_431

private noncomputable def p15_sub_433 : DagTree := DagTree.split p15_sub_429 144616883915 p15_sub_432

private noncomputable def p15_ent_434 : DagTree :=
  DagTree.entry 2366931393 70097859072 142275052546 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 70097860096, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 70097860096, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70097924608, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 598016, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70097924608, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7657439, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70102053376, next0 := 142279247874, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 70102053376, next0 := 142279247874, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74392826368, next0 := 146570020866, footprint := 12, threats := ⟨798720, 8, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74392826368, next0 := 146570020866, footprint := 115, threats := ⟨209429987523, 8255447, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_435 : DagTree :=
  DagTree.entry 2366931397 70097859074 142275052552 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 70097860098, next0 := 142275119112, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 70097860098, next0 := 142275119112, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70097924610, next0 := 142275119112, footprint := 40, threats := ⟨3222011904, 598016, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70097924610, next0 := 142275119112, footprint := 87, threats := ⟨206208774339, 7657439, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70102053378, next0 := 142279247880, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 70102053378, next0 := 142279247880, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74392826370, next0 := 146570020872, footprint := 12, threats := ⟨798720, 8, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74392826370, next0 := 146570020872, footprint := 115, threats := ⟨209429987523, 8255447, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_sub_436 : DagTree := DagTree.split p15_ent_434 144641983939 p15_ent_435

private noncomputable def p15_ent_437 : DagTree :=
  DagTree.entry 2366931413 70097859082 142275052576 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 70097860106, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 70097860106, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70097924618, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 598016, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70097924618, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7657439, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70102053386, next0 := 142279247904, footprint := 36, threats := ⟨3221237760, 598024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 70102053386, next0 := 142279247904, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74392826378, next0 := 146570020896, footprint := 12, threats := ⟨798720, 8, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74392826378, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 8255447, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_438 : DagTree :=
  DagTree.entry 2385793048 70078996487 142275051616 []

private noncomputable def p15_ent_439 : DagTree :=
  DagTree.entry 2385813525 70079041610 142275117216 [(1, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p15_sub_440 : DagTree := DagTree.split p15_ent_438 144660844664 p15_ent_439

private noncomputable def p15_sub_441 : DagTree := DagTree.split p15_ent_437 144641983989 p15_sub_440

private noncomputable def p15_sub_442 : DagTree := DagTree.split p15_sub_436 144641983949 p15_sub_441

private noncomputable def p15_sub_443 : DagTree := DagTree.split p15_sub_433 144618997980 p15_sub_442

noncomputable def p15_chunk_444 : DagTree := p15_sub_443

noncomputable def p15_node_445 : DagTree := DagTree.split p15_chunk_426 144616768220 p15_chunk_444

noncomputable def p15_node_446 : DagTree := DagTree.split p15_node_408 144566915318 p15_node_445

noncomputable def p15_node_447 : DagTree := DagTree.split p15_node_371 144377742787 p15_node_446

private noncomputable def p15_ent_448 : DagTree :=
  DagTree.entry 2385778328 70083158343 142279198752 [(5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_ent_449 : DagTree :=
  DagTree.entry 2389966920 70078955655 142279184656 [(0, .toTable 1), (1, .toTable 0), (5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_sub_450 : DagTree := DagTree.split p15_ent_448 144664977080 p15_ent_449

private noncomputable def p15_ent_451 : DagTree :=
  DagTree.entry 2389966936 70078955911 142279184928 [(1, .toTable 1), (5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_ent_452 : DagTree :=
  DagTree.entry 2389967176 70078955671 142279184928 [(1, .toTable 1), (5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_sub_453 : DagTree := DagTree.split p15_ent_451 144669151864 p15_ent_452

private noncomputable def p15_sub_454 : DagTree := DagTree.split p15_sub_450 144669151576 p15_sub_453

private noncomputable def p15_ent_455 : DagTree :=
  DagTree.entry 2389967960 70078956423 142279186464 [(5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_ent_456 : DagTree :=
  DagTree.entry 2389968200 70078956183 142279186464 [(5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_sub_457 : DagTree := DagTree.split p15_ent_455 144669154424 p15_ent_456

private noncomputable def p15_ent_458 : DagTree :=
  DagTree.entry 2455032514 70013953285 142279247880 [(0, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044967106, opp0 := 74308920581, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11044967106, opp0 := 74308920581, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_459 : DagTree :=
  DagTree.entry 2455032530 70013953293 142279247904 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044967122, opp0 := 74308920589, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11044967122, opp0 := 74308920589, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_460 : DagTree := DagTree.split p15_ent_458 144734280394 p15_ent_459

private noncomputable def p15_sub_461 : DagTree := DagTree.split p15_sub_457 144669154664 p15_sub_460

private noncomputable def p15_sub_462 : DagTree := DagTree.split p15_sub_454 144669152104 p15_sub_461

noncomputable def p15_chunk_463 : DagTree := p15_sub_462

private noncomputable def p15_ent_464 : DagTree :=
  DagTree.entry 2455032522 70014018821 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044967114, opp0 := 74308986117, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11044967114, opp0 := 74308986117, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_465 : DagTree :=
  DagTree.entry 2455080963 70013968448 142279311492 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045015555, opp0 := 74308935744, next0 := 155164213380, footprint := 33, threats := ⟨3221225475, 2097154, 1, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11045015555, opp0 := 74308935744, next0 := 155164213380, footprint := 94, threats := ⟨206209560768, 6158301, 798914, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_466 : DagTree := DagTree.split p15_ent_464 144734345946 p15_ent_465

private noncomputable def p15_ent_467 : DagTree :=
  DagTree.entry 2455080971 70013968452 142279311504 [(0, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 74308935748, next0 := 155164213392, footprint := 33, threats := ⟨3221225475, 2097154, 1, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 74308935748, next0 := 155164213392, footprint := 94, threats := ⟨206209560768, 6158301, 798914, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_468 : DagTree :=
  DagTree.entry 2455081099 70013968468 142279311648 [(1, .toTable 1)]

private noncomputable def p15_sub_469 : DagTree := DagTree.split p15_ent_467 144734392475 p15_ent_468

private noncomputable def p15_sub_470 : DagTree := DagTree.split p15_sub_466 144734392455 p15_sub_469

private noncomputable def p15_ent_471 : DagTree :=
  DagTree.entry 2455081611 70013968724 142279312416 [(1, .toTable 5)]

private noncomputable def p15_ent_472 : DagTree :=
  DagTree.entry 2471789255 69997262088 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723847, opp0 := 74292229384, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11061723847, opp0 := 74292229384, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_473 : DagTree := DagTree.split p15_ent_471 144734394027 p15_ent_472

private noncomputable def p15_ent_474 : DagTree :=
  DagTree.entry 2551971926 69916950537 142279184544 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2551972182, opp0 := 69916950665, next0 := 142279184928, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2551972182, opp0 := 69916950665, next0 := 142279184928, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2551972054, opp0 := 74211917833, next0 := 146574151968, footprint := 6, threats := ⟨12480, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 2551972054, opp0 := 74211917833, next0 := 146574151968, footprint := 121, threats := ⟨209430773763, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_475 : DagTree :=
  DagTree.entry 2587173518 69881876817 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11177108110, opp0 := 74176844113, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11177108110, opp0 := 74176844113, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_476 : DagTree :=
  DagTree.entry 2601828556 69863026963 142275117600 [(3, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763148, opp0 := 74157994259, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 0, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 11191763148, opp0 := 74157994259, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 8255455, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_477 : DagTree := DagTree.split p15_ent_475 144866485934 p15_ent_476

private noncomputable def p15_sub_478 : DagTree := DagTree.split p15_ent_474 144831156470 p15_sub_477

private noncomputable def p15_sub_479 : DagTree := DagTree.split p15_sub_473 144751102679 p15_sub_478

private noncomputable def p15_sub_480 : DagTree := DagTree.split p15_sub_470 144734392747 p15_sub_479

noncomputable def p15_chunk_481 : DagTree := p15_sub_480

noncomputable def p15_node_482 : DagTree := DagTree.split p15_chunk_463 144734280434 p15_chunk_481

private noncomputable def p15_ent_483 : DagTree :=
  DagTree.entry 2601780672 69867155969 142279198722 [(0, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toTable 2)]

private noncomputable def p15_ent_484 : DagTree :=
  DagTree.entry 2601797056 69867155971 142279215108 []

private noncomputable def p15_sub_485 : DagTree := DagTree.split p15_ent_483 144880979394 p15_ent_484

private noncomputable def p15_ent_486 : DagTree :=
  DagTree.entry 2601828556 69867155731 142279246368 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763148, opp0 := 74162123027, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 0, 4098, 2162704⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11191763148, opp0 := 74162123027, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 8255455, 794817, 4228616⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_487 : DagTree :=
  DagTree.entry 2601828556 69867221251 142279311888 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763148, opp0 := 74162188547, next0 := 155164213776, footprint := 33, threats := ⟨3221225475, 0, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11191763148, opp0 := 74162188547, next0 := 155164213776, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_488 : DagTree := DagTree.split p15_ent_486 144881074924 p15_ent_487

private noncomputable def p15_sub_489 : DagTree := DagTree.split p15_sub_485 144881012164 p15_sub_488

private noncomputable def p15_ent_490 : DagTree :=
  DagTree.entry 2603974850 69865076481 142279313412 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p15_ent_491 : DagTree :=
  DagTree.entry 3223082186 68738458389 141771802656 [(3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11813016778, opp0 := 73033425685, next0 := 154656704544, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 11813016778, opp0 := 73033425685, next0 := 154656704544, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7518049482, opp0 := 206177411861, next0 := 283505723424, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 7518049482, opp0 := 206177411861, next0 := 283505723424, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_492 : DagTree := DagTree.split p15_ent_490 144883288262 p15_ent_491

private noncomputable def p15_ent_493 : DagTree :=
  DagTree.entry 3223082186 68742587157 141775931424 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11813016778, opp0 := 73037554453, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11813016778, opp0 := 73037554453, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7518049482, opp0 := 206181540629, next0 := 283509852192, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 7518049482, opp0 := 206181540629, next0 := 283509852192, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_494 : DagTree :=
  DagTree.entry 3223082126 68771947345 141805291552 [(2, .toTable 5), (3, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p15_ent_495 : DagTree :=
  DagTree.entry 3223082186 68771947285 141805291552 [(2, .toTable 5), (3, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p15_sub_496 : DagTree := DagTree.split p15_ent_494 145028373678 p15_ent_495

private noncomputable def p15_sub_497 : DagTree := DagTree.split p15_ent_493 144999013610 p15_sub_496

private noncomputable def p15_sub_498 : DagTree := DagTree.split p15_sub_492 144994884842 p15_sub_497

private noncomputable def p15_sub_499 : DagTree := DagTree.split p15_sub_489 144881140444 p15_sub_498

noncomputable def p15_chunk_500 : DagTree := p15_sub_499

private noncomputable def p15_ent_501 : DagTree :=
  DagTree.entry 3223147674 68776141637 141809551392 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365402, opp0 := 68843250501, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3357365402, opp0 := 68843250501, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p15_ent_502 : DagTree :=
  DagTree.entry 3239354433 68755673218 141805289732 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 3), (3, .toTable 5), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p15_sub_503 : DagTree := DagTree.split p15_ent_501 145032699066 p15_ent_502

private noncomputable def p15_ent_504 : DagTree :=
  DagTree.entry 3239354433 68755673472 141805289986 [(0, .toTable 5), (1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3243548737, opp0 := 68755739008, next0 := 141809549826, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 3243548737, opp0 := 68755739008, next0 := 141809549826, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p15_ent_505 : DagTree :=
  DagTree.entry 3239355457 68755673984 141805291522 [(0, .toTable 5), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3243549761, opp0 := 68755739520, next0 := 141809551362, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 3243549761, opp0 := 68755739520, next0 := 141809551362, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p15_sub_506 : DagTree := DagTree.split p15_ent_504 145044644419 p15_ent_505

private noncomputable def p15_sub_507 : DagTree := DagTree.split p15_sub_503 145044644165 p15_sub_506

private noncomputable def p15_ent_508 : DagTree :=
  DagTree.entry 3239354560 68759867393 141809484034 [(0, .toTable 4), (1, .toMirror 5), (2, .toMirror 5), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p15_ent_509 : DagTree :=
  DagTree.entry 3239354560 68759932928 141809549569 [(0, .toMirror 5), (1, .toMirror 5), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p15_sub_510 : DagTree := DagTree.split p15_ent_508 145048838594 p15_ent_509

private noncomputable def p15_ent_511 : DagTree :=
  DagTree.entry 3243548737 68755738754 141809549572 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3243548993, opp0 := 68755738758, next0 := 141809549832, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 3243548993, opp0 := 68755738758, next0 := 141809549832, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3243548741, opp0 := 68755739010, next0 := 141809549832, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 3243548741, opp0 := 68755739010, next0 := 141809549832, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_512 : DagTree :=
  DagTree.entry 3256094727 68805992520 141872349328 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 4), (4, .toTable 5), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p15_ent_513 : DagTree :=
  DagTree.entry 3256111111 68805992536 141872365728 [(2, .toTable 4)]

private noncomputable def p15_sub_514 : DagTree := DagTree.split p15_ent_512 145128444055 p15_ent_513

private noncomputable def p15_sub_515 : DagTree := DagTree.split p15_ent_511 145053098309 p15_sub_514

private noncomputable def p15_sub_516 : DagTree := DagTree.split p15_sub_510 145048904129 p15_sub_515

private noncomputable def p15_sub_517 : DagTree := DagTree.split p15_sub_507 145044646979 p15_sub_516

noncomputable def p15_chunk_518 : DagTree := p15_sub_517

noncomputable def p15_node_519 : DagTree := DagTree.split p15_chunk_500 145028373738 p15_chunk_518

noncomputable def p15_node_520 : DagTree := DagTree.split p15_node_482 144876946156 p15_node_519

private noncomputable def p15_ent_521 : DagTree :=
  DagTree.entry 3256111111 68805992648 141872365840 []

private noncomputable def p15_ent_522 : DagTree :=
  DagTree.entry 3256119808 68805984704 141872366593 [(2, .toTable 5)]

private noncomputable def p15_sub_523 : DagTree := DagTree.split p15_ent_521 145128476951 p15_ent_522

private noncomputable def p15_ent_524 : DagTree :=
  DagTree.entry 3260891218 68805505165 141876658464 [(6, .toTable 5)]

private noncomputable def p15_ent_525 : DagTree :=
  DagTree.entry 3273408643 68788727900 141872398624 [(6, .toTable 5)]

private noncomputable def p15_sub_526 : DagTree := DagTree.split p15_ent_524 145137549682 p15_ent_525

private noncomputable def p15_sub_527 : DagTree := DagTree.split p15_sub_523 145128486401 p15_sub_526

private noncomputable def p15_ent_528 : DagTree :=
  DagTree.entry 3273393293 68792890194 141876545568 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_ent_529 : DagTree :=
  DagTree.entry 3277602882 68788727837 141876592800 [(6, .toTable 5)]

private noncomputable def p15_sub_530 : DagTree := DagTree.split p15_ent_528 145149938861 p15_ent_529

private noncomputable def p15_ent_531 : DagTree :=
  DagTree.entry 3277602882 68788793357 141876658320 [(6, .toTable 5)]

private noncomputable def p15_ent_532 : DagTree :=
  DagTree.entry 3306463424 68759867395 141876592900 [(4, .toMirror 5)]

private noncomputable def p15_ent_533 : DagTree :=
  DagTree.entry 3260380672 68940235201 142010877954 [(4, .toTable 0)]

private noncomputable def p15_sub_534 : DagTree := DagTree.split p15_ent_532 145183056324 p15_ent_533

private noncomputable def p15_sub_535 : DagTree := DagTree.split p15_ent_531 145154261202 p15_sub_534

private noncomputable def p15_sub_536 : DagTree := DagTree.split p15_sub_530 145154195682 p15_sub_535

private noncomputable def p15_sub_537 : DagTree := DagTree.split p15_sub_527 145145807267 p15_sub_536

noncomputable def p15_chunk_538 : DagTree := p15_sub_537

private noncomputable def p15_ent_539 : DagTree :=
  DagTree.entry 3325313025 68871041026 142006616132 []

private noncomputable def p15_ent_540 : DagTree :=
  DagTree.entry 3357299854 68839056209 142006618144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361494158, opp0 := 68839121745, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361494158, opp0 := 68839121745, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 68843250513, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 68843250513, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 69107491665, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 69107491665, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 73134023505, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 73134023505, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_541 : DagTree := DagTree.split p15_ent_539 145331929157 p15_ent_540

private noncomputable def p15_ent_542 : DagTree :=
  DagTree.entry 3357299914 68839056149 142006618144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361494218, opp0 := 68839121685, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361494218, opp0 := 68839121685, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 68843250453, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 68843250453, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 69107491605, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 69107491605, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 73134023445, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 73134023445, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_543 : DagTree :=
  DagTree.entry 3390321152 68805984704 142006567937 [(0, .toTable 2), (1, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p15_sub_544 : DagTree := DagTree.split p15_ent_542 145363918058 p15_ent_543

private noncomputable def p15_sub_545 : DagTree := DagTree.split p15_sub_541 145363917998 p15_sub_544

private noncomputable def p15_ent_546 : DagTree :=
  DagTree.entry 3390321153 68805985728 142006568962 [(0, .toTable 3), (3, .toTable 0), (4, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394515457, opp0 := 73100953024, next0 := 146305730562, footprint := 20, threats := ⟨50343936, 2130050, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3394515457, opp0 := 73100953024, next0 := 146305730562, footprint := 107, threats := ⟨209380442307, 6125405, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_547 : DagTree :=
  DagTree.entry 3390337536 68805984705 142006584322 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_548 : DagTree := DagTree.split p15_ent_546 145396890115 p15_ent_547

private noncomputable def p15_ent_549 : DagTree :=
  DagTree.entry 3390328839 68806025304 142006616224 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523143, opp0 := 68806090840, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523143, opp0 := 68806090840, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 68810219608, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 68810219608, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 69074460760, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 69074460760, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 73100992600, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2130048, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 73100992600, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 6125407, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_550 : DagTree :=
  DagTree.entry 3390312455 68810186824 142010761360 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328839, opp0 := 68810186840, next0 := 142010777760, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390328839, opp0 := 68810186840, next0 := 142010777760, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328839, opp0 := 69078622280, next0 := 142279213200, footprint := 33, threats := ⟨3221225475, 2, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390328839, opp0 := 69078622280, next0 := 142279213200, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328839, opp0 := 73105154120, next0 := 146305745040, footprint := 17, threats := ⟨50331651, 2130050, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 3390328839, opp0 := 73105154120, next0 := 146305745040, footprint := 110, threats := ⟨209380454592, 6125405, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_551 : DagTree :=
  DagTree.entry 3390313152 68810187009 142010762242 [(0, .toTable 5), (1, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_sub_552 : DagTree := DagTree.split p15_ent_550 145401073815 p15_ent_551

private noncomputable def p15_sub_553 : DagTree := DagTree.split p15_ent_549 145396945063 p15_sub_552

private noncomputable def p15_sub_554 : DagTree := DagTree.split p15_sub_548 145396921858 p15_sub_553

private noncomputable def p15_sub_555 : DagTree := DagTree.split p15_sub_545 145396889089 p15_sub_554

noncomputable def p15_chunk_556 : DagTree := p15_sub_555

noncomputable def p15_node_557 : DagTree := DagTree.split p15_chunk_538 145271258626 p15_chunk_556

private noncomputable def p15_ent_558 : DagTree :=
  DagTree.entry 3390321153 68810179008 142010762242 [(0, .toTable 5), (1, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p15_ent_559 : DagTree :=
  DagTree.entry 3390321155 68810180032 142010763268 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337539, opp0 := 68810180036, next0 := 142010779656, footprint := 48, threats := ⟨3271557120, 2654208, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390337539, opp0 := 68810180036, next0 := 142010779656, footprint := 79, threats := ⟨206159229123, 5601247, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337539, opp0 := 69078615488, next0 := 142279215108, footprint := 33, threats := ⟨3221225475, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390337539, opp0 := 69078615488, next0 := 142279215108, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390321159, opp0 := 73105147328, next0 := 146305730568, footprint := 20, threats := ⟨50343936, 2131072, 4224, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390321159, opp0 := 73105147328, next0 := 146305730568, footprint := 107, threats := ⟨209380442307, 6124383, 794691, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_560 : DagTree := DagTree.split p15_ent_558 145401083395 p15_ent_559

private noncomputable def p15_ent_561 : DagTree :=
  DagTree.entry 3390329536 68810188033 142010779650 [(2, .toTable 0)]

private noncomputable def p15_ent_562 : DagTree :=
  DagTree.entry 3390329538 68810220801 142010812420 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 68810220805, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 68810220805, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764994, opp0 := 68810286337, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 16, 2, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3658764994, opp0 := 68810286337, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255439, 798913, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 69078656257, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 69078656257, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73105188097, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73105188097, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_563 : DagTree := DagTree.split p15_ent_561 145401109186 p15_ent_562

private noncomputable def p15_sub_564 : DagTree := DagTree.split p15_sub_560 145401084423 p15_sub_563

private noncomputable def p15_ent_565 : DagTree :=
  DagTree.entry 3394515457 68805985730 142010763268 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 68805985734, next0 := 142010779656, footprint := 48, threats := ⟨3271557120, 2654208, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 68805985734, next0 := 142010779656, footprint := 79, threats := ⟨206159229123, 5601247, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 69074421186, next0 := 142279215108, footprint := 33, threats := ⟨3221225475, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 69074421186, next0 := 142279215108, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394515461, opp0 := 73100953026, next0 := 146305730568, footprint := 20, threats := ⟨50343936, 2130050, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3394515461, opp0 := 73100953026, next0 := 146305730568, footprint := 107, threats := ⟨209380442307, 6125405, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_566 : DagTree :=
  DagTree.entry 3256111239 69208645704 142275019024 []

private noncomputable def p15_sub_567 : DagTree := DagTree.split p15_ent_565 145405278725 p15_ent_566

private noncomputable def p15_ent_568 : DagTree :=
  DagTree.entry 3260313603 69208670400 142279246084 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p15_ent_569 : DagTree :=
  DagTree.entry 3260313611 69208670404 142279246096 [(1, .toTable 1)]

private noncomputable def p15_ent_570 : DagTree :=
  DagTree.entry 3260314115 69208670656 142279246852 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_sub_571 : DagTree := DagTree.split p15_ent_569 145539559707 p15_ent_570

private noncomputable def p15_sub_572 : DagTree := DagTree.split p15_ent_568 145539559687 p15_sub_571

private noncomputable def p15_sub_573 : DagTree := DagTree.split p15_sub_567 145531130263 p15_sub_572

private noncomputable def p15_sub_574 : DagTree := DagTree.split p15_sub_564 145401141958 p15_sub_573

noncomputable def p15_chunk_575 : DagTree := p15_sub_574

private noncomputable def p15_ent_576 : DagTree :=
  DagTree.entry 3260314123 69208670660 142279246864 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_ent_577 : DagTree :=
  DagTree.entry 3260314119 69208671680 142279247880 [(0, .toTable 0)]

private noncomputable def p15_sub_578 : DagTree := DagTree.split p15_ent_576 145539560987 p15_ent_577

private noncomputable def p15_ent_579 : DagTree :=
  DagTree.entry 3260314135 69208671688 142279247904 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248727, opp0 := 73503638984, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 2129920, 4224, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11850248727, opp0 := 73503638984, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 6125535, 794691, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_580 : DagTree :=
  DagTree.entry 3260314139 69208671684 142279247904 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248731, opp0 := 73503638980, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 2129920, 4224, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11850248731, opp0 := 73503638980, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 6125535, 794691, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_581 : DagTree := DagTree.split p15_ent_579 145539562039 p15_ent_580

private noncomputable def p15_sub_582 : DagTree := DagTree.split p15_sub_578 145539561999 p15_sub_581

private noncomputable def p15_ent_583 : DagTree :=
  DagTree.entry 3260315147 69208670676 142279247904 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850249739, opp0 := 73503637972, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 2129920, 4224, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11850249739, opp0 := 73503637972, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 6125535, 794691, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_584 : DagTree :=
  DagTree.entry 3260313607 69208735936 142279311624 []

private noncomputable def p15_sub_585 : DagTree := DagTree.split p15_ent_583 145539563051 p15_ent_584

private noncomputable def p15_ent_586 : DagTree :=
  DagTree.entry 3260314119 69208736192 142279312392 [(0, .toTable 0)]

private noncomputable def p15_ent_587 : DagTree :=
  DagTree.entry 3260314135 69208736200 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248727, opp0 := 73503703496, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11850248727, opp0 := 73503703496, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_588 : DagTree :=
  DagTree.entry 3260314139 69208736196 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248731, opp0 := 73503703492, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11850248731, opp0 := 73503703492, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_589 : DagTree := DagTree.split p15_ent_587 145539626551 p15_ent_588

private noncomputable def p15_sub_590 : DagTree := DagTree.split p15_ent_586 145539626511 p15_sub_589

private noncomputable def p15_sub_591 : DagTree := DagTree.split p15_sub_585 145539625231 p15_sub_590

private noncomputable def p15_sub_592 : DagTree := DagTree.split p15_sub_582 145539562043 p15_sub_591

noncomputable def p15_chunk_593 : DagTree := p15_sub_592

noncomputable def p15_node_594 : DagTree := DagTree.split p15_chunk_575 145539560967 p15_chunk_593

noncomputable def p15_node_595 : DagTree := DagTree.split p15_node_557 145401075394 p15_node_594

noncomputable def p15_node_596 : DagTree := DagTree.split p15_node_520 145128476839 p15_node_595

noncomputable def p15_node_597 : DagTree := DagTree.split p15_node_447 144660930741 p15_node_596

noncomputable def p15_node_598 : DagTree := DagTree.split p15_node_298 144298481466 p15_node_597

private noncomputable def p15_ent_599 : DagTree :=
  DagTree.entry 3260379653 69208670658 142279312392 [(0, .toTable 1), (1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314245, opp0 := 73503637954, next0 := 155164214280, footprint := 34, threats := ⟨3221225664, 2130440, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11850314245, opp0 := 73503637954, next0 := 155164214280, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_600 : DagTree :=
  DagTree.entry 3260380674 69208670657 142279313412 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315266, opp0 := 73503637953, next0 := 155164215300, footprint := 33, threats := ⟨3221225475, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11850315266, opp0 := 73503637953, next0 := 155164215300, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_601 : DagTree := DagTree.split p15_ent_599 145539692045 p15_ent_600

private noncomputable def p15_ent_602 : DagTree :=
  DagTree.entry 3260380677 69208670666 142279313424 [(0, .toTable 6)]

private noncomputable def p15_ent_603 : DagTree :=
  DagTree.entry 3260380682 69208670661 142279313424 [(0, .toTable 6)]

private noncomputable def p15_sub_604 : DagTree := DagTree.split p15_ent_602 145539694101 p15_ent_603

private noncomputable def p15_sub_605 : DagTree := DagTree.split p15_sub_601 145539694086 p15_sub_604

private noncomputable def p15_ent_606 : DagTree :=
  DagTree.entry 3260380684 69208670659 142279313424 [(0, .toTable 6)]

private noncomputable def p15_ent_607 : DagTree :=
  DagTree.entry 3363136148 69105914187 142279312416 [(1, .toTable 6)]

private noncomputable def p15_sub_608 : DagTree := DagTree.split p15_ent_606 145539694108 p15_ent_607

private noncomputable def p15_ent_609 : DagTree :=
  DagTree.entry 3363136652 69105914691 142279313424 [(0, .toTable 6)]

private noncomputable def p15_ent_610 : DagTree :=
  DagTree.entry 3390312449 69074427904 142275002434 [(1, .toTable 5)]

private noncomputable def p15_sub_611 : DagTree := DagTree.split p15_ent_609 145642450076 p15_ent_610

private noncomputable def p15_sub_612 : DagTree := DagTree.split p15_sub_608 145642448564 p15_sub_611

private noncomputable def p15_sub_613 : DagTree := DagTree.split p15_sub_605 145539694106 p15_sub_612

noncomputable def p15_chunk_614 : DagTree := p15_sub_613

private noncomputable def p15_ent_615 : DagTree :=
  DagTree.entry 3390337536 69074420160 142275019777 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_616 : DagTree :=
  DagTree.entry 3390337537 69074421184 142275020802 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 69074453952, next0 := 142279247874, footprint := 36, threats := ⟨3221237760, 2, 4224, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 69074453952, next0 := 142279247874, footprint := 91, threats := ⟨206209548483, 8255453, 794691, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_617 : DagTree := DagTree.split p15_ent_615 145665357313 p15_ent_616

private noncomputable def p15_ent_618 : DagTree :=
  DagTree.entry 3390312896 69078622209 142279197186 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329280, opp0 := 69078622721, next0 := 142279214082, footprint := 34, threats := ⟨3221225664, 2, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 3390329280, opp0 := 69078622721, next0 := 142279214082, footprint := 93, threats := ⟨206209560579, 8255453, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_619 : DagTree :=
  DagTree.entry 3390329536 69078622465 142279214082 [(2, .toTable 0)]

private noncomputable def p15_sub_620 : DagTree := DagTree.split p15_ent_618 145669510082 p15_ent_619

private noncomputable def p15_sub_621 : DagTree := DagTree.split p15_sub_617 145665358339 p15_sub_620

private noncomputable def p15_ent_622 : DagTree :=
  DagTree.entry 3390337537 69078614464 142279214082 [(2, .toTable 0)]

private noncomputable def p15_ent_623 : DagTree :=
  DagTree.entry 3390329538 69078655233 142279246852 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 69078655237, next0 := 142279247880, footprint := 36, threats := ⟨3221237760, 65536, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 69078655237, next0 := 142279247880, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 69078656257, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 69078656257, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 69078720769, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 65536, 2, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 69078720769, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8189919, 798913, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73373622529, next0 := 146574214152, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73373622529, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_624 : DagTree := DagTree.split p15_ent_622 145669551619 p15_ent_623

private noncomputable def p15_ent_625 : DagTree :=
  DagTree.entry 3390337539 69078647232 142279246852 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338563, opp0 := 69078647236, next0 := 142279247880, footprint := 36, threats := ⟨3221237760, 65536, 4224, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390338563, opp0 := 69078647236, next0 := 142279247880, footprint := 91, threats := ⟨206209548483, 8189919, 794691, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403075, opp0 := 69078648256, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390403075, opp0 := 69078648256, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338563, opp0 := 69078712768, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 65536, 2, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3390338563, opp0 := 69078712768, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8189919, 798913, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73373614528, next0 := 146574214152, footprint := 6, threats := ⟨12480, 1032, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73373614528, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8254423, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_626 : DagTree :=
  DagTree.entry 3456893187 69007839936 142274995204 []

private noncomputable def p15_ent_627 : DagTree :=
  DagTree.entry 3456893187 69012030144 142279185412 [(6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_sub_628 : DagTree := DagTree.split p15_ent_626 145731888391 p15_ent_627

private noncomputable def p15_sub_629 : DagTree := DagTree.split p15_ent_625 145669584391 p15_sub_628

private noncomputable def p15_sub_630 : DagTree := DagTree.split p15_sub_624 145669576390 p15_sub_629

private noncomputable def p15_sub_631 : DagTree := DagTree.split p15_sub_621 145669543618 p15_sub_630

noncomputable def p15_chunk_632 : DagTree := p15_sub_631

noncomputable def p15_node_633 : DagTree := DagTree.split p15_chunk_614 145665314883 p15_chunk_632

private noncomputable def p15_ent_634 : DagTree :=
  DagTree.entry 3461087495 69007836888 142279186464 [(6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_ent_635 : DagTree :=
  DagTree.entry 3461087495 69007840968 142279190544 []

private noncomputable def p15_sub_636 : DagTree := DagTree.split p15_ent_634 145740273959 p15_ent_635

private noncomputable def p15_ent_637 : DagTree :=
  DagTree.entry 3461088512 69007839936 142279190529 []

private noncomputable def p15_ent_638 : DagTree :=
  DagTree.entry 3461088514 69007839937 142279190532 []

private noncomputable def p15_sub_639 : DagTree := DagTree.split p15_ent_637 145740279041 p15_ent_638

private noncomputable def p15_sub_640 : DagTree := DagTree.split p15_sub_636 145740278039 p15_sub_639

private noncomputable def p15_ent_641 : DagTree :=
  DagTree.entry 3528733184 68940202432 142279197697 [(0, .toTable 2), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3528733185, opp0 := 68940203456, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 2129922, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3528733185, opp0 := 68940203456, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 6125533, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p15_ent_642 : DagTree :=
  DagTree.entry 3528749568 68940202433 142279214082 [(2, .toTable 1)]

private noncomputable def p15_sub_643 : DagTree := DagTree.split p15_ent_641 145807930881 p15_ent_642

private noncomputable def p15_ent_644 : DagTree :=
  DagTree.entry 3528750592 68940235201 142279247874 [(2, .toMirror 6)]

private noncomputable def p15_ent_645 : DagTree :=
  DagTree.entry 3528749062 68940300481 142279311624 [(1, .toTable 1)]

private noncomputable def p15_ent_646 : DagTree :=
  DagTree.entry 3528749574 68940300737 142279312392 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 73235268033, next0 := 155164214280, footprint := 34, threats := ⟨3221225664, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 73235268033, next0 := 155164214280, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_647 : DagTree := DagTree.split p15_ent_645 145808060686 p15_ent_646

private noncomputable def p15_sub_648 : DagTree := DagTree.split p15_ent_644 145807998466 p15_sub_647

private noncomputable def p15_sub_649 : DagTree := DagTree.split p15_sub_643 145807963650 p15_sub_648

private noncomputable def p15_sub_650 : DagTree := DagTree.split p15_sub_640 145740279046 p15_sub_649

noncomputable def p15_chunk_651 : DagTree := p15_sub_650

private noncomputable def p15_ent_652 : DagTree :=
  DagTree.entry 3528749582 68940301761 142279313424 [(0, .toTable 6)]

private noncomputable def p15_ent_653 : DagTree :=
  DagTree.entry 3528750598 68940300745 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685190, opp0 := 73235268041, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12118685190, opp0 := 73235268041, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_654 : DagTree := DagTree.split p15_ent_652 145808063006 p15_ent_653

private noncomputable def p15_ent_655 : DagTree :=
  DagTree.entry 3528750602 68940300741 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685194, opp0 := 73235268037, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12118685194, opp0 := 73235268037, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_656 : DagTree :=
  DagTree.entry 3528814596 68940234947 142279311624 [(1, .toTable 1)]

private noncomputable def p15_sub_657 : DagTree := DagTree.split p15_ent_655 145808064026 p15_ent_656

private noncomputable def p15_sub_658 : DagTree := DagTree.split p15_sub_654 145808064022 p15_sub_657

private noncomputable def p15_ent_659 : DagTree :=
  DagTree.entry 3528815104 68940235201 142279312386 [(1, .toTable 0)]

private noncomputable def p15_ent_660 : DagTree :=
  DagTree.entry 3528815108 68940235203 142279312392 [(1, .toTable 0)]

private noncomputable def p15_sub_661 : DagTree := DagTree.split p15_ent_659 145808127490 p15_ent_660

private noncomputable def p15_ent_662 : DagTree :=
  DagTree.entry 3528815106 68940236225 142279313412 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749698, opp0 := 73235203521, next0 := 155164215300, footprint := 33, threats := ⟨3221225475, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12118749698, opp0 := 73235203521, next0 := 155164215300, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_663 : DagTree :=
  DagTree.entry 3528815114 68940236229 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749706, opp0 := 73235203525, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12118749706, opp0 := 73235203525, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_664 : DagTree :=
  DagTree.entry 3528815116 68940236227 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749708, opp0 := 73235203523, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12118749708, opp0 := 73235203523, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_665 : DagTree := DagTree.split p15_ent_663 145808128538 p15_ent_664

private noncomputable def p15_sub_666 : DagTree := DagTree.split p15_ent_662 145808128518 p15_sub_665

private noncomputable def p15_sub_667 : DagTree := DagTree.split p15_sub_661 145808127500 p15_sub_666

private noncomputable def p15_sub_668 : DagTree := DagTree.split p15_sub_658 145808126220 p15_sub_667

noncomputable def p15_chunk_669 : DagTree := p15_sub_668

noncomputable def p15_node_670 : DagTree := DagTree.split p15_chunk_651 145808061966 p15_chunk_669

noncomputable def p15_node_671 : DagTree := DagTree.split p15_node_633 145736078599 p15_node_670

private noncomputable def p15_ent_672 : DagTree :=
  DagTree.entry 3562799254 68906125129 142279186464 [(5, .toTable 2), (6, .toTable 5)]

private noncomputable def p15_ent_673 : DagTree :=
  DagTree.entry 3627287168 68837445952 142274995201 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_sub_674 : DagTree := DagTree.split p15_ent_672 145841985718 p15_ent_673

private noncomputable def p15_ent_675 : DagTree :=
  DagTree.entry 3627287170 68837445953 142274995204 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_ent_676 : DagTree :=
  DagTree.entry 3627287178 68837445957 142274995216 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p15_sub_677 : DagTree := DagTree.split p15_ent_675 145902282374 p15_ent_676

private noncomputable def p15_sub_678 : DagTree := DagTree.split p15_sub_674 145902282369 p15_sub_677

private noncomputable def p15_ent_679 : DagTree :=
  DagTree.entry 3627287180 68837445955 142274995216 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p15_ent_680 : DagTree :=
  DagTree.entry 3627287169 68837446976 142274996226 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221761, opp0 := 73132414272, next0 := 155159898114, footprint := 40, threats := ⟨3222011904, 798784, 266240, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221761, opp0 := 73132414272, next0 := 155159898114, footprint := 87, threats := ⟨206208774339, 7456671, 532675, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_681 : DagTree := DagTree.split p15_ent_679 145902282396 p15_ent_680

private noncomputable def p15_ent_682 : DagTree :=
  DagTree.entry 3627287173 68837446978 142274996232 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221765, opp0 := 73132414274, next0 := 155159898120, footprint := 40, threats := ⟨3222011904, 798784, 266240, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221765, opp0 := 73132414274, next0 := 155159898120, footprint := 87, threats := ⟨206208774339, 7456671, 532675, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_683 : DagTree :=
  DagTree.entry 3627287174 68837446977 142274996232 [(0, .toTable 0), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295366, opp0 := 68841641281, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295366, opp0 := 68841641281, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221766, opp0 := 73132414273, next0 := 155159898120, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221766, opp0 := 73132414273, next0 := 155159898120, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_684 : DagTree :=
  DagTree.entry 3627287189 68837446986 142274996256 [(3, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221781, opp0 := 73132414282, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798784, 266240, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221781, opp0 := 73132414282, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456671, 532675, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_685 : DagTree := DagTree.split p15_ent_683 145902283406 p15_ent_684

private noncomputable def p15_sub_686 : DagTree := DagTree.split p15_ent_682 145902283405 p15_sub_685

private noncomputable def p15_sub_687 : DagTree := DagTree.split p15_sub_681 145902283395 p15_sub_686

private noncomputable def p15_sub_688 : DagTree := DagTree.split p15_sub_678 145902282394 p15_sub_687

noncomputable def p15_chunk_689 : DagTree := p15_sub_688

private noncomputable def p15_ent_690 : DagTree :=
  DagTree.entry 3627287190 68837446985 142274996256 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295382, opp0 := 68841641289, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295382, opp0 := 68841641289, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221782, opp0 := 73132414281, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221782, opp0 := 73132414281, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_691 : DagTree :=
  DagTree.entry 3627287194 68837446981 142274996256 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295386, opp0 := 68841641285, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295386, opp0 := 68841641285, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221786, opp0 := 73132414277, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221786, opp0 := 73132414277, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_692 : DagTree := DagTree.split p15_ent_690 145902283446 p15_ent_691

private noncomputable def p15_ent_693 : DagTree :=
  DagTree.entry 3627287196 68837446979 142274996256 [(3, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221788, opp0 := 73132414275, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217221788, opp0 := 73132414275, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_694 : DagTree :=
  DagTree.entry 3627288202 68837445973 142274996256 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627296394, opp0 := 68841640277, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627296394, opp0 := 68841640277, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222794, opp0 := 73132413269, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217222794, opp0 := 73132413269, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_695 : DagTree := DagTree.split p15_ent_693 145902283452 p15_ent_694

private noncomputable def p15_sub_696 : DagTree := DagTree.split p15_sub_692 145902283450 p15_sub_695

private noncomputable def p15_ent_697 : DagTree :=
  DagTree.entry 3627288204 68837445971 142274996256 [(3, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222796, opp0 := 73132413267, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217222796, opp0 := 73132413267, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_ent_698 : DagTree :=
  DagTree.entry 3627288212 68837445963 142274996256 [(3, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222804, opp0 := 73132413259, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 798785, 266240, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 12217222804, opp0 := 73132413259, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7456670, 532675, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p15_sub_699 : DagTree := DagTree.split p15_ent_697 145902284460 p15_ent_698

private noncomputable def p15_ent_700 : DagTree :=
  DagTree.entry 3627287169 68841640256 142279189506 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221761, opp0 := 73136607552, next0 := 155164091394, footprint := 34, threats := ⟨3221225664, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221761, opp0 := 73136607552, next0 := 155164091394, footprint := 93, threats := ⟨206209560579, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_701 : DagTree :=
  DagTree.entry 3627287173 68841640258 142279189512 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221765, opp0 := 73136607554, next0 := 155164091400, footprint := 34, threats := ⟨3221225664, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221765, opp0 := 73136607554, next0 := 155164091400, footprint := 93, threats := ⟨206209560579, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_702 : DagTree :=
  DagTree.entry 3627287174 68841640257 142279189512 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295366, opp0 := 68841641281, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295366, opp0 := 68841641281, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221766, opp0 := 73136607553, next0 := 155164091400, footprint := 34, threats := ⟨3221225664, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221766, opp0 := 73136607553, next0 := 155164091400, footprint := 93, threats := ⟨206209560579, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_703 : DagTree := DagTree.split p15_ent_701 145906476685 p15_ent_702

private noncomputable def p15_sub_704 : DagTree := DagTree.split p15_ent_700 145906476675 p15_sub_703

private noncomputable def p15_sub_705 : DagTree := DagTree.split p15_sub_699 145902284468 p15_sub_704

private noncomputable def p15_sub_706 : DagTree := DagTree.split p15_sub_696 145902284458 p15_sub_705

noncomputable def p15_chunk_707 : DagTree := p15_sub_706

noncomputable def p15_node_708 : DagTree := DagTree.split p15_chunk_689 145902283445 p15_chunk_707

private noncomputable def p15_ent_709 : DagTree :=
  DagTree.entry 3627287189 68841640266 142279189536 [(1, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221781, opp0 := 73136607562, next0 := 155164091424, footprint := 34, threats := ⟨3221225664, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221781, opp0 := 73136607562, next0 := 155164091424, footprint := 93, threats := ⟨206209560579, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_710 : DagTree :=
  DagTree.entry 3627287190 68841640265 142279189536 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295382, opp0 := 68841641289, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295382, opp0 := 68841641289, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221782, opp0 := 73136607561, next0 := 155164091424, footprint := 34, threats := ⟨3221225664, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221782, opp0 := 73136607561, next0 := 155164091424, footprint := 93, threats := ⟨206209560579, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_711 : DagTree := DagTree.split p15_ent_709 145906476725 p15_ent_710

private noncomputable def p15_ent_712 : DagTree :=
  DagTree.entry 3627287194 68841640261 142279189536 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295386, opp0 := 68841641285, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295386, opp0 := 68841641285, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221786, opp0 := 73136607557, next0 := 155164091424, footprint := 34, threats := ⟨3221225664, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221786, opp0 := 73136607557, next0 := 155164091424, footprint := 93, threats := ⟨206209560579, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_ent_713 : DagTree :=
  DagTree.entry 3627287196 68841640259 142279189536 [(1, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221788, opp0 := 73136607555, next0 := 155164091424, footprint := 34, threats := ⟨3221225664, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 12217221788, opp0 := 73136607555, next0 := 155164091424, footprint := 93, threats := ⟨206209560579, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p15_sub_714 : DagTree := DagTree.split p15_ent_712 145906476730 p15_ent_713

private noncomputable def p15_sub_715 : DagTree := DagTree.split p15_sub_711 145906476726 p15_sub_714

private noncomputable def p15_ent_716 : DagTree :=
  DagTree.entry 3627287171 68841641280 142279190532 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295363, opp0 := 68841641284, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295363, opp0 := 68841641284, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221763, opp0 := 73136608576, next0 := 155164092420, footprint := 33, threats := ⟨3221225475, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12217221763, opp0 := 73136608576, next0 := 155164092420, footprint := 94, threats := ⟨206209560768, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_ent_717 : DagTree :=
  DagTree.entry 3627287181 68841641282 142279190544 [(0, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221773, opp0 := 73136608578, next0 := 155164092432, footprint := 33, threats := ⟨3221225475, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 12217221773, opp0 := 73136608578, next0 := 155164092432, footprint := 94, threats := ⟨206209560768, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p15_sub_718 : DagTree := DagTree.split p15_ent_716 145906477703 p15_ent_717

private noncomputable def p15_ent_719 : DagTree :=
  DagTree.entry 3627295373 68841641298 142279198752 []

private noncomputable def p15_ent_720 : DagTree :=
  DagTree.entry 3627295381 68841641290 142279198752 []

private noncomputable def p15_ent_721 : DagTree :=
  DagTree.entry 3627295388 68841641283 142279198752 []

private noncomputable def p15_sub_722 : DagTree := DagTree.split p15_ent_720 145906494133 p15_ent_721

private noncomputable def p15_sub_723 : DagTree := DagTree.split p15_ent_719 145906494125 p15_sub_722

private noncomputable def p15_sub_724 : DagTree := DagTree.split p15_sub_718 145906477725 p15_sub_723

private noncomputable def p15_sub_725 : DagTree := DagTree.split p15_sub_715 145906476732 p15_sub_724

noncomputable def p15_chunk_726 : DagTree := p15_sub_725

private noncomputable def p15_ent_727 : DagTree :=
  DagTree.entry 3627296396 68841640275 142279198752 []

private noncomputable def p15_ent_728 : DagTree :=
  DagTree.entry 3627296404 68841640267 142279198752 []

private noncomputable def p15_sub_729 : DagTree := DagTree.split p15_ent_727 145906495148 p15_ent_728

private noncomputable def p15_ent_730 : DagTree :=
  DagTree.entry 3631489160 68837445703 142279196944 []

private noncomputable def p15_ent_731 : DagTree :=
  DagTree.entry 3631489176 68837445959 142279197216 [(2, .toTable 1)]

private noncomputable def p15_sub_732 : DagTree := DagTree.split p15_ent_730 145910686104 p15_ent_731

private noncomputable def p15_sub_733 : DagTree := DagTree.split p15_sub_729 145906495156 p15_sub_732

private noncomputable def p15_ent_734 : DagTree :=
  DagTree.entry 3631489688 68837462343 142279214112 [(2, .toTable 2)]

private noncomputable def p15_ent_735 : DagTree :=
  DagTree.entry 3631555224 68837495111 142279312416 [(1, .toTable 6)]

private noncomputable def p15_sub_736 : DagTree := DagTree.split p15_ent_734 145910703800 p15_ent_735

private noncomputable def p15_ent_737 : DagTree :=
  DagTree.entry 1077207168 75162521664 146049990913 [(0, .toTable 1)]

private noncomputable def p15_ent_738 : DagTree :=
  DagTree.entry 1077207424 75162521665 146049991170 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (5, .toMirror 5), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p15_ent_739 : DagTree :=
  DagTree.entry 1079828621 75164030802 146054121504 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9669763213, opp0 := 75164096338, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 9669763213, opp0 := 75164096338, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_740 : DagTree := DagTree.split p15_ent_738 147127198594 p15_ent_739

private noncomputable def p15_sub_741 : DagTree := DagTree.split p15_ent_737 147127198081 p15_sub_740

private noncomputable def p15_sub_742 : DagTree := DagTree.split p15_sub_736 145910867640 p15_sub_741

private noncomputable def p15_sub_743 : DagTree := DagTree.split p15_sub_733 145910686392 p15_sub_742

noncomputable def p15_chunk_744 : DagTree := p15_sub_743

noncomputable def p15_node_745 : DagTree := DagTree.split p15_chunk_726 145906494140 p15_chunk_744

noncomputable def p15_node_746 : DagTree := DagTree.split p15_node_708 145906476686 p15_node_745

noncomputable def p15_node_747 : DagTree := DagTree.split p15_node_671 145808128540 p15_node_746

private noncomputable def p15_ent_748 : DagTree :=
  DagTree.entry 1093427212 75196534787 146100224080 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75196534803, next0 := 146104418400, footprint := 18, threats := ⟨50331840, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75196534803, next0 := 146104418400, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75196534851, next0 := 146104418448, footprint := 17, threats := ⟨50331651, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75196534851, next0 := 146104418448, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75263643651, next0 := 146171527248, footprint := 3, threats := ⟨195, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75263643651, next0 := 146171527248, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p15_ent_749 : DagTree :=
  DagTree.entry 1093459980 75200729091 146104451152 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093459996, opp0 := 75200794627, next0 := 146104516704, footprint := 18, threats := ⟨50331840, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1093459996, opp0 := 75200794627, next0 := 146104516704, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_750 : DagTree := DagTree.split p15_ent_748 147193651292 p15_ent_749

private noncomputable def p15_ent_751 : DagTree :=
  DagTree.entry 1110732928 75250532416 146171527425 []

private noncomputable def p15_ent_752 : DagTree :=
  DagTree.entry 1160519708 75196551171 146167332960 [(1, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 75196583939, next0 := 146171560032, footprint := 6, threats := ⟨12480, 0, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 75196583939, next0 := 146171560032, footprint := 121, threats := ⟨209430773763, 8255455, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737436, opp0 := 75200745475, next0 := 146305744992, footprint := 18, threats := ⟨50331840, 16640, 2, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1294737436, opp0 := 75200745475, next0 := 146305744992, footprint := 109, threats := ⟨209380454403, 8238815, 798913, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 75330768899, next0 := 146305744992, footprint := 18, threats := ⟨50331840, 16640, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 75330768899, next0 := 146305744992, footprint := 109, threats := ⟨209380454403, 8238815, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p15_sub_753 : DagTree := DagTree.split p15_ent_751 147282260353 p15_ent_752

private noncomputable def p15_sub_754 : DagTree := DagTree.split p15_sub_750 147197911132 p15_sub_753

private noncomputable def p15_ent_755 : DagTree :=
  DagTree.entry 1160519708 75200729091 146171510880 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737436, opp0 := 75200729155, next0 := 146305728672, footprint := 20, threats := ⟨50343936, 16384, 64, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1294737436, opp0 := 75200729155, next0 := 146305728672, footprint := 107, threats := ⟨209380442307, 8239071, 798851, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737436, opp0 := 75200745475, next0 := 146305744992, footprint := 18, threats := ⟨50331840, 16640, 2, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1294737436, opp0 := 75200745475, next0 := 146305744992, footprint := 109, threats := ⟨209380454403, 8238815, 798913, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p15_ent_756 : DagTree :=
  DagTree.entry 1244934796 75250532675 146305729552 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_sub_757 : DagTree := DagTree.split p15_ent_755 147332030588 p15_ent_756

private noncomputable def p15_ent_758 : DagTree :=
  DagTree.entry 1244934812 75250533699 146305730592 [(4, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_ent_759 : DagTree :=
  DagTree.entry 1244935820 75250532691 146305730592 [(4, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_sub_760 : DagTree := DagTree.split p15_ent_758 147550665404 p15_ent_759

private noncomputable def p15_sub_761 : DagTree := DagTree.split p15_sub_757 147550664348 p15_sub_760

private noncomputable def p15_sub_762 : DagTree := DagTree.split p15_sub_754 147327852668 p15_sub_761

noncomputable def p15_chunk_763 : DagTree := p15_sub_762

private noncomputable def p15_ent_764 : DagTree :=
  DagTree.entry 1244935828 75250532683 146305730592 [(4, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_ent_765 : DagTree :=
  DagTree.entry 1244935832 75250532679 146305730592 [(4, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_sub_766 : DagTree := DagTree.split p15_ent_764 147550666420 p15_ent_765

private noncomputable def p15_ent_767 : DagTree :=
  DagTree.entry 1244950656 75250532417 146305745154 []

private noncomputable def p15_ent_768 : DagTree :=
  DagTree.entry 1309933696 75179229248 146299425025 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933697, opp0 := 75447664704, next0 := 146567860482, footprint := 6, threats := ⟨12480, 10, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1309933697, opp0 := 75447664704, next0 := 146567860482, footprint := 121, threats := ⟨209430773763, 8255445, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_769 : DagTree := DagTree.split p15_ent_767 147550695810 p15_ent_768

private noncomputable def p15_sub_770 : DagTree := DagTree.split p15_sub_766 147550666424 p15_sub_769

private noncomputable def p15_ent_771 : DagTree :=
  DagTree.entry 1309937792 75181326400 146301526273 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938048, opp0 := 75449761856, next0 := 146569961985, footprint := 9, threats := ⟨786435, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 1309938048, opp0 := 75449761856, next0 := 146569961985, footprint := 118, threats := ⟨209429999808, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_772 : DagTree :=
  DagTree.entry 1450520648 75313496199 146574278928 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1450521160, opp0 := 75313496455, next0 := 146574279696, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1450521160, opp0 := 75313496455, next0 := 146574279696, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_773 : DagTree := DagTree.split p15_ent_771 147611464065 p15_ent_772

private noncomputable def p15_ent_774 : DagTree :=
  DagTree.entry 2148852801 74088715136 146047830018 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10738787393, opp0 := 74088780672, next0 := 154637830146, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10738787393, opp0 := 74088780672, next0 := 154637830146, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_775 : DagTree :=
  DagTree.entry 2148852806 74088715137 146047830024 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10738787398, opp0 := 74088780673, next0 := 154637830152, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10738787398, opp0 := 74088780673, next0 := 154637830152, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_776 : DagTree :=
  DagTree.entry 2148852822 74088715145 146047830048 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10738787414, opp0 := 74088780681, next0 := 154637830176, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10738787414, opp0 := 74088780681, next0 := 154637830176, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_777 : DagTree := DagTree.split p15_ent_775 148196682830 p15_ent_776

private noncomputable def p15_sub_778 : DagTree := DagTree.split p15_ent_774 148196682819 p15_sub_777

private noncomputable def p15_sub_779 : DagTree := DagTree.split p15_sub_773 148024799576 p15_sub_778

private noncomputable def p15_sub_780 : DagTree := DagTree.split p15_sub_770 147609358721 p15_sub_779

noncomputable def p15_chunk_781 : DagTree := p15_sub_780

noncomputable def p15_node_782 : DagTree := DagTree.split p15_chunk_763 147550666412 p15_chunk_781

private noncomputable def p15_ent_783 : DagTree :=
  DagTree.entry 2148852803 74090812288 146049927172 [(2, .toTable 3)]

private noncomputable def p15_ent_784 : DagTree :=
  DagTree.entry 2148852811 74090812292 146049927184 [(2, .toTable 0)]

private noncomputable def p15_sub_785 : DagTree := DagTree.split p15_ent_783 148198779975 p15_ent_784

private noncomputable def p15_ent_786 : DagTree :=
  DagTree.entry 2148852827 74090877828 146049992736 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139587806299, opp0 := 74095072132, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139587806299, opp0 := 74095072132, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047131, opp0 := 211529831300, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047131, opp0 := 211529831300, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_787 : DagTree :=
  DagTree.entry 2153047107 74090877824 146054187012 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10742981699, opp0 := 74090877828, next0 := 154644121608, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10742981699, opp0 := 74090877828, next0 := 154644121608, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047111, opp0 := 211529831296, next0 := 283493140488, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047111, opp0 := 211529831296, next0 := 283493140488, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_788 : DagTree := DagTree.split p15_ent_786 148198845563 p15_ent_787

private noncomputable def p15_sub_789 : DagTree := DagTree.split p15_sub_785 148198779995 p15_sub_788

private noncomputable def p15_ent_790 : DagTree :=
  DagTree.entry 2155159630 74105540737 146070962448 []

private noncomputable def p15_ent_791 : DagTree :=
  DagTree.entry 2166100243 74090283724 146066646048 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p15_sub_792 : DagTree := DagTree.split p15_ent_790 148226122078 p15_ent_791

private noncomputable def p15_ent_793 : DagTree :=
  DagTree.entry 2184454723 74105508224 146100225028 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 4), (3, .toTable 0), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p15_ent_794 : DagTree :=
  DagTree.entry 2184455765 74105508234 146100226080 [(2, .toTable 3)]

private noncomputable def p15_ent_795 : DagTree :=
  DagTree.entry 2184487491 74105508228 146100257800 []

private noncomputable def p15_sub_796 : DagTree := DagTree.split p15_ent_794 148284681845 p15_ent_795

private noncomputable def p15_sub_797 : DagTree := DagTree.split p15_ent_793 148284679751 p15_sub_796

private noncomputable def p15_sub_798 : DagTree := DagTree.split p15_sub_792 148232746291 p15_sub_797

private noncomputable def p15_sub_799 : DagTree := DagTree.split p15_sub_789 148207234119 p15_sub_798

noncomputable def p15_chunk_800 : DagTree := p15_sub_799

private noncomputable def p15_ent_801 : DagTree :=
  DagTree.entry 2184487493 74105508226 146100257800 []

private noncomputable def p15_ent_802 : DagTree :=
  DagTree.entry 2184454727 74109702528 146104419336 [(0, .toTable 0)]

private noncomputable def p15_sub_803 : DagTree := DagTree.split p15_ent_801 148284745293 p15_ent_802

private noncomputable def p15_ent_804 : DagTree :=
  DagTree.entry 2184454743 74109702536 146104419360 [(1, .toTable 4), (2, .toTable 4), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p15_ent_805 : DagTree :=
  DagTree.entry 2188650069 74105541002 146104453152 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p15_sub_806 : DagTree := DagTree.split p15_ent_804 148288874103 p15_ent_805

private noncomputable def p15_sub_807 : DagTree := DagTree.split p15_sub_803 148288874063 p15_sub_806

private noncomputable def p15_ent_808 : DagTree :=
  DagTree.entry 2188714070 74105540745 146104516896 []

private noncomputable def p15_ent_809 : DagTree :=
  DagTree.entry 2199158979 74090901504 146100322564 [(0, .toTable 1), (1, .toTable 1), (3, .toTable 0), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p15_sub_810 : DagTree := DagTree.split p15_ent_808 148293230966 p15_ent_809

private noncomputable def p15_ent_811 : DagTree :=
  DagTree.entry 2199159235 74090901508 146100322824 []

private noncomputable def p15_ent_812 : DagTree :=
  DagTree.entry 2199159237 74090901506 146100322824 []

private noncomputable def p15_ent_813 : DagTree :=
  DagTree.entry 2199159253 74090901514 146100322848 []

private noncomputable def p15_sub_814 : DagTree := DagTree.split p15_ent_812 148299482061 p15_ent_813

private noncomputable def p15_sub_815 : DagTree := DagTree.split p15_ent_811 148299482059 p15_sub_814

private noncomputable def p15_sub_816 : DagTree := DagTree.split p15_sub_810 148299481543 p15_sub_815

private noncomputable def p15_sub_817 : DagTree := DagTree.split p15_sub_807 148293103221 p15_sub_816

noncomputable def p15_chunk_818 : DagTree := p15_sub_817

noncomputable def p15_node_819 : DagTree := DagTree.split p15_chunk_800 148284745291 p15_chunk_818

noncomputable def p15_node_820 : DagTree := DagTree.split p15_node_782 148196682870 p15_node_819

private noncomputable def p15_ent_821 : DagTree :=
  DagTree.entry 2199159491 74090901760 146100323332 [(1, .toTable 5)]

private noncomputable def p15_ent_822 : DagTree :=
  DagTree.entry 2199651603 74090287820 146100201504 []

private noncomputable def p15_sub_823 : DagTree := DagTree.split p15_ent_821 148299482823 p15_ent_822

private noncomputable def p15_ent_824 : DagTree :=
  DagTree.entry 2199654675 74090284748 146100201504 []

private noncomputable def p15_ent_825 : DagTree :=
  DagTree.entry 2199654675 74090291916 146100208672 [(6, .toTable 4)]

private noncomputable def p15_sub_826 : DagTree := DagTree.split p15_ent_824 148299856179 p15_ent_825

private noncomputable def p15_sub_827 : DagTree := DagTree.split p15_sub_823 148299853107 p15_sub_826

private noncomputable def p15_ent_828 : DagTree :=
  DagTree.entry 2199666835 74090328140 146100257056 [(6, .toTable 4)]

private noncomputable def p15_ent_829 : DagTree :=
  DagTree.entry 2199158983 74095095808 146104516872 [(0, .toTable 1)]

private noncomputable def p15_sub_830 : DagTree := DagTree.split p15_ent_828 148299923891 p15_ent_829

private noncomputable def p15_ent_831 : DagTree :=
  DagTree.entry 2199159239 74095095816 146104517136 []

private noncomputable def p15_ent_832 : DagTree :=
  DagTree.entry 2199654675 74094478028 146104394784 []

private noncomputable def p15_ent_833 : DagTree :=
  DagTree.entry 2203845907 74090296012 146104404000 [(6, .toTable 4)]

private noncomputable def p15_sub_834 : DagTree := DagTree.split p15_ent_832 148304049459 p15_ent_833

private noncomputable def p15_sub_835 : DagTree := DagTree.split p15_ent_831 148303676375 p15_sub_834

private noncomputable def p15_sub_836 : DagTree := DagTree.split p15_sub_830 148303675855 p15_sub_835

private noncomputable def p15_sub_837 : DagTree := DagTree.split p15_sub_827 148299863347 p15_sub_836

noncomputable def p15_chunk_838 : DagTree := p15_sub_837

private noncomputable def p15_ent_839 : DagTree :=
  DagTree.entry 2203848979 74090292940 146104404000 [(6, .toTable 4)]

private noncomputable def p15_ent_840 : DagTree :=
  DagTree.entry 2203861139 74090393676 146104516896 [(6, .toTable 4)]

private noncomputable def p15_sub_841 : DagTree := DagTree.split p15_ent_839 148308252979 p15_ent_840

private noncomputable def p15_ent_842 : DagTree :=
  DagTree.entry 2203861202 74090393613 146104516896 [(6, .toTable 4)]

private noncomputable def p15_ent_843 : DagTree :=
  DagTree.entry 2203926610 74090328205 146104516896 [(6, .toTable 4)]

private noncomputable def p15_sub_844 : DagTree := DagTree.split p15_ent_842 148308378098 p15_ent_843

private noncomputable def p15_sub_845 : DagTree := DagTree.split p15_sub_841 148308378035 p15_sub_844

private noncomputable def p15_ent_846 : DagTree :=
  DagTree.entry 2186596442 74174701701 146171560224 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814170, opp0 := 74174701957, next0 := 146305778208, footprint := 20, threats := ⟨50343936, 2130560, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2320814170, opp0 := 74174701957, next0 := 146305778208, footprint := 107, threats := ⟨209380442307, 6124895, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_847 : DagTree :=
  DagTree.entry 2186597058 74174702849 146171561988 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 74174702853, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 74174702853, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 74174768385, next0 := 146305845252, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2320814786, opp0 := 74174768385, next0 := 146305845252, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_848 : DagTree := DagTree.split p15_ent_846 148358156666 p15_ent_847

private noncomputable def p15_ent_849 : DagTree :=
  DagTree.entry 2232713409 74122293248 146165268738 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931137, opp0 := 74122293504, next0 := 146299486722, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931137, opp0 := 74122293504, next0 := 146299486722, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931137, opp0 := 74122358784, next0 := 146299552002, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2366931137, opp0 := 74122358784, next0 := 146299552002, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 9))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 9))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_850 : DagTree :=
  DagTree.entry 2232713413 74122293250 146165268744 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931141, opp0 := 74122293506, next0 := 146299486728, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931141, opp0 := 74122293506, next0 := 146299486728, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931141, opp0 := 74122358786, next0 := 146299552008, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2366931141, opp0 := 74122358786, next0 := 146299552008, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 9))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 9))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_851 : DagTree :=
  DagTree.entry 2232713429 74122293258 146165268768 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931157, opp0 := 74122293514, next0 := 146299486752, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931157, opp0 := 74122293514, next0 := 146299486752, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931157, opp0 := 74122358794, next0 := 146299552032, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2366931157, opp0 := 74122358794, next0 := 146299552032, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_852 : DagTree := DagTree.split p15_ent_850 148397982157 p15_ent_851

private noncomputable def p15_sub_853 : DagTree := DagTree.split p15_ent_849 148397982147 p15_sub_852

private noncomputable def p15_sub_854 : DagTree := DagTree.split p15_sub_848 148358159046 p15_sub_853

private noncomputable def p15_sub_855 : DagTree := DagTree.split p15_sub_845 148308443506 p15_sub_854

noncomputable def p15_chunk_856 : DagTree := p15_sub_855

noncomputable def p15_node_857 : DagTree := DagTree.split p15_chunk_838 148308249907 p15_chunk_856

private noncomputable def p15_ent_858 : DagTree :=
  DagTree.entry 2232779200 74122293760 146165335041 [(3, .toTable 0)]

private noncomputable def p15_ent_859 : DagTree :=
  DagTree.entry 2232713411 74124390400 146167365892 [(0, .toTable 1), (1, .toTable 3), (2, .toTable 1), (3, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_sub_860 : DagTree := DagTree.split p15_ent_858 148398114241 p15_ent_859

private noncomputable def p15_ent_861 : DagTree :=
  DagTree.entry 2232713667 74124390404 146167366152 []

private noncomputable def p15_ent_862 : DagTree :=
  DagTree.entry 2232713669 74124390402 146167366152 [(1, .toTable 4)]

private noncomputable def p15_sub_863 : DagTree := DagTree.split p15_ent_861 148400079819 p15_ent_862

private noncomputable def p15_sub_864 : DagTree := DagTree.split p15_sub_860 148400079303 p15_sub_863

private noncomputable def p15_ent_865 : DagTree :=
  DagTree.entry 2232713685 74124390410 146167366176 [(1, .toTable 4)]

private noncomputable def p15_ent_866 : DagTree :=
  DagTree.entry 2232713667 74124455936 146167431684 []

private noncomputable def p15_sub_867 : DagTree := DagTree.split p15_ent_865 148400079861 p15_ent_866

private noncomputable def p15_ent_868 : DagTree :=
  DagTree.entry 2232779201 74124390912 146167432194 [(0, .toTable 3), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74124391936, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74124391936, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74128585216, next0 := 146305844226, footprint := 18, threats := ⟨50331840, 2097282, 4224, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74128585216, next0 := 146305844226, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 65))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p15_ent_869 : DagTree :=
  DagTree.entry 2233209107 74123838156 146167309344 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p15_ent_870 : DagTree :=
  DagTree.entry 2236907715 74124390656 146171560452 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125443, opp0 := 74124390660, next0 := 146305778184, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371125443, opp0 := 74124390660, next0 := 146305778184, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125443, opp0 := 74124456192, next0 := 146305843716, footprint := 17, threats := ⟨50331651, 2097152, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2371125443, opp0 := 74124456192, next0 := 146305843716, footprint := 110, threats := ⟨209380454592, 6158303, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_sub_871 : DagTree := DagTree.split p15_ent_869 148400518451 p15_ent_870

private noncomputable def p15_sub_872 : DagTree := DagTree.split p15_ent_868 148400211395 p15_sub_871

private noncomputable def p15_sub_873 : DagTree := DagTree.split p15_sub_867 148400145351 p15_sub_872

private noncomputable def p15_sub_874 : DagTree := DagTree.split p15_sub_864 148400079821 p15_sub_873

noncomputable def p15_chunk_875 : DagTree := p15_sub_874

private noncomputable def p15_ent_876 : DagTree :=
  DagTree.entry 2236907719 74124391168 146171560968 [(0, .toTable 0)]

private noncomputable def p15_ent_877 : DagTree :=
  DagTree.entry 2236907735 74124391176 146171560992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 74124392200, next0 := 146305779744, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 74124392200, next0 := 146305779744, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 74124456712, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 2097280, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2371125463, opp0 := 74124456712, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 6158175, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_878 : DagTree := DagTree.split p15_ent_876 148408468687 p15_ent_877

private noncomputable def p15_ent_879 : DagTree :=
  DagTree.entry 2236973248 74124390400 146171625729 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190976, opp0 := 74124390401, next0 := 146305843458, footprint := 18, threats := ⟨50331840, 2097282, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2371190976, opp0 := 74124390401, next0 := 146305843458, footprint := 109, threats := ⟨209380454403, 6158173, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371190976, opp0 := 74124390656, next0 := 146305843713, footprint := 17, threats := ⟨50331651, 2097152, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2371190976, opp0 := 74124390656, next0 := 146305843713, footprint := 110, threats := ⟨209380454592, 6158303, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236973504, opp0 := 211563343872, next0 := 283610579457, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2236973504, opp0 := 211563343872, next0 := 283610579457, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_880 : DagTree :=
  DagTree.entry 2236973505 74124390914 146171626500 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371191233, opp0 := 74124390918, next0 := 146305844232, footprint := 18, threats := ⟨50331840, 2097282, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2371191233, opp0 := 74124390918, next0 := 146305844232, footprint := 109, threats := ⟨209380454403, 6158173, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371191233, opp0 := 74124391938, next0 := 146305845252, footprint := 17, threats := ⟨50331651, 2097152, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2371191233, opp0 := 74124391938, next0 := 146305845252, footprint := 110, threats := ⟨209380454592, 6158303, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p15_sub_881 : DagTree := DagTree.split p15_ent_879 148408598977 p15_ent_880

private noncomputable def p15_sub_882 : DagTree := DagTree.split p15_sub_878 148408468727 p15_sub_881

private noncomputable def p15_ent_883 : DagTree :=
  DagTree.entry 2251563587 74105509248 146167334916 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757891, opp0 := 74239726976, next0 := 146305746948, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2255757891, opp0 := 74239726976, next0 := 146305746948, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_884 : DagTree :=
  DagTree.entry 2251563587 74105540992 146167366660 []

private noncomputable def p15_sub_885 : DagTree := DagTree.split p15_ent_883 148418898503 p15_ent_884

private noncomputable def p15_ent_886 : DagTree :=
  DagTree.entry 2251563607 74109703560 146171529248 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139690517079, opp0 := 74243921288, next0 := 283744700448, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 139690517079, opp0 := 74243921288, next0 := 283744700448, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_887 : DagTree :=
  DagTree.entry 2251563607 74109735304 146171560992 []

private noncomputable def p15_ent_888 : DagTree :=
  DagTree.entry 2255782080 74105581568 146171625729 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255782592, opp0 := 74105581824, next0 := 146171626497, footprint := 3, threats := ⟨195, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2255782592, opp0 := 74105581824, next0 := 146171626497, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p15_sub_889 : DagTree := DagTree.split p15_ent_887 148423124599 p15_ent_888

private noncomputable def p15_sub_890 : DagTree := DagTree.split p15_ent_886 148423092855 p15_sub_889

private noncomputable def p15_sub_891 : DagTree := DagTree.split p15_sub_885 148418930247 p15_sub_890

private noncomputable def p15_sub_892 : DagTree := DagTree.split p15_sub_882 148408600005 p15_sub_891

noncomputable def p15_chunk_893 : DagTree := p15_sub_892

noncomputable def p15_node_894 : DagTree := DagTree.split p15_chunk_875 148408468167 p15_chunk_893

noncomputable def p15_node_895 : DagTree := DagTree.split p15_node_857 148397982197 p15_node_894

noncomputable def p15_node_896 : DagTree := DagTree.split p15_node_820 148299482101 p15_node_895

noncomputable def p15_node_897 : DagTree := DagTree.split p15_node_747 147133950125 p15_node_896

private noncomputable def p15_ent_898 : DagTree :=
  DagTree.entry 2270462400 74090837504 146171561985 [(4, .toTable 0)]

private noncomputable def p15_ent_899 : DagTree :=
  DagTree.entry 2182402778 74308919557 146301584416 [(1, .toTable 5)]

private noncomputable def p15_sub_900 : DagTree := DagTree.split p15_ent_898 148442024385 p15_ent_899

private noncomputable def p15_ent_901 : DagTree :=
  DagTree.entry 2232713667 74258608128 146301583876 []

private noncomputable def p15_ent_902 : DagTree :=
  DagTree.entry 2236907719 74258608384 146305778184 [(0, .toTable 5)]

private noncomputable def p15_sub_903 : DagTree := DagTree.split p15_ent_901 148534297543 p15_ent_902

private noncomputable def p15_sub_904 : DagTree := DagTree.split p15_sub_900 148483987194 p15_sub_903

private noncomputable def p15_ent_905 : DagTree :=
  DagTree.entry 2236973249 74258608128 146305843458 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10826907841, opp0 := 74258608384, next0 := 154895778306, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10826907841, opp0 := 74258608384, next0 := 154895778306, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10826907841, opp0 := 74527043584, next0 := 155164213506, footprint := 34, threats := ⟨3221225664, 2629762, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10826907841, opp0 := 74527043584, next0 := 155164213506, footprint := 93, threats := ⟨206209560579, 5625693, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p15_ent_906 : DagTree :=
  DagTree.entry 2236973505 74258608130 146305843716 [(1, .toTable 4)]

private noncomputable def p15_sub_907 : DagTree := DagTree.split p15_ent_905 148542816707 p15_ent_906

private noncomputable def p15_ent_908 : DagTree :=
  DagTree.entry 2236973505 74258608640 146305844226 [(0, .toTable 4)]

private noncomputable def p15_ent_909 : DagTree :=
  DagTree.entry 2270462401 74225055232 146305779714 [(0, .toTable 5)]

private noncomputable def p15_sub_910 : DagTree := DagTree.split p15_ent_908 148542817731 p15_ent_909

private noncomputable def p15_sub_911 : DagTree := DagTree.split p15_sub_907 148542817221 p15_sub_910

private noncomputable def p15_sub_912 : DagTree := DagTree.split p15_sub_904 148542685903 p15_sub_911

noncomputable def p15_chunk_913 : DagTree := p15_sub_912

private noncomputable def p15_ent_914 : DagTree :=
  DagTree.entry 2366931393 74124390912 146301584386 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74124391936, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996929, opp0 := 74124391936, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74124456448, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74124456448, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74128585216, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74128585216, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74392826368, next0 := 146570020866, footprint := 12, threats := ⟨798720, 8, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2366932417, opp0 := 74392826368, next0 := 146570020866, footprint := 115, threats := ⟨209429987523, 8255447, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 65))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p15_ent_915 : DagTree :=
  DagTree.entry 2366931397 74124390914 146301584392 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 74124391938, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996933, opp0 := 74124391938, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74124456450, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74124456450, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74128585218, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74128585218, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74392826370, next0 := 146570020872, footprint := 12, threats := ⟨798720, 8, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2366932421, opp0 := 74392826370, next0 := 146570020872, footprint := 115, threats := ⟨209429987523, 8255447, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 65))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p15_sub_916 : DagTree := DagTree.split p15_ent_914 148668515779 p15_ent_915

private noncomputable def p15_ent_917 : DagTree :=
  DagTree.entry 2366931413 74124390922 146301584416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 74124391946, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366996949, opp0 := 74124391946, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74124456458, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2379776, 266240, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74124456458, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 5875679, 532675, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74128585226, next0 := 146305779744, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74128585226, next0 := 146305779744, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74392826378, next0 := 146570020896, footprint := 12, threats := ⟨798720, 8, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2366932437, opp0 := 74392826378, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 8255447, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p15_ent_918 : DagTree :=
  DagTree.entry 2366931139 74128584704 146305777924 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931395, opp0 := 74128584708, next0 := 146305778184, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931395, opp0 := 74128584708, next0 := 146305778184, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931143, opp0 := 74128584960, next0 := 146305778184, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931143, opp0 := 74128584960, next0 := 146305778184, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931143, opp0 := 74128650240, next0 := 146305843464, footprint := 18, threats := ⟨50331840, 2098304, 4224, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2366931143, opp0 := 74128650240, next0 := 146305843464, footprint := 109, threats := ⟨209380454403, 6157151, 794691, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931143, opp0 := 74397020160, next0 := 146574213384, footprint := 6, threats := ⟨12480, 1160, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 2366931143, opp0 := 74397020160, next0 := 146574213384, footprint := 121, threats := ⟨209430773763, 8254295, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p15_sub_919 : DagTree := DagTree.split p15_ent_917 148668515829 p15_ent_918

private noncomputable def p15_sub_920 : DagTree := DagTree.split p15_sub_916 148668515789 p15_sub_919

private noncomputable def p15_ent_921 : DagTree :=
  DagTree.entry 2389999808 74105581569 146305843458 []

private noncomputable def p15_ent_922 : DagTree :=
  DagTree.entry 2505408961 74258608642 146574279684 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11095343553, opp0 := 74258609666, next0 := 155164215300, footprint := 33, threats := ⟨3221225475, 2629632, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11095343553, opp0 := 74258609666, next0 := 155164215300, footprint := 94, threats := ⟨206209560768, 5625823, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_923 : DagTree := DagTree.split p15_ent_921 148695843266 p15_ent_922

private noncomputable def p15_ent_924 : DagTree :=
  DagTree.entry 2524217536 74239799296 146574278913 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2524218048, opp0 := 74239799552, next0 := 146574279681, footprint := 3, threats := ⟨195, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2524218048, opp0 := 74239799552, next0 := 146574279681, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p15_ent_925 : DagTree :=
  DagTree.entry 2524217538 74239799297 146574278916 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2524218050, opp0 := 74239799553, next0 := 146574279684, footprint := 3, threats := ⟨195, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2524218050, opp0 := 74239799553, next0 := 146574279684, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_926 : DagTree :=
  DagTree.entry 3222537088 73031745601 146064544770 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11812471680, opp0 := 73031746625, next0 := 154654480386, footprint := 36, threats := ⟨3221237760, 2662400, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11812471680, opp0 := 73031746625, next0 := 154654480386, footprint := 91, threats := ⟨206209548483, 5593055, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_927 : DagTree := DagTree.split p15_ent_925 149098496454 p15_ent_926

private noncomputable def p15_sub_928 : DagTree := DagTree.split p15_ent_924 149098496449 p15_sub_927

private noncomputable def p15_sub_929 : DagTree := DagTree.split p15_sub_923 149079688645 p15_sub_928

private noncomputable def p15_sub_930 : DagTree := DagTree.split p15_sub_920 148672709063 p15_sub_929

noncomputable def p15_chunk_931 : DagTree := p15_sub_930

noncomputable def p15_node_932 : DagTree := DagTree.split p15_chunk_913 148576242115 p15_chunk_931

private noncomputable def p15_ent_933 : DagTree :=
  DagTree.entry 3222537088 73033842752 146066641921 [(1, .toTable 3)]

private noncomputable def p15_ent_934 : DagTree :=
  DagTree.entry 3222549376 73038038080 146070849537 [(0, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3256103808, opp0 := 73038054464, next0 := 146104420353, footprint := 17, threats := ⟨50331651, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3256103808, opp0 := 73038054464, next0 := 146104420353, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 73071592512, next0 := 146104420353, footprint := 17, threats := ⟨50331651, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 73071592512, next0 := 146104420353, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81627972672, next0 := 154660800513, footprint := 33, threats := ⟨3221225475, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81627972672, next0 := 154660800513, footprint := 94, threats := ⟨206209560768, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 210476991552, next0 := 283509819393, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 210476991552, next0 := 283509819393, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_935 : DagTree := DagTree.split p15_ent_933 149289179009 p15_ent_934

private noncomputable def p15_ent_936 : DagTree :=
  DagTree.entry 3226731392 73033843776 146070837249 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665984, opp0 := 73033843777, next0 := 154660771842, footprint := 36, threats := ⟨3221237760, 2662400, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11816665984, opp0 := 73033843777, next0 := 154660771842, footprint := 91, threats := ⟨206209548483, 5593055, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665984, opp0 := 73033847872, next0 := 154660775937, footprint := 33, threats := ⟨3221225475, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11816665984, opp0 := 73033847872, next0 := 154660775937, footprint := 94, threats := ⟨206209560768, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toMirror 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_937 : DagTree :=
  DagTree.entry 3226734976 73033842753 146070839810 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 73033843265, next0 := 154660774914, footprint := 34, threats := ⟨3221225664, 2629762, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 73033843265, next0 := 154660774914, footprint := 93, threats := ⟨206209560579, 5625693, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toTable 1), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 210472796225, next0 := 292099727874, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 210472796225, next0 := 292099727874, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_938 : DagTree := DagTree.split p15_ent_936 149297568641 p15_ent_937

private noncomputable def p15_sub_939 : DagTree := DagTree.split p15_sub_935 149293398913 p15_sub_938

private noncomputable def p15_ent_940 : DagTree :=
  DagTree.entry 3226734976 73033843264 146070840321 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 73033843265, next0 := 154660774914, footprint := 34, threats := ⟨3221225664, 2629762, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 73033843265, next0 := 154660774914, footprint := 93, threats := ⟨206209560579, 5625693, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226751360, opp0 := 73033851456, next0 := 146070864897, footprint := 3, threats := ⟨195, 138, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 3226751360, opp0 := 73033851456, next0 := 146070864897, footprint := 124, threats := ⟨209430786048, 8255317, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toMirror 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_ent_941 : DagTree :=
  DagTree.entry 3222565760 73067398209 146100226050 []

private noncomputable def p15_sub_942 : DagTree := DagTree.split p15_ent_940 149297575297 p15_ent_941

private noncomputable def p15_ent_943 : DagTree :=
  DagTree.entry 3256111111 73100959816 146167333008 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p15_ent_944 : DagTree :=
  DagTree.entry 3289645468 73065300547 146165208096 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863196, opp0 := 73065301571, next0 := 146299426848, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863196, opp0 := 73065301571, next0 := 146299426848, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 3), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_ent_945 : DagTree :=
  DagTree.entry 3293839744 73067397184 146171499009 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 73067397185, next0 := 146305716738, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 73067397185, next0 := 146305716738, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 73067401280, next0 := 146305720833, footprint := 17, threats := ⟨50331651, 2097152, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 73067401280, next0 := 146305720833, footprint := 110, threats := ⟨209380454592, 6158303, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 5), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p15_sub_946 : DagTree := DagTree.split p15_ent_944 149454853564 p15_ent_945

private noncomputable def p15_sub_947 : DagTree := DagTree.split p15_ent_943 149423444119 p15_sub_946

private noncomputable def p15_sub_948 : DagTree := DagTree.split p15_sub_942 149322791810 p15_sub_947

private noncomputable def p15_sub_949 : DagTree := DagTree.split p15_sub_939 149297574786 p15_sub_948

noncomputable def p15_chunk_950 : DagTree := p15_sub_949

private noncomputable def p15_ent_951 : DagTree :=
  DagTree.entry 3293839772 73067397699 146171499552 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 73067398723, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 73067398723, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_ent_952 : DagTree :=
  DagTree.entry 3293843840 73067397696 146171503617 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067397697, next0 := 146305721346, footprint := 18, threats := ⟨50331840, 2097282, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067397697, next0 := 146305721346, footprint := 109, threats := ⟨209380454403, 6158173, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067398720, next0 := 146305722369, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067398720, next0 := 146305722369, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_sub_953 : DagTree := DagTree.split p15_ent_951 149465339324 p15_ent_952

private noncomputable def p15_ent_954 : DagTree :=
  DagTree.entry 3289645468 73199517763 146299425312 [(1, .toTable 1), (3, .toTable 3), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11879580060, opp0 := 73467953219, next0 := 155157795360, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11879580060, opp0 := 73467953219, next0 := 155157795360, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_ent_955 : DagTree :=
  DagTree.entry 3289645954 73199517761 146299425796 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p15_sub_956 : DagTree := DagTree.split p15_ent_954 149589070780 p15_ent_955

private noncomputable def p15_sub_957 : DagTree := DagTree.split p15_sub_953 149465347457 p15_sub_956

private noncomputable def p15_ent_958 : DagTree :=
  DagTree.entry 3289646492 73199518275 146299426848 [(3, .toTable 3), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11879581084, opp0 := 73467953731, next0 := 155157796896, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11879581084, opp0 := 73467953731, next0 := 155157796896, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p15_ent_959 : DagTree :=
  DagTree.entry 3293839772 73201614915 146305716768 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883774364, opp0 := 73470050371, next0 := 155164086816, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11883774364, opp0 := 73470050371, next0 := 155164086816, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_sub_960 : DagTree := DagTree.split p15_ent_958 149589073340 p15_ent_959

private noncomputable def p15_ent_961 : DagTree :=
  DagTree.entry 3293840796 73201615427 146305718304 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883775388, opp0 := 73470050883, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11883775388, opp0 := 73470050883, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p15_ent_962 : DagTree :=
  DagTree.entry 3295936898 73199518273 146305717252 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295937922, opp0 := 73199518277, next0 := 146305718280, footprint := 20, threats := ⟨50343936, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3295937922, opp0 := 73199518277, next0 := 146305718280, footprint := 107, threats := ⟨209380442307, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 73199519297, next0 := 146305718280, footprint := 20, threats := ⟨50343936, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 73199519297, next0 := 146305718280, footprint := 107, threats := ⟨209380442307, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 73199522369, next0 := 146305721352, footprint := 18, threats := ⟨50331840, 128, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 73199522369, next0 := 146305721352, footprint := 109, threats := ⟨209380454403, 8255327, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 73467953729, next0 := 146574152712, footprint := 6, threats := ⟨12480, 128, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3295936902, opp0 := 73467953729, next0 := 146574152712, footprint := 121, threats := ⟨209430773763, 8255327, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p15_ent_963 : DagTree :=
  DagTree.entry 3390312449 73100959744 146301534274 [(1, .toTable 0)]

private noncomputable def p15_sub_964 : DagTree := DagTree.split p15_ent_962 149601654150 p15_ent_963

private noncomputable def p15_sub_965 : DagTree := DagTree.split p15_ent_961 149599559100 p15_sub_964

private noncomputable def p15_sub_966 : DagTree := DagTree.split p15_sub_960 149599556540 p15_sub_965

private noncomputable def p15_sub_967 : DagTree := DagTree.split p15_sub_957 149589071750 p15_sub_966

noncomputable def p15_chunk_968 : DagTree := p15_sub_967

noncomputable def p15_node_969 : DagTree := DagTree.split p15_chunk_950 149465338753 p15_chunk_968

noncomputable def p15_node_970 : DagTree := DagTree.split p15_node_932 149287081858 p15_node_969

private noncomputable def p15_ent_971 : DagTree :=
  DagTree.entry 3390312451 73100959808 146301534340 [(0, .toTable 2), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toTable 2)]

private noncomputable def p15_ent_972 : DagTree :=
  DagTree.entry 3390328835 73100959812 146301550728 [(2, .toExpr 0 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p15_sub_973 : DagTree := DagTree.split p15_ent_971 149691846791 p15_ent_972

private noncomputable def p15_ent_974 : DagTree :=
  DagTree.entry 3390337536 73100952000 146301551617 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p15_ent_975 : DagTree :=
  DagTree.entry 3390312896 73105154049 146305729026 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329280, opp0 := 73105154561, next0 := 146305745922, footprint := 18, threats := ⟨50331840, 2130562, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3390329280, opp0 := 73105154561, next0 := 146305745922, footprint := 109, threats := ⟨209380454403, 6124893, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_976 : DagTree := DagTree.split p15_ent_974 149691889153 p15_ent_975

private noncomputable def p15_sub_977 : DagTree := DagTree.split p15_sub_973 149691879563 p15_sub_976

private noncomputable def p15_ent_978 : DagTree :=
  DagTree.entry 3390329536 73105154305 146305745922 [(2, .toTable 0)]

private noncomputable def p15_ent_979 : DagTree :=
  DagTree.entry 3390337537 73105146304 146305745922 [(2, .toTable 0)]

private noncomputable def p15_sub_980 : DagTree := DagTree.split p15_ent_978 149696075458 p15_ent_979

private noncomputable def p15_ent_981 : DagTree :=
  DagTree.entry 3390329538 73105187073 146305778692 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 73105187077, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2129920, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 73105187077, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73105188097, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73105188097, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73105252609, next0 := 146305844232, footprint := 18, threats := ⟨50331840, 2131592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73105252609, next0 := 146305844232, footprint := 109, threats := ⟨209380454403, 6123863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73373622529, next0 := 146574214152, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73373622529, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toTable 0)]

private noncomputable def p15_ent_982 : DagTree :=
  DagTree.entry 3390337539 73105179072 146305778692 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338563, opp0 := 73105179076, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2130048, 4224, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390338563, opp0 := 73105179076, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6125407, 794691, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73105180096, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2131072, 4224, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73105180096, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6124383, 794691, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73105244608, next0 := 146305844232, footprint := 18, threats := ⟨50331840, 2131464, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73105244608, next0 := 146305844232, footprint := 109, threats := ⟨209380454403, 6123991, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73373614528, next0 := 146574214152, footprint := 6, threats := ⟨12480, 1032, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3390337543, opp0 := 73373614528, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8254423, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p15_ent_983 : DagTree :=
  DagTree.entry 3457437698 73302319105 146570018884 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437762, opp0 := 73302319109, next0 := 146570018952, footprint := 12, threats := ⟨798720, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3457437762, opp0 := 73302319109, next0 := 146570018952, footprint := 115, threats := ⟨209429987523, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73302319169, next0 := 146570018952, footprint := 12, threats := ⟨798720, 65, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73302319169, next0 := 146570018952, footprint := 115, threats := ⟨209429987523, 8255390, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73302384641, next0 := 146570084424, footprint := 10, threats := ⟨786624, 1032, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73302384641, next0 := 146570084424, footprint := 117, threats := ⟨209429999619, 8254423, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73306513409, next0 := 146574213192, footprint := 6, threats := ⟨12480, 1032, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73306513409, next0 := 146574213192, footprint := 121, threats := ⟨209430773763, 8254423, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p15_sub_984 : DagTree := DagTree.split p15_ent_982 149696116231 p15_ent_983

private noncomputable def p15_sub_985 : DagTree := DagTree.split p15_ent_981 149696108230 p15_sub_984

private noncomputable def p15_sub_986 : DagTree := DagTree.split p15_sub_980 149696083459 p15_sub_985

private noncomputable def p15_sub_987 : DagTree := DagTree.split p15_sub_977 149696041922 p15_sub_986

noncomputable def p15_chunk_988 : DagTree := p15_sub_987

private noncomputable def p15_ent_989 : DagTree :=
  DagTree.entry 3528749568 73235169728 146574181377 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_ent_990 : DagTree :=
  DagTree.entry 3562803350 73201092425 146574157856 []

private noncomputable def p15_sub_991 : DagTree := DagTree.split p15_ent_989 150102930945 p15_ent_990

private noncomputable def p15_ent_992 : DagTree :=
  DagTree.entry 3658757632 73105146304 146574166017 [(0, .toTable 2), (6, .toTable 5)]

private noncomputable def p15_ent_993 : DagTree :=
  DagTree.entry 3658774016 73105146305 146574182402 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658774018, opp0 := 73105179073, next0 := 146574215172, footprint := 5, threats := ⟨12291, 2, 4099, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 3658774018, opp0 := 73105179073, next0 := 146574215172, footprint := 122, threats := ⟨209430773952, 8255453, 794816, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_994 : DagTree := DagTree.split p15_ent_992 150232923649 p15_ent_993

private noncomputable def p15_sub_995 : DagTree := DagTree.split p15_sub_991 150136961206 p15_sub_994

private noncomputable def p15_ent_996 : DagTree :=
  DagTree.entry 4296802311 71942799432 146049863824 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579527, opp0 := 71942803528, next0 := 146066645136, footprint := 9, threats := ⟨786435, 532611, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 4313579527, opp0 := 71942803528, next0 := 146066645136, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p15_ent_997 : DagTree :=
  DagTree.entry 4296802315 71942799428 146049863824 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579531, opp0 := 71942803524, next0 := 146066645136, footprint := 9, threats := ⟨786435, 532619, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 4313579531, opp0 := 71942803524, next0 := 146066645136, footprint := 118, threats := ⟨209429999808, 7722836, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p15_sub_998 : DagTree := DagTree.split p15_ent_996 150346666135 p15_ent_997

private noncomputable def p15_ent_999 : DagTree :=
  DagTree.entry 4296802446 71942799441 146049863968 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296802702, opp0 := 71959576657, next0 := 146066641440, footprint := 12, threats := ⟨798720, 832065, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296802702, opp0 := 71959576657, next0 := 146066641440, footprint := 115, threats := ⟨209429987523, 7423390, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_ent_1000 : DagTree :=
  DagTree.entry 4296802458 71942799429 146049863968 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1001 : DagTree :=
  DagTree.entry 4296802567 71942799560 146049864208 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942799576, next0 := 146066641440, footprint := 12, threats := ⟨798720, 565896, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942799576, next0 := 146066641440, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942803656, next0 := 146066645520, footprint := 9, threats := ⟨786435, 532611, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942803656, next0 := 146066645520, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71946993864, next0 := 146070835728, footprint := 5, threats := ⟨12291, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71946993864, next0 := 146070835728, footprint := 122, threats := ⟨209430773952, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 71959576776, next0 := 146066641440, footprint := 12, threats := ⟨798720, 832200, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 71959576776, next0 := 146066641440, footprint := 115, threats := ⟨209429987523, 7423255, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p15_sub_1002 : DagTree := DagTree.split p15_ent_1000 150346666426 p15_ent_1001

private noncomputable def p15_sub_1003 : DagTree := DagTree.split p15_ent_999 150346666414 p15_sub_1002

private noncomputable def p15_sub_1004 : DagTree := DagTree.split p15_sub_998 150346666139 p15_sub_1003

private noncomputable def p15_sub_1005 : DagTree := DagTree.split p15_sub_995 150232956418 p15_sub_1004

noncomputable def p15_chunk_1006 : DagTree := p15_sub_1005

noncomputable def p15_node_1007 : DagTree := DagTree.split p15_chunk_988 150027456582 p15_chunk_1006

private noncomputable def p15_ent_1008 : DagTree :=
  DagTree.entry 4296802571 71942799556 146049864208 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p15_ent_1009 : DagTree :=
  DagTree.entry 4296802583 71942800072 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71942801096, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565896, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71942801096, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71942804168, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71942804168, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71946994376, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71946994376, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803607, opp0 := 71959577288, next0 := 146066642976, footprint := 12, threats := ⟨798720, 832200, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296803607, opp0 := 71959577288, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423255, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_sub_1010 : DagTree := DagTree.split p15_ent_1008 150346666779 p15_ent_1009

private noncomputable def p15_ent_1011 : DagTree :=
  DagTree.entry 4296802587 71942800068 146049864736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1012 : DagTree :=
  DagTree.entry 4296802839 71942799816 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942800840, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565376, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942800840, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942803912, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942803912, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71946994120, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71946994120, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803863, opp0 := 71959577032, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831680, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296803863, opp0 := 71959577032, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423775, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_sub_1013 : DagTree := DagTree.split p15_ent_1011 150346667323 p15_ent_1012

private noncomputable def p15_sub_1014 : DagTree := DagTree.split p15_sub_1010 150346667319 p15_sub_1013

private noncomputable def p15_ent_1015 : DagTree :=
  DagTree.entry 4296802843 71942799812 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71942800836, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565380, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71942800836, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71942803908, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532608, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71942803908, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71946994116, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71946994116, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803867, opp0 := 71959577028, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831684, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296803867, opp0 := 71959577028, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423771, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1016 : DagTree :=
  DagTree.entry 4296802958 71942799697 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580174, opp0 := 71942800721, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565265, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580174, opp0 := 71942800721, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690190, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580174, opp0 := 71946994001, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580174, opp0 := 71946994001, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_sub_1017 : DagTree := DagTree.split p15_ent_1015 150346667579 p15_ent_1016

private noncomputable def p15_ent_1018 : DagTree :=
  DagTree.entry 4296802970 71942799685 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580186, opp0 := 71942800709, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565253, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580186, opp0 := 71942800709, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690202, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580186, opp0 := 71946993989, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580186, opp0 := 71946993989, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803994, opp0 := 71959576901, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831557, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296803994, opp0 := 71959576901, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423898, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1019 : DagTree :=
  DagTree.entry 4296803091 71942799564 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942800588, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565376, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942800588, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942803660, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942803660, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71946993868, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71946993868, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804115, opp0 := 71959576780, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831680, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296804115, opp0 := 71959576780, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423775, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1020 : DagTree :=
  DagTree.entry 4296803094 71942799561 146049864736 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942800585, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942800585, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942803657, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942803657, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71946993865, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71946993865, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 71959576777, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 71959576777, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_sub_1021 : DagTree := DagTree.split p15_ent_1019 150346667827 p15_ent_1020

private noncomputable def p15_sub_1022 : DagTree := DagTree.split p15_ent_1018 150346667706 p15_sub_1021

private noncomputable def p15_sub_1023 : DagTree := DagTree.split p15_sub_1017 150346667694 p15_sub_1022

private noncomputable def p15_sub_1024 : DagTree := DagTree.split p15_sub_1014 150346667575 p15_sub_1023

noncomputable def p15_chunk_1025 : DagTree := p15_sub_1024

private noncomputable def p15_ent_1026 : DagTree :=
  DagTree.entry 4296803869 71942803906 146049869856 [(3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581085, opp0 := 80532738498, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532610, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313581085, opp0 := 80532738498, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722845, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p15_ent_1027 : DagTree :=
  DagTree.entry 4296804118 71942803657 146049869856 [(3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80532738249, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532609, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80532738249, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722846, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p15_sub_1028 : DagTree := DagTree.split p15_ent_1026 150346673725 p15_ent_1027

private noncomputable def p15_ent_1029 : DagTree :=
  DagTree.entry 4296807702 71942800073 146049869856 [(3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313584918, opp0 := 80532734665, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532608, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313584918, opp0 := 80532734665, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722847, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p15_ent_1030 : DagTree :=
  DagTree.entry 4296807962 71942799813 146049869856 [(3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313585178, opp0 := 80532734405, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532608, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313585178, opp0 := 80532734405, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722847, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p15_sub_1031 : DagTree := DagTree.split p15_ent_1029 150346677558 p15_ent_1030

private noncomputable def p15_sub_1032 : DagTree := DagTree.split p15_sub_1028 150346673974 p15_sub_1031

private noncomputable def p15_ent_1033 : DagTree :=
  DagTree.entry 4296812059 71942820292 146049894432 [(2, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12886746651, opp0 := 71947014596, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 12886746651, opp0 := 71947014596, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296844827, opp0 := 71959597508, next0 := 146066704416, footprint := 12, threats := ⟨798720, 831684, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296844827, opp0 := 71959597508, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7423771, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174719003, opp0 := 209381773764, next0 := 558366754848, footprint := 24, threats := ⟨51118080, 2920772, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174719003, opp0 := 209381773764, next0 := 558366754848, footprint := 103, threats := ⟨209379668163, 5334683, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_1034 : DagTree :=
  DagTree.entry 4296818711 71942844424 146049925216 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884247, opp0 := 71942844488, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928832, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296884247, opp0 := 71942844488, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326623, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71942909960, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928768, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71942909960, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326687, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71947038728, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2129920, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71947038728, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71959621640, next0 := 146066702496, footprint := 12, threats := ⟨798720, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71959621640, next0 := 146066702496, footprint := 115, threats := ⟨209429987523, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_sub_1035 : DagTree := DagTree.split p15_ent_1033 150346706491 p15_ent_1034

private noncomputable def p15_ent_1036 : DagTree :=
  DagTree.entry 4296819147 71942844948 146049926176 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884683, opp0 := 71942845972, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296884683, opp0 := 71942845972, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71942910484, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71942910484, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71947039252, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71947039252, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71959622164, next0 := 146066704416, footprint := 12, threats := ⟨798720, 798720, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71959622164, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7456735, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p15_ent_1037 : DagTree :=
  DagTree.entry 4296835869 71942828226 146049926176 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942829250, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565378, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942829250, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690077, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942893762, next0 := 146066768928, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942893762, next0 := 146066768928, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71947022530, next0 := 146070897696, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71947022530, next0 := 146070897696, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296836893, opp0 := 71959605442, next0 := 146066704416, footprint := 12, threats := ⟨798720, 831682, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296836893, opp0 := 71959605442, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7423773, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1038 : DagTree :=
  DagTree.entry 4296839830 71942824265 146049926176 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942825289, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565249, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942825289, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690206, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942889801, next0 := 146066768928, footprint := 10, threats := ⟨786624, 532608, 65, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942889801, next0 := 146066768928, footprint := 117, threats := ⟨209429999619, 7722847, 798850, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71947018569, next0 := 146070897696, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71947018569, next0 := 146070897696, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296840854, opp0 := 71959601481, next0 := 146066704416, footprint := 12, threats := ⟨798720, 831553, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296840854, opp0 := 71959601481, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7423902, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_sub_1039 : DagTree := DagTree.split p15_ent_1037 150346762045 p15_ent_1038

private noncomputable def p15_sub_1040 : DagTree := DagTree.split p15_ent_1036 150346745323 p15_sub_1039

private noncomputable def p15_sub_1041 : DagTree := DagTree.split p15_sub_1035 150346743927 p15_sub_1040

private noncomputable def p15_sub_1042 : DagTree := DagTree.split p15_sub_1032 150346677818 p15_sub_1041

noncomputable def p15_chunk_1043 : DagTree := p15_sub_1042

noncomputable def p15_node_1044 : DagTree := DagTree.split p15_chunk_1025 150346667830 p15_chunk_1043

noncomputable def p15_node_1045 : DagTree := DagTree.split p15_node_1007 150346666775 p15_node_1044

noncomputable def p15_node_1046 : DagTree := DagTree.split p15_node_970 149691846723 p15_node_1045

private noncomputable def p15_ent_1047 : DagTree :=
  DagTree.entry 4296877595 71942853060 146049992736 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 71947047364, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 71947047364, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_1048 : DagTree :=
  DagTree.entry 4297896092 71941768003 146049926176 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4297961628, opp0 := 71941769027, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2883840, 0, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4297961628, opp0 := 71941769027, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4297897116, opp0 := 71941833539, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2883840, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4297897116, opp0 := 71941833539, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4297897116, opp0 := 71945962307, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 256, 66, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4297897116, opp0 := 71945962307, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 8255199, 798849, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p15_sub_1049 : DagTree := DagTree.split p15_ent_1047 150346870331 p15_ent_1048

private noncomputable def p15_ent_1050 : DagTree :=
  DagTree.entry 4296802702 71946993745 146054058528 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 71946994257, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 71946994257, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803214, opp0 := 71963770961, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4296803214, opp0 := 71963770961, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 80536928337, next0 := 154660770336, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 80536928337, next0 := 154660770336, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p15_ent_1051 : DagTree :=
  DagTree.entry 4296804118 71946993865 146054060064 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80536928457, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80536928457, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209385947337, next0 := 558370920480, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209385947337, next0 := 558370920480, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_1052 : DagTree := DagTree.split p15_ent_1050 150350861230 p15_ent_1051

private noncomputable def p15_sub_1053 : DagTree := DagTree.split p15_sub_1049 150347822268 p15_sub_1052

private noncomputable def p15_ent_1054 : DagTree :=
  DagTree.entry 4296835991 71947023432 146054121504 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613207, opp0 := 80536958024, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313613207, opp0 := 80536958024, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p15_ent_1055 : DagTree :=
  DagTree.entry 4296851467 71947005956 146054119504 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 71947005972, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 71947005972, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947006020, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947006020, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947071492, next0 := 146054185056, footprint := 18, threats := ⟨50331840, 2098176, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947071492, next0 := 146054185056, footprint := 109, threats := ⟨209380454403, 6157279, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71963783172, next0 := 146070896736, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71963783172, next0 := 146070896736, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p15_sub_1056 : DagTree := DagTree.split p15_ent_1054 150350957495 p15_ent_1055

private noncomputable def p15_ent_1057 : DagTree :=
  DagTree.entry 4300998418 71942799565 146054060064 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4317775634, opp0 := 80532734157, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4317775634, opp0 := 80532734157, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178905362, opp0 := 209381753037, next0 := 558370920480, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279178905362, opp0 := 209381753037, next0 := 558370920480, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_1058 : DagTree :=
  DagTree.entry 4301005965 71942804306 146054072352 [(2, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301022349, opp0 := 80532738898, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4301022349, opp0 := 80532738898, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178912909, opp0 := 209381757778, next0 := 558370932768, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279178912909, opp0 := 209381757778, next0 := 558370932768, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_1059 : DagTree := DagTree.split p15_ent_1057 150355058482 p15_ent_1058

private noncomputable def p15_sub_1060 : DagTree := DagTree.split p15_sub_1056 150350970971 p15_sub_1059

private noncomputable def p15_sub_1061 : DagTree := DagTree.split p15_sub_1053 150350864182 p15_sub_1060

noncomputable def p15_chunk_1062 : DagTree := p15_sub_1061

private noncomputable def p15_ent_1063 : DagTree :=
  DagTree.entry 4301038733 71942820690 146054121504 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4317815949, opp0 := 80532755282, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4317815949, opp0 := 80532755282, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301104269, opp0 := 209381774162, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4301104269, opp0 := 209381774162, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_1064 : DagTree :=
  DagTree.entry 4312577180 71943865155 146066704416 [(4, .toTable 4)]

private noncomputable def p15_sub_1065 : DagTree := DagTree.split p15_ent_1063 150355160237 p15_ent_1064

private noncomputable def p15_ent_1066 : DagTree :=
  DagTree.entry 4313584915 71946994380 146070841376 [(2, .toTable 5), (4, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p15_ent_1067 : DagTree :=
  DagTree.entry 4362907868 71994196227 146167366176 [(5, .toTable 4)]

private noncomputable def p15_sub_1068 : DagTree := DagTree.split p15_ent_1066 150384426291 p15_ent_1067

private noncomputable def p15_sub_1069 : DagTree := DagTree.split p15_sub_1065 150379281596 p15_sub_1068

private noncomputable def p15_ent_1070 : DagTree :=
  DagTree.entry 4362908380 71998390531 146171560992 [(5, .toTable 4)]

private noncomputable def p15_ent_1071 : DagTree :=
  DagTree.entry 4379686044 71977419587 146167367712 [(5, .toTable 2)]

private noncomputable def p15_sub_1072 : DagTree := DagTree.split p15_ent_1070 150534469372 p15_ent_1071

private noncomputable def p15_ent_1073 : DagTree :=
  DagTree.entry 4399050836 72092237835 146301550752 [(1, .toTable 3), (2, .toTable 2), (3, .toTable 2), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p15_ent_1074 : DagTree :=
  DagTree.entry 4399050818 72092237953 146301550852 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p15_ent_1075 : DagTree :=
  DagTree.entry 4399050826 72092237957 146301550864 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p15_sub_1076 : DagTree := DagTree.split p15_ent_1074 150700601670 p15_ent_1075

private noncomputable def p15_sub_1077 : DagTree := DagTree.split p15_ent_1073 150700601588 p15_sub_1076

private noncomputable def p15_sub_1078 : DagTree := DagTree.split p15_sub_1072 150547053756 p15_sub_1077

private noncomputable def p15_sub_1079 : DagTree := DagTree.split p15_sub_1069 150530274044 p15_sub_1078

noncomputable def p15_chunk_1080 : DagTree := p15_sub_1079

noncomputable def p15_node_1081 : DagTree := DagTree.split p15_chunk_1062 150355078317 p15_chunk_1080

private noncomputable def p15_ent_1082 : DagTree :=
  DagTree.entry 4399046685 72092274690 146301583456 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399112221, opp0 := 72092274754, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 823360, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399112221, opp0 := 72092274754, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 7432095, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399046749, opp0 := 72092340226, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 823296, 4224, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399046749, opp0 := 72092340226, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399046749, opp0 := 72096468994, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4399046749, opp0 := 72096468994, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399046749, opp0 := 72360710146, next0 := 146570018976, footprint := 12, threats := ⟨798720, 299010, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4399046749, opp0 := 72360710146, next0 := 146570018976, footprint := 115, threats := ⟨209429987523, 7956445, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p15_ent_1083 : DagTree :=
  DagTree.entry 4399050822 72092270721 146301583624 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p15_sub_1084 : DagTree := DagTree.split p15_ent_1082 150700630141 p15_ent_1083

private noncomputable def p15_ent_1085 : DagTree :=
  DagTree.entry 4399050838 72092270729 146301583648 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p15_ent_1086 : DagTree :=
  DagTree.entry 4399051334 72092270977 146301584392 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399116870, opp0 := 72092272001, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 819456, 129, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399116870, opp0 := 72092272001, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 7435999, 798786, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399052358, opp0 := 72092336513, next0 := 146301650952, footprint := 24, threats := ⟨51118080, 819456, 129, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399052358, opp0 := 72092336513, next0 := 146301650952, footprint := 103, threats := ⟨209379668163, 7435999, 798786, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399052358, opp0 := 72096465281, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4399052358, opp0 := 72096465281, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399052358, opp0 := 72360706433, next0 := 146570020872, footprint := 12, threats := ⟨798720, 299008, 129, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4399052358, opp0 := 72360706433, next0 := 146570020872, footprint := 115, threats := ⟨209429987523, 7956447, 798786, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p15_sub_1087 : DagTree := DagTree.split p15_ent_1085 150700634486 p15_ent_1086

private noncomputable def p15_sub_1088 : DagTree := DagTree.split p15_sub_1084 150700634446 p15_sub_1087

private noncomputable def p15_ent_1089 : DagTree :=
  DagTree.entry 4399051350 72092270985 146301584416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399116886, opp0 := 72092272009, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 819456, 129, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399116886, opp0 := 72092272009, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 7435999, 798786, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399052374, opp0 := 72092336521, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 819456, 129, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399052374, opp0 := 72092336521, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 7435999, 798786, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399052374, opp0 := 72096465289, next0 := 146305779744, footprint := 20, threats := ⟨50343936, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4399052374, opp0 := 72096465289, next0 := 146305779744, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399052374, opp0 := 72360706441, next0 := 146570020896, footprint := 12, threats := ⟨798720, 299008, 129, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4399052374, opp0 := 72360706441, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 7956447, 798786, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p15_ent_1090 : DagTree :=
  DagTree.entry 4399079427 72092241984 146301583492 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403273731, opp0 := 72092307520, next0 := 146305843332, footprint := 17, threats := ⟨50331651, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 4403273731, opp0 := 72092307520, next0 := 146305843332, footprint := 110, threats := ⟨209380454592, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403273731, opp0 := 72360677440, next0 := 146574213252, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 4403273731, opp0 := 72360677440, next0 := 146574213252, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p15_sub_1091 : DagTree := DagTree.split p15_ent_1089 150700635766 p15_ent_1090

private noncomputable def p15_ent_1092 : DagTree :=
  DagTree.entry 4399079431 72092242112 146301583624 [(0, .toTable 0)]

private noncomputable def p15_ent_1093 : DagTree :=
  DagTree.entry 4399079447 72092242120 146301583648 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p15_ent_1094 : DagTree :=
  DagTree.entry 4399079959 72092242376 146301584416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145495, opp0 := 72092243400, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 790848, 4224, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4399145495, opp0 := 72092243400, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 7464607, 794691, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_1095 : DagTree := DagTree.split p15_ent_1093 150700663095 p15_ent_1094

private noncomputable def p15_sub_1096 : DagTree := DagTree.split p15_ent_1092 150700663055 p15_sub_1095

private noncomputable def p15_sub_1097 : DagTree := DagTree.split p15_sub_1091 150700662919 p15_sub_1096

private noncomputable def p15_sub_1098 : DagTree := DagTree.split p15_sub_1088 150700635726 p15_sub_1097

noncomputable def p15_chunk_1099 : DagTree := p15_sub_1098

private noncomputable def p15_ent_1100 : DagTree :=
  DagTree.entry 4399050830 72092336257 146301649168 []

private noncomputable def p15_ent_1101 : DagTree :=
  DagTree.entry 4399116372 72092270603 146301649056 [(1, .toTable 3), (3, .toTable 6), (4, .toTable 3), (5, .toTable 3)]

private noncomputable def p15_sub_1102 : DagTree := DagTree.split p15_ent_1100 150700699998 p15_ent_1101

private noncomputable def p15_ent_1103 : DagTree :=
  DagTree.entry 4399141004 72092246083 146301649168 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p15_ent_1104 : DagTree :=
  DagTree.entry 4399144965 72092241930 146301648976 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p15_sub_1105 : DagTree := DagTree.split p15_ent_1103 150700790172 p15_ent_1104

private noncomputable def p15_sub_1106 : DagTree := DagTree.split p15_sub_1102 150700765428 p15_sub_1105

private noncomputable def p15_ent_1107 : DagTree :=
  DagTree.entry 4399144981 72092241994 146301649056 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p15_ent_1108 : DagTree :=
  DagTree.entry 4399145029 72092241946 146301649056 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p15_sub_1109 : DagTree := DagTree.split p15_ent_1107 150700794037 p15_ent_1108

private noncomputable def p15_ent_1110 : DagTree :=
  DagTree.entry 4399050822 72096432257 146305745160 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399051334, opp0 := 72096432513, next0 := 146305745928, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399051334, opp0 := 72096432513, next0 := 146305745928, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838004294, opp0 := 72364867713, next0 := 284013134088, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838004294, opp0 := 72364867713, next0 := 284013134088, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p15_ent_1111 : DagTree :=
  DagTree.entry 4399050838 72096432265 146305745184 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399051350, opp0 := 72096432521, next0 := 146305745952, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399051350, opp0 := 72096432521, next0 := 146305745952, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838004310, opp0 := 72364867721, next0 := 284013134112, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838004310, opp0 := 72364867721, next0 := 284013134112, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p15_ent_1112 : DagTree :=
  DagTree.entry 4399050830 72096465025 146305777936 []

private noncomputable def p15_sub_1113 : DagTree := DagTree.split p15_ent_1111 150704796022 p15_ent_1112

private noncomputable def p15_sub_1114 : DagTree := DagTree.split p15_ent_1110 150704795982 p15_sub_1113

private noncomputable def p15_sub_1115 : DagTree := DagTree.split p15_sub_1109 150700794085 p15_sub_1114

private noncomputable def p15_sub_1116 : DagTree := DagTree.split p15_sub_1106 150700793941 p15_sub_1115

noncomputable def p15_chunk_1117 : DagTree := p15_sub_1116

noncomputable def p15_node_1118 : DagTree := DagTree.split p15_chunk_1099 150700664375 p15_chunk_1117

noncomputable def p15_node_1119 : DagTree := DagTree.split p15_node_1081 150700601690 p15_node_1118

private noncomputable def p15_ent_1120 : DagTree :=
  DagTree.entry 4399079437 72096436226 146305777744 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079501, opp0 := 72096436242, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4399079501, opp0 := 72096436242, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079453, opp0 := 72096436290, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4399079453, opp0 := 72096436290, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079453, opp0 := 72096501762, next0 := 146305843296, footprint := 18, threats := ⟨50331840, 525312, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399079453, opp0 := 72096501762, next0 := 146305843296, footprint := 109, threats := ⟨209380454403, 7730143, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399079453, opp0 := 72364871682, next0 := 146574213216, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4399079453, opp0 := 72364871682, next0 := 146574213216, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p15_ent_1121 : DagTree :=
  DagTree.entry 4399083604 72096432139 146305777824 [(1, .toTable 2), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p15_sub_1122 : DagTree := DagTree.split p15_ent_1120 150704857181 p15_ent_1121

private noncomputable def p15_ent_1123 : DagTree :=
  DagTree.entry 4399083732 72096497675 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72096497931, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 525312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72096497931, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7730143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p15_ent_1124 : DagTree :=
  DagTree.entry 4399116374 72096465033 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399116886, opp0 := 72096465289, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399116886, opp0 := 72096465289, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838069846, opp0 := 72364900489, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838069846, opp0 := 72364900489, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_sub_1125 : DagTree := DagTree.split p15_ent_1123 150704927220 p15_ent_1124

private noncomputable def p15_sub_1126 : DagTree := DagTree.split p15_sub_1122 150704861428 p15_sub_1125

private noncomputable def p15_ent_1127 : DagTree :=
  DagTree.entry 4399141020 72096440387 146305843488 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p15_ent_1128 : DagTree :=
  DagTree.entry 4399144981 72096436234 146305843296 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098453, opp0 := 72364871690, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098453, opp0 := 72364871690, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p15_sub_1129 : DagTree := DagTree.split p15_ent_1127 150704984508 p15_ent_1128

private noncomputable def p15_ent_1130 : DagTree :=
  DagTree.entry 4399144963 72096436288 146305843332 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399144971, opp0 := 72096436292, next0 := 146305843344, footprint := 17, threats := ⟨50331651, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 4399144971, opp0 := 72096436292, next0 := 146305843344, footprint := 110, threats := ⟨209380454592, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p15_ent_1131 : DagTree :=
  DagTree.entry 4399144967 72096436416 146305843464 [(0, .toTable 0)]

private noncomputable def p15_ent_1132 : DagTree :=
  DagTree.entry 4399144983 72096436424 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145495, opp0 := 72096436680, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399145495, opp0 := 72096436680, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098455, opp0 := 72364871880, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098455, opp0 := 72364871880, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_sub_1133 : DagTree := DagTree.split p15_ent_1131 150704988431 p15_ent_1132

private noncomputable def p15_sub_1134 : DagTree := DagTree.split p15_ent_1130 150704988295 p15_sub_1133

private noncomputable def p15_sub_1135 : DagTree := DagTree.split p15_sub_1129 150704988277 p15_sub_1134

private noncomputable def p15_sub_1136 : DagTree := DagTree.split p15_sub_1126 150704959862 p15_sub_1135

noncomputable def p15_chunk_1137 : DagTree := p15_sub_1136

private noncomputable def p15_ent_1138 : DagTree :=
  DagTree.entry 4399145109 72096436298 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145621, opp0 := 72096436554, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399145621, opp0 := 72096436554, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098581, opp0 := 72364871754, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098581, opp0 := 72364871754, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_ent_1139 : DagTree :=
  DagTree.entry 4399145157 72096436250 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145669, opp0 := 72096436506, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399145669, opp0 := 72096436506, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098629, opp0 := 72364871706, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098629, opp0 := 72364871706, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_sub_1140 : DagTree := DagTree.split p15_ent_1138 150704988597 p15_ent_1139

private noncomputable def p15_ent_1141 : DagTree :=
  DagTree.entry 4399149140 72096432267 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399149652, opp0 := 72096432523, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399149652, opp0 := 72096432523, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838102612, opp0 := 72364867723, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838102612, opp0 := 72364867723, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_ent_1142 : DagTree :=
  DagTree.entry 4403245140 72092237963 146305745184 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245652, opp0 := 72092238219, next0 := 146305745952, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403245652, opp0 := 72092238219, next0 := 146305745952, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842198612, opp0 := 72360673419, next0 := 284013134112, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842198612, opp0 := 72360673419, next0 := 284013134112, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p15_sub_1143 : DagTree := DagTree.split p15_ent_1141 150704992628 p15_ent_1142

private noncomputable def p15_sub_1144 : DagTree := DagTree.split p15_sub_1140 150704988645 p15_sub_1143

private noncomputable def p15_ent_1145 : DagTree :=
  DagTree.entry 4403245142 72092336265 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245654, opp0 := 72092336521, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403245654, opp0 := 72092336521, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842198614, opp0 := 72360771721, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842198614, opp0 := 72360771721, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_ent_1146 : DagTree :=
  DagTree.entry 4403273751 72092307656 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403274263, opp0 := 72092307912, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403274263, opp0 := 72092307912, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_sub_1147 : DagTree := DagTree.split p15_ent_1145 150709088630 p15_ent_1146

private noncomputable def p15_ent_1148 : DagTree :=
  DagTree.entry 4403310676 72092270731 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403311188, opp0 := 72092270987, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403311188, opp0 := 72092270987, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842264148, opp0 := 72360706187, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842264148, opp0 := 72360706187, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_ent_1149 : DagTree :=
  DagTree.entry 4403339285 72092242122 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339797, opp0 := 72092242378, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403339797, opp0 := 72092242378, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292757, opp0 := 72360677578, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292757, opp0 := 72360677578, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_ent_1150 : DagTree :=
  DagTree.entry 4403339333 72092242074 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403339845, opp0 := 72092242330, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 524288, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4403339845, opp0 := 72092242330, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842292805, opp0 := 72360677530, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842292805, opp0 := 72360677530, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p15_sub_1151 : DagTree := DagTree.split p15_ent_1149 150709182773 p15_ent_1150

private noncomputable def p15_sub_1152 : DagTree := DagTree.split p15_ent_1148 150709154164 p15_sub_1151

private noncomputable def p15_sub_1153 : DagTree := DagTree.split p15_sub_1147 150709117239 p15_sub_1152

private noncomputable def p15_sub_1154 : DagTree := DagTree.split p15_sub_1144 150708990324 p15_sub_1153

noncomputable def p15_chunk_1155 : DagTree := p15_sub_1154

noncomputable def p15_node_1156 : DagTree := DagTree.split p15_chunk_1137 150704988471 p15_chunk_1155

private noncomputable def p15_ent_1157 : DagTree :=
  DagTree.entry 4413727424 72081740032 146305729537 [(2, .toTable 1)]

private noncomputable def p15_ent_1158 : DagTree :=
  DagTree.entry 4413728448 72081756416 146305746945 [(2, .toTable 5)]

private noncomputable def p15_sub_1159 : DagTree := DagTree.split p15_ent_1157 150719456961 p15_ent_1158

private noncomputable def p15_ent_1160 : DagTree :=
  DagTree.entry 4432113692 72059207683 146301583456 [(5, .toTable 1)]

private noncomputable def p15_ent_1161 : DagTree :=
  DagTree.entry 4399050822 72360673409 146569986312 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399051334, opp0 := 72360673665, next0 := 146569987080, footprint := 10, threats := ⟨786624, 295432, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399051334, opp0 := 72360673665, next0 := 146569987080, footprint := 117, threats := ⟨209429999619, 7960023, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838004294, opp0 := 72364867713, next0 := 284013134088, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838004294, opp0 := 72364867713, next0 := 284013134088, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p15_sub_1162 : DagTree := DagTree.split p15_ent_1160 150733697148 p15_ent_1161

private noncomputable def p15_sub_1163 : DagTree := DagTree.split p15_sub_1159 150719475393 p15_sub_1162

private noncomputable def p15_ent_1164 : DagTree :=
  DagTree.entry 4399050838 72360673417 146569986336 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399051350, opp0 := 72360673673, next0 := 146569987104, footprint := 10, threats := ⟨786624, 295432, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399051350, opp0 := 72360673673, next0 := 146569987104, footprint := 117, threats := ⟨209429999619, 7960023, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838004310, opp0 := 72364867721, next0 := 284013134112, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838004310, opp0 := 72364867721, next0 := 284013134112, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p15_ent_1165 : DagTree :=
  DagTree.entry 4399050964 72360673291 146569986336 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2)]

private noncomputable def p15_sub_1166 : DagTree := DagTree.split p15_ent_1164 150969037174 p15_ent_1165

private noncomputable def p15_ent_1167 : DagTree :=
  DagTree.entry 4399051476 72360673547 146569987104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72360674571, next0 := 146570020896, footprint := 12, threats := ⟨798720, 300032, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72360674571, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 7955423, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 72360706315, next0 := 146574214176, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 72360706315, next0 := 146574214176, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72364867851, next0 := 146574214176, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72364867851, next0 := 146574214176, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 80950608139, next0 := 155164116000, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 80950608139, next0 := 155164116000, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p15_ent_1168 : DagTree :=
  DagTree.entry 4399050830 72360706177 146570019088 []

private noncomputable def p15_ent_1169 : DagTree :=
  DagTree.entry 4399116374 72360706185 146570084640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399116886, opp0 := 72360706441, next0 := 146570085408, footprint := 10, threats := ⟨786624, 295432, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399116886, opp0 := 72360706441, next0 := 146570085408, footprint := 117, threats := ⟨209429999619, 7960023, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838069846, opp0 := 72364900489, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838069846, opp0 := 72364900489, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3)]

private noncomputable def p15_sub_1170 : DagTree := DagTree.split p15_ent_1168 150969069918 p15_ent_1169

private noncomputable def p15_sub_1171 : DagTree := DagTree.split p15_ent_1167 150969038580 p15_sub_1170

private noncomputable def p15_sub_1172 : DagTree := DagTree.split p15_sub_1166 150969037300 p15_sub_1171

private noncomputable def p15_sub_1173 : DagTree := DagTree.split p15_sub_1163 150969037134 p15_sub_1172

noncomputable def p15_chunk_1174 : DagTree := p15_sub_1173

private noncomputable def p15_ent_1175 : DagTree :=
  DagTree.entry 4399144981 72360677386 146570084448 [(1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098453, opp0 := 72364871690, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098453, opp0 := 72364871690, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p15_ent_1176 : DagTree :=
  DagTree.entry 4399144983 72360677576 146570084640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145495, opp0 := 72360677832, next0 := 146570085408, footprint := 10, threats := ⟨786624, 266304, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399145495, opp0 := 72360677832, next0 := 146570085408, footprint := 117, threats := ⟨209429999619, 7989151, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098455, opp0 := 72364871880, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098455, opp0 := 72364871880, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3)]

private noncomputable def p15_sub_1177 : DagTree := DagTree.split p15_ent_1175 150969229429 p15_ent_1176

private noncomputable def p15_ent_1178 : DagTree :=
  DagTree.entry 4399145109 72360677450 146570084640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145621, opp0 := 72360677706, next0 := 146570085408, footprint := 10, threats := ⟨786624, 266304, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399145621, opp0 := 72360677706, next0 := 146570085408, footprint := 117, threats := ⟨209429999619, 7989151, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098581, opp0 := 72364871754, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098581, opp0 := 72364871754, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3)]

private noncomputable def p15_ent_1179 : DagTree :=
  DagTree.entry 4399145157 72360677402 146570084640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399145669, opp0 := 72360677658, next0 := 146570085408, footprint := 10, threats := ⟨786624, 266304, 128, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399145669, opp0 := 72360677658, next0 := 146570085408, footprint := 117, threats := ⟨209429999619, 7989151, 798787, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098629, opp0 := 72364871706, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098629, opp0 := 72364871706, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3)]

private noncomputable def p15_sub_1180 : DagTree := DagTree.split p15_ent_1178 150969229749 p15_ent_1179

private noncomputable def p15_sub_1181 : DagTree := DagTree.split p15_sub_1177 150969229623 p15_sub_1180

private noncomputable def p15_ent_1182 : DagTree :=
  DagTree.entry 4399083732 72364867595 146574213408 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72364867851, next0 := 146574214176, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4399084244, opp0 := 72364867851, next0 := 146574214176, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (5, .toTable 2)]

private noncomputable def p15_ent_1183 : DagTree :=
  DagTree.entry 4399144967 72364871744 146574278792 [(0, .toTable 0)]

private noncomputable def p15_sub_1184 : DagTree := DagTree.split p15_ent_1182 150973297140 p15_ent_1183

private noncomputable def p15_ent_1185 : DagTree :=
  DagTree.entry 4399144983 72364871752 146574278816 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141838098455, opp0 := 72364871880, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141838098455, opp0 := 72364871880, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p15_ent_1186 : DagTree :=
  DagTree.entry 4403245268 72360706059 146574213408 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 72360706315, next0 := 146574214176, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4403245780, opp0 := 72360706315, next0 := 146574214176, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842198740, opp0 := 72360771595, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842198740, opp0 := 72360771595, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p15_ent_1187 : DagTree :=
  DagTree.entry 4403310676 72360706059 146574278816 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141842264148, opp0 := 72360706187, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 141842264148, opp0 := 72360706187, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p15_sub_1188 : DagTree := DagTree.split p15_ent_1186 150977458676 p15_ent_1187

private noncomputable def p15_sub_1189 : DagTree := DagTree.split p15_ent_1185 150973423799 p15_sub_1188

private noncomputable def p15_sub_1190 : DagTree := DagTree.split p15_sub_1184 150973423759 p15_sub_1189

private noncomputable def p15_sub_1191 : DagTree := DagTree.split p15_sub_1181 150969229797 p15_sub_1190

noncomputable def p15_chunk_1192 : DagTree := p15_sub_1191

noncomputable def p15_node_1193 : DagTree := DagTree.split p15_chunk_1174 150969201014 p15_chunk_1192

noncomputable def p15_node_1194 : DagTree := DagTree.split p15_node_1156 150709182821 p15_node_1193

noncomputable def p15_node_1195 : DagTree := DagTree.split p15_node_1119 150704828766 p15_node_1194

noncomputable def p15_node_1196 : DagTree := DagTree.split p15_node_1046 150346766006 p15_node_1195

noncomputable def p15_node_1197 : DagTree := DagTree.split p15_node_897 148427407809 p15_node_1196

noncomputable def p15_node_1198 : DagTree := DagTree.split p15_node_598 145539626555 p15_node_1197

noncomputable def part_15 : DagTree := p15_node_1198

end LeanC4PL.Exports.B7x5Draw1
