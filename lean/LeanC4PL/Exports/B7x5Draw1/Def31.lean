import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p31_ent_0 : DagTree :=
  DagTree.entry 210505564372 1935958609931 2216274436384 [(2, .toTable 1)]

private noncomputable def p31_ent_1 : DagTree :=
  DagTree.entry 210505564628 1935958618123 2216274444832 []

private noncomputable def p31_sub_2 : DagTree := DagTree.split p31_ent_0 2426780000756 p31_ent_1

private noncomputable def p31_ent_3 : DagTree :=
  DagTree.entry 210505565076 1935962800203 2216278627360 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227685434260, opp0 := 1935962801227, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2130944, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227685434260, opp0 := 1935962801227, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6124511, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_4 : DagTree :=
  DagTree.entry 210505569684 1935962800715 2216278632480 []

private noncomputable def p31_sub_5 : DagTree := DagTree.split p31_ent_3 2426784192436 p31_ent_4

private noncomputable def p31_sub_6 : DagTree := DagTree.split p31_sub_2 2426780009460 p31_sub_5

private noncomputable def p31_ent_7 : DagTree :=
  DagTree.entry 210505569940 1935962800459 2216278632480 []

private noncomputable def p31_ent_8 : DagTree :=
  DagTree.entry 210509766676 1935958609931 2216278638688 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_9 : DagTree := DagTree.split p31_ent_7 2426784202420 p31_ent_8

private noncomputable def p31_ent_10 : DagTree :=
  DagTree.entry 210623004892 1936046686211 2216479953184 [(1, .toTable 1), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p31_ent_11 : DagTree :=
  DagTree.entry 210623005404 1936046686467 2216479953952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623009500, opp0 := 1936046687491, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623009500, opp0 := 1936046687491, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227802874588, opp0 := 1936315121923, next0 := 2233928258592, footprint := 6, threats := ⟨12480, 1024, 131, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 227802874588, opp0 := 1936315121923, next0 := 2233928258592, footprint := 121, threats := ⟨209430773763, 8254431, 798784, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210891440860, opp0 := 1953226555651, next0 := 2233928258592, footprint := 6, threats := ⟨12480, 0, 3, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 210891440860, opp0 := 1953226555651, next0 := 2233928258592, footprint := 121, threats := ⟨209430773763, 8255455, 798912, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_12 : DagTree := DagTree.split p31_ent_10 2427102958076 p31_ent_11

private noncomputable def p31_sub_13 : DagTree := DagTree.split p31_sub_9 2426788405364 p31_sub_12

private noncomputable def p31_sub_14 : DagTree := DagTree.split p31_sub_6 2426784202164 p31_sub_13

noncomputable def p31_chunk_15 : DagTree := p31_sub_14

private noncomputable def p31_ent_16 : DagTree :=
  DagTree.entry 210639782292 1936025714763 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 1936029909067, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 1936029909067, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_17 : DagTree :=
  DagTree.entry 210639783316 1936025715275 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 1936029909579, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 1936029909579, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_18 : DagTree := DagTree.split p31_ent_16 2427115541428 p31_ent_17

private noncomputable def p31_ent_19 : DagTree :=
  DagTree.entry 210656559196 1936008937475 2216475758752 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563292, opp0 := 1936013131779, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656563292, opp0 := 1936013131779, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_20 : DagTree :=
  DagTree.entry 210656559452 1936008937603 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563548, opp0 := 1936013131907, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656563548, opp0 := 1936013131907, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_21 : DagTree := DagTree.split p31_ent_19 2427132317948 p31_ent_20

private noncomputable def p31_sub_22 : DagTree := DagTree.split p31_sub_18 2427115543988 p31_sub_21

private noncomputable def p31_ent_23 : DagTree :=
  DagTree.entry 210656559516 1936008937539 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563612, opp0 := 1936013131843, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656563612, opp0 := 1936013131843, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_24 : DagTree :=
  DagTree.entry 210656560980 1936008937611 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656565076, opp0 := 1936013131915, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656565076, opp0 := 1936013131915, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_25 : DagTree := DagTree.split p31_ent_23 2427132318652 p31_ent_24

private noncomputable def p31_ent_26 : DagTree :=
  DagTree.entry 210673336724 1935992160331 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673340820, opp0 := 1935996354635, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673340820, opp0 := 1935996354635, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_27 : DagTree :=
  DagTree.entry 210673338004 1935992160587 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673342100, opp0 := 1935996354891, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673342100, opp0 := 1935996354891, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_28 : DagTree :=
  DagTree.entry 219045167132 1927368671299 2216224100512 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361436, opp0 := 1927368675395, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049361436, opp0 := 1927368675395, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927372865603, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 6324224, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927372865603, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927385448515, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927385448515, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1944548540483, next0 := 2233403973792, footprint := 24, threats := ⟨51118080, 4202626, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1944548540483, next0 := 2233403973792, footprint := 103, threats := ⟨209379668163, 4052829, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_29 : DagTree := DagTree.split p31_ent_27 2427149098676 p31_ent_28

private noncomputable def p31_sub_30 : DagTree := DagTree.split p31_ent_26 2427149095860 p31_sub_29

private noncomputable def p31_sub_31 : DagTree := DagTree.split p31_sub_25 2427132321652 p31_sub_30

private noncomputable def p31_sub_32 : DagTree := DagTree.split p31_sub_22 2427132318588 p31_sub_31

noncomputable def p31_chunk_33 : DagTree := p31_sub_32

noncomputable def p31_node_34 : DagTree := DagTree.split p31_chunk_15 2427102959356 p31_chunk_33

private noncomputable def p31_ent_35 : DagTree :=
  DagTree.entry 219045167388 1927368671427 2216224100896 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171484, opp0 := 1927372865731, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171484, opp0 := 1927372865731, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171484, opp0 := 1927385448643, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 8322, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171484, opp0 := 1927385448643, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171484, opp0 := 1944548540611, next0 := 2233403974176, footprint := 24, threats := ⟨51118080, 4202626, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171484, opp0 := 1944548540611, next0 := 2233403974176, footprint := 103, threats := ⟨209379668163, 4052829, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_36 : DagTree :=
  DagTree.entry 219045167500 1927368671315 2216224100896 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171596, opp0 := 1927372865619, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171596, opp0 := 1927372865619, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171596, opp0 := 1927385448531, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 8192, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171596, opp0 := 1927385448531, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171596, opp0 := 1944548540499, next0 := 2233403974176, footprint := 24, threats := ⟨51118080, 4202496, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171596, opp0 := 1944548540499, next0 := 2233403974176, footprint := 103, threats := ⟨209379668163, 4052959, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_37 : DagTree := DagTree.split p31_ent_35 2435269268284 p31_ent_36

private noncomputable def p31_ent_38 : DagTree :=
  DagTree.entry 219045167560 1927368671255 2216224100896 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p31_ent_39 : DagTree :=
  DagTree.entry 219045168668 1927368671683 2216224102432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049362972, opp0 := 1927368675779, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049362972, opp0 := 1927368675779, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 1927372865987, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 1927372865987, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 1927385448899, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 8322, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 1927385448899, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 1944548540867, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 4202626, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 1944548540867, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 4052829, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_40 : DagTree := DagTree.split p31_ent_38 2435269268456 p31_ent_39

private noncomputable def p31_sub_41 : DagTree := DagTree.split p31_sub_37 2435269268396 p31_sub_40

private noncomputable def p31_ent_42 : DagTree :=
  DagTree.entry 219045168840 1927368671511 2216224102432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363144, opp0 := 1927368675607, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049363144, opp0 := 1927368675607, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061946056, opp0 := 1927372865815, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219061946056, opp0 := 1927372865815, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363144, opp0 := 1927385448727, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219049363144, opp0 := 1927385448727, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363144, opp0 := 1944548540695, next0 := 2233408165920, footprint := 20, threats := ⟨50343936, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219049363144, opp0 := 1944548540695, next0 := 2233408165920, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_43 : DagTree :=
  DagTree.entry 219045167556 1927368683523 2216224113160 []

private noncomputable def p31_sub_44 : DagTree := DagTree.split p31_ent_42 2435269271272 p31_ent_43

private noncomputable def p31_ent_45 : DagTree :=
  DagTree.entry 219045167572 1927368683531 2216224113184 []

private noncomputable def p31_ent_46 : DagTree :=
  DagTree.entry 219045183580 1927368716291 2216224161952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049377884, opp0 := 1927368781827, next0 := 2216228421792, footprint := 48, threats := ⟨3271557120, 2129920, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049377884, opp0 := 1927368781827, next0 := 2216228421792, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045249116, opp0 := 1927372910595, next0 := 2216228421792, footprint := 48, threats := ⟨3271557120, 6324224, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045249116, opp0 := 1927372910595, next0 := 2216228421792, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045249116, opp0 := 1927385493507, next0 := 2216241004704, footprint := 40, threats := ⟨3222011904, 12418, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045249116, opp0 := 1927385493507, next0 := 2216241004704, footprint := 87, threats := ⟨206208774339, 8243037, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045249116, opp0 := 1944548585475, next0 := 2233404096672, footprint := 24, threats := ⟨51118080, 4206722, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045249116, opp0 := 1944548585475, next0 := 2233404096672, footprint := 103, threats := ⟨209379668163, 4048733, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_47 : DagTree :=
  DagTree.entry 219045167132 1927372865539 2216228294752 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927372865603, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 6324224, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927372865603, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1927372869635, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 6324224, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1927372869635, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927389642755, next0 := 2216245076064, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927389642755, next0 := 2216245076064, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1944552734723, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 4260352, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1944552734723, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 3995103, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_48 : DagTree := DagTree.split p31_ent_46 2435269345532 p31_ent_47

private noncomputable def p31_sub_49 : DagTree := DagTree.split p31_ent_45 2435269280756 p31_sub_48

private noncomputable def p31_sub_50 : DagTree := DagTree.split p31_sub_44 2435269280716 p31_sub_49

private noncomputable def p31_sub_51 : DagTree := DagTree.split p31_sub_41 2435269271100 p31_sub_50

noncomputable def p31_chunk_52 : DagTree := p31_sub_51

private noncomputable def p31_ent_53 : DagTree :=
  DagTree.entry 219049362060 1927368671571 2216228295712 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049366156, opp0 := 1927368672595, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049366156, opp0 := 1927368672595, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363084, opp0 := 1927368675667, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049363084, opp0 := 1927368675667, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363084, opp0 := 1927385448787, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219049363084, opp0 := 1927385448787, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363084, opp0 := 1944548540755, next0 := 2233408165920, footprint := 20, threats := ⟨50343936, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219049363084, opp0 := 1944548540755, next0 := 2233408165920, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_54 : DagTree :=
  DagTree.entry 219049377988 1927368683779 2216228323848 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049377996, opp0 := 1927385460995, next0 := 2216245101072, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 219049377996, opp0 := 1927385460995, next0 := 2216245101072, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049377996, opp0 := 1944548552963, next0 := 2233408193040, footprint := 17, threats := ⟨50331651, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 219049377996, opp0 := 1944548552963, next0 := 2233408193040, footprint := 110, threats := ⟨209380454592, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_55 : DagTree := DagTree.split p31_ent_53 2435277657772 p31_ent_54

private noncomputable def p31_ent_56 : DagTree :=
  DagTree.entry 219049377996 1927368684291 2216228324368 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049379020, opp0 := 1927368684307, next0 := 2216228325408, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049379020, opp0 := 1927368684307, next0 := 2216228325408, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927368685315, next0 := 2216228325408, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927368685315, next0 := 2216228325408, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927385461507, next0 := 2216245101600, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927385461507, next0 := 2216245101600, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1944548553475, next0 := 2233408193568, footprint := 18, threats := ⟨50331840, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1944548553475, next0 := 2233408193568, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_57 : DagTree :=
  DagTree.entry 219049377996 1927368716547 2216228356624 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049443532, opp0 := 1927368716563, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049443532, opp0 := 1927368716563, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927368782083, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927368782083, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927385493763, next0 := 2216245133856, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1927385493763, next0 := 2216245133856, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1944548585731, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 512, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219049378012, opp0 := 1944548585731, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_58 : DagTree := DagTree.split p31_ent_56 2435277702364 p31_ent_57

private noncomputable def p31_sub_59 : DagTree := DagTree.split p31_sub_55 2435277701836 p31_sub_58

private noncomputable def p31_ent_60 : DagTree :=
  DagTree.entry 219045167132 1927385448451 2216240877664 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927385448515, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927385448515, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1927385452547, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1927385452547, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927389642755, next0 := 2216245076064, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1927389642755, next0 := 2216245076064, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1944565317635, next0 := 2233420750944, footprint := 10, threats := ⟨786624, 8322, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 219045171228, opp0 := 1944565317635, next0 := 2233420750944, footprint := 117, threats := ⟨209429999619, 8247133, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_61 : DagTree :=
  DagTree.entry 219045167196 1927385448579 2216240877856 [(1, .toTable 1), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167452, opp0 := 1927385452675, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167452, opp0 := 1927385452675, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167452, opp0 := 1927389642883, next0 := 2216245072416, footprint := 36, threats := ⟨3221237760, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167452, opp0 := 1927389642883, next0 := 2216245072416, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167452, opp0 := 1944565317763, next0 := 2233420747296, footprint := 12, threats := ⟨798720, 12930, 8193, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219045167452, opp0 := 1944565317763, next0 := 2233420747296, footprint := 115, threats := ⟨209429987523, 8242525, 790722, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_62 : DagTree := DagTree.split p31_ent_60 2435286044796 p31_ent_61

private noncomputable def p31_ent_63 : DagTree :=
  DagTree.entry 219045167260 1927385448515 2216240877856 [(1, .toTable 1), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167516, opp0 := 1927385452611, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 2109505, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167516, opp0 := 1927385452611, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 6145950, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167516, opp0 := 1927389642819, next0 := 2216245072416, footprint := 36, threats := ⟨3221237760, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167516, opp0 := 1927389642819, next0 := 2216245072416, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167516, opp0 := 1944565317699, next0 := 2233420747296, footprint := 12, threats := ⟨798720, 12865, 8256, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219045167516, opp0 := 1944565317699, next0 := 2233420747296, footprint := 115, threats := ⟨209429987523, 8242590, 790659, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_64 : DagTree :=
  DagTree.entry 219045167708 1927385448835 2216240878624 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171804, opp0 := 1927385449859, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 8322, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171804, opp0 := 1927385449859, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168732, opp0 := 1927385452931, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045168732, opp0 := 1927385452931, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168732, opp0 := 1927389643139, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168732, opp0 := 1927389643139, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168732, opp0 := 1944565318019, next0 := 2233420748832, footprint := 12, threats := ⟨798720, 12418, 8195, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219045168732, opp0 := 1944565318019, next0 := 2233420748832, footprint := 115, threats := ⟨209429987523, 8243037, 790720, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_65 : DagTree :=
  DagTree.entry 219045167772 1927385448771 2216240878624 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171868, opp0 := 1927385449795, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 8192, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171868, opp0 := 1927385449795, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1927385452867, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 2109505, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1927385452867, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 6145950, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1927389643075, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1927389643075, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1944565317955, next0 := 2233420748832, footprint := 12, threats := ⟨798720, 12353, 8258, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1944565317955, next0 := 2233420748832, footprint := 115, threats := ⟨209429987523, 8243102, 790657, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_66 : DagTree := DagTree.split p31_ent_64 2435286046332 p31_ent_65

private noncomputable def p31_sub_67 : DagTree := DagTree.split p31_ent_63 2435286045116 p31_sub_66

private noncomputable def p31_sub_68 : DagTree := DagTree.split p31_sub_62 2435286045052 p31_sub_67

private noncomputable def p31_sub_69 : DagTree := DagTree.split p31_sub_59 2435277734620 p31_sub_68

noncomputable def p31_chunk_70 : DagTree := p31_sub_69

noncomputable def p31_node_71 : DagTree := DagTree.split p31_chunk_52 2435273461884 p31_chunk_70

noncomputable def p31_node_72 : DagTree := DagTree.split p31_node_34 2435269267644 p31_node_71

private noncomputable def p31_ent_73 : DagTree :=
  DagTree.entry 219049361496 1927385448455 2216245072032 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049365592, opp0 := 1927385448583, next0 := 2216245076256, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049365592, opp0 := 1927385448583, next0 := 2216245076256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361624, opp0 := 1927385452551, next0 := 2216245076256, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049361624, opp0 := 1927385452551, next0 := 2216245076256, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361624, opp0 := 1944565317639, next0 := 2233424941344, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 219049361624, opp0 := 1944565317639, next0 := 2233424941344, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_74 : DagTree :=
  DagTree.entry 219061944980 1927368671563 2216240878624 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061949076, opp0 := 1927368672587, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 8192, 262144, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061949076, opp0 := 1927368672587, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1927368675659, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 2105345, 270400, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1927368675659, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 6150110, 528515, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1927372865867, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1927372865867, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1944548540747, next0 := 2233420748832, footprint := 12, threats := ⟨798720, 8193, 8258, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1944548540747, next0 := 2233420748832, footprint := 115, threats := ⟨209429987523, 8247262, 790657, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_75 : DagTree := DagTree.split p31_ent_73 2435294433528 p31_ent_74

private noncomputable def p31_ent_76 : DagTree :=
  DagTree.entry 219045167196 1927419002883 2216274432160 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361500, opp0 := 1927419006979, next0 := 2216278630560, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219049361500, opp0 := 1927419006979, next0 := 2216278630560, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 1927423197187, next0 := 2216345735328, footprint := 36, threats := ⟨3221237760, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 1927423197187, next0 := 2216345735328, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 1944598872067, next0 := 2233521410208, footprint := 12, threats := ⟨798720, 12930, 8193, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 1944598872067, next0 := 2233521410208, footprint := 115, threats := ⟨209429987523, 8242525, 790722, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_77 : DagTree :=
  DagTree.entry 219045167452 1927419003011 2216274432544 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276316, opp0 := 1927423197315, next0 := 2216345735712, footprint := 36, threats := ⟨3221237760, 2130432, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276316, opp0 := 1927423197315, next0 := 2216345735712, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_78 : DagTree := DagTree.split p31_ent_76 2435319599356 p31_ent_77

private noncomputable def p31_sub_79 : DagTree := DagTree.split p31_sub_75 2435302823604 p31_sub_78

private noncomputable def p31_ent_80 : DagTree :=
  DagTree.entry 219045167516 1927419002947 2216274432544 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276380, opp0 := 1927423197251, next0 := 2216345735712, footprint := 36, threats := ⟨3221237760, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276380, opp0 := 1927423197251, next0 := 2216345735712, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_81 : DagTree :=
  DagTree.entry 219045168732 1927419003267 2216274434080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363036, opp0 := 1927419007363, next0 := 2216278632480, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219049363036, opp0 := 1927419007363, next0 := 2216278632480, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277596, opp0 := 1927423197571, next0 := 2216345737248, footprint := 36, threats := ⟨3221237760, 2129920, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277596, opp0 := 1927423197571, next0 := 2216345737248, footprint := 91, threats := ⟨206209548483, 6125535, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277596, opp0 := 1944598872451, next0 := 2233521412128, footprint := 12, threats := ⟨798720, 12418, 8195, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219112277596, opp0 := 1944598872451, next0 := 2233521412128, footprint := 115, threats := ⟨209429987523, 8243037, 790720, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_82 : DagTree := DagTree.split p31_ent_80 2435319600060 p31_ent_81

private noncomputable def p31_ent_83 : DagTree :=
  DagTree.entry 219045168796 1927419003203 2216274434080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049363100, opp0 := 1927419007299, next0 := 2216278632480, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219049363100, opp0 := 1927419007299, next0 := 2216278632480, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 1927423197507, next0 := 2216345737248, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 1927423197507, next0 := 2216345737248, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 1944598872387, next0 := 2233521412128, footprint := 12, threats := ⟨798720, 12353, 8258, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 1944598872387, next0 := 2233521412128, footprint := 115, threats := ⟨209429987523, 8243102, 790657, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_84 : DagTree :=
  DagTree.entry 219061946004 1927402225995 2216274434080 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066140308, opp0 := 1927402230091, next0 := 2216278632480, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219066140308, opp0 := 1927402230091, next0 := 2216278632480, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061950100, opp0 := 1927406420299, next0 := 2216278632480, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219061950100, opp0 := 1927406420299, next0 := 2216278632480, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061950100, opp0 := 1927469334859, next0 := 2216341547040, footprint := 40, threats := ⟨3222011904, 3153920, 794688, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061950100, opp0 := 1927469334859, next0 := 2216341547040, footprint := 87, threats := ⟨206208774339, 5101535, 4227, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061950100, opp0 := 1944582095179, next0 := 2233454307360, footprint := 24, threats := ⟨51118080, 4202496, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219061950100, opp0 := 1944582095179, next0 := 2233454307360, footprint := 103, threats := ⟨209379668163, 4052959, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_85 : DagTree :=
  DagTree.entry 219095499156 1927569997899 2216475759136 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219095503252, opp0 := 1927574192203, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219095503252, opp0 := 1927574192203, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219095503252, opp0 := 1927838433355, next0 := 2216744198688, footprint := 40, threats := ⟨3222011904, 7340032, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219095503252, opp0 := 1927838433355, next0 := 2216744198688, footprint := 87, threats := ⟨206208774339, 915423, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219095503252, opp0 := 1944749867083, next0 := 2233655632416, footprint := 24, threats := ⟨51118080, 4202496, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219095503252, opp0 := 1944749867083, next0 := 2233655632416, footprint := 103, threats := ⟨209379668163, 4052959, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_86 : DagTree := DagTree.split p31_ent_84 2435336380084 p31_ent_85

private noncomputable def p31_sub_87 : DagTree := DagTree.split p31_ent_83 2435319602876 p31_sub_86

private noncomputable def p31_sub_88 : DagTree := DagTree.split p31_sub_82 2435319602812 p31_sub_87

private noncomputable def p31_sub_89 : DagTree := DagTree.split p31_sub_79 2435319599996 p31_sub_88

noncomputable def p31_chunk_90 : DagTree := p31_sub_89

private noncomputable def p31_ent_91 : DagTree :=
  DagTree.entry 219095500180 1927569998411 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219095504276, opp0 := 1927574192715, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219095504276, opp0 := 1927574192715, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219095504276, opp0 := 1927838433867, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 7340032, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219095504276, opp0 := 1927838433867, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 915423, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219095504276, opp0 := 1944749867595, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202496, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219095504276, opp0 := 1944749867595, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052959, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_92 : DagTree :=
  DagTree.entry 219112276060 1927553220611 2216475758752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219116470364, opp0 := 1927553224707, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219116470364, opp0 := 1927553224707, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_93 : DagTree := DagTree.split p31_ent_91 2435571260852 p31_ent_92

private noncomputable def p31_ent_94 : DagTree :=
  DagTree.entry 219112276316 1927553220739 2216475759136 []

private noncomputable def p31_ent_95 : DagTree :=
  DagTree.entry 219112276380 1927553220675 2216475759136 []

private noncomputable def p31_sub_96 : DagTree := DagTree.split p31_ent_94 2435588035452 p31_ent_95

private noncomputable def p31_sub_97 : DagTree := DagTree.split p31_sub_93 2435588034812 p31_sub_96

private noncomputable def p31_ent_98 : DagTree :=
  DagTree.entry 219112277844 1927553220747 2216475760672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219116472148, opp0 := 1927553224843, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219116472148, opp0 := 1927553224843, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_99 : DagTree :=
  DagTree.entry 219129053588 1927536443467 2216475759136 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219133247892, opp0 := 1927536447563, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219133247892, opp0 := 1927536447563, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_100 : DagTree := DagTree.split p31_ent_98 2435588038516 p31_ent_99

private noncomputable def p31_ent_101 : DagTree :=
  DagTree.entry 219129054868 1927536443723 2216475760672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219133249172, opp0 := 1927536447819, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219133249172, opp0 := 1927536447819, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_102 : DagTree :=
  DagTree.entry 219129062092 1927536464147 2216475788320 [(1, .toExpr 2 (C4Expr.staticThreat (.safePairs 100516))), (2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toExpr 2 (C4Expr.staticThreat (.safePairs 66724))), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_103 : DagTree :=
  DagTree.entry 219179384924 1927486111747 2216475758752 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179389020, opp0 := 1927490306051, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 6324224, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179389020, opp0 := 1927490306051, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_104 : DagTree := DagTree.split p31_ent_102 2435604850412 p31_ent_103

private noncomputable def p31_sub_105 : DagTree := DagTree.split p31_ent_101 2435604815540 p31_sub_104

private noncomputable def p31_sub_106 : DagTree := DagTree.split p31_sub_100 2435604812724 p31_sub_105

private noncomputable def p31_sub_107 : DagTree := DagTree.split p31_sub_97 2435588035516 p31_sub_106

noncomputable def p31_chunk_108 : DagTree := p31_sub_107

noncomputable def p31_node_109 : DagTree := DagTree.split p31_chunk_90 2435571258292 p31_chunk_108

private noncomputable def p31_ent_110 : DagTree :=
  DagTree.entry 219179385180 1927486111875 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179389276, opp0 := 1927490306179, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179389276, opp0 := 1927490306179, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_111 : DagTree :=
  DagTree.entry 219179385244 1927486111811 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179389340, opp0 := 1927490306115, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179389340, opp0 := 1927490306115, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_112 : DagTree := DagTree.split p31_ent_110 2435655144316 p31_ent_111

private noncomputable def p31_ent_113 : DagTree :=
  DagTree.entry 219179386460 1927486112131 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179390556, opp0 := 1927490306435, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179390556, opp0 := 1927490306435, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_114 : DagTree :=
  DagTree.entry 219179386524 1927486112067 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179390620, opp0 := 1927490306371, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179390620, opp0 := 1927490306371, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_115 : DagTree := DagTree.split p31_ent_113 2435655147132 p31_ent_114

private noncomputable def p31_sub_116 : DagTree := DagTree.split p31_sub_112 2435655144380 p31_sub_115

private noncomputable def p31_ent_117 : DagTree :=
  DagTree.entry 210455234396 1953155252355 2233420748832 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_118 : DagTree :=
  DagTree.entry 210455238492 1953159446659 2233424947232 []

private noncomputable def p31_sub_119 : DagTree := DagTree.split p31_ent_117 2443875983228 p31_ent_118

private noncomputable def p31_ent_120 : DagTree :=
  DagTree.entry 210488787420 1953159446531 2233458496032 [(1, .toTable 2)]

private noncomputable def p31_ent_121 : DagTree :=
  DagTree.entry 210488791516 1953159447043 2233458500640 []

private noncomputable def p31_ent_122 : DagTree :=
  DagTree.entry 210488791772 1953159446787 2233458500640 []

private noncomputable def p31_sub_123 : DagTree := DagTree.split p31_ent_121 2443947292156 p31_ent_122

private noncomputable def p31_sub_124 : DagTree := DagTree.split p31_ent_120 2443947283452 p31_sub_123

private noncomputable def p31_sub_125 : DagTree := DagTree.split p31_sub_119 2443880185724 p31_sub_124

private noncomputable def p31_sub_126 : DagTree := DagTree.split p31_sub_116 2435655147196 p31_sub_125

noncomputable def p31_chunk_127 : DagTree := p31_sub_126

private noncomputable def p31_ent_128 : DagTree :=
  DagTree.entry 210492985560 1953155252231 2233458499872 [(2, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_129 : DagTree :=
  DagTree.entry 210891440348 1953226555395 2233928257824 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210891440860, opp0 := 1953226555651, next0 := 2233928258592, footprint := 6, threats := ⟨12480, 0, 3, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 210891440860, opp0 := 1953226555651, next0 := 2233928258592, footprint := 121, threats := ⟨209430773763, 8255455, 798912, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_130 : DagTree := DagTree.split p31_ent_128 2443951485432 p31_ent_129

private noncomputable def p31_ent_131 : DagTree :=
  DagTree.entry 227802874076 1936315121667 2233928257824 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227802874588, opp0 := 1936315121923, next0 := 2233928258592, footprint := 6, threats := ⟨12480, 1024, 131, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 227802874588, opp0 := 1936315121923, next0 := 2233928258592, footprint := 121, threats := ⟨209430773763, 8254431, 798784, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_132 : DagTree :=
  DagTree.entry 274879743255 1855427969736 2200117975072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883937559, opp0 := 1855427973832, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883937559, opp0 := 1855427973832, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747351, opp0 := 1855432164040, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747351, opp0 := 1855432164040, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896520471, opp0 := 1856501711560, next0 := 2201208494112, footprint := 12, threats := ⟨798720, 533128, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896520471, opp0 := 1856501711560, next0 := 2201208494112, footprint := 115, threats := ⟨209429987523, 7722327, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_133 : DagTree := DagTree.split p31_ent_131 2461731131900 p31_ent_132

private noncomputable def p31_sub_134 : DagTree := DagTree.split p31_sub_130 2444819698172 p31_sub_133

private noncomputable def p31_ent_135 : DagTree :=
  DagTree.entry 274879758423 1855428014088 2200118034592 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952727, opp0 := 1855428079624, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952727, opp0 := 1855428079624, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879823959, opp0 := 1855432208392, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 6324224, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879823959, opp0 := 1855432208392, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535639, opp0 := 1856501755912, next0 := 2201208553632, footprint := 12, threats := ⟨798720, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535639, opp0 := 1856501755912, next0 := 2201208553632, footprint := 115, threats := ⟨209429987523, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_136 : DagTree :=
  DagTree.entry 274879758747 1855428014148 2200118034976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_sub_137 : DagTree := DagTree.split p31_ent_135 2474997793015 p31_ent_136

private noncomputable def p31_ent_138 : DagTree :=
  DagTree.entry 274879758810 1855428014085 2200118034976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_ent_139 : DagTree :=
  DagTree.entry 274879775127 1855427997768 2200118034976 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840663, opp0 := 1855432192072, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840663, opp0 := 1855432192072, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_140 : DagTree :=
  DagTree.entry 274879775133 1855427997762 2200118034976 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969437, opp0 := 1855428063298, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969437, opp0 := 1855428063298, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840669, opp0 := 1855432192066, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840669, opp0 := 1855432192066, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552349, opp0 := 1856501739586, next0 := 2201208554016, footprint := 12, threats := ⟨798720, 532992, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896552349, opp0 := 1856501739586, next0 := 2201208554016, footprint := 115, threats := ⟨209429987523, 7722463, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_141 : DagTree := DagTree.split p31_ent_139 2474997810103 p31_ent_140

private noncomputable def p31_sub_142 : DagTree := DagTree.split p31_ent_138 2474997793786 p31_sub_141

private noncomputable def p31_sub_143 : DagTree := DagTree.split p31_sub_137 2474997793723 p31_sub_142

private noncomputable def p31_sub_144 : DagTree := DagTree.split p31_sub_134 2474997718327 p31_sub_143

noncomputable def p31_chunk_145 : DagTree := p31_sub_144

noncomputable def p31_node_146 : DagTree := DagTree.split p31_chunk_127 2443947292412 p31_chunk_145

noncomputable def p31_node_147 : DagTree := DagTree.split p31_node_109 2435655143676 p31_node_146

noncomputable def p31_node_148 : DagTree := DagTree.split p31_node_72 2435286046396 p31_node_147

private noncomputable def p31_ent_149 : DagTree :=
  DagTree.entry 274879776157 1855427998274 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970461, opp0 := 1855428063810, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970461, opp0 := 1855428063810, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841693, opp0 := 1855432192578, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841693, opp0 := 1855432192578, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553373, opp0 := 1856501740098, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 532992, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553373, opp0 := 1856501740098, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7722463, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_150 : DagTree :=
  DagTree.entry 274879776407 1855427998024 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970711, opp0 := 1855428063560, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970711, opp0 := 1855428063560, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841943, opp0 := 1855432192328, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841943, opp0 := 1855432192328, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553623, opp0 := 1856501739848, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 532480, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553623, opp0 := 1856501739848, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7722975, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_151 : DagTree := DagTree.split p31_ent_149 2474997812669 p31_ent_150

private noncomputable def p31_ent_152 : DagTree :=
  DagTree.entry 274879776411 1855427998020 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970715, opp0 := 1855428063556, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970715, opp0 := 1855428063556, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841947, opp0 := 1855432192324, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841947, opp0 := 1855432192324, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553627, opp0 := 1856501739844, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 532484, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553627, opp0 := 1856501739844, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7722971, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_153 : DagTree :=
  DagTree.entry 274879776413 1855427998018 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970717, opp0 := 1855428063554, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970717, opp0 := 1855428063554, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841949, opp0 := 1855432192322, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841949, opp0 := 1855432192322, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553629, opp0 := 1856501739842, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 532480, 66, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553629, opp0 := 1856501739842, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7722975, 798849, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_154 : DagTree := DagTree.split p31_ent_152 2474997812923 p31_ent_153

private noncomputable def p31_sub_155 : DagTree := DagTree.split p31_sub_151 2474997812919 p31_sub_154

private noncomputable def p31_ent_156 : DagTree :=
  DagTree.entry 274879776541 1855427997890 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970845, opp0 := 1855428063426, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970845, opp0 := 1855428063426, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879842077, opp0 := 1855432192194, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 6291456, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879842077, opp0 := 1855432192194, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 1963999, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553757, opp0 := 1856501739714, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553757, opp0 := 1856501739714, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_157 : DagTree :=
  DagTree.entry 274879758555 1855428079620 2200118100256 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758811, opp0 := 1855432273924, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 6390272, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758811, opp0 := 1855432273924, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 1865183, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758811, opp0 := 1855444856836, next0 := 2200134877728, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274879758811, opp0 := 1855444856836, next0 := 2200134877728, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758811, opp0 := 1856501821444, next0 := 2201191842336, footprint := 24, threats := ⟨51118080, 2929152, 528384, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274879758811, opp0 := 1856501821444, next0 := 2201191842336, footprint := 103, threats := ⟨209379668163, 5326303, 270531, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_158 : DagTree := DagTree.split p31_ent_156 2474997813053 p31_ent_157

private noncomputable def p31_ent_159 : DagTree :=
  DagTree.entry 274879747355 1855432164036 2200122173472 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879763739, opp0 := 1855432172228, next0 := 2200122198048, footprint := 48, threats := ⟨3271557120, 6324736, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879763739, opp0 := 1855432172228, next0 := 2200122198048, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_160 : DagTree :=
  DagTree.entry 274879742158 1855444746257 2200134750496 [(1, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953483982, opp0 := 1855448940561, next0 := 2201212686624, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 275953483982, opp0 := 1855448940561, next0 := 2201212686624, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742414, opp0 := 1856518488081, next0 := 2201208492576, footprint := 12, threats := ⟨798720, 799232, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879742414, opp0 := 1856518488081, next0 := 2201208492576, footprint := 115, threats := ⟨209429987523, 7456223, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_161 : DagTree := DagTree.split p31_ent_159 2475001920827 p31_ent_160

private noncomputable def p31_sub_162 : DagTree := DagTree.split p31_sub_158 2474997858811 p31_sub_161

private noncomputable def p31_sub_163 : DagTree := DagTree.split p31_sub_155 2474997812925 p31_sub_162

noncomputable def p31_chunk_164 : DagTree := p31_sub_163

private noncomputable def p31_ent_165 : DagTree :=
  DagTree.entry 274879742810 1855444746373 2200134751264 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883937114, opp0 := 1855444747397, next0 := 2200138946592, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 274883937114, opp0 := 1855444747397, next0 := 2200138946592, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484634, opp0 := 1855448940677, next0 := 2201212687392, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484634, opp0 := 1855448940677, next0 := 2201212687392, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743834, opp0 := 1856518488197, next0 := 2201208494112, footprint := 12, threats := ⟨798720, 798848, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879743834, opp0 := 1856518488197, next0 := 2201208494112, footprint := 115, threats := ⟨209429987523, 7456607, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_166 : DagTree :=
  DagTree.entry 274879746254 1855444746513 2200134754848 [(2, .toTable 2)]

private noncomputable def p31_sub_167 : DagTree := DagTree.split p31_ent_165 2475014494074 p31_ent_166

private noncomputable def p31_ent_168 : DagTree :=
  DagTree.entry 274879747418 1855444746885 2200134756384 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879763802, opp0 := 1855444755077, next0 := 2200134780960, footprint := 40, threats := ⟨3222011904, 794752, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274879763802, opp0 := 1855444755077, next0 := 2200134780960, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_169 : DagTree :=
  DagTree.entry 274879762638 1855444754705 2200134779424 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879763150, opp0 := 1856518496529, next0 := 2201208521760, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274879763150, opp0 := 1856518496529, next0 := 2201208521760, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_170 : DagTree := DagTree.split p31_ent_168 2475014503802 p31_ent_169

private noncomputable def p31_sub_171 : DagTree := DagTree.split p31_sub_167 2475014501102 p31_sub_170

private noncomputable def p31_ent_172 : DagTree :=
  DagTree.entry 274879763662 1855444755217 2200134780960 [(2, .toTable 5), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879796430, opp0 := 1856518497041, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 799232, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879796430, opp0 := 1856518497041, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7456223, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_173 : DagTree :=
  DagTree.entry 274879763150 1855444787473 2200134812704 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953504974, opp0 := 1855448981777, next0 := 2201212748832, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953504974, opp0 := 1855448981777, next0 := 2201212748832, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879764174, opp0 := 1856518529297, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879764174, opp0 := 1856518529297, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_174 : DagTree := DagTree.split p31_ent_172 2475014544622 p31_ent_173

private noncomputable def p31_ent_175 : DagTree :=
  DagTree.entry 274879763150 1855448949009 2200138974240 [(1, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953504974, opp0 := 1855448981777, next0 := 2201212748832, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953504974, opp0 := 1855448981777, next0 := 2201212748832, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872014, opp0 := 1855482503441, next0 := 2200239637536, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946872014, opp0 := 1855482503441, next0 := 2200239637536, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_176 : DagTree :=
  DagTree.entry 274879796430 1855448949521 2200139008032 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 1855482503953, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 1855482503953, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_177 : DagTree :=
  DagTree.entry 274879742414 1855478300689 2200168305184 [(1, .toTable 1)]

private noncomputable def p31_sub_178 : DagTree := DagTree.split p31_ent_176 2475018804462 p31_ent_177

private noncomputable def p31_sub_179 : DagTree := DagTree.split p31_ent_175 2475018737390 p31_sub_178

private noncomputable def p31_sub_180 : DagTree := DagTree.split p31_sub_174 2475014575854 p31_sub_179

private noncomputable def p31_sub_181 : DagTree := DagTree.split p31_sub_171 2475014542062 p31_sub_180

noncomputable def p31_chunk_182 : DagTree := p31_sub_181

noncomputable def p31_node_183 : DagTree := DagTree.split p31_chunk_164 2475014492654 p31_chunk_182

private noncomputable def p31_ent_184 : DagTree :=
  DagTree.entry 274879743438 1855478301201 2200168306720 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852302, opp0 := 1855482495505, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852302, opp0 := 1855482495505, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852302, opp0 := 1856552043025, next0 := 2201309157408, footprint := 12, threats := ⟨798720, 799232, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852302, opp0 := 1856552043025, next0 := 2201309157408, footprint := 115, threats := ⟨209429987523, 7456223, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_185 : DagTree :=
  DagTree.entry 274879743834 1855478300805 2200168306720 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852698, opp0 := 1855482495109, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852698, opp0 := 1855482495109, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852698, opp0 := 1856552042629, next0 := 2201309157408, footprint := 12, threats := ⟨798720, 798848, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852698, opp0 := 1856552042629, next0 := 2201309157408, footprint := 115, threats := ⟨209429987523, 7456607, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_186 : DagTree := DagTree.split p31_ent_184 2475048050158 p31_ent_185

private noncomputable def p31_ent_187 : DagTree :=
  DagTree.entry 274914349398 1855443705993 2200168317472 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918543702, opp0 := 1855443722377, next0 := 2200172528160, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918543702, opp0 := 1855443722377, next0 := 2200172528160, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 1855447900297, next0 := 2200172528160, footprint := 48, threats := ⟨3271557120, 4194304, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 1855447900297, next0 := 2200172528160, footprint := 79, threats := ⟨206159229123, 4061151, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 1855510814857, next0 := 2200235442720, footprint := 40, threats := ⟨3222011904, 2392584, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 1855510814857, next0 := 2200235442720, footprint := 87, threats := ⟨206208774339, 5862871, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p31_ent_188 : DagTree :=
  DagTree.entry 274914350422 1855443706505 2200168319008 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918544726, opp0 := 1855443722889, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918544726, opp0 := 1855443722889, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 1855447900809, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 4194304, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 1855447900809, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 4061151, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 1855510815369, next0 := 2200235444256, footprint := 40, threats := ⟨3222011904, 2392584, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 1855510815369, next0 := 2200235444256, footprint := 87, threats := ⟨206208774339, 5862871, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 1856517448329, next0 := 2201242077216, footprint := 24, threats := ⟨51118080, 2925192, 524288, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 1856517448329, next0 := 2201242077216, footprint := 103, threats := ⟨209379668163, 5330263, 274627, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_189 : DagTree := DagTree.split p31_ent_187 2475082666870 p31_ent_188

private noncomputable def p31_sub_190 : DagTree := DagTree.split p31_sub_186 2475048050554 p31_sub_189

private noncomputable def p31_ent_191 : DagTree :=
  DagTree.entry 274914366030 1855443706257 2200168334368 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p31_ent_192 : DagTree :=
  DagTree.entry 274946871502 1855478309137 2200235442720 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872014, opp0 := 1855482503441, next0 := 2200239637536, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946872014, opp0 := 1855482503441, next0 := 2200239637536, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872014, opp0 := 1856552050961, next0 := 2201309185056, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274946872014, opp0 := 1856552050961, next0 := 2201309185056, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_193 : DagTree := DagTree.split p31_ent_191 2475082700398 p31_ent_192

private noncomputable def p31_ent_194 : DagTree :=
  DagTree.entry 274946872526 1855478309649 2200235444256 [(2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 1855482503953, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 1855482503953, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 1856552051473, next0 := 2201309218848, footprint := 12, threats := ⟨798720, 799232, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 1856552051473, next0 := 2201309218848, footprint := 115, threats := ⟨209429987523, 7456223, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_195 : DagTree :=
  DagTree.entry 274946872014 1855478341905 2200235476000 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946937550, opp0 := 1855478342929, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946937550, opp0 := 1855478342929, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855478407441, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855478407441, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855482536209, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855482536209, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1856552083729, next0 := 2201309218848, footprint := 12, threats := ⟨798720, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1856552083729, next0 := 2201309218848, footprint := 115, threats := ⟨209429987523, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_196 : DagTree :=
  DagTree.entry 274946852686 1855612518545 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856782, opp0 := 1855616712849, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856782, opp0 := 1855616712849, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856782, opp0 := 1855880954001, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 7086208, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856782, opp0 := 1855880954001, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 1169247, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856782, opp0 := 1856686260369, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856782, opp0 := 1856686260369, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_197 : DagTree := DagTree.split p31_ent_195 2475182348014 p31_ent_196

private noncomputable def p31_sub_198 : DagTree := DagTree.split p31_ent_194 2475182316782 p31_sub_197

private noncomputable def p31_sub_199 : DagTree := DagTree.split p31_sub_193 2475182314222 p31_sub_198

private noncomputable def p31_sub_200 : DagTree := DagTree.split p31_sub_190 2475082669430 p31_sub_199

noncomputable def p31_chunk_201 : DagTree := p31_sub_200

private noncomputable def p31_ent_202 : DagTree :=
  DagTree.entry 274946852694 1855612518537 2200369633312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951046998, opp0 := 1855612522633, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951046998, opp0 := 1855612522633, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856790, opp0 := 1855616712841, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856790, opp0 := 1855616712841, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856790, opp0 := 1855880953993, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 7086208, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856790, opp0 := 1855880953993, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 1169247, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856790, opp0 := 1856686260361, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856790, opp0 := 1856686260361, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_203 : DagTree :=
  DagTree.entry 274946852698 1855612518533 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856794, opp0 := 1855616712837, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856794, opp0 := 1855616712837, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856794, opp0 := 1855880953989, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 7086208, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856794, opp0 := 1855880953989, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 1169247, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856794, opp0 := 1856686260357, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856794, opp0 := 1856686260357, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_204 : DagTree := DagTree.split p31_ent_202 2475316486006 p31_ent_203

private noncomputable def p31_ent_205 : DagTree :=
  DagTree.entry 274946872014 1855612526865 2200369660960 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951066318, opp0 := 1855612527889, next0 := 2200373856288, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951066318, opp0 := 1855612527889, next0 := 2200373856288, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855616721169, next0 := 2200373856288, footprint := 48, threats := ⟨3271557120, 6324224, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855616721169, next0 := 2200373856288, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855880962321, next0 := 2200638097440, footprint := 40, threats := ⟨3222011904, 7118848, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1855880962321, next0 := 2200638097440, footprint := 87, threats := ⟨206208774339, 1136607, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1856686268689, next0 := 2201443403808, footprint := 24, threats := ⟨51118080, 794624, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 1856686268689, next0 := 2201443403808, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_206 : DagTree :=
  DagTree.entry 274946905294 1855612527377 2200369694752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951099598, opp0 := 1855612592913, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951099598, opp0 := 1855612592913, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946970830, opp0 := 1855616721681, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946970830, opp0 := 1855616721681, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946970830, opp0 := 1855880962833, next0 := 2200638195744, footprint := 40, threats := ⟨3222011904, 7086080, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946970830, opp0 := 1855880962833, next0 := 2200638195744, footprint := 87, threats := ⟨206208774339, 1169375, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946970830, opp0 := 1856686269201, next0 := 2201443502112, footprint := 24, threats := ⟨51118080, 794624, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946970830, opp0 := 1856686269201, next0 := 2201443502112, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_207 : DagTree := DagTree.split p31_ent_205 2475316532974 p31_ent_206

private noncomputable def p31_sub_208 : DagTree := DagTree.split p31_sub_204 2475316486010 p31_sub_207

private noncomputable def p31_ent_209 : DagTree :=
  DagTree.entry 274979882391 1855579488840 2200369633312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274984076695, opp0 := 1855579492936, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 2629632, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274984076695, opp0 := 1855579492936, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 5625823, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979886487, opp0 := 1855583683144, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 6823936, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979886487, opp0 := 1855583683144, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 1431519, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979886487, opp0 := 1855847924296, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 6553600, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979886487, opp0 := 1855847924296, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 1701855, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979886487, opp0 := 1856653230664, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274979886487, opp0 := 1856653230664, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_210 : DagTree :=
  DagTree.entry 274981986397 1855577444354 2200369692832 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986180701, opp0 := 1855577509890, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274986180701, opp0 := 1855577509890, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051933, opp0 := 1855581638658, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274982051933, opp0 := 1855581638658, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051933, opp0 := 1855845879810, next0 := 2200638193824, footprint := 40, threats := ⟨3222011904, 6590464, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274982051933, opp0 := 1855845879810, next0 := 2200638193824, footprint := 87, threats := ⟨206208774339, 1664991, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051933, opp0 := 1856651186178, next0 := 2201443500192, footprint := 24, threats := ⟨51118080, 790528, 128, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274982051933, opp0 := 1856651186178, next0 := 2201443500192, footprint := 103, threats := ⟨209379668163, 7464927, 798787, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_211 : DagTree := DagTree.split p31_ent_209 2475349515703 p31_ent_210

private noncomputable def p31_ent_212 : DagTree :=
  DagTree.entry 275013961166 1855545410065 2200369633312 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282396622, opp0 := 1855549604369, next0 := 2200642263072, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282396622, opp0 := 1855549604369, next0 := 2200642263072, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155470, opp0 := 1855813845521, next0 := 2200642263072, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155470, opp0 := 1855813845521, next0 := 2200642263072, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_ent_213 : DagTree :=
  DagTree.entry 275013961550 1855545409681 2200369633312 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282397006, opp0 := 1855549603985, next0 := 2200642263072, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282397006, opp0 := 1855549603985, next0 := 2200642263072, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155854, opp0 := 1855813845137, next0 := 2200642263072, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155854, opp0 := 1855813845137, next0 := 2200642263072, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_ent_214 : DagTree :=
  DagTree.entry 275013961562 1855545409669 2200369633312 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282397018, opp0 := 1855549603973, next0 := 2200642263072, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282397018, opp0 := 1855549603973, next0 := 2200642263072, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155866, opp0 := 1855813845125, next0 := 2200642263072, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155866, opp0 := 1855813845125, next0 := 2200642263072, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_sub_215 : DagTree := DagTree.split p31_ent_213 2475383594862 p31_ent_214

private noncomputable def p31_sub_216 : DagTree := DagTree.split p31_ent_212 2475383594478 p31_sub_215

private noncomputable def p31_sub_217 : DagTree := DagTree.split p31_sub_211 2475351679229 p31_sub_216

private noncomputable def p31_sub_218 : DagTree := DagTree.split p31_sub_208 2475316600046 p31_sub_217

noncomputable def p31_chunk_219 : DagTree := p31_sub_218

noncomputable def p31_node_220 : DagTree := DagTree.split p31_chunk_201 2475316485998 p31_chunk_219

noncomputable def p31_node_221 : DagTree := DagTree.split p31_node_183 2475048047598 p31_node_220

private noncomputable def p31_ent_222 : DagTree :=
  DagTree.entry 275013965270 1855549604361 2200373831712 []

private noncomputable def p31_ent_223 : DagTree :=
  DagTree.entry 275081068890 1855478300805 2200369631776 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072986, opp0 := 1855482495109, next0 := 2200373830176, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081072986, opp0 := 1855482495109, next0 := 2200373830176, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072986, opp0 := 1855746736261, next0 := 2200638071328, footprint := 40, threats := ⟨3222011904, 4989056, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081072986, opp0 := 1855746736261, next0 := 2200638071328, footprint := 87, threats := ⟨206208774339, 3266399, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072986, opp0 := 1856552042629, next0 := 2201443377696, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081072986, opp0 := 1856552042629, next0 := 2201443377696, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_224 : DagTree := DagTree.split p31_ent_222 2475387796982 p31_ent_223

private noncomputable def p31_ent_225 : DagTree :=
  DagTree.entry 275081069914 1855478301317 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081074010, opp0 := 1855482495621, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081074010, opp0 := 1855482495621, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081074010, opp0 := 1855746736773, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4989056, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081074010, opp0 := 1855746736773, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3266399, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081074010, opp0 := 1856552043141, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081074010, opp0 := 1856552043141, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_226 : DagTree :=
  DagTree.entry 275081090254 1855478342417 2200369694752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275085284558, opp0 := 1855478407953, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275085284558, opp0 := 1855478407953, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081155790, opp0 := 1855482536721, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 6324736, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081155790, opp0 := 1855482536721, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081155790, opp0 := 1855746777873, next0 := 2200638195744, footprint := 40, threats := ⟨3222011904, 4988928, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081155790, opp0 := 1855746777873, next0 := 2200638195744, footprint := 87, threats := ⟨206208774339, 3266527, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081155790, opp0 := 1856552084241, next0 := 2201443502112, footprint := 24, threats := ⟨51118080, 795136, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081155790, opp0 := 1856552084241, next0 := 2201443502112, footprint := 103, threats := ⟨209379668163, 7460319, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_227 : DagTree := DagTree.split p31_ent_225 2475450703226 p31_ent_226

private noncomputable def p31_sub_228 : DagTree := DagTree.split p31_sub_224 2475450700666 p31_sub_227

private noncomputable def p31_ent_229 : DagTree :=
  DagTree.entry 275018159883 1855813845188 2200642267152 [(2, .toTable 2)]

private noncomputable def p31_ent_230 : DagTree :=
  DagTree.entry 275018176267 1855813853380 2200642291728 []

private noncomputable def p31_sub_231 : DagTree := DagTree.split p31_ent_229 2475660427035 p31_ent_230

private noncomputable def p31_ent_232 : DagTree :=
  DagTree.entry 275183333468 1855648727043 2200642322592 []

private noncomputable def p31_ent_233 : DagTree :=
  DagTree.entry 275286594311 1855545409752 2200642266144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275286602503, opp0 := 1855545410776, next0 := 2200642275360, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275286602503, opp0 := 1855545410776, next0 := 2200642275360, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277434077959, opp0 := 1856619151576, next0 := 2203863491616, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 277434077959, opp0 := 1856619151576, next0 := 2203863491616, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_234 : DagTree :=
  DagTree.entry 275286603015 1855545410264 2200642275360 []

private noncomputable def p31_sub_235 : DagTree := DagTree.split p31_ent_233 2475928860455 p31_ent_234

private noncomputable def p31_sub_236 : DagTree := DagTree.split p31_ent_232 2475825656060 p31_sub_235

private noncomputable def p31_sub_237 : DagTree := DagTree.split p31_sub_231 2475660467995 p31_sub_236

private noncomputable def p31_sub_238 : DagTree := DagTree.split p31_sub_228 2475450785006 p31_sub_237

noncomputable def p31_chunk_239 : DagTree := p31_sub_238

private noncomputable def p31_ent_240 : DagTree :=
  DagTree.entry 275957687437 1855427973970 2201195923488 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280252654733, opp0 := 1857575457618, next0 := 2207638374432, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 280252654733, opp0 := 1857575457618, next0 := 2207638374432, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_241 : DagTree :=
  DagTree.entry 275957720205 1855427990354 2201195972640 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275957785741, opp0 := 1857575474002, next0 := 2203343521824, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 275957785741, opp0 := 1857575474002, next0 := 2203343521824, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_242 : DagTree := DagTree.split p31_ent_240 2477153610925 p31_ent_241

private noncomputable def p31_ent_243 : DagTree :=
  DagTree.entry 275953505486 1855444787985 2201208555552 [(2, .toTable 3), (3, .toTable 2), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280248472782, opp0 := 1857592271633, next0 := 2207651006496, footprint := 12, threats := ⟨798720, 532480, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 280248472782, opp0 := 1857592271633, next0 := 2207651006496, footprint := 115, threats := ⟨209429987523, 7722975, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_244 : DagTree :=
  DagTree.entry 275953571022 1855448982289 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_245 : DagTree := DagTree.split p31_ent_243 2477162061038 p31_ent_244

private noncomputable def p31_sub_246 : DagTree := DagTree.split p31_sub_242 2477153692845 p31_sub_245

private noncomputable def p31_ent_247 : DagTree :=
  DagTree.entry 275957699790 1855444853521 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_248 : DagTree :=
  DagTree.entry 275957765262 1855444788049 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_249 : DagTree := DagTree.split p31_ent_247 2477170515182 p31_ent_248

private noncomputable def p31_ent_250 : DagTree :=
  DagTree.entry 276024792214 1855478301513 2201313355808 [(2, .toTable 4)]

private noncomputable def p31_ent_251 : DagTree :=
  DagTree.entry 276159009942 1855478309705 2201447581728 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276159042710, opp0 := 1855478326089, next0 := 2201447630880, footprint := 20, threats := ⟨50343936, 520, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 276159042710, opp0 := 1855478326089, next0 := 2201447630880, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278306493590, opp0 := 1855746745161, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 278306493590, opp0 := 1855746745161, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_252 : DagTree :=
  DagTree.entry 277161444814 1856619151889 2203590858784 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1856623346193, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1856623346193, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1856887587345, next0 := 2203859298336, footprint := 40, threats := ⟨3222011904, 4988928, 786432, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1856887587345, next0 := 2203859298336, footprint := 87, threats := ⟨206208774339, 3266527, 12483, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1860914119185, next0 := 2207885830176, footprint := 24, threats := ⟨51118080, 2359296, 786432, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1860914119185, next0 := 2207885830176, footprint := 103, threats := ⟨209379668163, 5896159, 12483, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_253 : DagTree := DagTree.split p31_ent_251 2477606591670 p31_ent_252

private noncomputable def p31_sub_254 : DagTree := DagTree.split p31_ent_250 2477338148022 p31_sub_253

private noncomputable def p31_sub_255 : DagTree := DagTree.split p31_sub_249 2477170580654 p31_sub_254

private noncomputable def p31_sub_256 : DagTree := DagTree.split p31_sub_246 2477166386414 p31_sub_255

noncomputable def p31_chunk_257 : DagTree := p31_sub_256

noncomputable def p31_node_258 : DagTree := DagTree.split p31_chunk_239 2475928878375 p31_chunk_257

private noncomputable def p31_ent_259 : DagTree :=
  DagTree.entry 277161445198 1856619151505 2203590858784 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856623345809, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856623345809, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856887586961, next0 := 2203859298336, footprint := 40, threats := ⟨3222011904, 4989056, 786432, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856887586961, next0 := 2203859298336, footprint := 87, threats := ⟨206208774339, 3266399, 12483, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1860914118801, next0 := 2207885830176, footprint := 24, threats := ⟨51118080, 2359424, 786432, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1860914118801, next0 := 2207885830176, footprint := 103, threats := ⟨209379668163, 5896031, 12483, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_260 : DagTree :=
  DagTree.entry 277161445210 1856619151493 2203590858784 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856623345797, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856623345797, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856887586949, next0 := 2203859298336, footprint := 40, threats := ⟨3222011904, 4989056, 786432, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856887586949, next0 := 2203859298336, footprint := 87, threats := ⟨206208774339, 3266399, 12483, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1860914118789, next0 := 2207885830176, footprint := 24, threats := ⟨51118080, 2359424, 786432, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1860914118789, next0 := 2207885830176, footprint := 103, threats := ⟨209379668163, 5896031, 12483, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_261 : DagTree := DagTree.split p31_ent_259 2480752303982 p31_ent_260

private noncomputable def p31_ent_262 : DagTree :=
  DagTree.entry 278100989134 1855478342417 2203389593632 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (5, .toTable 5)]

private noncomputable def p31_ent_263 : DagTree :=
  DagTree.entry 278101054670 1855482536721 2203393853472 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278235272398, opp0 := 1855549645585, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 6324736, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278235272398, opp0 := 1855549645585, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_sub_264 : DagTree := DagTree.split p31_ent_262 2481490582766 p31_ent_263

private noncomputable def p31_sub_265 : DagTree := DagTree.split p31_sub_261 2480752303994 p31_sub_264

private noncomputable def p31_ent_266 : DagTree :=
  DagTree.entry 278105183438 1855478407953 2203393853472 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5)]

private noncomputable def p31_ent_267 : DagTree :=
  DagTree.entry 278105248910 1855478342481 2203393853472 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5)]

private noncomputable def p31_sub_268 : DagTree := DagTree.split p31_ent_266 2481499036910 p31_ent_267

private noncomputable def p31_ent_269 : DagTree :=
  DagTree.entry 278440711318 1855612527433 2203863500832 []

private noncomputable def p31_ent_270 : DagTree :=
  DagTree.entry 283469725915 1862948368388 2216228356384 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469726171, opp0 := 1862948433924, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 6356992, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283469726171, opp0 := 1862948433924, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 1898463, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469726171, opp0 := 1862965145604, next0 := 2216245133856, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 283469726171, opp0 := 1862965145604, next0 := 2216245133856, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469726171, opp0 := 1880128237572, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 4260352, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 283469726171, opp0 := 1880128237572, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 3995103, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_271 : DagTree :=
  DagTree.entry 286690923726 1859773309713 2216274495520 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p31_sub_272 : DagTree := DagTree.split p31_ent_270 2499698082299 p31_ent_271

private noncomputable def p31_sub_273 : DagTree := DagTree.split p31_ent_269 2482304212150 p31_sub_272

private noncomputable def p31_sub_274 : DagTree := DagTree.split p31_sub_268 2481499102382 p31_sub_273

private noncomputable def p31_sub_275 : DagTree := DagTree.split p31_sub_265 2481494908142 p31_sub_274

noncomputable def p31_chunk_276 : DagTree := p31_sub_275

private noncomputable def p31_ent_277 : DagTree :=
  DagTree.entry 286690989262 1859777504017 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p31_ent_278 : DagTree :=
  DagTree.entry 286695118030 1859773375249 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_279 : DagTree := DagTree.split p31_ent_277 2502969744622 p31_ent_278

private noncomputable def p31_ent_280 : DagTree :=
  DagTree.entry 286695183502 1859773309777 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_281 : DagTree :=
  DagTree.entry 299575804171 1864034681540 2233420747792 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 299575805195, opp0 := 1864034681556, next0 := 2233420748832, footprint := 12, threats := ⟨798720, 192, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 299575805195, opp0 := 1864034681556, next0 := 2233420748832, footprint := 115, threats := ⟨209429987523, 8255263, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 299575804187, opp0 := 1864034682564, next0 := 2233420748832, footprint := 12, threats := ⟨798720, 192, 0, 1536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 299575804187, opp0 := 1864034682564, next0 := 2233420748832, footprint := 115, threats := ⟨209429987523, 8255263, 798915, 6389784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 299575804187, opp0 := 1864038875844, next0 := 2233424942112, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 299575804187, opp0 := 1864038875844, next0 := 2233424942112, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_282 : DagTree := DagTree.split p31_ent_280 2502973938862 p31_ent_281

private noncomputable def p31_sub_283 : DagTree := DagTree.split p31_sub_279 2502973873390 p31_sub_282

private noncomputable def p31_ent_284 : DagTree :=
  DagTree.entry 300682686662 1862959382553 2233452331296 [(1, .toTable 1), (3, .toTable 4)]

private noncomputable def p31_ent_285 : DagTree :=
  DagTree.entry 300682687174 1862959382809 2233452332064 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_286 : DagTree := DagTree.split p31_ent_284 2534135017958 p31_ent_285

private noncomputable def p31_ent_287 : DagTree :=
  DagTree.entry 300749795526 1862961479705 2233521537312 [(4, .toTable 3)]

private noncomputable def p31_ent_288 : DagTree :=
  DagTree.entry 300753989830 1863095697433 2233659949344 []

private noncomputable def p31_ent_289 : DagTree :=
  DagTree.entry 302815436874 1860832923653 2233458622608 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_290 : DagTree := DagTree.split p31_ent_288 2534413939174 p31_ent_289

private noncomputable def p31_sub_291 : DagTree := DagTree.split p31_ent_287 2534271332838 p31_sub_290

private noncomputable def p31_sub_292 : DagTree := DagTree.split p31_sub_286 2534135019238 p31_sub_291

private noncomputable def p31_sub_293 : DagTree := DagTree.split p31_sub_283 2532996551963 p31_sub_292

noncomputable def p31_chunk_294 : DagTree := p31_sub_293

noncomputable def p31_node_295 : DagTree := DagTree.split p31_chunk_276 2502965419246 p31_chunk_294

noncomputable def p31_node_296 : DagTree := DagTree.split p31_node_258 2480752303598 p31_node_295

noncomputable def p31_node_297 : DagTree := DagTree.split p31_node_221 2475383594874 p31_node_296

noncomputable def p31_node_298 : DagTree := DagTree.split p31_node_148 2474997810109 p31_node_297

private noncomputable def p31_ent_299 : DagTree :=
  DagTree.entry 343634370587 1786925125636 2200369758304 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343638564891, opp0 := 1787193561092, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343638564891, opp0 := 1787193561092, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p31_ent_300 : DagTree :=
  DagTree.entry 343634370651 1786929319940 2200373952672 []

private noncomputable def p31_sub_301 : DagTree := DagTree.split p31_ent_299 2544004128891 p31_ent_300

private noncomputable def p31_ent_302 : DagTree :=
  DagTree.entry 343634370651 1787998867460 2201443500192 []

private noncomputable def p31_ent_303 : DagTree :=
  DagTree.entry 345913512010 1787867209733 2203590983824 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 131))), (1, .toExpr 1 (C4Expr.staticThreat (.safePairs 131))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1787871404037, next0 := 2203595178144, footprint := 48, threats := ⟨3271557120, 6324736, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1787871404037, next0 := 2203595178144, footprint := 79, threats := ⟨206159229123, 1930719, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1788135645189, next0 := 2203859419296, footprint := 40, threats := ⟨3222011904, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1788135645189, next0 := 2203859419296, footprint := 87, threats := ⟨206208774339, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1792162177029, next0 := 2207885951136, footprint := 24, threats := ⟨51118080, 2130560, 786432, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1792162177029, next0 := 2207885951136, footprint := 103, threats := ⟨209379668163, 6124895, 12483, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_304 : DagTree := DagTree.split p31_ent_302 2545077870843 p31_ent_303

private noncomputable def p31_sub_305 : DagTree := DagTree.split p31_sub_301 2544008323323 p31_sub_304

private noncomputable def p31_ent_306 : DagTree :=
  DagTree.entry 345913512394 1787871404549 2203595179024 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913513418, opp0 := 1787871404565, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 6324736, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 345913513418, opp0 := 1787871404565, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 1930719, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1787871405573, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 6324736, 8192, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1787871405573, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 1930719, 790723, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788139840005, next0 := 2203863614496, footprint := 34, threats := ⟨3221225664, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788139840005, next0 := 2203863614496, footprint := 93, threats := ⟨206209560579, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1792166371845, next0 := 2207890146336, footprint := 18, threats := ⟨50331840, 2130432, 64, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1792166371845, next0 := 2207890146336, footprint := 109, threats := ⟨209380454403, 6125023, 798851, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_307 : DagTree :=
  DagTree.entry 345913512394 1788135645701 2203859420176 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913513418, opp0 := 1788135645717, next0 := 2203859421216, footprint := 40, threats := ⟨3222011904, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 345913513418, opp0 := 1788135645717, next0 := 2203859421216, footprint := 87, threats := ⟨206208774339, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788135646725, next0 := 2203859421216, footprint := 40, threats := ⟨3222011904, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788135646725, next0 := 2203859421216, footprint := 87, threats := ⟨206208774339, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788139840005, next0 := 2203863614496, footprint := 34, threats := ⟨3221225664, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788139840005, next0 := 2203863614496, footprint := 93, threats := ⟨206209560579, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1792430612997, next0 := 2208154387488, footprint := 10, threats := ⟨786624, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1792430612997, next0 := 2208154387488, footprint := 117, threats := ⟨209429999619, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_308 : DagTree := DagTree.split p31_ent_306 2549508691418 p31_ent_307

private noncomputable def p31_ent_309 : DagTree :=
  DagTree.entry 357729308872 1789208829959 2216748400912 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 357729325256, opp0 := 1789208829975, next0 := 2216748417312, footprint := 34, threats := ⟨3221225664, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 357729325256, opp0 := 1789208829975, next0 := 2216748417312, footprint := 93, threats := ⟨206209560579, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 357729308888, opp0 := 1806388699143, next0 := 2233928270112, footprint := 6, threats := ⟨12480, 2, 129, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 357729308888, opp0 := 1806388699143, next0 := 2233928270112, footprint := 121, threats := ⟨209430773763, 8255453, 798786, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_310 : DagTree :=
  DagTree.entry 369758576842 1794359545861 2233928384784 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_311 : DagTree := DagTree.split p31_ent_309 2574477709784 p31_ent_310

private noncomputable def p31_sub_312 : DagTree := DagTree.split p31_sub_308 2549772932570 p31_sub_311

private noncomputable def p31_sub_313 : DagTree := DagTree.split p31_sub_305 2549504495834 p31_sub_312

noncomputable def p31_chunk_314 : DagTree := p31_sub_313

private noncomputable def p31_ent_315 : DagTree :=
  DagTree.entry 412555202584 1719350599687 2201716064352 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412555202712, opp0 := 1719350599751, next0 := 2201716064544, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 412555202712, opp0 := 1719350599751, next0 := 2201716064544, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_316 : DagTree :=
  DagTree.entry 413716981256 1718188773831 2201716017168 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415864464904, opp0 := 1718188773847, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 415864464904, opp0 := 1718188773847, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413716981272, opp0 := 1720336257479, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413716981272, opp0 := 1720336257479, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_317 : DagTree := DagTree.split p31_ent_315 2614271266936 p31_ent_316

private noncomputable def p31_ent_318 : DagTree :=
  DagTree.entry 413410271320 1720169009159 2203389542560 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413414465624, opp0 := 1720169025543, next0 := 2203393753248, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413414465624, opp0 := 1720169025543, next0 := 2203393753248, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720173203463, next0 := 2203393753248, footprint := 48, threats := ⟨3271557120, 4194304, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720173203463, next0 := 2203393753248, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720236118023, next0 := 2203456667808, footprint := 40, threats := ⟨3222011904, 2129920, 790528, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720236118023, next0 := 2203456667808, footprint := 87, threats := ⟨206208774339, 6125535, 8387, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1724463976455, next0 := 2207684526240, footprint := 24, threats := ⟨51118080, 2129920, 790528, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1724463976455, next0 := 2207684526240, footprint := 103, threats := ⟨209379668163, 6125535, 8387, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_319 : DagTree :=
  DagTree.entry 415656845832 1717987447239 2203454555152 []

private noncomputable def p31_sub_320 : DagTree := DagTree.split p31_ent_318 2616799813880 p31_ent_319

private noncomputable def p31_sub_321 : DagTree := DagTree.split p31_sub_317 2615432998424 p31_sub_320

private noncomputable def p31_ent_322 : DagTree :=
  DagTree.entry 415723954712 1718054556103 2203588772896 [(1, .toTable 4), (3, .toTable 2), (4, .toTable 1), (5, .toTable 5)]

private noncomputable def p31_ent_323 : DagTree :=
  DagTree.entry 415723971096 1718056653255 2203590886432 [(2, .toTable 3)]

private noncomputable def p31_sub_324 : DagTree := DagTree.split p31_ent_322 2619312727608 p31_ent_323

private noncomputable def p31_ent_325 : DagTree :=
  DagTree.entry 415728165400 1718056686023 2203595113504 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_326 : DagTree :=
  DagTree.entry 415723955732 1718322991563 2203857209376 [(3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_327 : DagTree :=
  DagTree.entry 415723955736 1718322991559 2203857209376 [(3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_sub_328 : DagTree := DagTree.split p31_ent_326 2619581165108 p31_ent_327

private noncomputable def p31_sub_329 : DagTree := DagTree.split p31_ent_325 2619323278904 p31_sub_328

private noncomputable def p31_sub_330 : DagTree := DagTree.split p31_sub_324 2619314857528 p31_sub_329

private noncomputable def p31_sub_331 : DagTree := DagTree.split p31_sub_321 2619111400984 p31_sub_330

noncomputable def p31_chunk_332 : DagTree := p31_sub_331

noncomputable def p31_node_333 : DagTree := DagTree.split p31_chunk_314 2603686961626 p31_chunk_332

private noncomputable def p31_ent_334 : DagTree :=
  DagTree.entry 415723972116 1718325088715 2203859322912 [(2, .toTable 3)]

private noncomputable def p31_ent_335 : DagTree :=
  DagTree.entry 415723972120 1718325088711 2203859322912 [(2, .toTable 3)]

private noncomputable def p31_sub_336 : DagTree := DagTree.split p31_ent_334 2619583295028 p31_ent_335

private noncomputable def p31_ent_337 : DagTree :=
  DagTree.entry 415728166420 1718325121483 2203863549984 []

private noncomputable def p31_ent_338 : DagTree :=
  DagTree.entry 415728166424 1718325121479 2203863549984 []

private noncomputable def p31_sub_339 : DagTree := DagTree.split p31_ent_337 2619591716404 p31_ent_338

private noncomputable def p31_sub_340 : DagTree := DagTree.split p31_sub_336 2619583295032 p31_sub_339

private noncomputable def p31_ent_341 : DagTree :=
  DagTree.entry 415879663766 1718173574985 2203863500832 []

private noncomputable def p31_ent_342 : DagTree :=
  DagTree.entry 415992389640 1718054555847 2203857207568 [(1, .toTable 1)]

private noncomputable def p31_sub_343 : DagTree := DagTree.split p31_ent_341 2619743164598 p31_ent_342

private noncomputable def p31_ent_344 : DagTree :=
  DagTree.entry 415992390152 1718054556103 2203857208336 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_345 : DagTree :=
  DagTree.entry 415992390164 1718054557131 2203857209376 [(3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_346 : DagTree :=
  DagTree.entry 415992390168 1718054557127 2203857209376 [(3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_sub_347 : DagTree := DagTree.split p31_ent_345 2619849599540 p31_ent_346

private noncomputable def p31_sub_348 : DagTree := DagTree.split p31_ent_344 2619849598488 p31_sub_347

private noncomputable def p31_sub_349 : DagTree := DagTree.split p31_sub_343 2619849597208 p31_sub_348

private noncomputable def p31_sub_350 : DagTree := DagTree.split p31_sub_340 2619591716408 p31_sub_349

noncomputable def p31_chunk_351 : DagTree := p31_sub_350

private noncomputable def p31_ent_352 : DagTree :=
  DagTree.entry 415992391176 1718054556119 2203857209376 [(3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_353 : DagTree :=
  DagTree.entry 415992406536 1718056653255 2203859321872 [(2, .toTable 3)]

private noncomputable def p31_sub_354 : DagTree := DagTree.split p31_ent_352 2619849600552 p31_ent_353

private noncomputable def p31_ent_355 : DagTree :=
  DagTree.entry 415992406548 1718056654283 2203859322912 [(2, .toTable 3)]

private noncomputable def p31_ent_356 : DagTree :=
  DagTree.entry 415992406552 1718056654279 2203859322912 [(2, .toTable 3)]

private noncomputable def p31_sub_357 : DagTree := DagTree.split p31_ent_355 2619851729460 p31_ent_356

private noncomputable def p31_sub_358 : DagTree := DagTree.split p31_sub_354 2619851728408 p31_sub_357

private noncomputable def p31_ent_359 : DagTree :=
  DagTree.entry 415992407560 1718056653271 2203859322912 [(2, .toTable 3)]

private noncomputable def p31_ent_360 : DagTree :=
  DagTree.entry 415996600840 1718056686023 2203863548944 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_361 : DagTree := DagTree.split p31_ent_359 2619851730472 p31_ent_360

private noncomputable def p31_ent_362 : DagTree :=
  DagTree.entry 415996600852 1718056687051 2203863549984 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_363 : DagTree :=
  DagTree.entry 415996600856 1718056687047 2203863549984 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_364 : DagTree :=
  DagTree.entry 415996601864 1718056686039 2203863549984 []

private noncomputable def p31_sub_365 : DagTree := DagTree.split p31_ent_363 2619860150840 p31_ent_364

private noncomputable def p31_sub_366 : DagTree := DagTree.split p31_ent_362 2619860150836 p31_sub_365

private noncomputable def p31_sub_367 : DagTree := DagTree.split p31_sub_361 2619860149784 p31_sub_366

private noncomputable def p31_sub_368 : DagTree := DagTree.split p31_sub_358 2619851729464 p31_sub_367

noncomputable def p31_chunk_369 : DagTree := p31_sub_368

noncomputable def p31_node_370 : DagTree := DagTree.split p31_chunk_351 2619849599544 p31_chunk_369

noncomputable def p31_node_371 : DagTree := DagTree.split p31_node_333 2619581165112 p31_node_370

private noncomputable def p31_ent_372 : DagTree :=
  DagTree.entry 415623307352 1722318098439 2207751667872 [(4, .toTable 5)]

private noncomputable def p31_ent_373 : DagTree :=
  DagTree.entry 424213241944 1722452316167 2216475820192 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 1722452381703, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 2129920, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 1722452381703, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 6125535, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1722456510471, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 6324224, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1722456510471, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 1931231, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1722720751623, next0 := 2216744321184, footprint := 40, threats := ⟨3222011904, 6324224, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1722720751623, next0 := 2216744321184, footprint := 87, threats := ⟨206208774339, 1931231, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1739632185351, next0 := 2233655754912, footprint := 24, threats := ⟨51118080, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1739632185351, next0 := 2233655754912, footprint := 103, threats := ⟨209379668163, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_374 : DagTree := DagTree.split p31_ent_372 2623374975224 p31_ent_373

private noncomputable def p31_ent_375 : DagTree :=
  DagTree.entry 424313889304 1722349523399 2216473674784 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424313905688, opp0 := 1739529392583, next0 := 2233653560352, footprint := 18, threats := ⟨50331840, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 424313905688, opp0 := 1739529392583, next0 := 2233653560352, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_376 : DagTree :=
  DagTree.entry 424313890324 1722617958859 2216742111264 [(5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_377 : DagTree := DagTree.split p31_ent_375 2640787564088 p31_ent_376

private noncomputable def p31_sub_378 : DagTree := DagTree.split p31_sub_374 2640689062136 p31_sub_377

private noncomputable def p31_ent_379 : DagTree :=
  DagTree.entry 424313890328 1722617958855 2216742111264 [(5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_380 : DagTree :=
  DagTree.entry 424582324744 1722349523399 2216742110224 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424582341128, opp0 := 1739529392583, next0 := 2233921995792, footprint := 3, threats := ⟨195, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 424582341128, opp0 := 1739529392583, next0 := 2233921995792, footprint := 124, threats := ⟨209430786048, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_381 : DagTree := DagTree.split p31_ent_379 2641056001592 p31_ent_380

private noncomputable def p31_ent_382 : DagTree :=
  DagTree.entry 424582324756 1722349524427 2216742111264 [(5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_383 : DagTree :=
  DagTree.entry 424582324760 1722349524423 2216742111264 [(5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_384 : DagTree :=
  DagTree.entry 424582325768 1722349523415 2216742111264 [(5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_385 : DagTree := DagTree.split p31_ent_383 2641324436024 p31_ent_384

private noncomputable def p31_sub_386 : DagTree := DagTree.split p31_ent_382 2641324436020 p31_sub_385

private noncomputable def p31_sub_387 : DagTree := DagTree.split p31_sub_381 2641324434968 p31_sub_386

private noncomputable def p31_sub_388 : DagTree := DagTree.split p31_sub_378 2641056001588 p31_sub_387

noncomputable def p31_chunk_389 : DagTree := p31_sub_388

private noncomputable def p31_ent_390 : DagTree :=
  DagTree.entry 419836539018 1743778267205 2233425068304 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 419836539530, opp0 := 1743778267461, next0 := 2233425069072, footprint := 3, threats := ⟨195, 0, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 419836539530, opp0 := 1743778267461, next0 := 2233425069072, footprint := 124, threats := ⟨209430786048, 8255455, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_391 : DagTree :=
  DagTree.entry 438209683658 1725908439045 2233928384784 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_392 : DagTree := DagTree.split p31_ent_390 2653261607322 p31_ent_391

private noncomputable def p31_ent_393 : DagTree :=
  DagTree.entry 438459281418 1725658841285 2233928384784 []

private noncomputable def p31_ent_394 : DagTree :=
  DagTree.entry 481389977675 1650511630468 2201711870224 [(1, .toTable 1)]

private noncomputable def p31_sub_395 : DagTree := DagTree.split p31_ent_393 2672387666202 p31_ent_394

private noncomputable def p31_sub_396 : DagTree := DagTree.split p31_sub_392 2672138068442 p31_sub_395

private noncomputable def p31_ent_397 : DagTree :=
  DagTree.entry 481389978187 1650511630724 2201711870992 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389979211, opp0 := 1650511630740, next0 := 2201711872032, footprint := 12, threats := ⟨798720, 8324, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 481389979211, opp0 := 1650511630740, next0 := 2201711872032, footprint := 115, threats := ⟨209429987523, 8247131, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650511631748, next0 := 2201711872032, footprint := 12, threats := ⟨798720, 8324, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650511631748, next0 := 2201711872032, footprint := 115, threats := ⟨209429987523, 8247131, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650511696260, next0 := 2201711936544, footprint := 10, threats := ⟨786624, 516, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650511696260, next0 := 2201711936544, footprint := 117, threats := ⟨209429999619, 8254939, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650515825028, next0 := 2201716065312, footprint := 6, threats := ⟨12480, 8832, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650515825028, next0 := 2201716065312, footprint := 121, threats := ⟨209430773763, 8246623, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_398 : DagTree :=
  DagTree.entry 481390043211 1650515824772 2201716130064 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481390043723, opp0 := 1650515825028, next0 := 2201716130832, footprint := 3, threats := ⟨195, 520, 3, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 481390043723, opp0 := 1650515825028, next0 := 2201716130832, footprint := 124, threats := ⟨209430786048, 8254935, 798912, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_399 : DagTree := DagTree.split p31_ent_397 2683101849179 p31_ent_398

private noncomputable def p31_ent_400 : DagTree :=
  DagTree.entry 481394171979 1650511696004 2201716130064 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481394172491, opp0 := 1650511696260, next0 := 2201716130832, footprint := 3, threats := ⟨195, 520, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 481394172491, opp0 := 1650511696260, next0 := 2201716130832, footprint := 124, threats := ⟨209430786048, 8254935, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_401 : DagTree :=
  DagTree.entry 485354209288 1652490792967 2207655264336 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485354209416, opp0 := 1652490793031, next0 := 2207655264528, footprint := 3, threats := ⟨195, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 485354209416, opp0 := 1652490793031, next0 := 2207655264528, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0)]

private noncomputable def p31_ent_402 : DagTree :=
  DagTree.entry 485387763720 1652490792983 2207688818784 []

private noncomputable def p31_sub_403 : DagTree := DagTree.split p31_ent_401 2693009473624 p31_ent_402

private noncomputable def p31_sub_404 : DagTree := DagTree.split p31_ent_400 2683110302043 p31_sub_403

private noncomputable def p31_sub_405 : DagTree := DagTree.split p31_sub_399 2683106173275 p31_sub_404

private noncomputable def p31_sub_406 : DagTree := DagTree.split p31_sub_396 2683101847899 p31_sub_405

noncomputable def p31_chunk_407 : DagTree := p31_sub_406

noncomputable def p31_node_408 : DagTree := DagTree.split p31_chunk_389 2641324437032 p31_chunk_407

private noncomputable def p31_ent_409 : DagTree :=
  DagTree.entry 485333139544 1661080698887 2216224100512 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337333848, opp0 := 1661080702983, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485337333848, opp0 := 1661080702983, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661084893191, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 6324736, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661084893191, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661097476103, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661097476103, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1678260568071, next0 := 2233403973792, footprint := 24, threats := ⟨51118080, 6333058, 532480, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1678260568071, next0 := 2233403973792, footprint := 103, threats := ⟨209379668163, 1922397, 266435, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_410 : DagTree :=
  DagTree.entry 485333139800 1661080699015 2216224100896 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661084893319, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 6324736, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661084893319, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661097476231, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661097476231, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1678260568199, next0 := 2233403974176, footprint := 24, threats := ⟨51118080, 6333058, 532480, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1678260568199, next0 := 2233403974176, footprint := 103, threats := ⟨209379668163, 1922397, 266435, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_411 : DagTree := DagTree.split p31_ent_409 2701557240056 p31_ent_410

private noncomputable def p31_ent_412 : DagTree :=
  DagTree.entry 485333139864 1661080698951 2216224100896 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1661084893255, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 6324736, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1661084893255, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1678260568135, next0 := 2233403974176, footprint := 24, threats := ⟨51118080, 6332928, 532544, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1678260568135, next0 := 2233403974176, footprint := 103, threats := ⟨209379668163, 1922527, 266371, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_413 : DagTree :=
  DagTree.entry 485333141144 1661080699207 2216224102432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337335448, opp0 := 1661080703303, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485337335448, opp0 := 1661080703303, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1661084893511, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1661084893511, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1661097476423, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 8192, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1661097476423, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1678260568391, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 6299648, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1678260568391, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 1955807, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_414 : DagTree := DagTree.split p31_ent_412 2701557240760 p31_ent_413

private noncomputable def p31_sub_415 : DagTree := DagTree.split p31_sub_411 2701557240696 p31_sub_414

private noncomputable def p31_ent_416 : DagTree :=
  DagTree.entry 485354209304 1661080727559 2216245198944 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485354209432, opp0 := 1661080727623, next0 := 2216245199136, footprint := 34, threats := ⟨3221225664, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 485354209432, opp0 := 1661080727623, next0 := 2216245199136, footprint := 93, threats := ⟨206209560579, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p31_ent_417 : DagTree :=
  DagTree.entry 485387763736 1678260596743 2233458622560 []

private noncomputable def p31_sub_418 : DagTree := DagTree.split p31_ent_416 2701599408248 p31_ent_417

private noncomputable def p31_ent_419 : DagTree :=
  DagTree.entry 492131655753 1671986466950 2233928384784 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_420 : DagTree :=
  DagTree.entry 492987297930 1671130824773 2233928384784 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_421 : DagTree :=
  DagTree.entry 511102943240 1652507541511 2233420746832 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511102943304, opp0 := 1652507541527, next0 := 2233420746912, footprint := 12, threats := ⟨798720, 12418, 1, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 511102943304, opp0 := 1652507541527, next0 := 2233420746912, footprint := 115, threats := ⟨209429987523, 8243037, 798914, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511102943256, opp0 := 1652507541575, next0 := 2233420746912, footprint := 12, threats := ⟨798720, 12483, 1, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 511102943256, opp0 := 1652507541575, next0 := 2233420746912, footprint := 115, threats := ⟨209429987523, 8242972, 798914, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511102943256, opp0 := 1652507545607, next0 := 2233420750944, footprint := 10, threats := ⟨786624, 12483, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 511102943256, opp0 := 1652507545607, next0 := 2233420750944, footprint := 117, threats := ⟨209429999619, 8242972, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511102943256, opp0 := 1652511735815, next0 := 2233424941152, footprint := 6, threats := ⟨12480, 0, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 511102943256, opp0 := 1652511735815, next0 := 2233424941152, footprint := 121, threats := ⟨209430773763, 8255455, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_422 : DagTree := DagTree.split p31_ent_420 2726915682714 p31_ent_421

private noncomputable def p31_sub_423 : DagTree := DagTree.split p31_ent_419 2726060040537 p31_sub_422

private noncomputable def p31_sub_424 : DagTree := DagTree.split p31_sub_418 2718846386296 p31_sub_423

private noncomputable def p31_sub_425 : DagTree := DagTree.split p31_sub_415 2701557243576 p31_sub_424

noncomputable def p31_chunk_426 : DagTree := p31_sub_425

private noncomputable def p31_ent_427 : DagTree :=
  DagTree.entry 511119736840 1652490809351 2233420808272 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511119736904, opp0 := 1652490809367, next0 := 2233420808352, footprint := 12, threats := ⟨798720, 8322, 1, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 511119736904, opp0 := 1652490809367, next0 := 2233420808352, footprint := 115, threats := ⟨209429987523, 8247133, 798914, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511119736856, opp0 := 1652490809415, next0 := 2233420808352, footprint := 12, threats := ⟨798720, 8323, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 511119736856, opp0 := 1652490809415, next0 := 2233420808352, footprint := 115, threats := ⟨209429987523, 8247132, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511119736856, opp0 := 1652490874887, next0 := 2233420873824, footprint := 10, threats := ⟨786624, 8323, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 511119736856, opp0 := 1652490874887, next0 := 2233420873824, footprint := 117, threats := ⟨209429999619, 8247132, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 511119736856, opp0 := 1652495003655, next0 := 2233425002592, footprint := 6, threats := ⟨12480, 0, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 511119736856, opp0 := 1652495003655, next0 := 2233425002592, footprint := 121, threats := ⟨209430773763, 8255455, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_428 : DagTree :=
  DagTree.entry 549757649181 1580550062274 2200117973536 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1580554256578, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1580554256578, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1580566839490, next0 := 2200134754848, footprint := 40, threats := ⟨3222011904, 794754, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1580566839490, next0 := 2200134754848, footprint := 87, threats := ⟨206208774339, 7460701, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1581623804098, next0 := 2201191719456, footprint := 24, threats := ⟨51118080, 794754, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1581623804098, next0 := 2201191719456, footprint := 103, threats := ⟨209379668163, 7460701, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_429 : DagTree := DagTree.split p31_ent_427 2744540545112 p31_ent_428

private noncomputable def p31_ent_430 : DagTree :=
  DagTree.entry 549757650203 1580550062788 2200117975072 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831392027, opp0 := 1580554257092, next0 := 2201195911200, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 550831392027, opp0 := 1580554257092, next0 := 2201195911200, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654299, opp0 := 1580566840004, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8256, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654299, opp0 := 1580566840004, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790659, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844507, opp0 := 1581623804612, next0 := 2201195911200, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 549761844507, opp0 := 1581623804612, next0 := 2201195911200, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_431 : DagTree :=
  DagTree.entry 549757650205 1580550062786 2200117975072 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1580554257090, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1580554257090, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1580566840002, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794754, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1580566840002, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460701, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1581623804610, next0 := 2201191720992, footprint := 24, threats := ⟨51118080, 794754, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1581623804610, next0 := 2201191720992, footprint := 103, threats := ⟨209379668163, 7460701, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_432 : DagTree := DagTree.split p31_ent_430 2749875625275 p31_ent_431

private noncomputable def p31_sub_433 : DagTree := DagTree.split p31_sub_429 2749875622717 p31_sub_432

private noncomputable def p31_ent_434 : DagTree :=
  DagTree.entry 549757650701 1580550062290 2200117975072 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1580554256594, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1580554256594, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1580566839506, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794754, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1580566839506, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460701, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1581623804114, next0 := 2201191720992, footprint := 24, threats := ⟨51118080, 794754, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1581623804114, next0 := 2201191720992, footprint := 103, threats := ⟨209379668163, 7460701, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_435 : DagTree :=
  DagTree.entry 549757650709 1580550062282 2200117975072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 1580550066378, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 1580550066378, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1580554256586, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1580554256586, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1580566839498, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794754, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1580566839498, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460701, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1581623804106, next0 := 2201191720992, footprint := 24, threats := ⟨51118080, 794754, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1581623804106, next0 := 2201191720992, footprint := 103, threats := ⟨209379668163, 7460701, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_436 : DagTree := DagTree.split p31_ent_434 2749875625773 p31_ent_435

private noncomputable def p31_ent_437 : DagTree :=
  DagTree.entry 549757650710 1580550062281 2200117975072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 1580550066377, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 1580550066377, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580554256585, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580554256585, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580566839497, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580566839497, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1581623804105, next0 := 2201191720992, footprint := 24, threats := ⟨51118080, 794752, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1581623804105, next0 := 2201191720992, footprint := 103, threats := ⟨209379668163, 7460703, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_438 : DagTree :=
  DagTree.entry 549757649047 1580550066248 2200117977376 [(2, .toTable 1)]

private noncomputable def p31_ent_439 : DagTree :=
  DagTree.entry 549757649053 1580550066242 2200117977376 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1580554260546, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1580554260546, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1580566843458, next0 := 2200134754848, footprint := 40, threats := ⟨3222011904, 798784, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1580566843458, next0 := 2200134754848, footprint := 87, threats := ⟨206208774339, 7456671, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1581623808066, next0 := 2201191719456, footprint := 24, threats := ⟨51118080, 798784, 528448, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1581623808066, next0 := 2201191719456, footprint := 103, threats := ⟨209379668163, 7456671, 270467, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_440 : DagTree := DagTree.split p31_ent_438 2749875626423 p31_ent_439

private noncomputable def p31_sub_441 : DagTree := DagTree.split p31_ent_437 2749875625782 p31_sub_440

private noncomputable def p31_sub_442 : DagTree := DagTree.split p31_sub_436 2749875625781 p31_sub_441

private noncomputable def p31_sub_443 : DagTree := DagTree.split p31_sub_433 2749875625277 p31_sub_442

noncomputable def p31_chunk_444 : DagTree := p31_sub_443

noncomputable def p31_node_445 : DagTree := DagTree.split p31_chunk_426 2744523690072 p31_chunk_444

noncomputable def p31_node_446 : DagTree := DagTree.split p31_node_408 2693076582504 p31_node_445

noncomputable def p31_node_447 : DagTree := DagTree.split p31_node_371 2619860151848 p31_node_446

private noncomputable def p31_ent_448 : DagTree :=
  DagTree.entry 549757649110 1580550066185 2200117977376 [(2, .toTable 1)]

private noncomputable def p31_ent_449 : DagTree :=
  DagTree.entry 549757649114 1580550066181 2200117977376 [(2, .toTable 1)]

private noncomputable def p31_sub_450 : DagTree := DagTree.split p31_ent_448 2749875626486 p31_ent_449

private noncomputable def p31_ent_451 : DagTree :=
  DagTree.entry 549757649565 1580550066498 2200117978144 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843869, opp0 := 1580550067522, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761843869, opp0 := 1580550067522, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1580554260802, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1580554260802, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1580566843714, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 798784, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1580566843714, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7456671, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1581623808322, next0 := 2201191720992, footprint := 24, threats := ⟨51118080, 798784, 528448, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1581623808322, next0 := 2201191720992, footprint := 103, threats := ⟨209379668163, 7456671, 270467, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_452 : DagTree :=
  DagTree.entry 549757653142 1580550062153 2200117977376 [(2, .toTable 1)]

private noncomputable def p31_sub_453 : DagTree := DagTree.split p31_ent_451 2749875627709 p31_ent_452

private noncomputable def p31_sub_454 : DagTree := DagTree.split p31_sub_450 2749875626490 p31_sub_453

private noncomputable def p31_ent_455 : DagTree :=
  DagTree.entry 549757653146 1580550062149 2200117977376 [(2, .toTable 2)]

private noncomputable def p31_ent_456 : DagTree :=
  DagTree.entry 549757649303 1580550074440 2200117985824 [(2, .toTable 2)]

private noncomputable def p31_sub_457 : DagTree := DagTree.split p31_ent_455 2749875630522 p31_ent_456

private noncomputable def p31_ent_458 : DagTree :=
  DagTree.entry 549757649309 1580550074434 2200117985824 [(2, .toTable 2)]

private noncomputable def p31_ent_459 : DagTree :=
  DagTree.entry 549757649366 1580550074377 2200117985824 []

private noncomputable def p31_sub_460 : DagTree := DagTree.split p31_ent_458 2749875635133 p31_ent_459

private noncomputable def p31_sub_461 : DagTree := DagTree.split p31_sub_457 2749875635127 p31_sub_460

private noncomputable def p31_sub_462 : DagTree := DagTree.split p31_sub_454 2749875630518 p31_sub_461

noncomputable def p31_chunk_463 : DagTree := p31_sub_462

private noncomputable def p31_ent_464 : DagTree :=
  DagTree.entry 549757649370 1580550074373 2200117985824 [(1, .toTable 2)]

private noncomputable def p31_ent_465 : DagTree :=
  DagTree.entry 549757653398 1580550070345 2200117985824 [(2, .toTable 1)]

private noncomputable def p31_sub_466 : DagTree := DagTree.split p31_ent_464 2749875635194 p31_ent_465

private noncomputable def p31_ent_467 : DagTree :=
  DagTree.entry 549757653910 1580550086729 2200118002720 [(1, .toTable 2)]

private noncomputable def p31_ent_468 : DagTree :=
  DagTree.entry 549757665435 1580550074436 2200118001952 [(2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1580554268740, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1580554268740, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1580566851652, next0 := 2200134779424, footprint := 40, threats := ⟨3222011904, 798784, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1580566851652, next0 := 2200134779424, footprint := 87, threats := ⟨206208774339, 7456671, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1581623816260, next0 := 2201191744032, footprint := 24, threats := ⟨51118080, 832064, 528448, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1581623816260, next0 := 2201191744032, footprint := 103, threats := ⟨209379668163, 7423391, 270467, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_469 : DagTree := DagTree.split p31_ent_467 2749875656630 p31_ent_468

private noncomputable def p31_sub_470 : DagTree := DagTree.split p31_sub_466 2749875639222 p31_sub_469

private noncomputable def p31_ent_471 : DagTree :=
  DagTree.entry 549757665498 1580550074373 2200118001952 [(2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1580554268677, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1580554268677, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1580566851589, next0 := 2200134779424, footprint := 40, threats := ⟨3222011904, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1580566851589, next0 := 2200134779424, footprint := 87, threats := ⟨206208774339, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1581623816197, next0 := 2201191744032, footprint := 24, threats := ⟨51118080, 832000, 528384, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1581623816197, next0 := 2201191744032, footprint := 103, threats := ⟨209379668163, 7423455, 270531, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_472 : DagTree :=
  DagTree.entry 549757665754 1580550074885 2200118002720 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761860058, opp0 := 1580550075909, next0 := 2200122198048, footprint := 48, threats := ⟨3271557120, 33280, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761860058, opp0 := 1580550075909, next0 := 2200122198048, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1580554269189, next0 := 2200122198048, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1580554269189, next0 := 2200122198048, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1580566852101, next0 := 2200134780960, footprint := 40, threats := ⟨3222011904, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1580566852101, next0 := 2200134780960, footprint := 87, threats := ⟨206208774339, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1581623816709, next0 := 2201191745568, footprint := 24, threats := ⟨51118080, 832000, 528384, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1581623816709, next0 := 2201191745568, footprint := 103, threats := ⟨209379668163, 7423455, 270531, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_473 : DagTree := DagTree.split p31_ent_471 2749875667450 p31_ent_472

private noncomputable def p31_ent_474 : DagTree :=
  DagTree.entry 549757669403 1580550070468 2200118001952 [(2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1580554264772, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1580554264772, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1580566847684, next0 := 2200134779424, footprint := 40, threats := ⟨3222011904, 794752, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1580566847684, next0 := 2200134779424, footprint := 87, threats := ⟨206208774339, 7460703, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1581623812292, next0 := 2201191744032, footprint := 24, threats := ⟨51118080, 828032, 524352, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1581623812292, next0 := 2201191744032, footprint := 103, threats := ⟨209379668163, 7427423, 274563, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_475 : DagTree :=
  DagTree.entry 549757669530 1580550070341 2200118001952 [(2, .toTable 4), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1580554264645, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1580554264645, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1580566847557, next0 := 2200134779424, footprint := 40, threats := ⟨3222011904, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1580566847557, next0 := 2200134779424, footprint := 87, threats := ⟨206208774339, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1581623812165, next0 := 2201191744032, footprint := 24, threats := ⟨51118080, 827904, 524352, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1581623812165, next0 := 2201191744032, footprint := 103, threats := ⟨209379668163, 7427551, 274563, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_476 : DagTree :=
  DagTree.entry 549757665371 1580550107140 2200118034592 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442587, opp0 := 1581623848964, next0 := 2201208553632, footprint := 12, threats := ⟨798720, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549774442587, opp0 := 1581623848964, next0 := 2201208553632, footprint := 115, threats := ⟨209429987523, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_477 : DagTree := DagTree.split p31_ent_475 2749875671482 p31_ent_476

private noncomputable def p31_sub_478 : DagTree := DagTree.split p31_ent_474 2749875671355 p31_sub_477

private noncomputable def p31_sub_479 : DagTree := DagTree.split p31_sub_473 2749875668474 p31_sub_478

private noncomputable def p31_sub_480 : DagTree := DagTree.split p31_sub_470 2749875667387 p31_sub_479

noncomputable def p31_chunk_481 : DagTree := p31_sub_480

noncomputable def p31_node_482 : DagTree := DagTree.split p31_chunk_463 2749875635190 p31_chunk_481

private noncomputable def p31_ent_483 : DagTree :=
  DagTree.entry 549757665373 1580550107138 2200118034592 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761859677, opp0 := 1580550172674, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761859677, opp0 := 1580550172674, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757730909, opp0 := 1580554301442, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4227072, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757730909, opp0 := 1580554301442, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442589, opp0 := 1581623848962, next0 := 2201208553632, footprint := 12, threats := ⟨798720, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549774442589, opp0 := 1581623848962, next0 := 2201208553632, footprint := 115, threats := ⟨209429987523, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_484 : DagTree :=
  DagTree.entry 549757665627 1580550107268 2200118034976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_sub_485 : DagTree := DagTree.split p31_ent_483 2749875699965 p31_ent_484

private noncomputable def p31_ent_486 : DagTree :=
  DagTree.entry 549757665691 1580550107204 2200118034976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_ent_487 : DagTree :=
  DagTree.entry 549757665739 1580550107156 2200118034976 [(1, .toTable 1)]

private noncomputable def p31_sub_488 : DagTree := DagTree.split p31_ent_486 2749875700667 p31_ent_487

private noncomputable def p31_sub_489 : DagTree := DagTree.split p31_sub_485 2749875700603 p31_sub_488

private noncomputable def p31_ent_490 : DagTree :=
  DagTree.entry 549757665754 1580550107141 2200118034976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_ent_491 : DagTree :=
  DagTree.entry 549757666763 1580550107668 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 1580550173204, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 1580550173204, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1580554301972, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1580554301972, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1580566884884, next0 := 2200134879264, footprint := 40, threats := ⟨3222011904, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1580566884884, next0 := 2200134879264, footprint := 87, threats := ⟨206208774339, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1581623849492, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 832000, 528384, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1581623849492, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7423455, 270531, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_492 : DagTree := DagTree.split p31_ent_490 2749875700730 p31_ent_491

private noncomputable def p31_ent_493 : DagTree :=
  DagTree.entry 549757669405 1580550103106 2200118034592 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863709, opp0 := 1580550168642, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761863709, opp0 := 1580550168642, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757734941, opp0 := 1580554297410, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4227072, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757734941, opp0 := 1580554297410, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446621, opp0 := 1581623844930, next0 := 2201208553632, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549774446621, opp0 := 1581623844930, next0 := 2201208553632, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_494 : DagTree :=
  DagTree.entry 549757669659 1580550103236 2200118034976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_ent_495 : DagTree :=
  DagTree.entry 549757682071 1580550090824 2200118034976 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 1580554285128, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 1580554285128, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_496 : DagTree := DagTree.split p31_ent_494 2749875704635 p31_ent_495

private noncomputable def p31_sub_497 : DagTree := DagTree.split p31_ent_493 2749875703997 p31_sub_496

private noncomputable def p31_sub_498 : DagTree := DagTree.split p31_sub_492 2749875703275 p31_sub_497

private noncomputable def p31_sub_499 : DagTree := DagTree.split p31_sub_489 2749875700715 p31_sub_498

noncomputable def p31_chunk_500 : DagTree := p31_sub_499

private noncomputable def p31_ent_501 : DagTree :=
  DagTree.entry 549757682075 1580550090820 2200118034976 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 1580554285124, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 1580554285124, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_502 : DagTree :=
  DagTree.entry 549757682077 1580550090818 2200118034976 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 1580550156354, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 1580550156354, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1580554285122, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1580554285122, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1580566868034, next0 := 2200134877728, footprint := 40, threats := ⟨3222011904, 798784, 8256, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1580566868034, next0 := 2200134877728, footprint := 87, threats := ⟨206208774339, 7456671, 790659, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1581623832642, next0 := 2201191842336, footprint := 24, threats := ⟨51118080, 798784, 528448, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1581623832642, next0 := 2201191842336, footprint := 103, threats := ⟨209379668163, 7456671, 270467, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_503 : DagTree := DagTree.split p31_ent_501 2749875717051 p31_ent_502

private noncomputable def p31_ent_504 : DagTree :=
  DagTree.entry 549757683101 1580550091330 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877405, opp0 := 1580550156866, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877405, opp0 := 1580550156866, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 1580554285634, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 1580554285634, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 1581623833154, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 798784, 528448, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 1581623833154, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7456671, 270467, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_505 : DagTree :=
  DagTree.entry 549757683351 1580550091080 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877655, opp0 := 1580550156616, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877655, opp0 := 1580550156616, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 1580554285384, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 1580554285384, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 1581623832904, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 799040, 528448, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 1581623832904, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7456415, 270467, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_506 : DagTree := DagTree.split p31_ent_504 2749875719613 p31_ent_505

private noncomputable def p31_sub_507 : DagTree := DagTree.split p31_sub_503 2749875717053 p31_sub_506

private noncomputable def p31_ent_508 : DagTree :=
  DagTree.entry 549757683355 1580550091076 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877659, opp0 := 1580550156612, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877659, opp0 := 1580550156612, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 1580554285380, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 1580554285380, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 1581623832900, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 799044, 528448, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 1581623832900, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7456411, 270467, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_509 : DagTree :=
  DagTree.entry 549757683357 1580550091074 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877661, opp0 := 1580550156610, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877661, opp0 := 1580550156610, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 1580554285378, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 1580554285378, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 1581623832898, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 799040, 528448, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 1581623832898, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7456415, 270467, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_510 : DagTree := DagTree.split p31_ent_508 2749875719867 p31_ent_509

private noncomputable def p31_ent_511 : DagTree :=
  DagTree.entry 549757686678 1580550087753 2200118036512 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757752214, opp0 := 1580554282057, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757752214, opp0 := 1580554282057, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_512 : DagTree :=
  DagTree.entry 549757699223 1580550075208 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761893527, opp0 := 1580550140744, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761893527, opp0 := 1580550140744, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 1580554269512, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 1580554269512, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 1581623817032, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 798784, 528448, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 1581623817032, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7456671, 270467, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_513 : DagTree :=
  DagTree.entry 549757699229 1580550075202 2200118036512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761893533, opp0 := 1580550140738, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761893533, opp0 := 1580550140738, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 1580554269506, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 1580554269506, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 1581623817026, next0 := 2201191843872, footprint := 24, threats := ⟨51118080, 798784, 528448, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 1581623817026, next0 := 2201191843872, footprint := 103, threats := ⟨209379668163, 7456671, 270467, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_514 : DagTree := DagTree.split p31_ent_512 2749875735735 p31_ent_513

private noncomputable def p31_sub_515 : DagTree := DagTree.split p31_ent_511 2749875723190 p31_sub_514

private noncomputable def p31_sub_516 : DagTree := DagTree.split p31_sub_510 2749875719869 p31_sub_515

private noncomputable def p31_sub_517 : DagTree := DagTree.split p31_sub_507 2749875719863 p31_sub_516

noncomputable def p31_chunk_518 : DagTree := p31_sub_517

noncomputable def p31_node_519 : DagTree := DagTree.split p31_chunk_500 2749875717047 p31_chunk_518

noncomputable def p31_node_520 : DagTree := DagTree.split p31_node_482 2749875699963 p31_node_519

private noncomputable def p31_ent_521 : DagTree :=
  DagTree.entry 549757665499 1580550172676 2200118100256 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580554366980, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4293120, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580554366980, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 3962335, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580566949892, next0 := 2200134877728, footprint := 40, threats := ⟨3222011904, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580566949892, next0 := 2200134877728, footprint := 87, threats := ⟨206208774339, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1581623914500, next0 := 2201191842336, footprint := 24, threats := ⟨51118080, 832000, 528384, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1581623914500, next0 := 2201191842336, footprint := 103, threats := ⟨209379668163, 7423455, 270531, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_522 : DagTree :=
  DagTree.entry 549757665499 1580554301444 2200122229024 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580554366980, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4293120, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580554366980, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 3962335, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580571078660, next0 := 2200139006496, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580571078660, next0 := 2200139006496, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1581628043268, next0 := 2201195971104, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1581628043268, next0 := 2201195971104, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_523 : DagTree := DagTree.split p31_ent_521 2749875765755 p31_ent_522

private noncomputable def p31_ent_524 : DagTree :=
  DagTree.entry 549757698075 1580554268676 2200122228832 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 1580554268740, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 1580554268740, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580554334212, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580554334212, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580571045892, next0 := 2200139006112, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580571045892, next0 := 2200139006112, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1581628010500, next0 := 2201195970720, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1581628010500, next0 := 2201195970720, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_525 : DagTree :=
  DagTree.entry 549757649110 1580566839305 2200134750496 [(1, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 1580571033609, next0 := 2200138945056, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 1580571033609, next0 := 2200138945056, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 1581640581129, next0 := 2201208492576, footprint := 12, threats := ⟨798720, 832008, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 1581640581129, next0 := 2201208492576, footprint := 115, threats := ⟨209429987523, 7423447, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_526 : DagTree := DagTree.split p31_ent_524 2749879926907 p31_ent_525

private noncomputable def p31_sub_527 : DagTree := DagTree.split p31_sub_523 2749879894523 p31_sub_526

private noncomputable def p31_ent_528 : DagTree :=
  DagTree.entry 549757649114 1580566839301 2200134750496 [(1, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p31_ent_529 : DagTree :=
  DagTree.entry 549757653206 1580566839561 2200134754848 [(2, .toTable 2)]

private noncomputable def p31_sub_530 : DagTree := DagTree.split p31_ent_528 2749892399610 p31_ent_529

private noncomputable def p31_ent_531 : DagTree :=
  DagTree.entry 549757653210 1580566839557 2200134754848 [(2, .toTable 2)]

private noncomputable def p31_ent_532 : DagTree :=
  DagTree.entry 549757669590 1580566847753 2200134779424 [(1, .toTable 2)]

private noncomputable def p31_ent_533 : DagTree :=
  DagTree.entry 549757669594 1580566847749 2200134779424 [(1, .toTable 1)]

private noncomputable def p31_sub_534 : DagTree := DagTree.split p31_ent_532 2749892449014 p31_ent_533

private noncomputable def p31_sub_535 : DagTree := DagTree.split p31_ent_531 2749892408058 p31_sub_534

private noncomputable def p31_sub_536 : DagTree := DagTree.split p31_sub_530 2749892408054 p31_sub_535

private noncomputable def p31_sub_537 : DagTree := DagTree.split p31_sub_527 2749892399606 p31_sub_536

noncomputable def p31_chunk_538 : DagTree := p31_sub_537

private noncomputable def p31_ent_539 : DagTree :=
  DagTree.entry 549757670618 1580566848261 2200134780960 [(2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 1580571042565, next0 := 2200139008032, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 1580571042565, next0 := 2200139008032, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 1581640590085, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 799236, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 1581640590085, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7456219, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_540 : DagTree :=
  DagTree.entry 549757702358 1580566848265 2200134812704 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757767894, opp0 := 1580566849289, next0 := 2200134879264, footprint := 40, threats := ⟨3222011904, 794624, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757767894, opp0 := 1580566849289, next0 := 2200134879264, footprint := 87, threats := ⟨206208774339, 7460831, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1580566913801, next0 := 2200134879264, footprint := 40, threats := ⟨3222011904, 794624, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1580566913801, next0 := 2200134879264, footprint := 87, threats := ⟨206208774339, 7460831, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1580571042569, next0 := 2200139008032, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1580571042569, next0 := 2200139008032, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1581640590089, next0 := 2201208555552, footprint := 12, threats := ⟨798720, 799240, 0, 33288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1581640590089, next0 := 2201208555552, footprint := 115, threats := ⟨209429987523, 7456215, 798915, 6358032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_541 : DagTree := DagTree.split p31_ent_539 2749892451578 p31_ent_540

private noncomputable def p31_ent_542 : DagTree :=
  DagTree.entry 549757736154 1580566881029 2200134879264 [(3, .toTable 5)]

private noncomputable def p31_ent_543 : DagTree :=
  DagTree.entry 549757650638 1580571033873 2200138946592 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759502, opp0 := 1580604588305, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824759502, opp0 := 1580604588305, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_544 : DagTree := DagTree.split p31_ent_542 2749892615418 p31_ent_543

private noncomputable def p31_sub_545 : DagTree := DagTree.split p31_sub_541 2749892515062 p31_sub_544

private noncomputable def p31_ent_546 : DagTree :=
  DagTree.entry 549774446746 1580550103109 2200134811936 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774447002, opp0 := 1581623844933, next0 := 2201208554016, footprint := 12, threats := ⟨798720, 532481, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549774447002, opp0 := 1581623844933, next0 := 2201208554016, footprint := 115, threats := ⟨209429987523, 7722974, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_547 : DagTree :=
  DagTree.entry 549778641037 1580550103378 2200139006496 []

private noncomputable def p31_sub_548 : DagTree := DagTree.split p31_ent_546 2749909258682 p31_ent_547

private noncomputable def p31_ent_549 : DagTree :=
  DagTree.entry 549757649366 1580600393737 2200168305184 [(1, .toTable 1)]

private noncomputable def p31_ent_550 : DagTree :=
  DagTree.entry 549757650390 1580600394249 2200168306720 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759254, opp0 := 1580604588553, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824759254, opp0 := 1580604588553, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759254, opp0 := 1581674136073, next0 := 2201309157408, footprint := 12, threats := ⟨798720, 832008, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549824759254, opp0 := 1581674136073, next0 := 2201309157408, footprint := 115, threats := ⟨209429987523, 7423447, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_551 : DagTree :=
  DagTree.entry 549776056410 1580586307589 2200172626080 [(5, .toTable 5)]

private noncomputable def p31_sub_552 : DagTree := DagTree.split p31_ent_550 2749925957110 p31_ent_551

private noncomputable def p31_sub_553 : DagTree := DagTree.split p31_ent_549 2749925954550 p31_sub_552

private noncomputable def p31_sub_554 : DagTree := DagTree.split p31_sub_548 2749917647533 p31_sub_553

private noncomputable def p31_sub_555 : DagTree := DagTree.split p31_sub_545 2749896597230 p31_sub_554

noncomputable def p31_chunk_556 : DagTree := p31_sub_555

noncomputable def p31_node_557 : DagTree := DagTree.split p31_chunk_538 2749892449018 p31_chunk_556

private noncomputable def p31_ent_558 : DagTree :=
  DagTree.entry 549792256346 1580565799045 2200168317472 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 1580565815429, next0 := 2200172528160, footprint := 48, threats := ⟨3271557120, 1064960, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 1580565815429, next0 := 2200172528160, footprint := 79, threats := ⟨206159229123, 7190495, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580569993349, next0 := 2200172528160, footprint := 48, threats := ⟨3271557120, 5242880, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580569993349, next0 := 2200172528160, footprint := 79, threats := ⟨206159229123, 3012575, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580632907909, next0 := 2200235442720, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580632907909, next0 := 2200235442720, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p31_ent_559 : DagTree :=
  DagTree.entry 549792257370 1580565799557 2200168319008 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796451674, opp0 := 1580565815941, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 1064960, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796451674, opp0 := 1580565815941, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 7190495, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1580569993861, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 5242880, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1580569993861, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 3012575, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1580632908421, next0 := 2200235444256, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1580632908421, next0 := 2200235444256, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1581639541381, next0 := 2201242077216, footprint := 24, threats := ⟨51118080, 795264, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1581639541381, next0 := 2201242077216, footprint := 103, threats := ⟨209379668163, 7460191, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_560 : DagTree := DagTree.split p31_ent_558 2749960573818 p31_ent_559

private noncomputable def p31_ent_561 : DagTree :=
  DagTree.entry 549792281878 1580565824201 2200168368160 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796476182, opp0 := 1580565889737, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 1048576, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796476182, opp0 := 1580565889737, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 7206879, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 1580570018505, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 1580570018505, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 1580632933065, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 1344008, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 1580632933065, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 6911447, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_562 : DagTree :=
  DagTree.entry 549792788692 1580565282827 2200168333600 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796982996, opp0 := 1581639024651, next0 := 2201246269728, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 549796982996, opp0 := 1581639024651, next0 := 2201246269728, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_563 : DagTree := DagTree.split p31_ent_561 2749960650038 p31_ent_562

private noncomputable def p31_sub_564 : DagTree := DagTree.split p31_sub_560 2749960576378 p31_sub_563

private noncomputable def p31_ent_565 : DagTree :=
  DagTree.entry 549792789204 1580565283083 2200168334368 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796983508, opp0 := 1580565284107, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796983508, opp0 := 1580565284107, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p31_ent_566 : DagTree :=
  DagTree.entry 549792821460 1580569477131 2200172560672 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792886996, opp0 := 1581643218955, next0 := 2201246368032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 549792886996, opp0 := 1581643218955, next0 := 2201246368032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_567 : DagTree := DagTree.split p31_ent_565 2749961123572 p31_ent_566

private noncomputable def p31_ent_568 : DagTree :=
  DagTree.entry 549792821972 1580569477387 2200172561440 []

private noncomputable def p31_ent_569 : DagTree :=
  DagTree.entry 549796982996 1580565315595 2200172560672 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550870724820, opp0 := 1580565381131, next0 := 2201246368032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 550870724820, opp0 := 1580565381131, next0 := 2201246368032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549797048532, opp0 := 1581639057419, next0 := 2201246368032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 549797048532, opp0 := 1581639057419, next0 := 2201246368032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_570 : DagTree :=
  DagTree.entry 549809038615 1580549067464 2200168368160 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813232919, opp0 := 1580549133000, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 1064960, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549813232919, opp0 := 1580549133000, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 7190495, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 1580553261768, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 5259264, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 1580553261768, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 2996191, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 1580616176328, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 1098248, 528384, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 1580616176328, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 7157207, 270531, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_571 : DagTree := DagTree.split p31_ent_569 2749969543668 p31_ent_570

private noncomputable def p31_sub_572 : DagTree := DagTree.split p31_ent_568 2749965383412 p31_sub_571

private noncomputable def p31_sub_573 : DagTree := DagTree.split p31_sub_567 2749965382132 p31_sub_572

private noncomputable def p31_sub_574 : DagTree := DagTree.split p31_sub_564 2749961122292 p31_sub_573

noncomputable def p31_chunk_575 : DagTree := p31_sub_574

private noncomputable def p31_ent_576 : DagTree :=
  DagTree.entry 549812183315 1580550066892 2200172512288 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_577 : DagTree :=
  DagTree.entry 549790699738 1580632383493 2200233345312 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 1580632383749, next0 := 2200235442720, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 1580632383749, next0 := 2200235442720, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 1581706125317, next0 := 2201309184288, footprint := 10, threats := ⟨786624, 262656, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 1581706125317, next0 := 2201309184288, footprint := 117, threats := ⟨209429999619, 7992799, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_578 : DagTree := DagTree.split p31_ent_576 2749984695603 p31_ent_577

private noncomputable def p31_ent_579 : DagTree :=
  DagTree.entry 549790699994 1580634480645 2200235442720 [(1, .toTable 2)]

private noncomputable def p31_ent_580 : DagTree :=
  DagTree.entry 549790732762 1580634481157 2200235476000 []

private noncomputable def p31_sub_581 : DagTree := DagTree.split p31_ent_579 2750026142714 p31_ent_580

private noncomputable def p31_sub_582 : DagTree := DagTree.split p31_sub_578 2750024045050 p31_sub_581

private noncomputable def p31_ent_583 : DagTree :=
  DagTree.entry 549792788508 1580632375299 2200235425888 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804892, opp0 := 1580632375363, next0 := 2200235442336, footprint := 40, threats := ⟨3222011904, 1343488, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792804892, opp0 := 1580632375363, next0 := 2200235442336, footprint := 87, threats := ⟨206208774339, 6911967, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580632391683, next0 := 2200235442336, footprint := 40, threats := ⟨3222011904, 1359872, 524289, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580632391683, next0 := 2200235442336, footprint := 87, threats := ⟨206208774339, 6895583, 274626, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580636569603, next0 := 2200239620256, footprint := 36, threats := ⟨3221237760, 2, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580636569603, next0 := 2200239620256, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1581706117123, next0 := 2201309167776, footprint := 12, threats := ⟨798720, 266242, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1581706117123, next0 := 2201309167776, footprint := 115, threats := ⟨209429987523, 7989213, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_584 : DagTree :=
  DagTree.entry 549792796890 1580632416261 2200235475232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 1580632416517, next0 := 2200235541024, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 1580632416517, next0 := 2200235541024, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1580632481797, next0 := 2200235541024, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1580632481797, next0 := 2200235541024, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1580636610565, next0 := 2200239669792, footprint := 36, threats := ⟨3221237760, 0, 528384, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1580636610565, next0 := 2200239669792, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1581706158085, next0 := 2201309217312, footprint := 12, threats := ⟨798720, 266752, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1581706158085, next0 := 2201309217312, footprint := 115, threats := ⟨209429987523, 7988703, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_585 : DagTree := DagTree.split p31_ent_583 2750028214396 p31_ent_584

private noncomputable def p31_ent_586 : DagTree :=
  DagTree.entry 549792776285 1580636569602 2200239607968 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776413, opp0 := 1580636573698, next0 := 2200239612192, footprint := 34, threats := ⟨3221225664, 2, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549792776413, opp0 := 1580636573698, next0 := 2200239612192, footprint := 93, threats := ⟨206209560579, 8255453, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_587 : DagTree :=
  DagTree.entry 549824757966 1580600393745 2200235413792 [(1, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 1580604588049, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 1580604588049, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 1581674135569, next0 := 2201309155872, footprint := 12, threats := ⟨798720, 832000, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 1581674135569, next0 := 2201309155872, footprint := 115, threats := ⟨209429987523, 7423455, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_588 : DagTree :=
  DagTree.entry 549824757974 1580600393737 2200235413792 [(1, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 1580604588041, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 1580604588041, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 1581674135561, next0 := 2201309155872, footprint := 12, threats := ⟨798720, 832008, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 1581674135561, next0 := 2201309155872, footprint := 115, threats := ⟨209429987523, 7423447, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_589 : DagTree := DagTree.split p31_ent_587 2750060171758 p31_ent_588

private noncomputable def p31_sub_590 : DagTree := DagTree.split p31_ent_586 2750032384253 p31_sub_589

private noncomputable def p31_sub_591 : DagTree := DagTree.split p31_sub_585 2750028272122 p31_sub_590

private noncomputable def p31_sub_592 : DagTree := DagTree.split p31_sub_582 2750026208762 p31_sub_591

noncomputable def p31_chunk_593 : DagTree := p31_sub_592

noncomputable def p31_node_594 : DagTree := DagTree.split p31_chunk_575 2749977406775 p31_chunk_593

noncomputable def p31_node_595 : DagTree := DagTree.split p31_node_557 2749948682490 p31_node_594

noncomputable def p31_node_596 : DagTree := DagTree.split p31_node_520 2749875735741 p31_node_595

noncomputable def p31_node_597 : DagTree := DagTree.split p31_node_447 2749875626429 p31_node_596

noncomputable def p31_node_598 : DagTree := DagTree.split p31_node_298 2536274059482 p31_node_597

private noncomputable def p31_ent_599 : DagTree :=
  DagTree.entry 549824757978 1580600393733 2200235413792 [(1, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 1580604588037, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 1580604588037, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 1581674135557, next0 := 2201309155872, footprint := 12, threats := ⟨798720, 832000, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 1581674135557, next0 := 2201309155872, footprint := 115, threats := ⟨209429987523, 7423455, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_600 : DagTree :=
  DagTree.entry 549824762062 1580600394001 2200235418144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828956366, opp0 := 1580600402193, next0 := 2200239620640, footprint := 36, threats := ⟨3221237760, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 549828956366, opp0 := 1580600402193, next0 := 2200239620640, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_601 : DagTree := DagTree.split p31_ent_599 2750060171770 p31_ent_600

private noncomputable def p31_ent_602 : DagTree :=
  DagTree.entry 549824762070 1580600393993 2200235418144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828956374, opp0 := 1580600402185, next0 := 2200239620640, footprint := 36, threats := ⟨3221237760, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 549828956374, opp0 := 1580600402185, next0 := 2200239620640, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_603 : DagTree :=
  DagTree.entry 549824762074 1580600393989 2200235418144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828956378, opp0 := 1580600402181, next0 := 2200239620640, footprint := 36, threats := ⟨3221237760, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 549828956378, opp0 := 1580600402181, next0 := 2200239620640, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_604 : DagTree := DagTree.split p31_ent_602 2750060180214 p31_ent_603

private noncomputable def p31_sub_605 : DagTree := DagTree.split p31_sub_601 2750060180206 p31_sub_604

private noncomputable def p31_ent_606 : DagTree :=
  DagTree.entry 549824779482 1580600402693 2200235444256 [(2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 1580604596997, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 1580604596997, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 1581674144517, next0 := 2201309218848, footprint := 12, threats := ⟨798720, 799236, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 1581674144517, next0 := 2201309218848, footprint := 115, threats := ⟨209429987523, 7456219, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_607 : DagTree :=
  DagTree.entry 549824811222 1580600402697 2200235476000 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824876758, opp0 := 1580600403721, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 794624, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824876758, opp0 := 1580600403721, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 7460831, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1580600468233, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 794624, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1580600468233, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 7460831, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1580604597001, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1580604597001, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1581674144521, next0 := 2201309218848, footprint := 12, threats := ⟨798720, 799240, 0, 33288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1581674144521, next0 := 2201309218848, footprint := 115, threats := ⟨209429987523, 7456215, 798915, 6358032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_608 : DagTree := DagTree.split p31_ent_606 2750060223738 p31_ent_607

private noncomputable def p31_ent_609 : DagTree :=
  DagTree.entry 549843165210 1580582113349 2200235540640 [(3, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551990648858, opp0 := 1581655855173, next0 := 2203456766112, footprint := 40, threats := ⟨3222011904, 524289, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 551990648858, opp0 := 1581655855173, next0 := 2203456766112, footprint := 87, threats := ⟨206208774339, 7731166, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_610 : DagTree :=
  DagTree.entry 549843165334 1580586307657 2200239735072 [(1, .toTable 4)]

private noncomputable def p31_sub_611 : DagTree := DagTree.split p31_ent_609 2750078705850 p31_ent_610

private noncomputable def p31_sub_612 : DagTree := DagTree.split p31_sub_608 2750060287222 p31_sub_611

private noncomputable def p31_sub_613 : DagTree := DagTree.split p31_sub_605 2750060180218 p31_sub_612

noncomputable def p31_chunk_614 : DagTree := p31_sub_613

private noncomputable def p31_ent_615 : DagTree :=
  DagTree.entry 549843165338 1580586307653 2200239735072 []

private noncomputable def p31_ent_616 : DagTree :=
  DagTree.entry 549859889308 1580565274691 2200235426080 [(1, .toTable 4), (2, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859905692, opp0 := 1581639016515, next0 := 2201309184288, footprint := 10, threats := ⟨786624, 262658, 66, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 549859905692, opp0 := 1581639016515, next0 := 2201309184288, footprint := 117, threats := ⟨209429999619, 7992797, 798849, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_617 : DagTree := DagTree.split p31_ent_615 2750082900410 p31_ent_616

private noncomputable def p31_ent_618 : DagTree :=
  DagTree.entry 549859922076 1580565291075 2200235475232 [(5, .toTable 5)]

private noncomputable def p31_ent_619 : DagTree :=
  DagTree.entry 549859889564 1580569468995 2200239620640 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859890076, opp0 := 1580569485379, next0 := 2200239637536, footprint := 34, threats := ⟨3221225664, 2, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549859890076, opp0 := 1580569485379, next0 := 2200239637536, footprint := 93, threats := ⟨206209560579, 8255453, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_620 : DagTree := DagTree.split p31_ent_618 2750095397308 p31_ent_619

private noncomputable def p31_sub_621 : DagTree := DagTree.split p31_sub_617 2750095315388 p31_sub_620

private noncomputable def p31_ent_622 : DagTree :=
  DagTree.entry 549790699994 1580766601221 2200367563296 [(1, .toTable 2)]

private noncomputable def p31_ent_623 : DagTree :=
  DagTree.entry 549790732762 1580766601733 2200367596576 []

private noncomputable def p31_sub_624 : DagTree := DagTree.split p31_ent_622 2750158263290 p31_ent_623

private noncomputable def p31_ent_625 : DagTree :=
  DagTree.entry 549790733006 1580766601489 2200367596576 []

private noncomputable def p31_ent_626 : DagTree :=
  DagTree.entry 549790733018 1580766601477 2200367596576 []

private noncomputable def p31_ent_627 : DagTree :=
  DagTree.entry 549792788572 1580766593027 2200369643680 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796982876, opp0 := 1580766609411, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796982876, opp0 := 1580766609411, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1580770787331, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 4718592, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1580770787331, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 3536863, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1581035028483, next0 := 2200638095520, footprint := 40, threats := ⟨3222011904, 5537792, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1581035028483, next0 := 2200638095520, footprint := 87, threats := ⟨206208774339, 2717663, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1581840334851, next0 := 2201443401888, footprint := 24, threats := ⟨51118080, 786432, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1581840334851, next0 := 2201443401888, footprint := 103, threats := ⟨209379668163, 7469023, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_628 : DagTree := DagTree.split p31_ent_626 2750158329594 p31_ent_627

private noncomputable def p31_sub_629 : DagTree := DagTree.split p31_ent_625 2750158329582 p31_sub_628

private noncomputable def p31_sub_630 : DagTree := DagTree.split p31_sub_624 2750158329338 p31_sub_629

private noncomputable def p31_sub_631 : DagTree := DagTree.split p31_sub_621 2750099510204 p31_sub_630

noncomputable def p31_chunk_632 : DagTree := p31_sub_631

noncomputable def p31_node_633 : DagTree := DagTree.split p31_chunk_614 2750082900406 p31_chunk_632

private noncomputable def p31_ent_634 : DagTree :=
  DagTree.entry 549792800861 1580766629890 2200369692832 []

private noncomputable def p31_ent_635 : DagTree :=
  DagTree.entry 549824759575 1580734611656 2200369633312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828953879, opp0 := 1580734615752, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549828953879, opp0 := 1580734615752, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763671, opp0 := 1580738805960, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549824763671, opp0 := 1580738805960, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763671, opp0 := 1581003047112, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4989056, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763671, opp0 := 1581003047112, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3266399, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763671, opp0 := 1581808353480, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549824763671, opp0 := 1581808353480, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_636 : DagTree := DagTree.split p31_ent_634 2750162493693 p31_ent_635

private noncomputable def p31_ent_637 : DagTree :=
  DagTree.entry 549824759579 1580734611652 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763675, opp0 := 1580738805956, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549824763675, opp0 := 1580738805956, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763675, opp0 := 1581003047108, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4989056, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763675, opp0 := 1581003047108, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3266399, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763675, opp0 := 1581808353476, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549824763675, opp0 := 1581808353476, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_638 : DagTree :=
  DagTree.entry 549824759638 1580734611593 2200369633312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828953942, opp0 := 1580734615689, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549828953942, opp0 := 1580734615689, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763734, opp0 := 1580738805897, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549824763734, opp0 := 1580738805897, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763734, opp0 := 1581003047049, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4989056, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763734, opp0 := 1581003047049, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3266399, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763734, opp0 := 1581808353417, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549824763734, opp0 := 1581808353417, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_639 : DagTree := DagTree.split p31_ent_637 2750194392891 p31_ent_638

private noncomputable def p31_sub_640 : DagTree := DagTree.split p31_sub_636 2750194392887 p31_sub_639

private noncomputable def p31_ent_641 : DagTree :=
  DagTree.entry 549824759642 1580734611589 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763738, opp0 := 1580738805893, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549824763738, opp0 := 1580738805893, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763738, opp0 := 1581003047045, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4989056, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763738, opp0 := 1581003047045, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3266399, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763738, opp0 := 1581808353413, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549824763738, opp0 := 1581808353413, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_642 : DagTree :=
  DagTree.entry 549824778958 1580734619921 2200369660960 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828973262, opp0 := 1580734620945, next0 := 2200373856288, footprint := 48, threats := ⟨3271557120, 32768, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549828973262, opp0 := 1580734620945, next0 := 2200373856288, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779982, opp0 := 1580738814225, next0 := 2200373856288, footprint := 48, threats := ⟨3271557120, 4227072, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549824779982, opp0 := 1580738814225, next0 := 2200373856288, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779982, opp0 := 1581003055377, next0 := 2200638097440, footprint := 40, threats := ⟨3222011904, 5021696, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824779982, opp0 := 1581003055377, next0 := 2200638097440, footprint := 87, threats := ⟨206208774339, 3233759, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779982, opp0 := 1581808361745, next0 := 2201443403808, footprint := 24, threats := ⟨51118080, 794624, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549824779982, opp0 := 1581808361745, next0 := 2201443403808, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_643 : DagTree := DagTree.split p31_ent_641 2750194392954 p31_ent_642

private noncomputable def p31_ent_644 : DagTree :=
  DagTree.entry 549824812250 1580734620421 2200369694752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549829006554, opp0 := 1580734685957, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549829006554, opp0 := 1580734685957, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877786, opp0 := 1580738814725, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549824877786, opp0 := 1580738814725, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877786, opp0 := 1581003055877, next0 := 2200638195744, footprint := 40, threats := ⟨3222011904, 4988928, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824877786, opp0 := 1581003055877, next0 := 2200638195744, footprint := 87, threats := ⟨206208774339, 3266527, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877786, opp0 := 1581808362245, next0 := 2201443502112, footprint := 24, threats := ⟨51118080, 794624, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549824877786, opp0 := 1581808362245, next0 := 2201443502112, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_645 : DagTree :=
  DagTree.entry 549843132443 1580716363780 2200369758304 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549847326747, opp0 := 1580984799236, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 549847326747, opp0 := 1580984799236, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_ent_646 : DagTree :=
  DagTree.entry 549843165338 1580716331077 2200369758496 []

private noncomputable def p31_sub_647 : DagTree := DagTree.split p31_ent_645 2750212890747 p31_ent_646

private noncomputable def p31_sub_648 : DagTree := DagTree.split p31_ent_644 2750194507002 p31_sub_647

private noncomputable def p31_sub_649 : DagTree := DagTree.split p31_sub_643 2750194439918 p31_sub_648

private noncomputable def p31_sub_650 : DagTree := DagTree.split p31_sub_640 2750194392950 p31_sub_649

noncomputable def p31_chunk_651 : DagTree := p31_sub_650

private noncomputable def p31_ent_652 : DagTree :=
  DagTree.entry 549843132507 1580720558084 2200373952672 []

private noncomputable def p31_ent_653 : DagTree :=
  DagTree.entry 549857788378 1580701581317 2200369631776 [(1, .toTable 1)]

private noncomputable def p31_sub_654 : DagTree := DagTree.split p31_ent_652 2750217085179 p31_ent_653

private noncomputable def p31_ent_655 : DagTree :=
  DagTree.entry 549857789339 1580701581892 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793435, opp0 := 1580705776196, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4726784, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857793435, opp0 := 1580705776196, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 3528671, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793435, opp0 := 1580970017348, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4456448, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857793435, opp0 := 1580970017348, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3799007, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793435, opp0 := 1581775323716, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857793435, opp0 := 1581775323716, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_656 : DagTree :=
  DagTree.entry 549857789341 1580701581890 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793437, opp0 := 1580705776194, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4726784, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857793437, opp0 := 1580705776194, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 3528671, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793437, opp0 := 1580970017346, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4456448, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857793437, opp0 := 1580970017346, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3799007, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793437, opp0 := 1581775323714, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857793437, opp0 := 1581775323714, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_657 : DagTree := DagTree.split p31_ent_655 2750227422651 p31_ent_656

private noncomputable def p31_sub_658 : DagTree := DagTree.split p31_sub_654 2750227420154 p31_sub_657

private noncomputable def p31_ent_659 : DagTree :=
  DagTree.entry 549857789402 1580701581829 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793498, opp0 := 1580705776133, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4726784, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857793498, opp0 := 1580705776133, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 3528671, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793498, opp0 := 1580970017285, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4456448, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857793498, opp0 := 1580970017285, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3799007, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793498, opp0 := 1581775323653, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794624, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857793498, opp0 := 1581775323653, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_660 : DagTree :=
  DagTree.entry 549857789774 1580701581457 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793870, opp0 := 1580705775761, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4726912, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857793870, opp0 := 1580705775761, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 3528543, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793870, opp0 := 1580970016913, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4456448, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857793870, opp0 := 1580970016913, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3799007, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793870, opp0 := 1581775323281, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857793870, opp0 := 1581775323281, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_661 : DagTree := DagTree.split p31_ent_659 2750227422714 p31_ent_660

private noncomputable def p31_ent_662 : DagTree :=
  DagTree.entry 549857789782 1580701581449 2200369633312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549861984086, opp0 := 1580701585545, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 532608, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549861984086, opp0 := 1580701585545, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 7722847, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793878, opp0 := 1580705775753, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4726912, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857793878, opp0 := 1580705775753, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 3528543, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793878, opp0 := 1580970016905, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4456448, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857793878, opp0 := 1580970016905, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3799007, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793878, opp0 := 1581775323273, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857793878, opp0 := 1581775323273, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_663 : DagTree :=
  DagTree.entry 549857789786 1580701581445 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793882, opp0 := 1580705775749, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4726912, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857793882, opp0 := 1580705775749, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 3528543, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793882, opp0 := 1580970016901, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4456448, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857793882, opp0 := 1580970016901, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3799007, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857793882, opp0 := 1581775323269, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857793882, opp0 := 1581775323269, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_664 : DagTree :=
  DagTree.entry 549857809114 1580701589765 2200369660960 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549862003418, opp0 := 1580701590789, next0 := 2200373856288, footprint := 48, threats := ⟨3271557120, 565248, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549862003418, opp0 := 1580701590789, next0 := 2200373856288, footprint := 79, threats := ⟨206159229123, 7690207, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857810138, opp0 := 1580705784069, next0 := 2200373856288, footprint := 48, threats := ⟨3271557120, 4759552, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549857810138, opp0 := 1580705784069, next0 := 2200373856288, footprint := 79, threats := ⟨206159229123, 3495903, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857810138, opp0 := 1580970025221, next0 := 2200638097440, footprint := 40, threats := ⟨3222011904, 4489216, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549857810138, opp0 := 1580970025221, next0 := 2200638097440, footprint := 87, threats := ⟨206208774339, 3766239, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857810138, opp0 := 1581775331589, next0 := 2201443403808, footprint := 24, threats := ⟨51118080, 794624, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549857810138, opp0 := 1581775331589, next0 := 2201443403808, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_665 : DagTree := DagTree.split p31_ent_663 2750227423098 p31_ent_664

private noncomputable def p31_sub_666 : DagTree := DagTree.split p31_ent_662 2750227423094 p31_sub_665

private noncomputable def p31_sub_667 : DagTree := DagTree.split p31_sub_661 2750227423086 p31_sub_666

private noncomputable def p31_sub_668 : DagTree := DagTree.split p31_sub_658 2750227422653 p31_sub_667

noncomputable def p31_chunk_669 : DagTree := p31_sub_668

noncomputable def p31_node_670 : DagTree := DagTree.split p31_chunk_651 2750212923834 p31_chunk_669

noncomputable def p31_node_671 : DagTree := DagTree.split p31_node_633 2750162432252 p31_node_670

private noncomputable def p31_ent_672 : DagTree :=
  DagTree.entry 549859893277 1580699504642 2200369660000 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549864087581, opp0 := 1580699504706, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549864087581, opp0 := 1580699504706, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859893341, opp0 := 1580703698946, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549859893341, opp0 := 1580703698946, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859893341, opp0 := 1580967940098, next0 := 2200638095520, footprint := 40, threats := ⟨3222011904, 4493312, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549859893341, opp0 := 1580967940098, next0 := 2200638095520, footprint := 87, threats := ⟨206208774339, 3762143, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859893341, opp0 := 1581773246466, next0 := 2201443401888, footprint := 24, threats := ⟨51118080, 790528, 128, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549859893341, opp0 := 1581773246466, next0 := 2201443401888, footprint := 103, threats := ⟨209379668163, 7464927, 798787, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_673 : DagTree :=
  DagTree.entry 549859905692 1580699492419 2200369660192 []

private noncomputable def p31_sub_674 : DagTree := DagTree.split p31_ent_672 2750229553277 p31_ent_673

private noncomputable def p31_ent_675 : DagTree :=
  DagTree.entry 549859893341 1580699537410 2200369692832 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549864087645, opp0 := 1580699602946, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549864087645, opp0 := 1580699602946, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859958877, opp0 := 1580703731714, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549859958877, opp0 := 1580703731714, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859958877, opp0 := 1580967972866, next0 := 2200638193824, footprint := 40, threats := ⟨3222011904, 4493312, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549859958877, opp0 := 1580967972866, next0 := 2200638193824, footprint := 87, threats := ⟨206208774339, 3762143, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859958877, opp0 := 1581773279234, next0 := 2201443500192, footprint := 24, threats := ⟨51118080, 790528, 128, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549859958877, opp0 := 1581773279234, next0 := 2201443500192, footprint := 103, threats := ⟨209379668163, 7464927, 798787, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_676 : DagTree :=
  DagTree.entry 549864157268 1580699533323 2200373952672 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550132592724, opp0 := 1580699533451, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 550132592724, opp0 := 1580699533451, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549864157396, opp0 := 1580967968779, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 549864157396, opp0 := 1580967968779, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_677 : DagTree := DagTree.split p31_ent_675 2750229586173 p31_ent_676

private noncomputable def p31_sub_678 : DagTree := DagTree.split p31_sub_674 2750229565884 p31_sub_677

private noncomputable def p31_ent_679 : DagTree :=
  DagTree.entry 549891868118 1580667503113 2200369633312 [(3, .toTable 2), (4, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_680 : DagTree :=
  DagTree.entry 549891872214 1580671697417 2200373831712 []

private noncomputable def p31_sub_681 : DagTree := DagTree.split p31_ent_679 2750261501430 p31_ent_680

private noncomputable def p31_ent_682 : DagTree :=
  DagTree.entry 549891915995 1580671709188 2200373887264 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550160351451, opp0 := 1580671774724, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 550160351451, opp0 := 1580671774724, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_683 : DagTree :=
  DagTree.entry 549896110235 1580667514948 2200373887264 []

private noncomputable def p31_ent_684 : DagTree :=
  DagTree.entry 549958975822 1580600393873 2200369631776 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549958979918, opp0 := 1580604588177, next0 := 2200373830176, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549958979918, opp0 := 1580604588177, next0 := 2200373830176, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549958979918, opp0 := 1580868829329, next0 := 2200638071328, footprint := 40, threats := ⟨3222011904, 4989056, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549958979918, opp0 := 1580868829329, next0 := 2200638071328, footprint := 87, threats := ⟨206208774339, 3266399, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549958979918, opp0 := 1581674135697, next0 := 2201443377696, footprint := 24, threats := ⟨51118080, 794752, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549958979918, opp0 := 1581674135697, next0 := 2201443377696, footprint := 103, threats := ⟨209379668163, 7460703, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_685 : DagTree := DagTree.split p31_ent_683 2750269997499 p31_ent_684

private noncomputable def p31_sub_686 : DagTree := DagTree.split p31_ent_682 2750265803259 p31_sub_685

private noncomputable def p31_sub_687 : DagTree := DagTree.split p31_sub_681 2750265703926 p31_sub_686

private noncomputable def p31_sub_688 : DagTree := DagTree.split p31_sub_678 2750238109940 p31_sub_687

noncomputable def p31_chunk_689 : DagTree := p31_sub_688

private noncomputable def p31_ent_690 : DagTree :=
  DagTree.entry 549958976846 1580600394385 2200369633312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549958980942, opp0 := 1580604588689, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549958980942, opp0 := 1580604588689, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549958980942, opp0 := 1580868829841, next0 := 2200638072864, footprint := 40, threats := ⟨3222011904, 4989056, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549958980942, opp0 := 1580868829841, next0 := 2200638072864, footprint := 87, threats := ⟨206208774339, 3266399, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549958980942, opp0 := 1581674136209, next0 := 2201443379232, footprint := 24, threats := ⟨51118080, 794752, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549958980942, opp0 := 1581674136209, next0 := 2201443379232, footprint := 103, threats := ⟨209379668163, 7460703, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_691 : DagTree :=
  DagTree.entry 549958997210 1580600435461 2200369694752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549963191514, opp0 := 1580600500997, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549963191514, opp0 := 1580600500997, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549959062746, opp0 := 1580604629765, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549959062746, opp0 := 1580604629765, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549959062746, opp0 := 1580868870917, next0 := 2200638195744, footprint := 40, threats := ⟨3222011904, 4988928, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549959062746, opp0 := 1580868870917, next0 := 2200638195744, footprint := 87, threats := ⟨206208774339, 3266527, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549959062746, opp0 := 1581674177285, next0 := 2201443502112, footprint := 24, threats := ⟨51118080, 795136, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549959062746, opp0 := 1581674177285, next0 := 2201443502112, footprint := 103, threats := ⟨209379668163, 7460319, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_692 : DagTree := DagTree.split p31_ent_690 2750328610158 p31_ent_691

private noncomputable def p31_ent_693 : DagTree :=
  DagTree.entry 549977383062 1580586307913 2200373953056 []

private noncomputable def p31_ent_694 : DagTree :=
  DagTree.entry 549994107036 1580565274947 2200369644064 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p31_sub_695 : DagTree := DagTree.split p31_ent_693 2750351336118 p31_ent_694

private noncomputable def p31_sub_696 : DagTree := DagTree.split p31_sub_692 2750328691962 p31_sub_695

private noncomputable def p31_ent_697 : DagTree :=
  DagTree.entry 549891872214 1580935938569 2200638072864 []

private noncomputable def p31_ent_698 : DagTree :=
  DagTree.entry 549891981531 1580940144644 2200642388256 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039465179, opp0 := 1582013886468, next0 := 2203863613728, footprint := 34, threats := ⟨3221225664, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 552039465179, opp0 := 1582013886468, next0 := 2203863613728, footprint := 93, threats := ⟨206209560579, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_699 : DagTree := DagTree.split p31_ent_697 2750529945078 p31_ent_698

private noncomputable def p31_ent_700 : DagTree :=
  DagTree.entry 550164496470 1580667502601 2200642261152 [(1, .toTable 1), (5, .toTable 5)]

private noncomputable def p31_ent_701 : DagTree :=
  DagTree.entry 550164496726 1580667502729 2200642261536 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552311980374, opp0 := 1581741244553, next0 := 2203863487008, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 552311980374, opp0 := 1581741244553, next0 := 2203863487008, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_702 : DagTree :=
  DagTree.entry 550164497750 1580667503241 2200642263072 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552311981398, opp0 := 1581741245065, next0 := 2203863488544, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 552311981398, opp0 := 1581741245065, next0 := 2203863488544, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_703 : DagTree := DagTree.split p31_ent_701 2750806758262 p31_ent_702

private noncomputable def p31_sub_704 : DagTree := DagTree.split p31_ent_700 2750806757622 p31_sub_703

private noncomputable def p31_sub_705 : DagTree := DagTree.split p31_sub_699 2750534369787 p31_sub_704

private noncomputable def p31_sub_706 : DagTree := DagTree.split p31_sub_696 2750363751100 p31_sub_705

noncomputable def p31_chunk_707 : DagTree := p31_sub_706

noncomputable def p31_node_708 : DagTree := DagTree.split p31_chunk_689 2750328607598 p31_chunk_707

private noncomputable def p31_ent_709 : DagTree :=
  DagTree.entry 550164497175 1580667506888 2200642266144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550164505367, opp0 := 1580667507912, next0 := 2200642275360, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 550164505367, opp0 := 1580667507912, next0 := 2200642275360, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552311980823, opp0 := 1581741248712, next0 := 2203863491616, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 552311980823, opp0 := 1581741248712, next0 := 2203863491616, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_710 : DagTree :=
  DagTree.entry 550164505879 1580667507400 2200642275360 []

private noncomputable def p31_sub_711 : DagTree := DagTree.split p31_ent_709 2750806763319 p31_ent_710

private noncomputable def p31_ent_712 : DagTree :=
  DagTree.entry 550164508951 1580667504328 2200642275360 []

private noncomputable def p31_ent_713 : DagTree :=
  DagTree.entry 549756612700 1581622755331 2201189630112 [(4, .toTable 1)]

private noncomputable def p31_sub_714 : DagTree := DagTree.split p31_ent_712 2750806784311 p31_ent_713

private noncomputable def p31_sub_715 : DagTree := DagTree.split p31_sub_711 2750806781239 p31_sub_714

private noncomputable def p31_ent_716 : DagTree :=
  DagTree.entry 549760905244 1581624868867 2201196036192 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549760905372, opp0 := 1581624868931, next0 := 2201196036384, footprint := 18, threats := ⟨50331840, 256, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 549760905372, opp0 := 1581624868931, next0 := 2201196036384, footprint := 109, threats := ⟨209380454403, 8255199, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 554055872540, opp0 := 1583772352515, next0 := 2207638487136, footprint := 18, threats := ⟨50331840, 256, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 554055872540, opp0 := 1583772352515, next0 := 2207638487136, footprint := 109, threats := ⟨209380454403, 8255199, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_717 : DagTree :=
  DagTree.entry 549756612828 1581639532547 2201206407456 []

private noncomputable def p31_sub_718 : DagTree := DagTree.split p31_ent_716 2750956941436 p31_ent_717

private noncomputable def p31_ent_719 : DagTree :=
  DagTree.entry 549792788694 1581639057417 2201242108192 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796982998, opp0 := 1581639122953, next0 := 2201246368032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 549796982998, opp0 := 1581639122953, next0 := 2201246368032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792854230, opp0 := 1581643251721, next0 := 2201246368032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 549792854230, opp0 := 1581643251721, next0 := 2201246368032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_720 : DagTree :=
  DagTree.entry 549792789206 1581639057673 2201242108960 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792854742, opp0 := 1581639058697, next0 := 2201242175520, footprint := 24, threats := ⟨51118080, 786688, 0, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549792854742, opp0 := 1581639058697, next0 := 2201242175520, footprint := 103, threats := ⟨209379668163, 7468767, 798915, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792790230, opp0 := 1581639123209, next0 := 2201242175520, footprint := 24, threats := ⟨51118080, 786688, 0, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 549792790230, opp0 := 1581639123209, next0 := 2201242175520, footprint := 103, threats := ⟨209379668163, 7468767, 798915, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792790230, opp0 := 1581643251977, next0 := 2201246304288, footprint := 20, threats := ⟨50343936, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 549792790230, opp0 := 1581643251977, next0 := 2201246304288, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_721 : DagTree :=
  DagTree.entry 549794459676 1581641646083 2201246367840 []

private noncomputable def p31_sub_722 : DagTree := DagTree.split p31_ent_720 2751034898166 p31_ent_721

private noncomputable def p31_sub_723 : DagTree := DagTree.split p31_ent_719 2751034896886 p31_sub_722

private noncomputable def p31_sub_724 : DagTree := DagTree.split p31_sub_718 2750963020284 p31_sub_723

private noncomputable def p31_sub_725 : DagTree := DagTree.split p31_sub_715 2750946242812 p31_sub_724

noncomputable def p31_chunk_726 : DagTree := p31_sub_725

private noncomputable def p31_ent_727 : DagTree :=
  DagTree.entry 549812184339 1581623808716 2201246255136 []

private noncomputable def p31_ent_728 : DagTree :=
  DagTree.entry 549823721692 1581673086979 2201307070752 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551971205340, opp0 := 1581673087235, next0 := 2203454554656, footprint := 36, threats := ⟨3221237760, 33280, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 551971205340, opp0 := 1581673087235, next0 := 2203454554656, footprint := 91, threats := ⟨206209548483, 8222175, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_729 : DagTree := DagTree.split p31_ent_727 2751058439475 p31_ent_728

private noncomputable def p31_ent_730 : DagTree :=
  DagTree.entry 549994108572 1581643211075 2201447581728 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_731 : DagTree :=
  DagTree.entry 550834626646 1580551147657 2201196036384 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_732 : DagTree := DagTree.split p31_ent_730 2751441690300 p31_ent_731

private noncomputable def p31_sub_733 : DagTree := DagTree.split p31_sub_729 2751130792444 p31_sub_732

private noncomputable def p31_ent_734 : DagTree :=
  DagTree.entry 550831477978 1580571075333 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_735 : DagTree :=
  DagTree.entry 550835672266 1580566881045 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_736 : DagTree := DagTree.split p31_ent_734 2752044293370 p31_ent_735

private noncomputable def p31_ent_737 : DagTree :=
  DagTree.entry 550866595924 1580565315595 2201242173600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550870790228, opp0 := 1580565315723, next0 := 2201246368032, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 550870790228, opp0 := 1580565315723, next0 := 2201246368032, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4)]

private noncomputable def p31_ent_738 : DagTree :=
  DagTree.entry 550868181078 1580567924873 2201246368032 []

private noncomputable def p31_ent_739 : DagTree :=
  DagTree.entry 550933704788 1580569509899 2201313476768 []

private noncomputable def p31_sub_740 : DagTree := DagTree.split p31_ent_738 2752114549110 p31_ent_739

private noncomputable def p31_sub_741 : DagTree := DagTree.split p31_ent_737 2752108769524 p31_sub_740

private noncomputable def p31_sub_742 : DagTree := DagTree.split p31_sub_736 2752048487658 p31_sub_741

private noncomputable def p31_sub_743 : DagTree := DagTree.split p31_sub_733 2752030663030 p31_sub_742

noncomputable def p31_chunk_744 : DagTree := p31_sub_743

noncomputable def p31_node_745 : DagTree := DagTree.split p31_chunk_726 2751040827516 p31_chunk_744

noncomputable def p31_node_746 : DagTree := DagTree.split p31_node_708 2750806760822 p31_node_745

noncomputable def p31_node_747 : DagTree := DagTree.split p31_node_671 2750227470074 p31_node_746

private noncomputable def p31_ent_748 : DagTree :=
  DagTree.entry 551171134614 1580734612297 2201716008992 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553318618262, opp0 := 1580734620489, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 553318618262, opp0 := 1580734620489, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_749 : DagTree :=
  DagTree.entry 551206269128 1580699598855 2201716130064 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551206269640, opp0 := 1580699599111, next0 := 2201716130832, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 551206269640, opp0 := 1580699599111, next0 := 2201716130832, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_750 : DagTree := DagTree.split p31_ent_748 2752887143606 p31_ent_749

private noncomputable def p31_ent_751 : DagTree :=
  DagTree.entry 550853419036 1582730055683 2203393736800 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550853435420, opp0 := 1582730055747, next0 := 2203393753248, footprint := 48, threats := ⟨3271557120, 1048576, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 550853435420, opp0 := 1582730055747, next0 := 2203393753248, footprint := 79, threats := ⟨206159229123, 7206879, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550853419100, opp0 := 1582730072067, next0 := 2203393753248, footprint := 48, threats := ⟨3271557120, 1064960, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 550853419100, opp0 := 1582730072067, next0 := 2203393753248, footprint := 79, threats := ⟨206159229123, 7190495, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 555148386332, opp0 := 1582797164547, next0 := 2207755812960, footprint := 6, threats := ⟨12480, 256, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 555148386332, opp0 := 1582797164547, next0 := 2207755812960, footprint := 121, threats := ⟨209430773763, 8255199, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550920527900, opp0 := 1587025022979, next0 := 2207755812960, footprint := 6, threats := ⟨12480, 0, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 550920527900, opp0 := 1587025022979, next0 := 2207755812960, footprint := 121, threats := ⟨209430773763, 8255455, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_752 : DagTree :=
  DagTree.entry 551926190221 1581623845714 2203360298016 [(1, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 560516124813, opp0 := 1585918813010, next0 := 2216245199904, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 560516124813, opp0 := 1585918813010, next0 := 2216245199904, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_753 : DagTree := DagTree.split p31_ent_751 2754247155836 p31_ent_752

private noncomputable def p31_sub_754 : DagTree := DagTree.split p31_sub_750 2752922399192 p31_sub_753

private noncomputable def p31_ent_755 : DagTree :=
  DagTree.entry 551923540058 1581660049413 2203393851552 [(5, .toTable 1)]

private noncomputable def p31_ent_756 : DagTree :=
  DagTree.entry 552007405724 1581639032899 2203456700704 []

private noncomputable def p31_sub_757 : DagTree := DagTree.split p31_ent_755 2755317391610 p31_ent_756

private noncomputable def p31_ent_758 : DagTree :=
  DagTree.entry 552007409687 1581639028936 2203456700704 []

private noncomputable def p31_ent_759 : DagTree :=
  DagTree.entry 552007409813 1581639028810 2203456700704 []

private noncomputable def p31_sub_760 : DagTree := DagTree.split p31_ent_758 2755464110391 p31_ent_759

private noncomputable def p31_sub_761 : DagTree := DagTree.split p31_sub_757 2755464106428 p31_sub_760

private noncomputable def p31_sub_762 : DagTree := DagTree.split p31_sub_754 2755286488237 p31_sub_761

noncomputable def p31_chunk_763 : DagTree := p31_sub_762

private noncomputable def p31_ent_764 : DagTree :=
  DagTree.entry 552007409687 1581643223112 2203460894880 []

private noncomputable def p31_ent_765 : DagTree :=
  DagTree.entry 551990616091 1581790105604 2203590983776 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551994810395, opp0 := 1586085072900, next0 := 2207890145376, footprint := 18, threats := ⟨50331840, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 551994810395, opp0 := 1586085072900, next0 := 2207890145376, footprint := 109, threats := ⟨209380454403, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_766 : DagTree := DagTree.split p31_ent_764 2755468304567 p31_ent_765

private noncomputable def p31_ent_767 : DagTree :=
  DagTree.entry 552039351766 1581741244937 2203590858784 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039355862, opp0 := 1581745439241, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 552039355862, opp0 := 1581745439241, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039355862, opp0 := 1582009680393, next0 := 2203859298336, footprint := 40, threats := ⟨3222011904, 6037504, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 552039355862, opp0 := 1582009680393, next0 := 2203859298336, footprint := 87, threats := ⟨206208774339, 2217951, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039355862, opp0 := 1586036212233, next0 := 2207885830176, footprint := 24, threats := ⟨51118080, 1310720, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 552039355862, opp0 := 1586036212233, next0 := 2207885830176, footprint := 103, threats := ⟨209379668163, 6944735, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_768 : DagTree :=
  DagTree.entry 552039399643 1581745451012 2203595112736 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039399899, opp0 := 1581745516548, next0 := 2203595178528, footprint := 48, threats := ⟨3271557120, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 552039399899, opp0 := 1581745516548, next0 := 2203595178528, footprint := 79, threats := ⟨206159229123, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039399899, opp0 := 1582013886468, next0 := 2203863548448, footprint := 36, threats := ⟨3221237760, 4259840, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 552039399899, opp0 := 1582013886468, next0 := 2203863548448, footprint := 91, threats := ⟨206209548483, 3995615, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552039399899, opp0 := 1586040418308, next0 := 2207890080288, footprint := 20, threats := ⟨50343936, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 552039399899, opp0 := 1586040418308, next0 := 2207890080288, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_769 : DagTree := DagTree.split p31_ent_767 2755630210550 p31_ent_768

private noncomputable def p31_sub_770 : DagTree := DagTree.split p31_sub_766 2755581599867 p31_sub_769

private noncomputable def p31_ent_771 : DagTree :=
  DagTree.entry 552311980118 1581741244425 2203863486624 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552311980374, opp0 := 1581741244553, next0 := 2203863487008, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 552311980374, opp0 := 1581741244553, next0 := 2203863487008, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552311980246, opp0 := 1586036211721, next0 := 2208158454048, footprint := 6, threats := ⟨12480, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 552311980246, opp0 := 1586036211721, next0 := 2208158454048, footprint := 121, threats := ⟨209430773763, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_772 : DagTree :=
  DagTree.entry 552978961626 1580604629765 2203393853472 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553113179354, opp0 := 1580671738629, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 553113179354, opp0 := 1580671738629, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_sub_773 : DagTree := DagTree.split p31_ent_771 2756175466742 p31_ent_772

private noncomputable def p31_ent_774 : DagTree :=
  DagTree.entry 552983155914 1580600435477 2203393853472 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5)]

private noncomputable def p31_ent_775 : DagTree :=
  DagTree.entry 551923540186 1585955016709 2207688818976 []

private noncomputable def p31_ent_776 : DagTree :=
  DagTree.entry 556221157517 1581657400146 2207688819744 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_777 : DagTree := DagTree.split p31_ent_775 2759612359162 p31_ent_776

private noncomputable def p31_sub_778 : DagTree := DagTree.split p31_ent_774 2756377009386 p31_sub_777

private noncomputable def p31_sub_779 : DagTree := DagTree.split p31_sub_773 2756372815098 p31_sub_778

private noncomputable def p31_sub_780 : DagTree := DagTree.split p31_sub_770 2755634512379 p31_sub_779

noncomputable def p31_chunk_781 : DagTree := p31_sub_780

noncomputable def p31_node_782 : DagTree := DagTree.split p31_chunk_763 2755464110517 p31_chunk_781

private noncomputable def p31_ent_783 : DagTree :=
  DagTree.entry 558380642394 1588081459205 2216272363680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447751258, opp0 := 1588081491973, next0 := 2216339505312, footprint := 36, threats := ⟨3221237760, 32768, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 558447751258, opp0 := 1588081491973, next0 := 2216339505312, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_784 : DagTree :=
  DagTree.entry 558380642396 1588081459203 2216272363680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558447751260, opp0 := 1588081491971, next0 := 2216339505312, footprint := 36, threats := ⟨3221237760, 32770, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 558447751260, opp0 := 1588081491971, next0 := 2216339505312, footprint := 91, threats := ⟨206209548483, 8222685, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_785 : DagTree := DagTree.split p31_ent_783 2774653006074 p31_ent_784

private noncomputable def p31_ent_786 : DagTree :=
  DagTree.entry 558382723150 1588081475585 2216274460816 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 558386917454, opp0 := 1588081475601, next0 := 2216278655136, footprint := 48, threats := ⟨3271557120, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 558386917454, opp0 := 1588081475601, next0 := 2216278655136, footprint := 79, threats := ⟨206159229123, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_787 : DagTree :=
  DagTree.entry 558451929294 1588217790465 2216479981840 []

private noncomputable def p31_sub_788 : DagTree := DagTree.split p31_ent_786 2774657183966 p31_ent_787

private noncomputable def p31_sub_789 : DagTree := DagTree.split p31_sub_785 2774653006076 p31_sub_788

private noncomputable def p31_ent_790 : DagTree :=
  DagTree.entry 559460724820 1587007766539 2216278753440 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 576640594004, opp0 := 1587007766667, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 576640594004, opp0 := 1587007766667, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 559460724948, opp0 := 1604187635723, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 559460724948, opp0 := 1604187635723, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_791 : DagTree :=
  DagTree.entry 561568896218 1584899597061 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p31_sub_792 : DagTree := DagTree.split p31_ent_790 2775739478260 p31_ent_791

private noncomputable def p31_ent_793 : DagTree :=
  DagTree.entry 561573090506 1584895402773 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_794 : DagTree :=
  DagTree.entry 558380724438 1605261344777 2233452331296 [(1, .toTable 1), (3, .toTable 4)]

private noncomputable def p31_ent_795 : DagTree :=
  DagTree.entry 558380724950 1605261345033 2233452332064 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_796 : DagTree := DagTree.split p31_ent_794 2791833055734 p31_ent_795

private noncomputable def p31_sub_797 : DagTree := DagTree.split p31_ent_793 2777851845866 p31_sub_796

private noncomputable def p31_sub_798 : DagTree := DagTree.split p31_sub_792 2777847651578 p31_sub_797

private noncomputable def p31_sub_799 : DagTree := DagTree.split p31_sub_789 2774931911134 p31_sub_798

noncomputable def p31_chunk_800 : DagTree := p31_sub_799

private noncomputable def p31_ent_801 : DagTree :=
  DagTree.entry 558447833302 1605263441929 2233521537312 [(4, .toTable 3)]

private noncomputable def p31_ent_802 : DagTree :=
  DagTree.entry 558452027606 1605397659657 2233659949344 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_803 : DagTree := DagTree.split p31_ent_801 2791969370614 p31_ent_802

private noncomputable def p31_ent_804 : DagTree :=
  DagTree.entry 558737203403 1605380919300 2233928384784 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_805 : DagTree :=
  DagTree.entry 568117768276 1595597701131 2233525731488 []

private noncomputable def p31_sub_806 : DagTree := DagTree.split p31_ent_804 2792665588187 p31_ent_805

private noncomputable def p31_sub_807 : DagTree := DagTree.split p31_sub_803 2792111976950 p31_sub_806

private noncomputable def p31_ent_808 : DagTree :=
  DagTree.entry 575560528086 1588081541129 2233452331296 [(1, .toTable 1), (3, .toTable 4)]

private noncomputable def p31_ent_809 : DagTree :=
  DagTree.entry 575560528598 1588081541385 2233452332064 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_810 : DagTree := DagTree.split p31_ent_808 2809012859382 p31_ent_809

private noncomputable def p31_ent_811 : DagTree :=
  DagTree.entry 575566786646 1588081508361 2233458557088 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566852182, opp0 := 1588081508489, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566852182, opp0 := 1588081508489, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 575566786774, opp0 := 1588081573897, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 575566786774, opp0 := 1588081573897, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_812 : DagTree :=
  DagTree.entry 575627636950 1588083638281 2233521537312 [(4, .toTable 3)]

private noncomputable def p31_ent_813 : DagTree :=
  DagTree.entry 575631831254 1588217856009 2233659949344 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_814 : DagTree := DagTree.split p31_ent_812 2809149174262 p31_ent_813

private noncomputable def p31_sub_815 : DagTree := DagTree.split p31_ent_811 2809025343734 p31_sub_814

private noncomputable def p31_sub_816 : DagTree := DagTree.split p31_sub_810 2809012860662 p31_sub_815

private noncomputable def p31_sub_817 : DagTree := DagTree.split p31_sub_807 2801643499764 p31_sub_816

noncomputable def p31_chunk_818 : DagTree := p31_sub_817

noncomputable def p31_node_819 : DagTree := DagTree.split p31_chunk_800 2791833057014 p31_chunk_818

noncomputable def p31_node_820 : DagTree := DagTree.split p31_node_782 2763909977261 p31_node_819

private noncomputable def p31_ent_821 : DagTree :=
  DagTree.entry 577693343818 1585955016709 2233458622608 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_822 : DagTree :=
  DagTree.entry 688273514582 1443112259721 2201196036384 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_823 : DagTree := DagTree.split p31_ent_821 2811151966426 p31_ent_822

private noncomputable def p31_ent_824 : DagTree :=
  DagTree.entry 688307069014 1443129036937 2201246368032 []

private noncomputable def p31_ent_825 : DagTree :=
  DagTree.entry 688341652630 1443564094281 2201716008992 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690489136278, opp0 := 1443564102473, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 690489136278, opp0 := 1443564102473, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_826 : DagTree := DagTree.split p31_ent_824 2889553437046 p31_ent_825

private noncomputable def p31_sub_827 : DagTree := DagTree.split p31_sub_823 2889469550966 p31_sub_826

private noncomputable def p31_ent_828 : DagTree :=
  DagTree.entry 688471676054 1443434070857 2201716008992 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690619159702, opp0 := 1443434079049, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 4259848, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 690619159702, opp0 := 1443434079049, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 3995607, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_829 : DagTree :=
  DagTree.entry 688605893782 1443299853129 2201716008992 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690753377430, opp0 := 1443299861321, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 690753377430, opp0 := 1443299861321, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_830 : DagTree := DagTree.split p31_ent_828 2890187685046 p31_ent_829

private noncomputable def p31_ent_831 : DagTree :=
  DagTree.entry 707950018644 1456167981067 2233928261792 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 1)]

private noncomputable def p31_ent_832 : DagTree :=
  DagTree.entry 707950018648 1456167981063 2233928261792 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 1)]

private noncomputable def p31_ent_833 : DagTree :=
  DagTree.entry 707950018772 1456167989259 2233928270112 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_834 : DagTree := DagTree.split p31_ent_832 2941878280440 p31_ent_833

private noncomputable def p31_sub_835 : DagTree := DagTree.split p31_ent_831 2941878280436 p31_sub_834

private noncomputable def p31_sub_836 : DagTree := DagTree.split p31_sub_830 2890321902774 p31_sub_835

private noncomputable def p31_sub_837 : DagTree := DagTree.split p31_sub_827 2890057661622 p31_sub_836

noncomputable def p31_chunk_838 : DagTree := p31_sub_837

private noncomputable def p31_ent_839 : DagTree :=
  DagTree.entry 707950018776 1456167989255 2233928270112 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_840 : DagTree :=
  DagTree.entry 707950019284 1456167989515 2233928270880 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_841 : DagTree := DagTree.split p31_ent_839 2941878288888 p31_ent_840

private noncomputable def p31_ent_842 : DagTree :=
  DagTree.entry 707950019288 1456167989511 2233928270880 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_843 : DagTree :=
  DagTree.entry 760211046428 1386202792003 2216224100512 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777390915612, opp0 := 1386206986307, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 33280, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 777390915612, opp0 := 1386206986307, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215240732, opp0 := 1403382661187, next0 := 2233408164000, footprint := 20, threats := ⟨50343936, 33280, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760215240732, opp0 := 1403382661187, next0 := 2233408164000, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_844 : DagTree := DagTree.split p31_ent_842 2941878290168 p31_ent_843

private noncomputable def p31_sub_845 : DagTree := DagTree.split p31_sub_841 2941878290164 p31_sub_844

private noncomputable def p31_ent_846 : DagTree :=
  DagTree.entry 760211047964 1386202792387 2216224102432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215242268, opp0 := 1386202796483, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215242268, opp0 := 1386202796483, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1386206986691, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1386206986691, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1403382661571, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 4202626, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211052060, opp0 := 1403382661571, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 4052829, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_847 : DagTree :=
  DagTree.entry 760211046812 1386202804291 2216224113184 [(2, .toTable 2)]

private noncomputable def p31_sub_848 : DagTree := DagTree.split p31_ent_846 2976435150396 p31_ent_847

private noncomputable def p31_ent_849 : DagTree :=
  DagTree.entry 760211046868 1386202804235 2216224113184 []

private noncomputable def p31_ent_850 : DagTree :=
  DagTree.entry 760211079580 1386202820675 2216224162336 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 1386202886211, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 1386202886211, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1386207014979, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1386207014979, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1403382689859, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 4206657, 536640, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211145116, opp0 := 1403382689859, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 4048798, 262275, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_851 : DagTree :=
  DagTree.entry 760211080908 1386202820883 2216224163872 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 1386202886419, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215275212, opp0 := 1386202886419, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1386207015187, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1386207015187, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1403382690067, next0 := 2233404098592, footprint := 24, threats := ⟨51118080, 4206848, 536576, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211146444, opp0 := 1403382690067, next0 := 2233404098592, footprint := 103, threats := ⟨209379668163, 4048607, 262339, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_852 : DagTree := DagTree.split p31_ent_850 2976435241916 p31_ent_851

private noncomputable def p31_sub_853 : DagTree := DagTree.split p31_ent_849 2976435160052 p31_sub_852

private noncomputable def p31_sub_854 : DagTree := DagTree.split p31_sub_848 2976435159996 p31_sub_853

private noncomputable def p31_sub_855 : DagTree := DagTree.split p31_sub_845 2976435146940 p31_sub_854

noncomputable def p31_chunk_856 : DagTree := p31_sub_855

noncomputable def p31_node_857 : DagTree := DagTree.split p31_chunk_838 2941878288884 p31_chunk_856

private noncomputable def p31_ent_858 : DagTree :=
  DagTree.entry 760211046860 1386206998531 2216228307472 []

private noncomputable def p31_ent_859 : DagTree :=
  DagTree.entry 760211079388 1386207014915 2216228356384 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 1386207015171, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 1386207015171, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1386207080451, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 4259840, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1386207080451, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 3995615, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403386884099, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 4293120, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403386884099, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 3962335, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_860 : DagTree := DagTree.split p31_ent_858 2976439354332 p31_ent_859

private noncomputable def p31_ent_861 : DagTree :=
  DagTree.entry 760215240908 1386202796307 2216228299296 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 1386202796819, next0 := 2216245077024, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 760232018124, opp0 := 1386202796819, next0 := 2216245077024, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215257292, opp0 := 1386202804499, next0 := 2216228323872, footprint := 48, threats := ⟨3271557120, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215257292, opp0 := 1386202804499, next0 := 2216228323872, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p31_ent_862 : DagTree :=
  DagTree.entry 760215241940 1386202796811 2216228300832 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777395111124, opp0 := 1386202805003, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 33288, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 777395111124, opp0 := 1386202805003, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215250132, opp0 := 1403382665995, next0 := 2233408178208, footprint := 20, threats := ⟨50343936, 33288, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 760215250132, opp0 := 1403382665995, next0 := 2233408178208, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_863 : DagTree := DagTree.split p31_ent_861 2976443540204 p31_ent_862

private noncomputable def p31_sub_864 : DagTree := DagTree.split p31_sub_860 2976439435772 p31_sub_863

private noncomputable def p31_ent_865 : DagTree :=
  DagTree.entry 760215273500 1386202820611 2216228356192 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 777395142684, opp0 := 1386202886147, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 0, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 777395142684, opp0 := 1386202886147, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215339036, opp0 := 1403382689795, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 760215339036, opp0 := 1403382689795, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_866 : DagTree :=
  DagTree.entry 760215273628 1386202820675 2216228356384 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215339164, opp0 := 1386202820931, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215339164, opp0 := 1386202820931, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 1386202886211, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 1386202886211, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 1403382689859, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 33280, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760215273884, opp0 := 1403382689859, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_867 : DagTree := DagTree.split p31_ent_865 2976443629692 p31_ent_866

private noncomputable def p31_ent_868 : DagTree :=
  DagTree.entry 760227823764 1386202792011 2216240877856 [(4, .toTable 4)]

private noncomputable def p31_ent_869 : DagTree :=
  DagTree.entry 760227823828 1386202796299 2216240882208 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932692, opp0 := 1386236350731, next0 := 2216341545504, footprint := 40, threats := ⟨3222011904, 8192, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760294932692, opp0 := 1386236350731, next0 := 2216341545504, footprint := 87, threats := ⟨206208774339, 8247263, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_870 : DagTree :=
  DagTree.entry 760227823644 1386202804227 2216240889952 [(4, .toTable 2)]

private noncomputable def p31_sub_871 : DagTree := DagTree.split p31_ent_869 2976468706036 p31_ent_870

private noncomputable def p31_sub_872 : DagTree := DagTree.split p31_ent_868 2976468701620 p31_sub_871

private noncomputable def p31_sub_873 : DagTree := DagTree.split p31_sub_867 2976443630012 p31_sub_872

private noncomputable def p31_sub_874 : DagTree := DagTree.split p31_sub_864 2976443542772 p31_sub_873

noncomputable def p31_chunk_875 : DagTree := p31_sub_874

private noncomputable def p31_ent_876 : DagTree :=
  DagTree.entry 760227824332 1386202804499 2216240890912 []

private noncomputable def p31_ent_877 : DagTree :=
  DagTree.entry 760227840028 1386236358659 2216274460768 [(4, .toTable 4)]

private noncomputable def p31_sub_878 : DagTree := DagTree.split p31_ent_876 2976468715244 p31_ent_877

private noncomputable def p31_ent_879 : DagTree :=
  DagTree.entry 760227857116 1386240569603 2216278688800 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 1386240570627, next0 := 2216278755360, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 1386240570627, next0 := 2216278755360, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 1386240635139, next0 := 2216345863200, footprint := 34, threats := ⟨3221225664, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 760294965980, opp0 := 1386240635139, next0 := 2216345863200, footprint := 93, threats := ⟨206209560579, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 1386307678467, next0 := 2216345863200, footprint := 34, threats := ⟨3221225664, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 760227922652, opp0 := 1386307678467, next0 := 2216345863200, footprint := 93, threats := ⟨206209560579, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227858140, opp0 := 1403420438787, next0 := 2233458559008, footprint := 20, threats := ⟨50343936, 4292608, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760227858140, opp0 := 1403420438787, next0 := 2233458559008, footprint := 107, threats := ⟨209380442307, 3962847, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_880 : DagTree :=
  DagTree.entry 760278155292 1386253123587 2216341540960 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 1386253123651, next0 := 2216341545120, footprint := 40, threats := ⟨3222011904, 8322, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278159388, opp0 := 1386253123651, next0 := 2216341545120, footprint := 87, threats := ⟨206208774339, 8247133, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1386253127683, next0 := 2216341545120, footprint := 40, threats := ⟨3222011904, 12418, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1386253127683, next0 := 2216341545120, footprint := 87, threats := ⟨206208774339, 8243037, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1386257317891, next0 := 2216345735328, footprint := 36, threats := ⟨3221237760, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1386257317891, next0 := 2216345735328, footprint := 91, threats := ⟨206209548483, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1403432992771, next0 := 2233521410208, footprint := 12, threats := ⟨798720, 45698, 8193, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760278155356, opp0 := 1403432992771, next0 := 2233521410208, footprint := 115, threats := ⟨209429987523, 8209757, 790722, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_881 : DagTree := DagTree.split p31_ent_879 2976506545916 p31_ent_880

private noncomputable def p31_sub_882 : DagTree := DagTree.split p31_sub_878 2976502300796 p31_sub_881

private noncomputable def p31_ent_883 : DagTree :=
  DagTree.entry 760278156116 1386253123723 2216341541920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 1386253124747, next0 := 2216341547040, footprint := 40, threats := ⟨3222011904, 8322, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278160212, opp0 := 1386253124747, next0 := 2216341547040, footprint := 87, threats := ⟨206208774339, 8247133, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1386253127819, next0 := 2216341547040, footprint := 40, threats := ⟨3222011904, 12418, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1386253127819, next0 := 2216341547040, footprint := 87, threats := ⟨206208774339, 8243037, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1386257318027, next0 := 2216345737248, footprint := 36, threats := ⟨3221237760, 32768, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1386257318027, next0 := 2216345737248, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1403432992907, next0 := 2233521412128, footprint := 12, threats := ⟨798720, 45186, 8193, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760278157140, opp0 := 1403432992907, next0 := 2233521412128, footprint := 115, threats := ⟨209429987523, 8210269, 790722, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_884 : DagTree :=
  DagTree.entry 760294932628 1386236346443 2216341541152 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 1386236346699, next0 := 2216341545504, footprint := 40, threats := ⟨3222011904, 8192, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760294936724, opp0 := 1386236346699, next0 := 2216341545504, footprint := 87, threats := ⟨206208774339, 8247263, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1386236350539, next0 := 2216341545504, footprint := 40, threats := ⟨3222011904, 8193, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1386236350539, next0 := 2216341545504, footprint := 87, threats := ⟨206208774339, 8247262, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1386240540747, next0 := 2216345735712, footprint := 36, threats := ⟨3221237760, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1386240540747, next0 := 2216345735712, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1403416215627, next0 := 2233521410592, footprint := 12, threats := ⟨798720, 41481, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 760294932884, opp0 := 1403416215627, next0 := 2233521410592, footprint := 115, threats := ⟨209429987523, 8213974, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_885 : DagTree := DagTree.split p31_ent_883 2976619698036 p31_ent_884

private noncomputable def p31_ent_886 : DagTree :=
  DagTree.entry 760278155356 1386387341315 2216475758752 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 1386387345411, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282349660, opp0 := 1386387345411, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1386391535619, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1386391535619, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1386655776771, next0 := 2216744198304, footprint := 40, threats := ⟨3222011904, 4202626, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1386655776771, next0 := 2216744198304, footprint := 87, threats := ⟨206208774339, 4052829, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1403567210499, next0 := 2233655632032, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278159452, opp0 := 1403567210499, next0 := 2233655632032, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_887 : DagTree :=
  DagTree.entry 760278155612 1386387341443 2216475759136 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1386391535747, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1386391535747, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1386655776899, next0 := 2216744198688, footprint := 40, threats := ⟨3222011904, 4202626, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1386655776899, next0 := 2216744198688, footprint := 87, threats := ⟨206208774339, 4052829, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1403567210627, next0 := 2233655632416, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278159708, opp0 := 1403567210627, next0 := 2233655632416, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_888 : DagTree :=
  DagTree.entry 760278156636 1386387341955 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1386391536259, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1386391536259, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1386655777411, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202626, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1386655777411, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052829, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1403567211139, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278160732, opp0 := 1403567211139, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_889 : DagTree := DagTree.split p31_ent_887 2976753914748 p31_ent_888

private noncomputable def p31_sub_890 : DagTree := DagTree.split p31_ent_886 2976753914108 p31_sub_889

private noncomputable def p31_sub_891 : DagTree := DagTree.split p31_sub_885 2976636473780 p31_sub_890

private noncomputable def p31_sub_892 : DagTree := DagTree.split p31_sub_882 2976619696252 p31_sub_891

noncomputable def p31_chunk_893 : DagTree := p31_sub_892

noncomputable def p31_node_894 : DagTree := DagTree.split p31_chunk_875 2976468713596 p31_chunk_893

noncomputable def p31_node_895 : DagTree := DagTree.split p31_node_857 2976435244780 p31_node_894

noncomputable def p31_node_896 : DagTree := DagTree.split p31_node_820 2809291780598 p31_node_895

noncomputable def p31_node_897 : DagTree := DagTree.split p31_node_747 2752247181556 p31_node_896

private noncomputable def p31_ent_898 : DagTree :=
  DagTree.entry 760278157084 1386387341507 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386391535811, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386391535811, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386655776963, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202626, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1386655776963, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052829, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1403567210691, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161180, opp0 := 1403567210691, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_899 : DagTree :=
  DagTree.entry 760278157140 1386387341451 2216475760672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760282351444, opp0 := 1386387345547, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760282351444, opp0 := 1386387345547, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1386391535755, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1386391535755, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1386655776907, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202626, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1386655776907, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052829, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1403567210635, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532480, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760278161236, opp0 := 1403567210635, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266435, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_900 : DagTree := DagTree.split p31_ent_898 2976753917756 p31_ent_899

private noncomputable def p31_ent_901 : DagTree :=
  DagTree.entry 760294934296 1386370564295 2216475760672 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386374758599, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386374758599, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386638999751, next0 := 2216744200224, footprint := 40, threats := ⟨3222011904, 4202626, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1386638999751, next0 := 2216744200224, footprint := 87, threats := ⟨206208774339, 4052829, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1403550433479, next0 := 2233655633952, footprint := 24, threats := ⟨51118080, 4202626, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760294938392, opp0 := 1403550433479, next0 := 2233655633952, footprint := 103, threats := ⟨209379668163, 4052829, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_902 : DagTree :=
  DagTree.entry 760362057756 1386303467523 2216475787360 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 1386307661827, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 4227072, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 760362057820, opp0 := 1386307661827, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_903 : DagTree := DagTree.split p31_ent_901 2976770694968 p31_ent_902

private noncomputable def p31_sub_904 : DagTree := DagTree.split p31_sub_900 2976753917812 p31_sub_903

private noncomputable def p31_ent_905 : DagTree :=
  DagTree.entry 760211046860 1403382673411 2233403982352 []

private noncomputable def p31_ent_906 : DagTree :=
  DagTree.entry 760211079388 1403382689795 2233404031264 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 1403382690051, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 4206848, 536576, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211144924, opp0 := 1403382690051, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 4048607, 262339, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403382755331, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 4272128, 536576, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403382755331, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 3983327, 262339, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403386884099, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 4293120, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 760211079644, opp0 := 1403386884099, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 3962335, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_907 : DagTree := DagTree.split p31_ent_905 2993615029212 p31_ent_906

private noncomputable def p31_ent_908 : DagTree :=
  DagTree.entry 893457277009 1237102153742 2200369692832 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 5), (4, .toTable 2)]

private noncomputable def p31_ent_909 : DagTree :=
  DagTree.entry 893461471313 1237102153870 2200373887264 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 893729906769, opp0 := 1237102219406, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 893729906769, opp0 := 1237102219406, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 893461536849, opp0 := 1237370589326, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 893461536849, opp0 := 1237370589326, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_910 : DagTree := DagTree.split p31_ent_908 3093826969841 p31_ent_909

private noncomputable def p31_sub_911 : DagTree := DagTree.split p31_sub_907 2993615110652 p31_sub_910

private noncomputable def p31_sub_912 : DagTree := DagTree.split p31_sub_904 2976837845116 p31_sub_911

noncomputable def p31_chunk_913 : DagTree := p31_sub_912

private noncomputable def p31_ent_914 : DagTree :=
  DagTree.entry 893461471313 1237102219278 2200373952672 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 893729906769, opp0 := 1237102219406, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 893729906769, opp0 := 1237102219406, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 893461471441, opp0 := 1237370654734, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 893461471441, opp0 := 1237370654734, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_915 : DagTree :=
  DagTree.entry 893457342545 1237370589198 2200638193824 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 893461536849, opp0 := 1237370589326, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 893461536849, opp0 := 1237370589326, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5)]

private noncomputable def p31_sub_916 : DagTree := DagTree.split p31_ent_914 3093835423985 p31_ent_915

private noncomputable def p31_ent_917 : DagTree :=
  DagTree.entry 894531018833 1237106348046 2201447628960 []

private noncomputable def p31_ent_918 : DagTree :=
  DagTree.entry 894531084369 1237374783502 2201716129952 []

private noncomputable def p31_sub_919 : DagTree := DagTree.split p31_ent_917 3095978647793 p31_ent_918

private noncomputable def p31_sub_920 : DagTree := DagTree.split p31_sub_916 3094095536369 p31_sub_919

private noncomputable def p31_ent_921 : DagTree :=
  DagTree.entry 895540265044 1268107968523 2233458495648 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 895540265300, opp0 := 1268107968651, next0 := 2233458496032, footprint := 20, threats := ⟨50343936, 33288, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 895540265300, opp0 := 1268107968651, next0 := 2233458496032, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4)]

private noncomputable def p31_ent_922 : DagTree :=
  DagTree.entry 895674482772 1268175077387 2233659822240 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 895674483028, opp0 := 1268175077515, next0 := 2233659822624, footprint := 20, threats := ⟨50343936, 33288, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 895674483028, opp0 := 1268175077515, next0 := 2233659822624, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 895674482900, opp0 := 1268443512843, next0 := 2233928257824, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 895674482900, opp0 := 1268443512843, next0 := 2233928257824, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_923 : DagTree := DagTree.split p31_ent_921 3128998760692 p31_ent_922

private noncomputable def p31_ent_924 : DagTree :=
  DagTree.entry 895859036184 1268258963527 2233928261792 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 1)]

private noncomputable def p31_ent_925 : DagTree :=
  DagTree.entry 895859036312 1268258971719 2233928270112 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_926 : DagTree :=
  DagTree.entry 895859036824 1268258971975 2233928270880 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_927 : DagTree := DagTree.split p31_ent_925 3129787306424 p31_ent_926

private noncomputable def p31_sub_928 : DagTree := DagTree.split p31_ent_924 3129787297976 p31_sub_927

private noncomputable def p31_sub_929 : DagTree := DagTree.split p31_sub_923 3129334305012 p31_sub_928

private noncomputable def p31_sub_930 : DagTree := DagTree.split p31_sub_920 3096247214321 p31_sub_929

noncomputable def p31_chunk_931 : DagTree := p31_sub_930

noncomputable def p31_node_932 : DagTree := DagTree.split p31_chunk_913 3093835358577 p31_chunk_931

private noncomputable def p31_ent_933 : DagTree :=
  DagTree.entry 912720134164 1250928099403 2233458495648 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 912720134420, opp0 := 1250928099531, next0 := 2233458496032, footprint := 20, threats := ⟨50343936, 33288, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 912720134420, opp0 := 1250928099531, next0 := 2233458496032, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4)]

private noncomputable def p31_ent_934 : DagTree :=
  DagTree.entry 912854351892 1250995208267 2233659822240 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 912854352148, opp0 := 1250995208395, next0 := 2233659822624, footprint := 20, threats := ⟨50343936, 33288, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 912854352148, opp0 := 1250995208395, next0 := 2233659822624, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 912854352020, opp0 := 1251263643723, next0 := 2233928257824, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 912854352020, opp0 := 1251263643723, next0 := 2233928257824, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_935 : DagTree := DagTree.split p31_ent_933 3146178629812 p31_ent_934

private noncomputable def p31_ent_936 : DagTree :=
  DagTree.entry 963148283924 1168233230347 2201191776352 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963152478228, opp0 := 1168233295883, next0 := 2201196036192, footprint := 18, threats := ⟨50331840, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 963152478228, opp0 := 1168233295883, next0 := 2201196036192, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963148349460, opp0 := 1168237424651, next0 := 2201196036192, footprint := 18, threats := ⟨50331840, 0, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 963148349460, opp0 := 1168237424651, next0 := 2201196036192, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2)]

private noncomputable def p31_ent_937 : DagTree :=
  DagTree.entry 963148284052 1168233230411 2201191776544 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963148349588, opp0 := 1168233230667, next0 := 2201191842336, footprint := 24, threats := ⟨51118080, 8513, 528448, 2097672⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 963148349588, opp0 := 1168233230667, next0 := 2201191842336, footprint := 103, threats := ⟨209379668163, 8246942, 270467, 4293648⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963148284308, opp0 := 1168233295947, next0 := 2201191842336, footprint := 24, threats := ⟨51118080, 8257, 528448, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 963148284308, opp0 := 1168233295947, next0 := 2201191842336, footprint := 103, threats := ⟨209379668163, 8247198, 270467, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963148284308, opp0 := 1168237424715, next0 := 2201195971104, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 963148284308, opp0 := 1168237424715, next0 := 2201195971104, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p31_sub_938 : DagTree := DagTree.split p31_ent_936 3164340060276 p31_ent_937

private noncomputable def p31_sub_939 : DagTree := DagTree.split p31_sub_935 3146514174132 p31_sub_938

private noncomputable def p31_ent_940 : DagTree :=
  DagTree.entry 963148349460 1170380713995 2203339325536 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 967443316756, opp0 := 1170384908299, next0 := 2207638487136, footprint := 18, threats := ⟨50331840, 0, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 967443316756, opp0 := 1170384908299, next0 := 2207638487136, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963152543764, opp0 := 1174675681291, next0 := 2207638487136, footprint := 18, threats := ⟨50331840, 0, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 963152543764, opp0 := 1174675681291, next0 := 2207638487136, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_941 : DagTree :=
  DagTree.entry 963148349588 1170380714059 2203339325728 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963152543892, opp0 := 1170380714315, next0 := 2203343520288, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 963152543892, opp0 := 1170380714315, next0 := 2203343520288, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963148349844, opp0 := 1170384908363, next0 := 2203343520288, footprint := 48, threats := ⟨3271557120, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 963148349844, opp0 := 1170384908363, next0 := 2203343520288, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 963148349844, opp0 := 1174675681355, next0 := 2207634293280, footprint := 24, threats := ⟨51118080, 24641, 528448, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 963148349844, opp0 := 1174675681355, next0 := 2207634293280, footprint := 103, threats := ⟨209379668163, 8230814, 270467, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_942 : DagTree := DagTree.split p31_ent_940 3166487674996 p31_ent_941

private noncomputable def p31_ent_943 : DagTree :=
  DagTree.entry 981489942612 1182628057099 2233928261792 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 1)]

private noncomputable def p31_ent_944 : DagTree :=
  DagTree.entry 981489942740 1182628065291 2233928270112 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_945 : DagTree :=
  DagTree.entry 981489943252 1182628065547 2233928270880 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_946 : DagTree := DagTree.split p31_ent_944 3215418212852 p31_ent_945

private noncomputable def p31_sub_947 : DagTree := DagTree.split p31_ent_943 3215418204404 p31_sub_946

private noncomputable def p31_sub_948 : DagTree := DagTree.split p31_sub_942 3166487675316 p31_sub_947

private noncomputable def p31_sub_949 : DagTree := DagTree.split p31_sub_939 3164340060596 p31_sub_948

noncomputable def p31_chunk_950 : DagTree := p31_sub_949

private noncomputable def p31_ent_951 : DagTree :=
  DagTree.entry 981754183764 1182363815947 2233928261792 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 1)]

private noncomputable def p31_ent_952 : DagTree :=
  DagTree.entry 981754183892 1182363824139 2233928270112 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_953 : DagTree := DagTree.split p31_ent_951 3215682445556 p31_ent_952

private noncomputable def p31_ent_954 : DagTree :=
  DagTree.entry 981754184404 1182363824395 2233928270880 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_955 : DagTree :=
  DagTree.entry 982559490132 1181558509579 2233928261792 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 1)]

private noncomputable def p31_sub_956 : DagTree := DagTree.split p31_ent_954 3215682455284 p31_ent_955

private noncomputable def p31_sub_957 : DagTree := DagTree.split p31_sub_953 3215682454004 p31_sub_956

private noncomputable def p31_ent_958 : DagTree :=
  DagTree.entry 982559490260 1181558517771 2233928270112 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 982559523028, opp0 := 1181558534155, next0 := 2233928319264, footprint := 6, threats := ⟨12480, 34312, 131, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 982559523028, opp0 := 1181558534155, next0 := 2233928319264, footprint := 121, threats := ⟨209430773763, 8221143, 798784, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_959 : DagTree :=
  DagTree.entry 982559490772 1181558518027 2233928270880 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 65)))]

private noncomputable def p31_sub_960 : DagTree := DagTree.split p31_ent_958 3216487760372 p31_ent_959

private noncomputable def p31_ent_961 : DagTree :=
  DagTree.entry 1168233038746 962078995525 2200122296352 [(4, .toTable 5), (5, .toTable 4)]

private noncomputable def p31_ent_962 : DagTree :=
  DagTree.entry 1168268091415 962291404808 2200369758304 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168272285719, opp0 := 962559840264, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1168272285719, opp0 := 962559840264, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p31_ent_963 : DagTree :=
  DagTree.entry 1168268091421 962291404802 2200369758304 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168272285725, opp0 := 962559840258, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1168272285725, opp0 := 962559840258, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p31_sub_964 : DagTree := DagTree.split p31_ent_962 3368637849719 p31_ent_963

private noncomputable def p31_sub_965 : DagTree := DagTree.split p31_ent_961 3368355335098 p31_sub_964

private noncomputable def p31_sub_966 : DagTree := DagTree.split p31_sub_960 3216487761652 p31_sub_965

private noncomputable def p31_sub_967 : DagTree := DagTree.split p31_sub_957 3216487751924 p31_sub_966

noncomputable def p31_chunk_968 : DagTree := p31_sub_967

noncomputable def p31_node_969 : DagTree := DagTree.split p31_chunk_950 3215418214132 p31_chunk_968

noncomputable def p31_node_970 : DagTree := DagTree.split p31_node_932 3129787307704 p31_node_969

private noncomputable def p31_ent_971 : DagTree :=
  DagTree.entry 1168268091421 962295533570 2200373887072 [(2, .toTable 1), (4, .toTable 2), (5, .toTable 1)]

private noncomputable def p31_ent_972 : DagTree :=
  DagTree.entry 1168268091479 962295599112 2200373952672 []

private noncomputable def p31_sub_973 : DagTree := DagTree.split p31_ent_971 3368641978493 p31_ent_972

private noncomputable def p31_ent_974 : DagTree :=
  DagTree.entry 1168268091485 962295599106 2200373952672 []

private noncomputable def p31_ent_975 : DagTree :=
  DagTree.entry 1168335187996 962228436995 2200373887072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168335253532, opp0 := 962228437059, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1168335253532, opp0 := 962228437059, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168335188060, opp0 := 962228502531, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1168335188060, opp0 := 962228502531, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168335188060, opp0 := 962496872451, next0 := 2200642322592, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1168335188060, opp0 := 962496872451, next0 := 2200642322592, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_976 : DagTree := DagTree.split p31_ent_974 3368642044157 p31_ent_975

private noncomputable def p31_sub_977 : DagTree := DagTree.split p31_sub_973 3368642044151 p31_sub_976

private noncomputable def p31_ent_978 : DagTree :=
  DagTree.entry 1168268091421 962559774722 2200638128224 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168272285725, opp0 := 962559840258, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1168272285725, opp0 := 962559840258, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toTable 1)]

private noncomputable def p31_ent_979 : DagTree :=
  DagTree.entry 1168268156957 962563969026 2200642388064 [(5, .toTable 1)]

private noncomputable def p31_sub_980 : DagTree := DagTree.split p31_ent_978 3368906219645 p31_ent_979

private noncomputable def p31_ent_981 : DagTree :=
  DagTree.entry 1168339378261 962492682250 2200642322592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168339443797, opp0 := 962492682378, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1168339443797, opp0 := 962492682378, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168339378389, opp0 := 962492747786, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1168339378389, opp0 := 962492747786, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_982 : DagTree :=
  DagTree.entry 1168249815962 963152737349 2201212815392 [(4, .toTable 5), (5, .toTable 4)]

private noncomputable def p31_ent_983 : DagTree :=
  DagTree.entry 1168268091415 963365081096 2201443434592 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p31_sub_984 : DagTree := DagTree.split p31_ent_982 3369462631354 p31_ent_983

private noncomputable def p31_sub_985 : DagTree := DagTree.split p31_ent_981 3368981700853 p31_sub_984

private noncomputable def p31_sub_986 : DagTree := DagTree.split p31_sub_980 3368910545021 p31_sub_985

private noncomputable def p31_sub_987 : DagTree := DagTree.split p31_sub_977 3368709075068 p31_sub_986

noncomputable def p31_chunk_988 : DagTree := p31_sub_987

private noncomputable def p31_ent_989 : DagTree :=
  DagTree.entry 1168268091419 963365081092 2201443434592 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p31_ent_990 : DagTree :=
  DagTree.entry 1168268091421 963365081090 2201443434592 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p31_sub_991 : DagTree := DagTree.split p31_ent_989 3369711526011 p31_ent_990

private noncomputable def p31_ent_992 : DagTree :=
  DagTree.entry 1168268091479 963365146632 2201443500192 []

private noncomputable def p31_ent_993 : DagTree :=
  DagTree.entry 1168268091483 963365146628 2201443500192 []

private noncomputable def p31_sub_994 : DagTree := DagTree.split p31_ent_992 3369711591671 p31_ent_993

private noncomputable def p31_sub_995 : DagTree := DagTree.split p31_sub_991 3369711526013 p31_sub_994

private noncomputable def p31_ent_996 : DagTree :=
  DagTree.entry 1168268091485 963365146626 2201443500192 []

private noncomputable def p31_ent_997 : DagTree :=
  DagTree.entry 1168268091479 963369275400 2201447628960 []

private noncomputable def p31_sub_998 : DagTree := DagTree.split p31_ent_996 3369711591677 p31_ent_997

private noncomputable def p31_ent_999 : DagTree :=
  DagTree.entry 1168268091483 963369275396 2201447628960 []

private noncomputable def p31_ent_1000 : DagTree :=
  DagTree.entry 1168268091485 963369275394 2201447628960 []

private noncomputable def p31_ent_1001 : DagTree :=
  DagTree.entry 1168268091479 963633516552 2201711870112 []

private noncomputable def p31_sub_1002 : DagTree := DagTree.split p31_ent_1000 3369715720445 p31_ent_1001

private noncomputable def p31_sub_1003 : DagTree := DagTree.split p31_ent_999 3369715720443 p31_sub_1002

private noncomputable def p31_sub_1004 : DagTree := DagTree.split p31_sub_998 3369715720439 p31_sub_1003

private noncomputable def p31_sub_1005 : DagTree := DagTree.split p31_sub_995 3369711591675 p31_sub_1004

noncomputable def p31_chunk_1006 : DagTree := p31_sub_1005

noncomputable def p31_node_1007 : DagTree := DagTree.split p31_chunk_988 3369711526007 p31_chunk_1006

private noncomputable def p31_ent_1008 : DagTree :=
  DagTree.entry 1168268091483 963633516548 2201711870112 []

private noncomputable def p31_ent_1009 : DagTree :=
  DagTree.entry 1168268091485 963633516546 2201711870112 []

private noncomputable def p31_sub_1010 : DagTree := DagTree.split p31_ent_1008 3369979961595 p31_ent_1009

private noncomputable def p31_ent_1011 : DagTree :=
  DagTree.entry 1168268157021 963637710850 2201716129952 []

private noncomputable def p31_ent_1012 : DagTree :=
  DagTree.entry 1169306780570 962095772741 2201212815392 [(4, .toTable 5)]

private noncomputable def p31_sub_1013 : DagTree := DagTree.split p31_ent_1011 3369984286973 p31_ent_1012

private noncomputable def p31_sub_1014 : DagTree := DagTree.split p31_sub_1010 3369979961597 p31_sub_1013

private noncomputable def p31_ent_1015 : DagTree :=
  DagTree.entry 1168283370394 965300220997 2203393853472 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1168417588122, opp0 := 965367329861, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 1168417588122, opp0 := 965367329861, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_ent_1016 : DagTree :=
  DagTree.entry 1168268091479 965512564744 2203590918304 []

private noncomputable def p31_sub_1017 : DagTree := DagTree.split p31_ent_1015 3371677223866 p31_ent_1016

private noncomputable def p31_ent_1018 : DagTree :=
  DagTree.entry 1168268091483 965512564740 2203590918304 []

private noncomputable def p31_ent_1019 : DagTree :=
  DagTree.entry 1168268091485 965512564738 2203590918304 []

private noncomputable def p31_ent_1020 : DagTree :=
  DagTree.entry 1169408925785 964371730438 2203590918304 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1169413120089, opp0 := 964371795974, next0 := 2203595178144, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1169413120089, opp0 := 964371795974, next0 := 2203595178144, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1173703893081, opp0 := 964375924742, next0 := 2207890079904, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1173703893081, opp0 := 964375924742, next0 := 2207890079904, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1169408991321, opp0 := 964640165894, next0 := 2203859419296, footprint := 40, threats := ⟨3222011904, 2134016, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1169408991321, opp0 := 964640165894, next0 := 2203859419296, footprint := 87, threats := ⟨206208774339, 6121439, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1169413120089, opp0 := 968666697734, next0 := 2207890079904, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1169413120089, opp0 := 968666697734, next0 := 2207890079904, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1021 : DagTree := DagTree.split p31_ent_1019 3371859009789 p31_ent_1020

private noncomputable def p31_sub_1022 : DagTree := DagTree.split p31_ent_1018 3371859009787 p31_sub_1021

private noncomputable def p31_sub_1023 : DagTree := DagTree.split p31_sub_1017 3371859009783 p31_sub_1022

private noncomputable def p31_sub_1024 : DagTree := DagTree.split p31_sub_1014 3370519595962 p31_sub_1023

noncomputable def p31_chunk_1025 : DagTree := p31_sub_1024

private noncomputable def p31_ent_1026 : DagTree :=
  DagTree.entry 1170397299610 963186291781 2203393853472 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5)]

private noncomputable def p31_ent_1027 : DagTree :=
  DagTree.entry 1171454264218 962129327173 2203393853472 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5)]

private noncomputable def p31_sub_1028 : DagTree := DagTree.split p31_ent_1026 3373791153082 p31_ent_1027

private noncomputable def p31_ent_1029 : DagTree :=
  DagTree.entry 1176873304986 969595188293 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_1030 : DagTree :=
  DagTree.entry 1178987234202 967481259077 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_1031 : DagTree := DagTree.split p31_ent_1029 3393152060346 p31_ent_1030

private noncomputable def p31_sub_1032 : DagTree := DagTree.split p31_sub_1028 3374848117690 p31_sub_1031

private noncomputable def p31_ent_1033 : DagTree :=
  DagTree.entry 1180044198810 966424294469 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_1034 : DagTree :=
  DagTree.entry 1238078070808 893420834887 2201309167776 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1240225554456, opp0 := 893425029191, next0 := 2203460845728, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1240225554456, opp0 := 893425029191, next0 := 2203460845728, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1238082265112, opp0 := 895568318535, next0 := 2203460845728, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1238082265112, opp0 := 895568318535, next0 := 2203460845728, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1035 : DagTree := DagTree.split p31_ent_1033 3396322954170 p31_ent_1034

private noncomputable def p31_ent_1036 : DagTree :=
  DagTree.entry 1238078070936 893555052615 2201443385632 [(1, .toTable 2)]

private noncomputable def p31_ent_1037 : DagTree :=
  DagTree.entry 1238078087320 893555052871 2201443402272 []

private noncomputable def p31_ent_1038 : DagTree :=
  DagTree.entry 1241286717526 905181708425 2216278688032 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1258466586710, opp0 := 905181773961, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1258466586710, opp0 := 905181773961, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1241286783062, opp0 := 922361577609, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1241286783062, opp0 := 922361577609, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1039 : DagTree := DagTree.split p31_ent_1037 3439521489592 p31_ent_1038

private noncomputable def p31_sub_1040 : DagTree := DagTree.split p31_ent_1036 3439521456568 p31_sub_1039

private noncomputable def p31_sub_1041 : DagTree := DagTree.split p31_sub_1035 3439387238584 p31_sub_1040

private noncomputable def p31_sub_1042 : DagTree := DagTree.split p31_sub_1032 3395265989562 p31_sub_1041

noncomputable def p31_chunk_1043 : DagTree := p31_sub_1042

noncomputable def p31_node_1044 : DagTree := DagTree.split p31_chunk_1025 3372999844089 p31_chunk_1043

noncomputable def p31_node_1045 : DagTree := DagTree.split p31_node_1007 3369979961591 p31_node_1044

noncomputable def p31_node_1046 : DagTree := DagTree.split p31_node_970 3368637849725 p31_node_1045

private noncomputable def p31_ent_1047 : DagTree :=
  DagTree.entry 1241286783060 905181708299 2216278753440 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1258466652244, opp0 := 905181708427, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1258466652244, opp0 := 905181708427, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1241286783188, opp0 := 922361577483, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1241286783188, opp0 := 922361577483, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1048 : DagTree :=
  DagTree.entry 1309966860444 827873820995 2207650943520 [(1, .toTable 3), (2, .toTable 1), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4)]

private noncomputable def p31_sub_1049 : DagTree := DagTree.split p31_ent_1047 3457565536500 p31_ent_1048

private noncomputable def p31_ent_1050 : DagTree :=
  DagTree.entry 1309966860956 827873825091 2207650948128 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1318556795548, opp0 := 827873826115, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 12353, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1318556795548, opp0 := 827873826115, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8243102, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1318556795548, opp0 := 827878019395, next0 := 2216245077024, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1318556795548, opp0 := 827878019395, next0 := 2216245077024, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toTable 2)]

private noncomputable def p31_ent_1051 : DagTree :=
  DagTree.entry 1309966860444 827878015043 2207655137568 [(1, .toTable 4), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966860700, opp0 := 827911569475, next0 := 2207688692256, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966860700, opp0 := 827911569475, next0 := 2207688692256, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p31_sub_1052 : DagTree := DagTree.split p31_ent_1050 3517617809084 p31_ent_1051

private noncomputable def p31_sub_1053 : DagTree := DagTree.split p31_sub_1049 3517617803964 p31_sub_1052

private noncomputable def p31_ent_1054 : DagTree :=
  DagTree.entry 1309966868636 827878019139 2207655149856 []

private noncomputable def p31_ent_1055 : DagTree :=
  DagTree.entry 1309971054748 827873821507 2207655138336 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1318560989340, opp0 := 827873825603, next0 := 2216245077024, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1318560989340, opp0 := 827873825603, next0 := 2216245077024, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p31_sub_1056 : DagTree := DagTree.split p31_ent_1054 3517622018492 p31_ent_1055

private noncomputable def p31_ent_1057 : DagTree :=
  DagTree.entry 1310000414876 827878015299 2207688692256 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p31_ent_1058 : DagTree :=
  DagTree.entry 1310000418972 827878015811 2207688696864 [(2, .toTable 4)]

private noncomputable def p31_sub_1059 : DagTree := DagTree.split p31_ent_1057 3517689107132 p31_ent_1058

private noncomputable def p31_sub_1060 : DagTree := DagTree.split p31_sub_1056 3517626193084 p31_sub_1059

private noncomputable def p31_sub_1061 : DagTree := DagTree.split p31_sub_1053 3517621998012 p31_sub_1060

noncomputable def p31_chunk_1062 : DagTree := p31_sub_1061

private noncomputable def p31_ent_1063 : DagTree :=
  DagTree.entry 1310000415388 827945124163 2207755801632 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310134633116, opp0 := 827945125187, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2130944, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1310134633116, opp0 := 827945125187, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6124511, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p31_ent_1064 : DagTree :=
  DagTree.entry 1310033969308 827907375427 2207751606816 [(5, .toTable 4)]

private noncomputable def p31_sub_1065 : DagTree := DagTree.split p31_ent_1063 3517756217020 p31_ent_1064

private noncomputable def p31_ent_1066 : DagTree :=
  DagTree.entry 1310038163612 827907375939 2207755801632 []

private noncomputable def p31_ent_1067 : DagTree :=
  DagTree.entry 1310067527836 827878024003 2207755813920 []

private noncomputable def p31_sub_1068 : DagTree := DagTree.split p31_ent_1066 3517793965244 p31_ent_1067

private noncomputable def p31_sub_1069 : DagTree := DagTree.split p31_sub_1065 3517785576124 p31_sub_1068

private noncomputable def p31_ent_1070 : DagTree :=
  DagTree.entry 1309966869148 836463759683 2216240890912 []

private noncomputable def p31_ent_1071 : DagTree :=
  DagTree.entry 1309966860700 836467949635 2216245072416 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1327146729884, opp0 := 836501504067, next0 := 2233458496032, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1327146729884, opp0 := 836501504067, next0 := 2233458496032, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310000415132, opp0 := 853647818819, next0 := 2233458496032, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1310000415132, opp0 := 853647818819, next0 := 2233458496032, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1072 : DagTree := DagTree.split p31_ent_1070 3526207760060 p31_ent_1071

private noncomputable def p31_ent_1073 : DagTree :=
  DagTree.entry 1309966861724 836467950147 2216245073952 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1327146730908, opp0 := 836501504579, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1327146730908, opp0 := 836501504579, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310000416156, opp0 := 853647819331, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1310000416156, opp0 := 853647819331, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1074 : DagTree :=
  DagTree.entry 1310000414876 836463755587 2216274432544 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_1075 : DagTree :=
  DagTree.entry 1310000415388 836467949891 2216278627360 [(1, .toTable 5), (4, .toTable 4), (5, .toTable 1)]

private noncomputable def p31_sub_1076 : DagTree := DagTree.split p31_ent_1074 3526274847420 p31_ent_1075

private noncomputable def p31_sub_1077 : DagTree := DagTree.split p31_ent_1073 3526211935676 p31_sub_1076

private noncomputable def p31_sub_1078 : DagTree := DagTree.split p31_sub_1072 3526211933116 p31_sub_1077

private noncomputable def p31_sub_1079 : DagTree := DagTree.split p31_sub_1069 3517823341756 p31_sub_1078

noncomputable def p31_chunk_1080 : DagTree := p31_sub_1079

noncomputable def p31_node_1081 : DagTree := DagTree.split p31_chunk_1062 3517689115836 p31_chunk_1080

private noncomputable def p31_ent_1082 : DagTree :=
  DagTree.entry 1310134632604 836530864451 2216475759136 [(3, .toTable 1)]

private noncomputable def p31_ent_1083 : DagTree :=
  DagTree.entry 1310134633116 836535058755 2216479953952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310134637212, opp0 := 836535059779, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1310134637212, opp0 := 836535059779, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310134634140, opp0 := 836803494211, next0 := 2216748390432, footprint := 36, threats := ⟨3221237760, 65536, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1310134634140, opp0 := 836803494211, next0 := 2216748390432, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310134634140, opp0 := 853714927939, next0 := 2233659824160, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1310134634140, opp0 := 853714927939, next0 := 2233659824160, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1084 : DagTree := DagTree.split p31_ent_1082 3526610391740 p31_ent_1083

private noncomputable def p31_ent_1085 : DagTree :=
  DagTree.entry 1310168187036 836497310019 2216475759136 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310168191132, opp0 := 836501504323, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1310168191132, opp0 := 836501504323, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1086 : DagTree :=
  DagTree.entry 1318590349980 828079341891 2216479953952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1318590354076, opp0 := 828079342915, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1318590354076, opp0 := 828079342915, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1318590351004, opp0 := 828347777347, next0 := 2216748390432, footprint := 36, threats := ⟨3221237760, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1318590351004, opp0 := 828347777347, next0 := 2216748390432, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1318590351004, opp0 := 845259211075, next0 := 2233659824160, footprint := 20, threats := ⟨50343936, 65536, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1318590351004, opp0 := 845259211075, next0 := 2233659824160, footprint := 107, threats := ⟨209380442307, 8189919, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1087 : DagTree := DagTree.split p31_ent_1085 3526643946172 p31_ent_1086

private noncomputable def p31_sub_1088 : DagTree := DagTree.split p31_sub_1084 3526614587068 p31_sub_1087

private noncomputable def p31_ent_1089 : DagTree :=
  DagTree.entry 1310000416412 853647819075 2233458497568 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310134634140, opp0 := 853714927939, next0 := 2233659824160, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1310134634140, opp0 := 853714927939, next0 := 2233659824160, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1090 : DagTree :=
  DagTree.entry 1310017200156 853631062019 2233458524256 [(2, .toTable 2), (4, .toTable 4)]

private noncomputable def p31_sub_1091 : DagTree := DagTree.split p31_ent_1089 3543458913980 p31_ent_1090

private noncomputable def p31_ent_1092 : DagTree :=
  DagTree.entry 1310017265692 853631094787 2233458622560 [(4, .toTable 4)]

private noncomputable def p31_ent_1093 : DagTree :=
  DagTree.entry 1310151417884 853698170883 2233659850848 []

private noncomputable def p31_ent_1094 : DagTree :=
  DagTree.entry 1310151483420 853698203651 2233659949152 []

private noncomputable def p31_sub_1095 : DagTree := DagTree.split p31_ent_1093 3543811268732 p31_ent_1094

private noncomputable def p31_sub_1096 : DagTree := DagTree.split p31_ent_1092 3543475888252 p31_sub_1095

private noncomputable def p31_sub_1097 : DagTree := DagTree.split p31_sub_1091 3543475724412 p31_sub_1096

private noncomputable def p31_sub_1098 : DagTree := DagTree.split p31_sub_1088 3535070303932 p31_sub_1097

noncomputable def p31_chunk_1099 : DagTree := p31_sub_1098

private noncomputable def p31_ent_1100 : DagTree :=
  DagTree.entry 1310134632668 853983363075 2233928257824 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310134633180, opp0 := 853983363331, next0 := 2233928258592, footprint := 6, threats := ⟨12480, 66560, 131, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1310134633180, opp0 := 853983363331, next0 := 2233928258592, footprint := 121, threats := ⟨209430773763, 8188895, 798784, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1101 : DagTree :=
  DagTree.entry 1327180284572 836467950915 2233458497568 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1327314502300, opp0 := 836535059779, next0 := 2233659824160, footprint := 20, threats := ⟨50343936, 2130944, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1327314502300, opp0 := 836535059779, next0 := 2233659824160, footprint := 107, threats := ⟨209380442307, 6124511, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1102 : DagTree := DagTree.split p31_ent_1100 3544062890492 p31_ent_1101

private noncomputable def p31_ent_1103 : DagTree :=
  DagTree.entry 1374529781846 756302217225 2200642261152 [(1, .toTable 1), (5, .toTable 5)]

private noncomputable def p31_ent_1104 : DagTree :=
  DagTree.entry 1374529782102 756302217353 2200642261536 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376677265750, opp0 := 757375959177, next0 := 2203863487008, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1376677265750, opp0 := 757375959177, next0 := 2203863487008, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1105 : DagTree := DagTree.split p31_ent_1103 3575172042998 p31_ent_1104

private noncomputable def p31_sub_1106 : DagTree := DagTree.split p31_sub_1102 3560638782140 p31_sub_1105

private noncomputable def p31_ent_1107 : DagTree :=
  DagTree.entry 1374529783126 756302217865 2200642263072 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376677266774, opp0 := 757375959689, next0 := 2203863488544, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1376677266774, opp0 := 757375959689, next0 := 2203863488544, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1108 : DagTree :=
  DagTree.entry 1374794022998 756037976073 2200642261152 [(1, .toTable 1), (5, .toTable 5)]

private noncomputable def p31_sub_1109 : DagTree := DagTree.split p31_ent_1107 3575172046198 p31_ent_1108

private noncomputable def p31_ent_1110 : DagTree :=
  DagTree.entry 1374794023254 756037976201 2200642261536 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376941506902, opp0 := 757111718025, next0 := 2203863487008, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1376941506902, opp0 := 757111718025, next0 := 2203863487008, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1111 : DagTree :=
  DagTree.entry 1374794024278 756037976713 2200642263072 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376941507926, opp0 := 757111718537, next0 := 2203863488544, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1376941507926, opp0 := 757111718537, next0 := 2203863488544, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1112 : DagTree :=
  DagTree.entry 1374577492698 757328261381 2201716016160 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376724976346, opp0 := 757328262405, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1376724976346, opp0 := 757328262405, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1374577493722, opp0 := 759475745029, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1374577493722, opp0 := 759475745029, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1113 : DagTree := DagTree.split p31_ent_1111 3575436287350 p31_ent_1112

private noncomputable def p31_sub_1114 : DagTree := DagTree.split p31_ent_1110 3575436284790 p31_sub_1113

private noncomputable def p31_sub_1115 : DagTree := DagTree.split p31_sub_1109 3575436284150 p31_sub_1114

private noncomputable def p31_sub_1116 : DagTree := DagTree.split p31_sub_1106 3575172043638 p31_sub_1115

noncomputable def p31_chunk_1117 : DagTree := p31_sub_1116

noncomputable def p31_node_1118 : DagTree := DagTree.split p31_chunk_1099 3543811432572 p31_chunk_1117

noncomputable def p31_node_1119 : DagTree := DagTree.split p31_node_1081 3526279042748 p31_node_1118

private noncomputable def p31_ent_1120 : DagTree :=
  DagTree.entry 1375465198746 755937354565 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_ent_1121 : DagTree :=
  DagTree.entry 1375651242008 755986075719 2201447579808 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1377798725656, opp0 := 756254511175, next0 := 2203863498912, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1377798725656, opp0 := 756254511175, next0 := 2203863498912, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1375919677464, opp0 := 758133559367, next0 := 2203863498912, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1375919677464, opp0 := 758133559367, next0 := 2203863498912, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1122 : DagTree := DagTree.split p31_ent_1120 3576678014138 p31_ent_1121

private noncomputable def p31_ent_1123 : DagTree :=
  DagTree.entry 1374447476956 759605760259 2203863499296 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1374447477980, opp0 := 759605760771, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1374447477980, opp0 := 759605760771, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_1124 : DagTree :=
  DagTree.entry 1374447509724 759605776643 2203863548448 []

private noncomputable def p31_sub_1125 : DagTree := DagTree.split p31_ent_1123 3578310976252 p31_ent_1124

private noncomputable def p31_sub_1126 : DagTree := DagTree.split p31_sub_1122 3577098821816 p31_sub_1125

private noncomputable def p31_ent_1127 : DagTree :=
  DagTree.entry 1375521218584 758263582727 2203595063392 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1375789654040, opp0 := 758263582791, next0 := 2203863498912, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1375789654040, opp0 := 758263582791, next0 := 2203863498912, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1375521218648, opp0 := 758532018183, next0 := 2203863498912, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1375521218648, opp0 := 758532018183, next0 := 2203863498912, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p31_ent_1128 : DagTree :=
  DagTree.entry 1376677265494 757375959049 2203863486624 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376677265750, opp0 := 757375959177, next0 := 2203863487008, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1376677265750, opp0 := 757375959177, next0 := 2203863487008, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376677265622, opp0 := 761670926345, next0 := 2208158454048, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1376677265622, opp0 := 761670926345, next0 := 2208158454048, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1129 : DagTree := DagTree.split p31_ent_1127 3579116281976 p31_ent_1128

private noncomputable def p31_ent_1130 : DagTree :=
  DagTree.entry 1376941506646 757111717897 2203863486624 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376941506902, opp0 := 757111718025, next0 := 2203863487008, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1376941506902, opp0 := 757111718025, next0 := 2203863487008, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1376941506774, opp0 := 761406685193, next0 := 2208158454048, footprint := 6, threats := ⟨12480, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1376941506774, opp0 := 761406685193, next0 := 2208158454048, footprint := 121, threats := ⟨209430773763, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1131 : DagTree :=
  DagTree.entry 1377612682394 755970908997 2203393853472 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5)]

private noncomputable def p31_ent_1132 : DagTree :=
  DagTree.entry 1386202616986 760265876293 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_1133 : DagTree := DagTree.split p31_ent_1131 3581006535866 p31_ent_1132

private noncomputable def p31_sub_1134 : DagTree := DagTree.split p31_ent_1130 3580804993270 p31_sub_1133

private noncomputable def p31_sub_1135 : DagTree := DagTree.split p31_sub_1129 3580540752118 p31_sub_1134

private noncomputable def p31_sub_1136 : DagTree := DagTree.split p31_sub_1126 3578311058172 p31_sub_1135

noncomputable def p31_chunk_1137 : DagTree := p31_sub_1136

private noncomputable def p31_ent_1138 : DagTree :=
  DagTree.entry 1383014379734 780627689481 2233452331296 [(1, .toTable 1), (3, .toTable 4)]

private noncomputable def p31_ent_1139 : DagTree :=
  DagTree.entry 1383014380246 780627689737 2233452332064 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_1140 : DagTree := DagTree.split p31_ent_1138 3616466711030 p31_ent_1139

private noncomputable def p31_ent_1141 : DagTree :=
  DagTree.entry 1383081488598 780629786633 2233521537312 [(4, .toTable 3)]

private noncomputable def p31_ent_1142 : DagTree :=
  DagTree.entry 1383085682902 780764004361 2233659949344 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_sub_1143 : DagTree := DagTree.split p31_ent_1141 3616603025910 p31_ent_1142

private noncomputable def p31_sub_1144 : DagTree := DagTree.split p31_sub_1140 3616466712310 p31_sub_1143

private noncomputable def p31_ent_1145 : DagTree :=
  DagTree.entry 1511999677082 619906076997 2201716016160 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1514147160730, opp0 := 619906078021, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1514147160730, opp0 := 619906078021, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1511999678106, opp0 := 622053560645, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1511999678106, opp0 := 622053560645, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1146 : DagTree :=
  DagTree.entry 1512908292120 618477481991 2201196036192 [(1, .toTable 1), (5, .toTable 4)]

private noncomputable def p31_sub_1147 : DagTree := DagTree.split p31_ent_1145 3713715693242 p31_ent_1146

private noncomputable def p31_ent_1148 : DagTree :=
  DagTree.entry 1512908292248 618477482055 2201196036384 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1512908292504, opp0 := 620624965703, next0 := 2203343520288, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 1512908292504, opp0 := 620624965703, next0 := 2203343520288, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1149 : DagTree :=
  DagTree.entry 1512925069336 620624965639 2203360297056 [(4, .toTable 4)]

private noncomputable def p31_ent_1150 : DagTree :=
  DagTree.entry 1512992178200 620658520071 2203460960352 []

private noncomputable def p31_sub_1151 : DagTree := DagTree.split p31_ent_1149 3716285366392 p31_ent_1150

private noncomputable def p31_sub_1152 : DagTree := DagTree.split p31_ent_1148 3714104328632 p31_sub_1151

private noncomputable def p31_sub_1153 : DagTree := DagTree.split p31_sub_1147 3714104328312 p31_sub_1152

private noncomputable def p31_sub_1154 : DagTree := DagTree.split p31_sub_1144 3616745632246 p31_sub_1153

noncomputable def p31_chunk_1155 : DagTree := p31_sub_1154

noncomputable def p31_node_1156 : DagTree := DagTree.split p31_chunk_1137 3602481372346 p31_chunk_1155

private noncomputable def p31_ent_1157 : DagTree :=
  DagTree.entry 1515235582488 618811364807 2203857209376 [(3, .toTable 2), (5, .toTable 5)]

private noncomputable def p31_ent_1158 : DagTree :=
  DagTree.entry 1515235598872 618813461959 2203859322912 [(2, .toTable 3)]

private noncomputable def p31_sub_1159 : DagTree := DagTree.split p31_ent_1157 3719092791864 p31_ent_1158

private noncomputable def p31_ent_1160 : DagTree :=
  DagTree.entry 1515239793176 618813494727 2203863549984 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p31_ent_1161 : DagTree :=
  DagTree.entry 1523825517080 623106332103 2216742111264 [(5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_1162 : DagTree := DagTree.split p31_ent_1160 3719103343160 p31_ent_1161

private noncomputable def p31_sub_1163 : DagTree := DagTree.split p31_sub_1159 3719094921784 p31_sub_1162

private noncomputable def p31_ent_1164 : DagTree :=
  DagTree.entry 1649403543643 481160081540 2200373887264 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649671979099, opp0 := 481160147076, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1649671979099, opp0 := 481160147076, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649403609179, opp0 := 481428516996, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1649403609179, opp0 := 481428516996, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_ent_1165 : DagTree :=
  DagTree.entry 1649403543643 481160146948 2200373952672 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649671979099, opp0 := 481160147076, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1649671979099, opp0 := 481160147076, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1651551027291, opp0 := 482233888772, next0 := 2203595178144, footprint := 48, threats := ⟨3271557120, 65536, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1651551027291, opp0 := 482233888772, next0 := 2203595178144, footprint := 79, threats := ⟨206159229123, 8189919, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1166 : DagTree := DagTree.split p31_ent_1164 3849777430907 p31_ent_1165

private noncomputable def p31_ent_1167 : DagTree :=
  DagTree.entry 1649403543643 481428516868 2200642322592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649403609179, opp0 := 481428516996, next0 := 2200642388256, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1649403609179, opp0 := 481428516996, next0 := 2200642388256, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1651551027291, opp0 := 482502258692, next0 := 2203863548064, footprint := 36, threats := ⟨3221237760, 65536, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1651551027291, opp0 := 482502258692, next0 := 2203863548064, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1168 : DagTree :=
  DagTree.entry 1649403543771 481428582404 2200642388256 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1651551027419, opp0 := 482502324228, next0 := 2203863613728, footprint := 34, threats := ⟨3221225664, 66560, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1651551027419, opp0 := 482502324228, next0 := 2203863613728, footprint := 93, threats := ⟨206209560579, 8188895, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1169 : DagTree :=
  DagTree.entry 1650343040218 481059513093 2201212815392 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p31_sub_1170 : DagTree := DagTree.split p31_ent_1168 3850045932027 p31_ent_1169

private noncomputable def p31_sub_1171 : DagTree := DagTree.split p31_ent_1167 3850045866235 p31_sub_1170

private noncomputable def p31_sub_1172 : DagTree := DagTree.split p31_sub_1166 3849777496315 p31_sub_1171

private noncomputable def p31_sub_1173 : DagTree := DagTree.split p31_sub_1163 3740567628344 p31_sub_1172

noncomputable def p31_chunk_1174 : DagTree := p31_sub_1173

private noncomputable def p31_ent_1175 : DagTree :=
  DagTree.entry 1651551027291 482233823364 2203595112736 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1651551027547, opp0 := 482233888900, next0 := 2203595178528, footprint := 48, threats := ⟨3271557120, 65536, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1651551027547, opp0 := 482233888900, next0 := 2203595178528, footprint := 79, threats := ⟨206159229123, 8189919, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1651551027547, opp0 := 482502258820, next0 := 2203863548448, footprint := 36, threats := ⟨3221237760, 65536, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1651551027547, opp0 := 482502258820, next0 := 2203863548448, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.safePairs 130)))]

private noncomputable def p31_ent_1176 : DagTree :=
  DagTree.entry 1652490523866 481093067525 2203393853472 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1652624741594, opp0 := 481160176389, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 98816, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1652624741594, opp0 := 481160176389, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 8156639, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5)]

private noncomputable def p31_sub_1177 : DagTree := DagTree.split p31_ent_1175 3855146140027 p31_ent_1176

private noncomputable def p31_ent_1178 : DagTree :=
  DagTree.entry 1661080458458 485388034821 2216278755360 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p31_ent_1179 : DagTree :=
  DagTree.entry 1859722706972 286691258371 2216224227424 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1876902576156, opp0 := 286695452675, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 1024, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1876902576156, opp0 := 286695452675, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8254431, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726901276, opp0 := 303871127555, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 0, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1859726901276, opp0 := 303871127555, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1180 : DagTree := DagTree.split p31_ent_1178 3877359213818 p31_ent_1179

private noncomputable def p31_sub_1181 : DagTree := DagTree.split p31_sub_1177 3855884377338 p31_sub_1180

private noncomputable def p31_ent_1182 : DagTree :=
  DagTree.entry 1859722707100 286691258435 2216224227616 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726901404, opp0 := 286691258691, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1859726901404, opp0 := 286691258691, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 286695452739, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 65536, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 286695452739, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8189919, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303871127619, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 77889, 12352, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303871127619, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 8177566, 786563, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1183 : DagTree :=
  DagTree.entry 1859722706972 286695387139 2216228356192 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1876902576156, opp0 := 286695452675, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 1024, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1876902576156, opp0 := 286695452675, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8254431, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722772508, opp0 := 303875256323, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1859722772508, opp0 := 303875256323, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1184 : DagTree := DagTree.split p31_ent_1182 4075946934716 p31_ent_1183

private noncomputable def p31_ent_1185 : DagTree :=
  DagTree.entry 1859722707100 286695387203 2216228356384 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722772636, opp0 := 286695387459, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1859722772636, opp0 := 286695387459, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 286695452739, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 65536, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 286695452739, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 8189919, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303875256387, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 98816, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303875256387, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 8156639, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1186 : DagTree :=
  DagTree.entry 1859722706972 303871062019 2233404031072 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859726901276, opp0 := 303871127555, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 0, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1859726901276, opp0 := 303871127555, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722772508, opp0 := 303875256323, next0 := 2233408290912, footprint := 18, threats := ⟨50331840, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1859722772508, opp0 := 303875256323, next0 := 2233408290912, footprint := 109, threats := ⟨209380454403, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_ent_1187 : DagTree :=
  DagTree.entry 1859722707100 303871062083 2233404031264 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722772636, opp0 := 303871062339, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 12609, 12352, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1859722772636, opp0 := 303871062339, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 8242846, 786563, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303871127619, next0 := 2233404097056, footprint := 24, threats := ⟨51118080, 77889, 12352, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303871127619, next0 := 2233404097056, footprint := 103, threats := ⟨209379668163, 8177566, 786563, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303875256387, next0 := 2233408225824, footprint := 20, threats := ⟨50343936, 98816, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1859722707356, opp0 := 303875256387, next0 := 2233408225824, footprint := 107, threats := ⟨209380442307, 8156639, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p31_sub_1188 : DagTree := DagTree.split p31_ent_1186 4093126738044 p31_ent_1187

private noncomputable def p31_sub_1189 : DagTree := DagTree.split p31_ent_1185 4075951063484 p31_sub_1188

private noncomputable def p31_sub_1190 : DagTree := DagTree.split p31_sub_1184 4075951063164 p31_sub_1189

private noncomputable def p31_sub_1191 : DagTree := DagTree.split p31_sub_1181 4075946934396 p31_sub_1190

noncomputable def p31_chunk_1192 : DagTree := p31_sub_1191

noncomputable def p31_node_1193 : DagTree := DagTree.split p31_chunk_1174 3851555855610 p31_chunk_1192

noncomputable def p31_node_1194 : DagTree := DagTree.split p31_node_1156 3716453138552 p31_node_1193

noncomputable def p31_node_1195 : DagTree := DagTree.split p31_node_1119 3576293508858 p31_node_1194

noncomputable def p31_node_1196 : DagTree := DagTree.split p31_node_1046 3457565405558 p31_node_1195

noncomputable def p31_node_1197 : DagTree := DagTree.split p31_node_897 2976753917308 p31_node_1196

noncomputable def p31_node_1198 : DagTree := DagTree.split p31_node_598 2750060171766 p31_node_1197

noncomputable def part_31 : DagTree := p31_node_1198

end LeanC4PL.Exports.B7x5Draw1
