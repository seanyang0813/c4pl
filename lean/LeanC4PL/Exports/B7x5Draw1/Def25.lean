import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p25_ent_0 : DagTree :=
  DagTree.entry 210455232540 278122201091 558387695712 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278122205187, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 2097152, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045167132, opp0 := 278122205187, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 6158303, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p25_ent_1 : DagTree :=
  DagTree.entry 210455232668 278122201155 558387695904 [(1, .toTable 1), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232924, opp0 := 278155755587, next0 := 558421250592, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232924, opp0 := 278155755587, next0 := 558421250592, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p25_sub_2 : DagTree := DagTree.split p25_ent_0 768842928252 p25_ent_1

private noncomputable def p25_ent_3 : DagTree :=
  DagTree.entry 210455232716 278122201107 558387695904 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 278155755539, next0 := 558421250592, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 278155755539, next0 := 558421250592, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_4 : DagTree :=
  DagTree.entry 210455232724 278122201099 558387695904 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_sub_5 : DagTree := DagTree.split p25_ent_3 768842928620 p25_ent_4

private noncomputable def p25_sub_6 : DagTree := DagTree.split p25_sub_2 768842928572 p25_sub_5

private noncomputable def p25_ent_7 : DagTree :=
  DagTree.entry 210455233180 278122201411 558387696672 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167772, opp0 := 278122202435, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167772, opp0 := 278122202435, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167772, opp0 := 278122205507, next0 := 566977635360, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045167772, opp0 := 278122205507, next0 := 566977635360, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_8 : DagTree :=
  DagTree.entry 210455233236 278122201355 558387696672 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167828, opp0 := 278122202379, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045167828, opp0 := 278122202379, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167828, opp0 := 278122205451, next0 := 566977635360, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045167828, opp0 := 278122205451, next0 := 566977635360, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_9 : DagTree := DagTree.split p25_ent_7 768842929852 p25_ent_8

private noncomputable def p25_ent_10 : DagTree :=
  DagTree.entry 210455232972 278122205203 558387700256 []

private noncomputable def p25_ent_11 : DagTree :=
  DagTree.entry 210455236812 278122201363 558387700256 [(1, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p25_sub_12 : DagTree := DagTree.split p25_ent_10 768842933228 p25_ent_11

private noncomputable def p25_sub_13 : DagTree := DagTree.split p25_sub_9 768842929908 p25_sub_12

private noncomputable def p25_sub_14 : DagTree := DagTree.split p25_sub_6 768842928628 p25_sub_13

noncomputable def p25_chunk_15 : DagTree := p25_sub_14

private noncomputable def p25_ent_16 : DagTree :=
  DagTree.entry 210455240860 278122205251 558387708192 []

private noncomputable def p25_ent_17 : DagTree :=
  DagTree.entry 210459426840 278118006791 558387695712 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361432, opp0 := 278118010887, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049361432, opp0 := 278118010887, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 1)]

private noncomputable def p25_sub_18 : DagTree := DagTree.split p25_ent_16 768842949052 p25_ent_17

private noncomputable def p25_ent_19 : DagTree :=
  DagTree.entry 210459426968 278118006855 558387695904 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361560, opp0 := 278118010951, next0 := 566977634592, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049361560, opp0 := 278118010951, next0 := 566977634592, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_20 : DagTree :=
  DagTree.entry 210459427016 278118006807 558387695904 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361608, opp0 := 278118010903, next0 := 566977634592, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219049361608, opp0 := 278118010903, next0 := 566977634592, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_21 : DagTree := DagTree.split p25_ent_19 768847122872 p25_ent_20

private noncomputable def p25_sub_22 : DagTree := DagTree.split p25_sub_18 768847122552 p25_sub_21

private noncomputable def p25_ent_23 : DagTree :=
  DagTree.entry 210455232540 278151561219 558417055840 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 4), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_24 : DagTree :=
  DagTree.entry 210455232716 278151561235 558417056032 [(1, .toTable 4), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 278155755539, next0 := 558421250592, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 278155755539, next0 := 558421250592, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_sub_25 : DagTree := DagTree.split p25_ent_23 768872288380 p25_ent_24

private noncomputable def p25_ent_26 : DagTree :=
  DagTree.entry 210455232724 278151561227 558417056032 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_ent_27 : DagTree :=
  DagTree.entry 210455233364 278151561355 558417056800 [(1, .toTable 4), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 4), (4, .toTable 4), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_28 : DagTree :=
  DagTree.entry 210455233428 278151561291 558417056800 [(1, .toTable 4)]

private noncomputable def p25_sub_29 : DagTree := DagTree.split p25_ent_27 768872290164 p25_ent_28

private noncomputable def p25_sub_30 : DagTree := DagTree.split p25_ent_26 768872288756 p25_sub_29

private noncomputable def p25_sub_31 : DagTree := DagTree.split p25_sub_25 768872288748 p25_sub_30

private noncomputable def p25_sub_32 : DagTree := DagTree.split p25_sub_22 768847122920 p25_sub_31

noncomputable def p25_chunk_33 : DagTree := p25_sub_32

noncomputable def p25_node_34 : DagTree := DagTree.split p25_chunk_15 768842937068 p25_chunk_33

private noncomputable def p25_ent_35 : DagTree :=
  DagTree.entry 210455232972 278151565331 558417060384 []

private noncomputable def p25_ent_36 : DagTree :=
  DagTree.entry 210455237972 278151561867 558417061920 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172564, opp0 := 278155756171, next0 := 567011190816, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219045172564, opp0 := 278155756171, next0 := 567011190816, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589455700, opp0 := 278218670731, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2105474, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210589455700, opp0 := 278218670731, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6149981, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_37 : DagTree := DagTree.split p25_ent_35 768872293356 p25_ent_36

private noncomputable def p25_ent_38 : DagTree :=
  DagTree.entry 210455238172 278151561667 558417061920 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 278155755971, next0 := 567011190816, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219045172764, opp0 := 278155755971, next0 := 567011190816, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589455900, opp0 := 278218670531, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2105474, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210589455900, opp0 := 278218670531, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6149981, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_39 : DagTree :=
  DagTree.entry 210455238292 278151561547 558417061920 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172884, opp0 := 278155755851, next0 := 567011190816, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219045172884, opp0 := 278155755851, next0 := 567011190816, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589456020, opp0 := 278218670411, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2105344, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210589456020, opp0 := 278218670411, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6150111, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p25_sub_40 : DagTree := DagTree.split p25_ent_38 768872300092 p25_ent_39

private noncomputable def p25_sub_41 : DagTree := DagTree.split p25_sub_37 768872299892 p25_sub_40

private noncomputable def p25_ent_42 : DagTree :=
  DagTree.entry 210455234204 278155755843 558421252128 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 278155759939, next0 := 567011190816, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 278155759939, next0 := 567011190816, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589451932, opp0 := 278222864707, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210589451932, opp0 := 278222864707, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_ent_43 : DagTree :=
  DagTree.entry 210455234260 278155755787 558421252128 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168852, opp0 := 278155759883, next0 := 567011190816, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 219045168852, opp0 := 278155759883, next0 := 567011190816, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589451988, opp0 := 278222864651, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210589451988, opp0 := 278222864651, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_sub_44 : DagTree := DagTree.split p25_ent_42 768876486332 p25_ent_43

private noncomputable def p25_ent_45 : DagTree :=
  DagTree.entry 210455245004 278155755795 558421262880 [(1, .toTable 4), (2, .toTable 2), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_ent_46 : DagTree :=
  DagTree.entry 210455277772 278155772179 558421312032 [(1, .toTable 4), (2, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_ent_47 : DagTree :=
  DagTree.entry 210459426904 278151561223 558421250208 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p25_sub_48 : DagTree := DagTree.split p25_ent_46 768876589804 p25_ent_47

private noncomputable def p25_sub_49 : DagTree := DagTree.split p25_ent_45 768876507884 p25_sub_48

private noncomputable def p25_sub_50 : DagTree := DagTree.split p25_sub_44 768876486388 p25_sub_49

private noncomputable def p25_sub_51 : DagTree := DagTree.split p25_sub_41 768872300212 p25_sub_50

noncomputable def p25_chunk_52 : DagTree := p25_sub_51

private noncomputable def p25_ent_53 : DagTree :=
  DagTree.entry 210488787156 278122205195 558421254432 []

private noncomputable def p25_ent_54 : DagTree :=
  DagTree.entry 210488791244 278122201875 558421255200 []

private noncomputable def p25_sub_55 : DagTree := DagTree.split p25_ent_53 768910041588 p25_ent_54

private noncomputable def p25_ent_56 : DagTree :=
  DagTree.entry 210488791244 278122209555 558421262880 [(6, .toTable 4)]

private noncomputable def p25_ent_57 : DagTree :=
  DagTree.entry 210522341404 278151561283 558484164768 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278151565379, next0 := 558618386592, footprint := 24, threats := ⟨51118080, 2109635, 4160, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278151565379, next0 := 558618386592, footprint := 103, threats := ⟨209379668163, 6145820, 794755, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155755587, next0 := 558622576800, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155755587, next0 := 558622576800, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_58 : DagTree := DagTree.split p25_ent_56 768910054124 p25_ent_57

private noncomputable def p25_sub_59 : DagTree := DagTree.split p25_sub_55 768910046444 p25_sub_58

private noncomputable def p25_ent_60 : DagTree :=
  DagTree.entry 210522341580 278151561491 558484165152 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559308, opp0 := 278151565587, next0 := 558618386976, footprint := 24, threats := ⟨51118080, 2109440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559308, opp0 := 278151565587, next0 := 558618386976, footprint := 103, threats := ⟨209379668163, 6146015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559308, opp0 := 278155755795, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130432, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559308, opp0 := 278155755795, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125023, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p25_ent_61 : DagTree :=
  DagTree.entry 210522341588 278151561483 558484165152 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278151565579, next0 := 558618386976, footprint := 24, threats := ⟨51118080, 2109440, 4096, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278151565579, next0 := 558618386976, footprint := 103, threats := ⟨209379668163, 6146015, 794819, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155755787, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130440, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155755787, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125015, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p25_sub_62 : DagTree := DagTree.split p25_ent_60 769006506732 p25_ent_61

private noncomputable def p25_ent_63 : DagTree :=
  DagTree.entry 210522341660 278151561411 558484165152 [(1, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559388, opp0 := 278155755715, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559388, opp0 := 278155755715, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_ent_64 : DagTree :=
  DagTree.entry 210522342228 278151562379 558484166688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278151566475, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2109570, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278151566475, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6145885, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278155756683, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130944, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278155756683, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6124511, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_65 : DagTree :=
  DagTree.entry 210522342292 278151562315 558484166688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560020, opp0 := 278151566411, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2109505, 4160, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560020, opp0 := 278151566411, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6145950, 794755, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560020, opp0 := 278155756619, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130944, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560020, opp0 := 278155756619, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6124511, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_sub_66 : DagTree := DagTree.split p25_ent_64 769006508916 p25_ent_65

private noncomputable def p25_sub_67 : DagTree := DagTree.split p25_ent_63 769006506812 p25_sub_66

private noncomputable def p25_sub_68 : DagTree := DagTree.split p25_sub_62 769006506740 p25_sub_67

private noncomputable def p25_sub_69 : DagTree := DagTree.split p25_sub_59 769006506172 p25_sub_68

noncomputable def p25_chunk_70 : DagTree := p25_sub_69

noncomputable def p25_node_71 : DagTree := DagTree.split p25_chunk_52 768880677112 p25_chunk_70

noncomputable def p25_node_72 : DagTree := DagTree.split p25_node_34 768872290228 p25_node_71

private noncomputable def p25_ent_73 : DagTree :=
  DagTree.entry 210522342604 278151562003 558484166688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560332, opp0 := 278151566099, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2109440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560332, opp0 := 278151566099, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6146015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560332, opp0 := 278155756307, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130432, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560332, opp0 := 278155756307, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125023, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p25_ent_74 : DagTree :=
  DagTree.entry 210522342612 278151561995 558484166688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560340, opp0 := 278151566091, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2109440, 4096, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560340, opp0 := 278151566091, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 6146015, 794819, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560340, opp0 := 278155756299, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130440, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560340, opp0 := 278155756299, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125015, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p25_sub_75 : DagTree := DagTree.split p25_ent_73 769006509292 p25_ent_74

private noncomputable def p25_ent_76 : DagTree :=
  DagTree.entry 210522341404 278151565315 558484168800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278151565379, next0 := 558618386592, footprint := 24, threats := ⟨51118080, 2109635, 4160, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278151565379, next0 := 558618386592, footprint := 103, threats := ⟨209379668163, 6145820, 794755, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155759619, next0 := 558622580832, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155759619, next0 := 558622580832, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_ent_77 : DagTree :=
  DagTree.entry 210522341588 278151565323 558484168992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278151565579, next0 := 558618386976, footprint := 24, threats := ⟨51118080, 2109440, 4096, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278151565579, next0 := 558618386976, footprint := 103, threats := ⟨209379668163, 6146015, 794819, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155759627, next0 := 558622581024, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155759627, next0 := 558622581024, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_sub_78 : DagTree := DagTree.split p25_ent_76 769006510204 p25_ent_77

private noncomputable def p25_sub_79 : DagTree := DagTree.split p25_sub_75 769006509300 p25_sub_78

private noncomputable def p25_ent_80 : DagTree :=
  DagTree.entry 210522345756 278151561923 558484169760 []

private noncomputable def p25_ent_81 : DagTree :=
  DagTree.entry 210522341404 278155755523 558488359008 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155755587, next0 := 558622576800, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155755587, next0 := 558622576800, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155759619, next0 := 558622580832, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210656559132, opp0 := 278155759619, next0 := 558622580832, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p25_sub_82 : DagTree := DagTree.split p25_ent_80 769006515516 p25_ent_81

private noncomputable def p25_ent_83 : DagTree :=
  DagTree.entry 210522341588 278155755531 558488359200 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155755787, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130440, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155755787, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125015, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155759627, next0 := 558622581024, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210656559316, opp0 := 278155759627, next0 := 558622581024, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p25_ent_84 : DagTree :=
  DagTree.entry 210522342228 278155755659 558488359968 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278155756683, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130944, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278155756683, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6124511, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278155759755, next0 := 558622581792, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210656559956, opp0 := 278155759755, next0 := 558622581792, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_85 : DagTree := DagTree.split p25_ent_83 769010700788 p25_ent_84

private noncomputable def p25_sub_86 : DagTree := DagTree.split p25_sub_82 769010700412 p25_sub_85

private noncomputable def p25_sub_87 : DagTree := DagTree.split p25_sub_79 769006510580 p25_sub_86

noncomputable def p25_chunk_88 : DagTree := p25_sub_87

private noncomputable def p25_ent_89 : DagTree :=
  DagTree.entry 210522353868 278155756307 558488372256 []

private noncomputable def p25_ent_90 : DagTree :=
  DagTree.entry 210522386636 278155772691 558488421408 []

private noncomputable def p25_sub_91 : DagTree := DagTree.split p25_ent_89 769010726124 p25_ent_90

private noncomputable def p25_ent_92 : DagTree :=
  DagTree.entry 210522386636 278155837715 558488486432 []

private noncomputable def p25_ent_93 : DagTree :=
  DagTree.entry 210539118616 278134784071 558484164768 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278134788167, next0 := 558618386592, footprint := 24, threats := ⟨51118080, 2109635, 4160, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278134788167, next0 := 558618386592, footprint := 103, threats := ⟨209379668163, 6145820, 794755, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278138978375, next0 := 558622576800, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278138978375, next0 := 558622576800, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p25_sub_94 : DagTree := DagTree.split p25_ent_92 769010873068 p25_ent_93

private noncomputable def p25_sub_95 : DagTree := DagTree.split p25_sub_91 769010808044 p25_sub_94

private noncomputable def p25_ent_96 : DagTree :=
  DagTree.entry 210539118872 278134784199 558484165152 [(1, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336600, opp0 := 278138978503, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673336600, opp0 := 278138978503, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_ent_97 : DagTree :=
  DagTree.entry 210539118616 278134788103 558484168800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278134788167, next0 := 558618386592, footprint := 24, threats := ⟨51118080, 2109635, 4160, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278134788167, next0 := 558618386592, footprint := 103, threats := ⟨209379668163, 6145820, 794755, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278138982407, next0 := 558622580832, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210673336344, opp0 := 278138982407, next0 := 558622580832, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_sub_98 : DagTree := DagTree.split p25_ent_96 769023284024 p25_ent_97

private noncomputable def p25_ent_99 : DagTree :=
  DagTree.entry 210539122968 278134784711 558484169760 []

private noncomputable def p25_ent_100 : DagTree :=
  DagTree.entry 210522341532 278285779011 558618382624 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_101 : DagTree :=
  DagTree.entry 210522342044 278285779267 558618383392 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_102 : DagTree := DagTree.split p25_ent_100 769140724156 p25_ent_101

private noncomputable def p25_sub_103 : DagTree := DagTree.split p25_ent_99 769023292728 p25_sub_102

private noncomputable def p25_sub_104 : DagTree := DagTree.split p25_sub_98 769023287416 p25_sub_103

private noncomputable def p25_sub_105 : DagTree := DagTree.split p25_sub_95 769023283384 p25_sub_104

noncomputable def p25_chunk_106 : DagTree := p25_sub_105

noncomputable def p25_node_107 : DagTree := DagTree.split p25_chunk_88 769010702196 p25_chunk_106

private noncomputable def p25_ent_108 : DagTree :=
  DagTree.entry 210522342092 278285779219 558618383392 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_109 : DagTree :=
  DagTree.entry 210522342100 278285779211 558618383392 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_110 : DagTree := DagTree.split p25_ent_108 769140725484 p25_ent_109

private noncomputable def p25_ent_111 : DagTree :=
  DagTree.entry 210522345756 278285779139 558618386976 []

private noncomputable def p25_ent_112 : DagTree :=
  DagTree.entry 210522346140 278285780291 558618388512 [(5, .toTable 6)]

private noncomputable def p25_sub_113 : DagTree := DagTree.split p25_ent_111 769140732732 p25_ent_112

private noncomputable def p25_sub_114 : DagTree := DagTree.split p25_sub_110 769140725492 p25_sub_113

private noncomputable def p25_ent_115 : DagTree :=
  DagTree.entry 210522346188 278285780243 558618388512 [(5, .toTable 6)]

private noncomputable def p25_ent_116 : DagTree :=
  DagTree.entry 210522346196 278285780235 558618388512 [(5, .toTable 6)]

private noncomputable def p25_sub_117 : DagTree := DagTree.split p25_ent_115 769140734700 p25_ent_116

private noncomputable def p25_ent_118 : DagTree :=
  DagTree.entry 210522346324 278285780107 558618388512 [(5, .toTable 6)]

private noncomputable def p25_ent_119 : DagTree :=
  DagTree.entry 210522346388 278285780043 558618388512 [(5, .toTable 6)]

private noncomputable def p25_ent_120 : DagTree :=
  DagTree.entry 210522346700 278285779731 558618388512 [(5, .toTable 6)]

private noncomputable def p25_sub_121 : DagTree := DagTree.split p25_ent_119 769140734900 p25_ent_120

private noncomputable def p25_sub_122 : DagTree := DagTree.split p25_ent_118 769140734836 p25_sub_121

private noncomputable def p25_sub_123 : DagTree := DagTree.split p25_sub_117 769140734708 p25_sub_122

private noncomputable def p25_sub_124 : DagTree := DagTree.split p25_sub_114 769140734652 p25_sub_123

noncomputable def p25_chunk_125 : DagTree := p25_sub_124

private noncomputable def p25_ent_126 : DagTree :=
  DagTree.entry 210522346708 278285779723 558618388512 [(5, .toTable 6)]

private noncomputable def p25_ent_127 : DagTree :=
  DagTree.entry 210522341468 278289973251 558622576800 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 278289977347, next0 := 567212515488, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 278289977347, next0 := 567212515488, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 278558408707, next0 := 567480946848, footprint := 36, threats := ⟨3221237760, 2195968, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276060, opp0 := 278558408707, next0 := 567480946848, footprint := 91, threats := ⟨206209548483, 6059487, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_128 : DagTree := DagTree.split p25_ent_126 769140735220 p25_ent_127

private noncomputable def p25_ent_129 : DagTree :=
  DagTree.entry 210522341724 278289973379 558622577184 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276316, opp0 := 278558408835, next0 := 567480947232, footprint := 36, threats := ⟨3221237760, 2195968, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276316, opp0 := 278558408835, next0 := 567480947232, footprint := 91, threats := ⟨206209548483, 6059487, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_130 : DagTree :=
  DagTree.entry 210522341788 278289973315 558622577184 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276380, opp0 := 278558408771, next0 := 567480947232, footprint := 36, threats := ⟨3221237760, 2195968, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276380, opp0 := 278558408771, next0 := 567480947232, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_131 : DagTree := DagTree.split p25_ent_129 769144918908 p25_ent_130

private noncomputable def p25_sub_132 : DagTree := DagTree.split p25_sub_128 769144918268 p25_sub_131

private noncomputable def p25_ent_133 : DagTree :=
  DagTree.entry 210522341844 278289973259 558622577184 [(1, .toTable 1)]

private noncomputable def p25_ent_134 : DagTree :=
  DagTree.entry 210522342868 278289973771 558622578720 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277460, opp0 := 278289977867, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219112277460, opp0 := 278289977867, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277460, opp0 := 278558409227, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195976, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277460, opp0 := 278558409227, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_135 : DagTree := DagTree.split p25_ent_133 769144919028 p25_ent_134

private noncomputable def p25_ent_136 : DagTree :=
  DagTree.entry 210522343068 278289973571 558622578720 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278289977667, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278289977667, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278558409027, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278558409027, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_137 : DagTree :=
  DagTree.entry 210522343116 278289973523 558622578720 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278289977619, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278289977619, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278558408979, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278558408979, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_138 : DagTree :=
  DagTree.entry 210522343124 278289973515 558622578720 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278289977611, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278289977611, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278558408971, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278558408971, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_139 : DagTree := DagTree.split p25_ent_137 769144921836 p25_ent_138

private noncomputable def p25_sub_140 : DagTree := DagTree.split p25_ent_136 769144921788 p25_sub_139

private noncomputable def p25_sub_141 : DagTree := DagTree.split p25_sub_135 769144921588 p25_sub_140

private noncomputable def p25_sub_142 : DagTree := DagTree.split p25_sub_132 769144918972 p25_sub_141

noncomputable def p25_chunk_143 : DagTree := p25_sub_142

noncomputable def p25_node_144 : DagTree := DagTree.split p25_chunk_125 769140735212 p25_chunk_143

noncomputable def p25_node_145 : DagTree := DagTree.split p25_node_107 769140725436 p25_node_144

noncomputable def p25_node_146 : DagTree := DagTree.split p25_node_72 769006508980 p25_node_145

private noncomputable def p25_ent_147 : DagTree :=
  DagTree.entry 210522343252 278289973387 558622578720 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277844, opp0 := 278289977483, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219112277844, opp0 := 278289977483, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277844, opp0 := 278558408843, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277844, opp0 := 278558408843, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_148 : DagTree :=
  DagTree.entry 210522345820 278289973891 558622581792 []

private noncomputable def p25_sub_149 : DagTree := DagTree.split p25_ent_147 769144921972 p25_ent_148

private noncomputable def p25_ent_150 : DagTree :=
  DagTree.entry 210522345884 278289973827 558622581792 []

private noncomputable def p25_ent_151 : DagTree :=
  DagTree.entry 210539122712 278269001799 558618386592 [(5, .toTable 6)]

private noncomputable def p25_sub_152 : DagTree := DagTree.split p25_ent_150 769144927676 p25_ent_151

private noncomputable def p25_sub_153 : DagTree := DagTree.split p25_sub_149 769144927612 p25_sub_152

private noncomputable def p25_ent_154 : DagTree :=
  DagTree.entry 210539122968 278269001927 558618386976 []

private noncomputable def p25_ent_155 : DagTree :=
  DagTree.entry 210589450268 278218670083 558618382432 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589450332, opp0 := 278222864387, next0 := 558622576800, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210589450332, opp0 := 278222864387, next0 := 558622576800, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_156 : DagTree := DagTree.split p25_ent_154 769157509944 p25_ent_155

private noncomputable def p25_ent_157 : DagTree :=
  DagTree.entry 210589450444 278218670099 558618382624 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589450700, opp0 := 278222864403, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210589450700, opp0 := 278222864403, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_158 : DagTree :=
  DagTree.entry 210589450452 278218670091 558618382624 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589450708, opp0 := 278222864395, next0 := 558622577184, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210589450708, opp0 := 278222864395, next0 := 558622577184, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_159 : DagTree := DagTree.split p25_ent_157 769207833068 p25_ent_158

private noncomputable def p25_sub_160 : DagTree := DagTree.split p25_sub_156 769207832700 p25_sub_159

private noncomputable def p25_sub_161 : DagTree := DagTree.split p25_sub_153 769157509304 p25_sub_160

noncomputable def p25_chunk_162 : DagTree := p25_sub_161

private noncomputable def p25_ent_163 : DagTree :=
  DagTree.entry 210589451092 278218670219 558618383392 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589452116, opp0 := 278222864523, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210589452116, opp0 := 278222864523, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_164 : DagTree :=
  DagTree.entry 210522341788 278554214467 558886818336 [(1, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112276380, opp0 := 278558408771, next0 := 567480947232, footprint := 36, threats := ⟨3221237760, 2195968, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112276380, opp0 := 278558408771, next0 := 567480947232, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_165 : DagTree := DagTree.split p25_ent_163 769207834484 p25_ent_164

private noncomputable def p25_ent_166 : DagTree :=
  DagTree.entry 210522343068 278554214723 558886819872 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278554218819, next0 := 567476758560, footprint := 40, threats := ⟨3222011904, 2109505, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278554218819, next0 := 567476758560, footprint := 87, threats := ⟨206208774339, 6145950, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278558409027, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277660, opp0 := 278558409027, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_167 : DagTree :=
  DagTree.entry 210522343116 278554214675 558886819872 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278554218771, next0 := 567476758560, footprint := 40, threats := ⟨3222011904, 2109440, 270336, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278554218771, next0 := 567476758560, footprint := 87, threats := ⟨206208774339, 6146015, 528579, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278558408979, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277708, opp0 := 278558408979, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_sub_168 : DagTree := DagTree.split p25_ent_166 769409162940 p25_ent_167

private noncomputable def p25_sub_169 : DagTree := DagTree.split p25_sub_165 769409160124 p25_sub_168

private noncomputable def p25_ent_170 : DagTree :=
  DagTree.entry 210522343124 278554214667 558886819872 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278554218763, next0 := 567476758560, footprint := 40, threats := ⟨3222011904, 2109440, 270336, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278554218763, next0 := 567476758560, footprint := 87, threats := ⟨206208774339, 6146015, 528579, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278558408971, next0 := 567480948768, footprint := 36, threats := ⟨3221237760, 2195456, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219112277716, opp0 := 278558408971, next0 := 567480948768, footprint := 91, threats := ⟨206209548483, 6059999, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p25_ent_171 : DagTree :=
  DagTree.entry 210522345884 278554214979 558886822944 []

private noncomputable def p25_sub_172 : DagTree := DagTree.split p25_ent_170 769409162996 p25_ent_171

private noncomputable def p25_ent_173 : DagTree :=
  DagTree.entry 211528475143 277044826568 558383563792 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528476167, opp0 := 277044826584, next0 := 558383564832, footprint := 12, threats := ⟨798720, 8384, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 211528476167, opp0 := 277044826584, next0 := 558383564832, footprint := 115, threats := ⟨209429987523, 8247071, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528475159, opp0 := 277044827592, next0 := 558383564832, footprint := 12, threats := ⟨798720, 8384, 0, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 211528475159, opp0 := 277044827592, next0 := 558383564832, footprint := 115, threats := ⟨209429987523, 8247071, 798915, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528475159, opp0 := 277044892104, next0 := 558383629344, footprint := 10, threats := ⟨786624, 72, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 211528475159, opp0 := 277044892104, next0 := 558383629344, footprint := 117, threats := ⟨209429999619, 8255383, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528475159, opp0 := 277049020872, next0 := 558387758112, footprint := 6, threats := ⟨12480, 8328, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 211528475159, opp0 := 277049020872, next0 := 558387758112, footprint := 121, threats := ⟨209430773763, 8247127, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_174 : DagTree :=
  DagTree.entry 211528475147 277044826564 558383563792 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528476171, opp0 := 277044826580, next0 := 558383564832, footprint := 12, threats := ⟨798720, 8388, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 211528476171, opp0 := 277044826580, next0 := 558383564832, footprint := 115, threats := ⟨209429987523, 8247067, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528475163, opp0 := 277044827588, next0 := 558383564832, footprint := 12, threats := ⟨798720, 8388, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 211528475163, opp0 := 277044827588, next0 := 558383564832, footprint := 115, threats := ⟨209429987523, 8247067, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528475163, opp0 := 277044892100, next0 := 558383629344, footprint := 10, threats := ⟨786624, 64, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 211528475163, opp0 := 277044892100, next0 := 558383629344, footprint := 117, threats := ⟨209429999619, 8255391, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211528475163, opp0 := 277049020868, next0 := 558387758112, footprint := 6, threats := ⟨12480, 8320, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 211528475163, opp0 := 277049020868, next0 := 558387758112, footprint := 121, threats := ⟨209430773763, 8247135, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_175 : DagTree :=
  DagTree.entry 211631218693 277445398594 558886879368 [(6, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p25_sub_176 : DagTree := DagTree.split p25_ent_174 769912038939 p25_ent_175

private noncomputable def p25_sub_177 : DagTree := DagTree.split p25_ent_173 769912038935 p25_sub_176

private noncomputable def p25_sub_178 : DagTree := DagTree.split p25_sub_172 769409168828 p25_sub_177

private noncomputable def p25_sub_179 : DagTree := DagTree.split p25_sub_169 769409162988 p25_sub_178

noncomputable def p25_chunk_180 : DagTree := p25_sub_179

noncomputable def p25_node_181 : DagTree := DagTree.split p25_chunk_162 769207833076 p25_chunk_180

private noncomputable def p25_ent_182 : DagTree :=
  DagTree.entry 211631218693 277449592834 558891073608 [(6, .toTable 0)]

private noncomputable def p25_ent_183 : DagTree :=
  DagTree.entry 210455232580 286691164163 566956658824 [(0, .toTable 1), (1, .toTable 2), (2, .toMirror 6), (3, .toTable 0), (4, .toMirror 6), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p25_sub_184 : DagTree := DagTree.split p25_ent_182 770522292301 p25_ent_183

private noncomputable def p25_ent_185 : DagTree :=
  DagTree.entry 210455232708 286691164171 566956658960 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 1)]

private noncomputable def p25_ent_186 : DagTree :=
  DagTree.entry 210455232724 286691164427 566956659232 [(1, .toTable 1), (2, .toTable 6), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_sub_187 : DagTree := DagTree.split p25_ent_185 777411891668 p25_ent_186

private noncomputable def p25_sub_188 : DagTree := DagTree.split p25_sub_184 777411891404 p25_sub_187

private noncomputable def p25_ent_189 : DagTree :=
  DagTree.entry 210455232964 286691164187 566956659232 [(1, .toTable 1)]

private noncomputable def p25_ent_190 : DagTree :=
  DagTree.entry 210455233748 286691164939 566956660768 [(2, .toTable 6), (3, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p25_sub_191 : DagTree := DagTree.split p25_ent_189 777411892196 p25_ent_190

private noncomputable def p25_ent_192 : DagTree :=
  DagTree.entry 210455233988 286691164699 566956660768 [(2, .toMirror 6), (3, .toTable 2), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p25_ent_193 : DagTree :=
  DagTree.entry 210455232716 286691168275 566956663072 [(1, .toTable 6), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_194 : DagTree :=
  DagTree.entry 210455232964 286691168267 566956663312 [(1, .toMirror 6)]

private noncomputable def p25_sub_195 : DagTree := DagTree.split p25_ent_193 777411895788 p25_ent_194

private noncomputable def p25_sub_196 : DagTree := DagTree.split p25_ent_192 777411894756 p25_sub_195

private noncomputable def p25_sub_197 : DagTree := DagTree.split p25_sub_191 777411894516 p25_sub_196

private noncomputable def p25_sub_198 : DagTree := DagTree.split p25_sub_188 777411891956 p25_sub_197

noncomputable def p25_chunk_199 : DagTree := p25_sub_198

private noncomputable def p25_ent_200 : DagTree :=
  DagTree.entry 210455233428 286691168331 566956663840 [(1, .toTable 6)]

private noncomputable def p25_ent_201 : DagTree :=
  DagTree.entry 210455236676 286691164291 566956663048 [(4, .toMirror 6)]

private noncomputable def p25_sub_202 : DagTree := DagTree.split p25_ent_200 777411897268 p25_ent_201

private noncomputable def p25_ent_203 : DagTree :=
  DagTree.entry 210455232972 286691176467 566956671520 []

private noncomputable def p25_ent_204 : DagTree :=
  DagTree.entry 210455248924 286691176451 566956687456 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459443228, opp0 := 286691176515, next0 := 566960881824, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459443228, opp0 := 286691176515, next0 := 566960881824, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 286695370755, next0 := 566960881824, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 286695370755, next0 := 566960881824, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 286707953667, next0 := 566973464736, footprint := 40, threats := ⟨3222011904, 12418, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 286707953667, next0 := 566973464736, footprint := 87, threats := ⟨206208774339, 8243037, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 303871045635, next0 := 584136556704, footprint := 24, threats := ⟨51118080, 2142338, 12288, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 303871045635, next0 := 584136556704, footprint := 103, threats := ⟨209379668163, 6113117, 786627, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 22)))]

private noncomputable def p25_sub_205 : DagTree := DagTree.split p25_ent_203 777411904492 p25_ent_204

private noncomputable def p25_sub_206 : DagTree := DagTree.split p25_sub_202 777411899724 p25_sub_205

private noncomputable def p25_ent_207 : DagTree :=
  DagTree.entry 210455248988 286691209219 566956720288 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459443292, opp0 := 286691274755, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459443292, opp0 := 286691274755, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455314524, opp0 := 286695403523, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210455314524, opp0 := 286695403523, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455314524, opp0 := 286707986435, next0 := 566973563040, footprint := 40, threats := ⟨3222011904, 12418, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 210455314524, opp0 := 286707986435, next0 := 566973563040, footprint := 87, threats := ⟨206208774339, 8243037, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455314524, opp0 := 303871078403, next0 := 584136655008, footprint := 24, threats := ⟨51118080, 2142338, 12288, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210455314524, opp0 := 303871078403, next0 := 584136655008, footprint := 103, threats := ⟨209379668163, 6113117, 786627, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p25_ent_208 : DagTree :=
  DagTree.entry 210455232588 286695358467 566960853136 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 6), (4, .toTable 6), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p25_sub_209 : DagTree := DagTree.split p25_ent_207 777411969276 p25_ent_208

private noncomputable def p25_ent_210 : DagTree :=
  DagTree.entry 210455232604 286695358595 566960853280 [(1, .toTable 2), (2, .toTable 6), (4, .toTable 6), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232860, opp0 := 303875227779, next0 := 584140722720, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232860, opp0 := 303875227779, next0 := 584140722720, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_211 : DagTree :=
  DagTree.entry 210455232668 286695358531 566960853280 [(1, .toTable 6), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232924, opp0 := 303875227715, next0 := 584140722720, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232924, opp0 := 303875227715, next0 := 584140722720, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_212 : DagTree :=
  DagTree.entry 210455232716 286695358483 566960853280 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 303875227667, next0 := 584140722720, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 303875227667, next0 := 584140722720, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_213 : DagTree := DagTree.split p25_ent_211 777416085948 p25_ent_212

private noncomputable def p25_sub_214 : DagTree := DagTree.split p25_ent_210 777416085884 p25_sub_213

private noncomputable def p25_sub_215 : DagTree := DagTree.split p25_sub_209 777416085724 p25_sub_214

private noncomputable def p25_sub_216 : DagTree := DagTree.split p25_sub_206 777411936380 p25_sub_215

noncomputable def p25_chunk_217 : DagTree := p25_sub_216

noncomputable def p25_node_218 : DagTree := DagTree.split p25_chunk_199 777411896276 p25_chunk_217

noncomputable def p25_node_219 : DagTree := DagTree.split p25_node_181 770518098061 p25_node_218

private noncomputable def p25_ent_220 : DagTree :=
  DagTree.entry 210455232724 286695358475 566960853280 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_221 : DagTree :=
  DagTree.entry 210455233228 286695358739 566960854048 [(1, .toTable 2), (2, .toTable 6), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_222 : DagTree := DagTree.split p25_ent_220 777416086004 p25_ent_221

private noncomputable def p25_ent_223 : DagTree :=
  DagTree.entry 210455233236 286695358731 566960854048 [(1, .toTable 2), (2, .toTable 6), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_ent_224 : DagTree :=
  DagTree.entry 210455233428 286695358539 566960854048 [(1, .toTable 6)]

private noncomputable def p25_sub_225 : DagTree := DagTree.split p25_ent_223 777416087284 p25_ent_224

private noncomputable def p25_sub_226 : DagTree := DagTree.split p25_sub_222 777416087276 p25_sub_225

private noncomputable def p25_ent_227 : DagTree :=
  DagTree.entry 210455232924 286695362627 566960857632 []

private noncomputable def p25_ent_228 : DagTree :=
  DagTree.entry 210455232972 286695362579 566960857632 []

private noncomputable def p25_sub_229 : DagTree := DagTree.split p25_ent_227 777416090556 p25_ent_228

private noncomputable def p25_ent_230 : DagTree :=
  DagTree.entry 210455232980 286695362571 566960857632 [(1, .toTable 6)]

private noncomputable def p25_ent_231 : DagTree :=
  DagTree.entry 210455236700 286695358851 566960857632 [(4, .toTable 6)]

private noncomputable def p25_ent_232 : DagTree :=
  DagTree.entry 210455236948 286695358603 566960857632 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211050836, opp0 := 286712135819, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211050836, opp0 := 286712135819, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_233 : DagTree := DagTree.split p25_ent_231 777416094332 p25_ent_232

private noncomputable def p25_sub_234 : DagTree := DagTree.split p25_ent_230 777416090612 p25_sub_233

private noncomputable def p25_sub_235 : DagTree := DagTree.split p25_sub_229 777416090604 p25_sub_234

private noncomputable def p25_sub_236 : DagTree := DagTree.split p25_sub_226 777416087476 p25_sub_235

noncomputable def p25_chunk_237 : DagTree := p25_sub_236

private noncomputable def p25_ent_238 : DagTree :=
  DagTree.entry 210455237324 286695359763 566960859168 [(4, .toTable 4)]

private noncomputable def p25_ent_239 : DagTree :=
  DagTree.entry 210455237332 286695359755 566960859168 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 286712136971, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 286712136971, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_240 : DagTree := DagTree.split p25_ent_238 777416096492 p25_ent_239

private noncomputable def p25_ent_241 : DagTree :=
  DagTree.entry 210455237844 286695359243 566960859168 [(4, .toTable 4)]

private noncomputable def p25_ent_242 : DagTree :=
  DagTree.entry 210455237972 286695359115 566960859168 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051860, opp0 := 286712136331, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211051860, opp0 := 286712136331, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_243 : DagTree := DagTree.split p25_ent_241 777416097012 p25_ent_242

private noncomputable def p25_sub_244 : DagTree := DagTree.split p25_sub_240 777416096500 p25_sub_243

private noncomputable def p25_ent_245 : DagTree :=
  DagTree.entry 210455238084 286695359003 566960859168 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051972, opp0 := 286712136219, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211051972, opp0 := 286712136219, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_246 : DagTree :=
  DagTree.entry 210459426888 286691164167 566960853136 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 4))), (4, .toTable 4), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p25_sub_247 : DagTree := DagTree.split p25_ent_245 777416097252 p25_ent_246

private noncomputable def p25_ent_248 : DagTree :=
  DagTree.entry 210459427016 286691164183 566960853280 [(1, .toTable 1), (2, .toExpr 6 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_249 : DagTree :=
  DagTree.entry 210459427528 286691164439 566960854048 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_ent_250 : DagTree :=
  DagTree.entry 210459431624 286691165463 566960859168 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760215245512, opp0 := 286707942679, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760215245512, opp0 := 286707942679, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_251 : DagTree := DagTree.split p25_ent_249 777420281576 p25_ent_250

private noncomputable def p25_sub_252 : DagTree := DagTree.split p25_ent_248 777420280296 p25_sub_251

private noncomputable def p25_sub_253 : DagTree := DagTree.split p25_sub_247 777420280024 p25_sub_252

private noncomputable def p25_sub_254 : DagTree := DagTree.split p25_sub_244 777416097140 p25_sub_253

noncomputable def p25_chunk_255 : DagTree := p25_sub_254

noncomputable def p25_node_256 : DagTree := DagTree.split p25_chunk_237 777416094580 p25_chunk_255

private noncomputable def p25_ent_257 : DagTree :=
  DagTree.entry 210455232668 286707941443 566973436192 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_ent_258 : DagTree :=
  DagTree.entry 210455232716 286707941395 566973436192 [(1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_sub_259 : DagTree := DagTree.split p25_ent_257 777428668860 p25_ent_258

private noncomputable def p25_ent_260 : DagTree :=
  DagTree.entry 210455232724 286707941387 566973436192 [(1, .toTable 1), (2, .toTable 4), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_261 : DagTree :=
  DagTree.entry 210455233180 286707941699 566973436960 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_262 : DagTree := DagTree.split p25_ent_260 777428668916 p25_ent_261

private noncomputable def p25_sub_263 : DagTree := DagTree.split p25_sub_259 777428668908 p25_sub_262

private noncomputable def p25_ent_264 : DagTree :=
  DagTree.entry 210455233236 286707941643 566973436960 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_265 : DagTree :=
  DagTree.entry 210455233308 286707941571 566973436960 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_sub_266 : DagTree := DagTree.split p25_ent_264 777428670196 p25_ent_265

private noncomputable def p25_ent_267 : DagTree :=
  DagTree.entry 210455233356 286707941523 566973436960 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_268 : DagTree :=
  DagTree.entry 210455232604 286707945475 566973440160 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 286707953667, next0 := 566973464736, footprint := 40, threats := ⟨3222011904, 12418, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 286707953667, next0 := 566973464736, footprint := 87, threats := ⟨206208774339, 8243037, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211046492, opp0 := 286712139779, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211046492, opp0 := 286712139779, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211046492, opp0 := 303887814659, next0 := 1133909123232, footprint := 72, threats := ⟨206159216640, 2896002, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211046492, opp0 := 303887814659, next0 := 1133909123232, footprint := 55, threats := ⟨3271569603, 5359453, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_269 : DagTree :=
  DagTree.entry 210455232860 286707945603 566973440544 []

private noncomputable def p25_sub_270 : DagTree := DagTree.split p25_ent_268 777428672764 p25_ent_269

private noncomputable def p25_sub_271 : DagTree := DagTree.split p25_ent_267 777428670316 p25_sub_270

private noncomputable def p25_sub_272 : DagTree := DagTree.split p25_sub_266 777428670268 p25_sub_271

private noncomputable def p25_sub_273 : DagTree := DagTree.split p25_sub_263 777428670140 p25_sub_272

noncomputable def p25_chunk_274 : DagTree := p25_sub_273

private noncomputable def p25_ent_275 : DagTree :=
  DagTree.entry 210455232972 286707945491 566973440544 []

private noncomputable def p25_ent_276 : DagTree :=
  DagTree.entry 210455237276 286707942723 566973442080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051164, opp0 := 286712137027, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211051164, opp0 := 286712137027, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051164, opp0 := 303887811907, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2891776, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211051164, opp0 := 303887811907, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5363679, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_277 : DagTree := DagTree.split p25_ent_275 777428673516 p25_ent_276

private noncomputable def p25_ent_278 : DagTree :=
  DagTree.entry 210455237332 286707942667 566973442080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 286712136971, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 286712136971, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 303887811851, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2891776, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 303887811851, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5363679, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_279 : DagTree :=
  DagTree.entry 210455237404 286707942595 566973442080 []

private noncomputable def p25_sub_280 : DagTree := DagTree.split p25_ent_278 777428679412 p25_ent_279

private noncomputable def p25_sub_281 : DagTree := DagTree.split p25_sub_277 777428679356 p25_sub_280

private noncomputable def p25_ent_282 : DagTree :=
  DagTree.entry 210455237452 286707942547 566973442080 []

private noncomputable def p25_ent_283 : DagTree :=
  DagTree.entry 210455237916 286707942083 566973442080 []

private noncomputable def p25_sub_284 : DagTree := DagTree.split p25_ent_282 777428679532 p25_ent_283

private noncomputable def p25_ent_285 : DagTree :=
  DagTree.entry 210455237964 286707942035 566973442080 []

private noncomputable def p25_ent_286 : DagTree :=
  DagTree.entry 210455238292 286707941707 566973442080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052180, opp0 := 286712136011, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211052180, opp0 := 286712136011, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211052180, opp0 := 303887810891, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2891776, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211052180, opp0 := 303887810891, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5363679, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_287 : DagTree :=
  DagTree.entry 210455240860 286707945539 566973448480 []

private noncomputable def p25_sub_288 : DagTree := DagTree.split p25_ent_286 777428680372 p25_ent_287

private noncomputable def p25_sub_289 : DagTree := DagTree.split p25_ent_285 777428680044 p25_sub_288

private noncomputable def p25_sub_290 : DagTree := DagTree.split p25_sub_284 777428679996 p25_sub_289

private noncomputable def p25_sub_291 : DagTree := DagTree.split p25_sub_281 777428679484 p25_sub_290

noncomputable def p25_chunk_292 : DagTree := p25_sub_291

noncomputable def p25_node_293 : DagTree := DagTree.split p25_chunk_274 777428673404 p25_chunk_292

noncomputable def p25_node_294 : DagTree := DagTree.split p25_node_256 777420290792 p25_node_293

noncomputable def p25_node_295 : DagTree := DagTree.split p25_node_219 777416085996 p25_node_294

noncomputable def p25_node_296 : DagTree := DagTree.split p25_node_146 769144921844 p25_node_295

private noncomputable def p25_ent_297 : DagTree :=
  DagTree.entry 210455232604 286712135683 566977630368 [(1, .toTable 6), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211046492, opp0 := 286712139779, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211046492, opp0 := 286712139779, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_298 : DagTree :=
  DagTree.entry 210455232924 286712135747 566977630752 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635102108, opp0 := 286745690179, next0 := 584191054368, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635102108, opp0 := 286745690179, next0 := 584191054368, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488787356, opp0 := 303892004931, next0 := 584191054368, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488787356, opp0 := 303892004931, next0 := 584191054368, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p25_sub_299 : DagTree := DagTree.split p25_ent_297 777432862972 p25_ent_298

private noncomputable def p25_ent_300 : DagTree :=
  DagTree.entry 210455232972 286712135699 566977630752 [(1, .toTable 1)]

private noncomputable def p25_ent_301 : DagTree :=
  DagTree.entry 210455232980 286712135691 566977630752 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_sub_302 : DagTree := DagTree.split p25_ent_300 777432863724 p25_ent_301

private noncomputable def p25_sub_303 : DagTree := DagTree.split p25_sub_299 777432863676 p25_sub_302

private noncomputable def p25_ent_304 : DagTree :=
  DagTree.entry 210455233996 286712136211 566977632288 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635103180, opp0 := 286745690643, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635103180, opp0 := 286745690643, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788428, opp0 := 303892005395, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788428, opp0 := 303892005395, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_305 : DagTree :=
  DagTree.entry 210455234204 286712136003 566977632288 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 286712140099, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 286712140099, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 303892005187, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 303892005187, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_306 : DagTree := DagTree.split p25_ent_304 777432866284 p25_ent_305

private noncomputable def p25_ent_307 : DagTree :=
  DagTree.entry 210455234260 286712135947 566977632288 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 286712140043, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 286712140043, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303892005131, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303892005131, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_308 : DagTree :=
  DagTree.entry 210455234332 286712135875 566977632288 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635103516, opp0 := 286745690307, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635103516, opp0 := 286745690307, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 303892005059, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 303892005059, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_309 : DagTree := DagTree.split p25_ent_307 777432866548 p25_ent_308

private noncomputable def p25_sub_310 : DagTree := DagTree.split p25_sub_306 777432866492 p25_sub_309

private noncomputable def p25_sub_311 : DagTree := DagTree.split p25_sub_303 777432863732 p25_sub_310

noncomputable def p25_chunk_312 : DagTree := p25_sub_311

private noncomputable def p25_ent_313 : DagTree :=
  DagTree.entry 210455234380 286712135827 566977632288 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635103564, opp0 := 286745690259, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635103564, opp0 := 286745690259, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788812, opp0 := 303892005011, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788812, opp0 := 303892005011, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_314 : DagTree :=
  DagTree.entry 210472009748 286691164171 566973436000 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_315 : DagTree := DagTree.split p25_ent_313 777432866668 p25_ent_314

private noncomputable def p25_ent_316 : DagTree :=
  DagTree.entry 210472010388 286691164491 566973436960 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_317 : DagTree :=
  DagTree.entry 210472014484 286691165515 566973442080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227828372, opp0 := 286695359819, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227828372, opp0 := 286695359819, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227828372, opp0 := 303871034699, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2629632, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760227828372, opp0 := 303871034699, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5625823, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_318 : DagTree := DagTree.split p25_ent_316 777445447348 p25_ent_317

private noncomputable def p25_sub_319 : DagTree := DagTree.split p25_sub_315 777445445748 p25_sub_318

private noncomputable def p25_ent_320 : DagTree :=
  DagTree.entry 210472009812 286695358475 566977630368 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823700, opp0 := 286695362571, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227823700, opp0 := 286695362571, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_321 : DagTree :=
  DagTree.entry 210472011156 286695359051 566977632288 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825044, opp0 := 286695363147, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227825044, opp0 := 286695363147, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825044, opp0 := 303875228235, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760227825044, opp0 := 303875228235, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_322 : DagTree := DagTree.split p25_ent_320 777449640180 p25_ent_321

private noncomputable def p25_ent_323 : DagTree :=
  DagTree.entry 210472011412 286695358795 566977632288 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 286695362891, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 286695362891, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 303875227979, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 303875227979, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_324 : DagTree :=
  DagTree.entry 210472009756 286695362563 566977634400 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823644, opp0 := 286695362627, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 760227823644, opp0 := 286695362627, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210472026140, opp0 := 286695370755, next0 := 566977658976, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 210472026140, opp0 := 286695370755, next0 := 566977658976, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823644, opp0 := 303875231747, next0 := 1133913317472, footprint := 66, threats := ⟨206158430400, 2097152, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 760227823644, opp0 := 303875231747, next0 := 1133913317472, footprint := 61, threats := ⟨3272355843, 6158303, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_325 : DagTree :=
  DagTree.entry 210476246156 286691185491 566977693728 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 196)))]

private noncomputable def p25_sub_326 : DagTree := DagTree.split p25_ent_324 777449644156 p25_ent_325

private noncomputable def p25_sub_327 : DagTree := DagTree.split p25_ent_323 777449643700 p25_sub_326

private noncomputable def p25_sub_328 : DagTree := DagTree.split p25_sub_322 777449643444 p25_sub_327

private noncomputable def p25_sub_329 : DagTree := DagTree.split p25_sub_319 777445456564 p25_sub_328

noncomputable def p25_chunk_330 : DagTree := p25_sub_329

noncomputable def p25_node_331 : DagTree := DagTree.split p25_chunk_312 777432866620 p25_chunk_330

private noncomputable def p25_ent_332 : DagTree :=
  DagTree.entry 210455232972 286741495827 567006990880 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_333 : DagTree :=
  DagTree.entry 210472013844 286724718603 567006994528 [(1, .toTable 4)]

private noncomputable def p25_sub_334 : DagTree := DagTree.split p25_ent_332 777462223852 p25_ent_333

private noncomputable def p25_ent_335 : DagTree :=
  DagTree.entry 210488787148 286707941651 567006990880 [(6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_336 : DagTree :=
  DagTree.entry 210488788180 286707942155 567006992416 [(6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_337 : DagTree := DagTree.split p25_ent_335 777495778028 p25_ent_336

private noncomputable def p25_sub_338 : DagTree := DagTree.split p25_sub_334 777479008372 p25_sub_337

private noncomputable def p25_ent_339 : DagTree :=
  DagTree.entry 210488787156 286707945483 567006994720 []

private noncomputable def p25_ent_340 : DagTree :=
  DagTree.entry 210488791244 286712135955 567011189280 []

private noncomputable def p25_sub_341 : DagTree := DagTree.split p25_ent_339 777495781876 p25_ent_340

private noncomputable def p25_ent_342 : DagTree :=
  DagTree.entry 210488791756 286712136979 567011190816 []

private noncomputable def p25_ent_343 : DagTree :=
  DagTree.entry 210488792276 286712136459 567011190816 []

private noncomputable def p25_ent_344 : DagTree :=
  DagTree.entry 210492981320 286707941383 567011184784 [(6, .toExpr 1 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_345 : DagTree := DagTree.split p25_ent_343 777499983092 p25_ent_344

private noncomputable def p25_sub_346 : DagTree := DagTree.split p25_ent_342 777499982572 p25_sub_345

private noncomputable def p25_sub_347 : DagTree := DagTree.split p25_sub_341 777499980524 p25_sub_346

private noncomputable def p25_sub_348 : DagTree := DagTree.split p25_sub_338 777495780596 p25_sub_347

noncomputable def p25_chunk_349 : DagTree := p25_sub_348

private noncomputable def p25_ent_350 : DagTree :=
  DagTree.entry 210505564180 286691164235 567006990496 [(6, .toTable 1)]

private noncomputable def p25_ent_351 : DagTree :=
  DagTree.entry 210505564180 286691168267 567006994528 [(6, .toTable 3)]

private noncomputable def p25_sub_352 : DagTree := DagTree.split p25_ent_350 777512554676 p25_ent_351

private noncomputable def p25_ent_353 : DagTree :=
  DagTree.entry 210522341532 286741495875 567074099488 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_354 : DagTree :=
  DagTree.entry 210522341588 286741495819 567074099488 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_355 : DagTree := DagTree.split p25_ent_353 777596441020 p25_ent_354

private noncomputable def p25_sub_356 : DagTree := DagTree.split p25_sub_352 777512558708 p25_sub_355

private noncomputable def p25_ent_357 : DagTree :=
  DagTree.entry 210522342044 286741496131 567074100256 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_358 : DagTree :=
  DagTree.entry 210522342092 286741496083 567074100256 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 6), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_359 : DagTree := DagTree.split p25_ent_357 777596442300 p25_ent_358

private noncomputable def p25_ent_360 : DagTree :=
  DagTree.entry 210522342100 286741496075 567074100256 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_361 : DagTree :=
  DagTree.entry 210522342172 286741496003 567074100256 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_362 : DagTree :=
  DagTree.entry 210522341468 286741499907 567074103456 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 286745694211, next0 := 567212515488, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 286745694211, next0 := 567212515488, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 303921369091, next0 := 584388190368, footprint := 24, threats := ⟨51118080, 2109570, 12288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 303921369091, next0 := 584388190368, footprint := 103, threats := ⟨209379668163, 6145885, 786627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_363 : DagTree := DagTree.split p25_ent_361 777596442428 p25_ent_362

private noncomputable def p25_sub_364 : DagTree := DagTree.split p25_ent_360 777596442356 p25_sub_363

private noncomputable def p25_sub_365 : DagTree := DagTree.split p25_sub_359 777596442348 p25_sub_364

private noncomputable def p25_sub_366 : DagTree := DagTree.split p25_sub_356 777596441076 p25_sub_365

noncomputable def p25_chunk_367 : DagTree := p25_sub_366

noncomputable def p25_node_368 : DagTree := DagTree.split p25_chunk_349 777504166104 p25_chunk_367

noncomputable def p25_node_369 : DagTree := DagTree.split p25_node_331 777453939884 p25_node_368

private noncomputable def p25_ent_370 : DagTree :=
  DagTree.entry 210522346140 286741497155 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563868, opp0 := 286745691459, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656563868, opp0 := 286745691459, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563868, opp0 := 303921366339, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656563868, opp0 := 303921366339, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_371 : DagTree :=
  DagTree.entry 210522346188 286741497107 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563916, opp0 := 286745691411, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656563916, opp0 := 286745691411, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563916, opp0 := 303921366291, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656563916, opp0 := 303921366291, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_372 : DagTree := DagTree.split p25_ent_370 777596451516 p25_ent_371

private noncomputable def p25_ent_373 : DagTree :=
  DagTree.entry 210522346196 286741497099 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563924, opp0 := 286745691403, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656563924, opp0 := 286745691403, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656563924, opp0 := 303921366283, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656563924, opp0 := 303921366283, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_374 : DagTree :=
  DagTree.entry 210522346268 286741497027 567074105376 []

private noncomputable def p25_sub_375 : DagTree := DagTree.split p25_ent_373 777596451572 p25_ent_374

private noncomputable def p25_sub_376 : DagTree := DagTree.split p25_sub_372 777596451564 p25_sub_375

private noncomputable def p25_ent_377 : DagTree :=
  DagTree.entry 210522346700 286741496595 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656564428, opp0 := 286745690899, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656564428, opp0 := 286745690899, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656564428, opp0 := 303921365779, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656564428, opp0 := 303921365779, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_378 : DagTree :=
  DagTree.entry 210522346708 286741496587 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656564436, opp0 := 286745690891, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656564436, opp0 := 286745690891, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656564436, opp0 := 303921365771, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656564436, opp0 := 303921365771, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_379 : DagTree := DagTree.split p25_ent_377 777596452076 p25_ent_378

private noncomputable def p25_ent_380 : DagTree :=
  DagTree.entry 210522347156 286741496139 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656564884, opp0 := 286745690443, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656564884, opp0 := 286745690443, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656564884, opp0 := 303921365323, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656564884, opp0 := 303921365323, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_381 : DagTree :=
  DagTree.entry 210522341468 286745690115 567078293664 [(1, .toTable 6), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 286745694211, next0 := 567212515488, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 286745694211, next0 := 567212515488, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 303925559299, next0 := 584392380576, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 303925559299, next0 := 584392380576, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_382 : DagTree :=
  DagTree.entry 210522341788 286745690179 567078294048 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559516, opp0 := 303925559363, next0 := 584392380960, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559516, opp0 := 303925559363, next0 := 584392380960, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_383 : DagTree := DagTree.split p25_ent_381 777600635132 p25_ent_382

private noncomputable def p25_sub_384 : DagTree := DagTree.split p25_ent_380 777596452532 p25_sub_383

private noncomputable def p25_sub_385 : DagTree := DagTree.split p25_sub_379 777596452084 p25_sub_384

private noncomputable def p25_sub_386 : DagTree := DagTree.split p25_sub_376 777596451644 p25_sub_385

noncomputable def p25_chunk_387 : DagTree := p25_sub_386

private noncomputable def p25_ent_388 : DagTree :=
  DagTree.entry 210522341844 286745690123 567078294048 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_389 : DagTree :=
  DagTree.entry 210522343068 286745690435 567078295584 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 286745694531, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 286745694531, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 303925559619, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 303925559619, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_390 : DagTree := DagTree.split p25_ent_388 777600635892 p25_ent_389

private noncomputable def p25_ent_391 : DagTree :=
  DagTree.entry 210522343124 286745690379 567078295584 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 286745694475, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 286745694475, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 303925559563, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 303925559563, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_392 : DagTree :=
  DagTree.entry 210522343196 286745690307 567078295584 [(4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560924, opp0 := 303925559491, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560924, opp0 := 303925559491, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_393 : DagTree := DagTree.split p25_ent_391 777600638708 p25_ent_392

private noncomputable def p25_sub_394 : DagTree := DagTree.split p25_sub_390 777600638652 p25_sub_393

private noncomputable def p25_ent_395 : DagTree :=
  DagTree.entry 210522353868 286745690387 567078306336 []

private noncomputable def p25_ent_396 : DagTree :=
  DagTree.entry 210522386636 286745706771 567078355488 [(4, .toTable 6)]

private noncomputable def p25_sub_397 : DagTree := DagTree.split p25_ent_395 777600660204 p25_ent_396

private noncomputable def p25_ent_398 : DagTree :=
  DagTree.entry 210526535768 286741495815 567078293664 [(4, .toTable 6)]

private noncomputable def p25_ent_399 : DagTree :=
  DagTree.entry 210539118744 286724718663 567074099488 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_400 : DagTree :=
  DagTree.entry 210539119252 286724718923 567074100256 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_401 : DagTree := DagTree.split p25_ent_399 777613218232 p25_ent_400

private noncomputable def p25_sub_402 : DagTree := DagTree.split p25_ent_398 777604829432 p25_sub_401

private noncomputable def p25_sub_403 : DagTree := DagTree.split p25_sub_397 777600742124 p25_sub_402

private noncomputable def p25_sub_404 : DagTree := DagTree.split p25_sub_394 777600638780 p25_sub_403

noncomputable def p25_chunk_405 : DagTree := p25_sub_404

noncomputable def p25_node_406 : DagTree := DagTree.split p25_chunk_387 777600635836 p25_chunk_405

private noncomputable def p25_ent_407 : DagTree :=
  DagTree.entry 210539119256 286724718919 567074100256 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_408 : DagTree :=
  DagTree.entry 210539119384 286724718791 567074100256 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_sub_409 : DagTree := DagTree.split p25_ent_407 777613219512 p25_ent_408

private noncomputable def p25_ent_410 : DagTree :=
  DagTree.entry 210539122708 286724718667 567074103456 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673340436, opp0 := 286728912971, next0 := 567212515488, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673340436, opp0 := 286728912971, next0 := 567212515488, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673340436, opp0 := 303904587851, next0 := 584388190368, footprint := 24, threats := ⟨51118080, 2105474, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673340436, opp0 := 303904587851, next0 := 584388190368, footprint := 103, threats := ⟨209379668163, 6149981, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_411 : DagTree :=
  DagTree.entry 210539123348 286724719947 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673341076, opp0 := 286728914251, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673341076, opp0 := 286728914251, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673341076, opp0 := 303904589131, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673341076, opp0 := 303904589131, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_412 : DagTree := DagTree.split p25_ent_410 777613226164 p25_ent_411

private noncomputable def p25_sub_413 : DagTree := DagTree.split p25_sub_409 777613219640 p25_sub_412

private noncomputable def p25_ent_414 : DagTree :=
  DagTree.entry 210539123352 286724719943 567074105376 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673341080, opp0 := 286728914247, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673341080, opp0 := 286728914247, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673341080, opp0 := 303904589127, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2105344, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673341080, opp0 := 303904589127, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6150111, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_415 : DagTree :=
  DagTree.entry 210539123480 286724719815 567074105376 []

private noncomputable def p25_sub_416 : DagTree := DagTree.split p25_ent_414 777613228728 p25_ent_415

private noncomputable def p25_ent_417 : DagTree :=
  DagTree.entry 210539119000 286728912967 567078294048 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336728, opp0 := 303908782151, next0 := 584392380960, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673336728, opp0 := 303908782151, next0 := 584392380960, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_418 : DagTree :=
  DagTree.entry 210539120020 286728913483 567078295584 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 286728917579, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 286728917579, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 303908782667, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195976, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 303908782667, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059479, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_419 : DagTree :=
  DagTree.entry 210539120276 286728913227 567078295584 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 286728917323, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 286728917323, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 303908782411, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 303908782411, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_420 : DagTree := DagTree.split p25_ent_418 777617415604 p25_ent_419

private noncomputable def p25_sub_421 : DagTree := DagTree.split p25_ent_417 777617413048 p25_sub_420

private noncomputable def p25_sub_422 : DagTree := DagTree.split p25_sub_416 777613228856 p25_sub_421

private noncomputable def p25_sub_423 : DagTree := DagTree.split p25_sub_413 777613228724 p25_sub_422

noncomputable def p25_chunk_424 : DagTree := p25_sub_423

private noncomputable def p25_ent_425 : DagTree :=
  DagTree.entry 210539120280 286728913223 567078295584 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 286728917319, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 286728917319, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 303908782407, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 303908782407, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_426 : DagTree :=
  DagTree.entry 210539120408 286728913095 567078295584 [(4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338136, opp0 := 303908782279, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338136, opp0 := 303908782279, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_427 : DagTree := DagTree.split p25_ent_425 777617415864 p25_ent_426

private noncomputable def p25_ent_428 : DagTree :=
  DagTree.entry 210539118620 286728916995 567078297696 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336348, opp0 := 286728917059, next0 := 567212515488, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210673336348, opp0 := 286728917059, next0 := 567212515488, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336348, opp0 := 303908786179, next0 := 584392384608, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210673336348, opp0 := 303908786179, next0 := 584392384608, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_429 : DagTree :=
  DagTree.entry 214834085912 282429751303 567074099296 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214834085976, opp0 := 282429755399, next0 := 567074103456, footprint := 40, threats := ⟨3222011904, 2138242, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 214834085976, opp0 := 282429755399, next0 := 567074103456, footprint := 87, threats := ⟨206208774339, 6117213, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_430 : DagTree := DagTree.split p25_ent_428 777617416316 p25_ent_429

private noncomputable def p25_sub_431 : DagTree := DagTree.split p25_sub_427 777617415992 p25_sub_430

private noncomputable def p25_ent_432 : DagTree :=
  DagTree.entry 219044175876 278102347779 566956785736 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219048370180, opp0 := 278102347843, next0 := 566960980104, footprint := 48, threats := ⟨3271557120, 3145728, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219048370180, opp0 := 278102347843, next0 := 566960980104, footprint := 79, threats := ⟨206159229123, 5109727, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175940, opp0 := 278106542083, next0 := 566960980104, footprint := 48, threats := ⟨3271557120, 3211264, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219044175940, opp0 := 278106542083, next0 := 566960980104, footprint := 79, threats := ⟨206159229123, 5044191, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175940, opp0 := 278119124995, next0 := 566973563016, footprint := 40, threats := ⟨3222011904, 2101248, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219044175940, opp0 := 278119124995, next0 := 566973563016, footprint := 87, threats := ⟨206208774339, 6154207, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175940, opp0 := 295282216963, next0 := 584136654984, footprint := 24, threats := ⟨51118080, 69632, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219044175940, opp0 := 295282216963, next0 := 584136654984, footprint := 103, threats := ⟨209379668163, 8185823, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p25_ent_433 : DagTree :=
  DagTree.entry 219044175892 278102347787 566956785760 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175956, opp0 := 278106542091, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 3211264, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219044175956, opp0 := 278106542091, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 5044191, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175956, opp0 := 278119125003, next0 := 566973563040, footprint := 40, threats := ⟨3222011904, 2101248, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219044175956, opp0 := 278119125003, next0 := 566973563040, footprint := 87, threats := ⟨206208774339, 6154207, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175956, opp0 := 295282216971, next0 := 584136655008, footprint := 24, threats := ⟨51118080, 69632, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219044175956, opp0 := 295282216971, next0 := 584136655008, footprint := 103, threats := ⟨209379668163, 8185823, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_sub_434 : DagTree := DagTree.split p25_ent_432 786000961612 p25_ent_433

private noncomputable def p25_ent_435 : DagTree :=
  DagTree.entry 219044175896 278102347783 566956785760 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 278106542087, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 3211264, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 278106542087, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 5044191, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 278119124999, next0 := 566973563040, footprint := 40, threats := ⟨3222011904, 2101248, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 278119124999, next0 := 566973563040, footprint := 87, threats := ⟨206208774339, 6154207, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 295282216967, next0 := 584136655008, footprint := 24, threats := ⟨51118080, 69632, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219044175960, opp0 := 295282216967, next0 := 584136655008, footprint := 103, threats := ⟨209379668163, 8185823, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_436 : DagTree :=
  DagTree.entry 219045167176 278101229591 566956658848 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278105423895, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278105423895, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278118006807, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 278118006807, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 295281098775, next0 := 584136532128, footprint := 24, threats := ⟨51118080, 8834, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171272, opp0 := 295281098775, next0 := 584136532128, footprint := 103, threats := ⟨209379668163, 8246621, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_437 : DagTree :=
  DagTree.entry 219045167432 278101229719 566956659232 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278105424023, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278105424023, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278118006935, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 278118006935, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 295281098903, next0 := 584136532512, footprint := 24, threats := ⟨51118080, 8834, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171528, opp0 := 295281098903, next0 := 584136532512, footprint := 103, threats := ⟨209379668163, 8246621, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_438 : DagTree := DagTree.split p25_ent_436 786001826024 p25_ent_437

private noncomputable def p25_sub_439 : DagTree := DagTree.split p25_ent_435 786000961656 p25_sub_438

private noncomputable def p25_sub_440 : DagTree := DagTree.split p25_sub_434 786000961652 p25_sub_439

private noncomputable def p25_sub_441 : DagTree := DagTree.split p25_sub_431 781908185208 p25_sub_440

noncomputable def p25_chunk_442 : DagTree := p25_sub_441

noncomputable def p25_node_443 : DagTree := DagTree.split p25_chunk_424 777617415860 p25_chunk_442

noncomputable def p25_node_444 : DagTree := DagTree.split p25_node_406 777613219508 p25_node_443

noncomputable def p25_node_445 : DagTree := DagTree.split p25_node_369 777596444924 p25_node_444

private noncomputable def p25_ent_446 : DagTree :=
  DagTree.entry 219045167496 278101229655 566956659232 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 278105423959, next0 := 566960857632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 278105423959, next0 := 566960857632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 278118006871, next0 := 566973440544, footprint := 40, threats := ⟨3222011904, 8192, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 278118006871, next0 := 566973440544, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 295281098839, next0 := 584136532512, footprint := 24, threats := ⟨51118080, 8704, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 219045171592, opp0 := 295281098839, next0 := 584136532512, footprint := 103, threats := ⟨209379668163, 8246751, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_447 : DagTree :=
  DagTree.entry 219045167128 278105423879 566960853088 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278105423943, next0 := 566960857248, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278105423943, next0 := 566960857248, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 70))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278122201095, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278122201095, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 295285293063, next0 := 584140722336, footprint := 20, threats := ⟨50343936, 66048, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 295285293063, next0 := 584140722336, footprint := 107, threats := ⟨209380442307, 8189407, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_448 : DagTree := DagTree.split p25_ent_446 786001826728 p25_ent_447

private noncomputable def p25_ent_449 : DagTree :=
  DagTree.entry 219045167128 278118006791 566973436000 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278118006855, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278118006855, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 278118010887, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167192, opp0 := 278118010887, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278122201095, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 278122201095, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 295297875975, next0 := 584153309280, footprint := 10, threats := ⟨786624, 8322, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 219045171224, opp0 := 295297875975, next0 := 584153309280, footprint := 117, threats := ⟨209429999619, 8247133, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_450 : DagTree :=
  DagTree.entry 219061944968 278101229911 566973436960 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061949064, opp0 := 278101230935, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 8192, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061949064, opp0 := 278101230935, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 278101234007, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 2105345, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 278101234007, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 6150110, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 278105424215, next0 := 566977632288, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 278105424215, next0 := 566977632288, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 295281099095, next0 := 584153307168, footprint := 12, threats := ⟨798720, 8197, 8258, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 219061945992, opp0 := 295281099095, next0 := 584153307168, footprint := 115, threats := ⟨209429987523, 8247258, 790657, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_451 : DagTree := DagTree.split p25_ent_449 786018603128 p25_ent_450

private noncomputable def p25_sub_452 : DagTree := DagTree.split p25_sub_448 786006020216 p25_sub_451

private noncomputable def p25_ent_453 : DagTree :=
  DagTree.entry 219045167192 278151561223 567006990496 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 70))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 70))), (6, .toTable 4)]

private noncomputable def p25_ent_454 : DagTree :=
  DagTree.entry 219045167448 278151561351 567006990880 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_455 : DagTree := DagTree.split p25_ent_453 786052157688 p25_ent_454

private noncomputable def p25_ent_456 : DagTree :=
  DagTree.entry 219179384920 278218670087 567208317088 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179389016, opp0 := 278222864391, next0 := 567212515488, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179389016, opp0 := 278222864391, next0 := 567212515488, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_457 : DagTree :=
  DagTree.entry 219179385176 278218670215 567208317472 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219179389272, opp0 := 278222864519, next0 := 567212515872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219179389272, opp0 := 278222864519, next0 := 567212515872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_458 : DagTree := DagTree.split p25_ent_456 786387702008 p25_ent_457

private noncomputable def p25_sub_459 : DagTree := DagTree.split p25_sub_455 786052158328 p25_sub_458

private noncomputable def p25_sub_460 : DagTree := DagTree.split p25_sub_452 786035381928 p25_sub_459

noncomputable def p25_chunk_461 : DagTree := p25_sub_460

private noncomputable def p25_ent_462 : DagTree :=
  DagTree.entry 210455232588 303871033347 584136528016 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 6), (3, .toTable 0), (4, .toTable 6), (6, .toTable 2)]

private noncomputable def p25_ent_463 : DagTree :=
  DagTree.entry 210455232604 303871033475 584136528160 [(1, .toTable 2), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232860, opp0 := 303875227779, next0 := 584140722720, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232860, opp0 := 303875227779, next0 := 584140722720, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 1)]

private noncomputable def p25_sub_464 : DagTree := DagTree.split p25_ent_462 794591760604 p25_ent_463

private noncomputable def p25_ent_465 : DagTree :=
  DagTree.entry 210455232716 303871033363 584136528160 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 303875227667, next0 := 584140722720, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232972, opp0 := 303875227667, next0 := 584140722720, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_466 : DagTree :=
  DagTree.entry 210455232724 303871033355 584136528160 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_sub_467 : DagTree := DagTree.split p25_ent_465 794591760876 p25_ent_466

private noncomputable def p25_sub_468 : DagTree := DagTree.split p25_sub_464 794591760764 p25_sub_467

private noncomputable def p25_ent_469 : DagTree :=
  DagTree.entry 210455233228 303871033619 584136528928 [(1, .toTable 2), (2, .toTable 6), (3, .toTable 1), (4, .toTable 4), (6, .toTable 2)]

private noncomputable def p25_ent_470 : DagTree :=
  DagTree.entry 210455233236 303871033611 584136528928 [(1, .toTable 2), (2, .toTable 6), (3, .toTable 1), (4, .toTable 1), (6, .toTable 2)]

private noncomputable def p25_sub_471 : DagTree := DagTree.split p25_ent_469 794591762156 p25_ent_470

private noncomputable def p25_ent_472 : DagTree :=
  DagTree.entry 210455232860 303871037571 584136532512 []

private noncomputable def p25_ent_473 : DagTree :=
  DagTree.entry 210455232972 303871037459 584136532512 []

private noncomputable def p25_ent_474 : DagTree :=
  DagTree.entry 210455232980 303871037451 584136532512 [(1, .toTable 6)]

private noncomputable def p25_sub_475 : DagTree := DagTree.split p25_ent_473 794591765484 p25_ent_474

private noncomputable def p25_sub_476 : DagTree := DagTree.split p25_ent_472 794591765372 p25_sub_475

private noncomputable def p25_sub_477 : DagTree := DagTree.split p25_sub_471 794591762164 p25_sub_476

private noncomputable def p25_sub_478 : DagTree := DagTree.split p25_sub_468 794591760884 p25_sub_477

noncomputable def p25_chunk_479 : DagTree := p25_sub_478

noncomputable def p25_node_480 : DagTree := DagTree.split p25_chunk_461 786387702648 p25_chunk_479

private noncomputable def p25_ent_481 : DagTree :=
  DagTree.entry 210455236700 303871033731 584136532512 [(4, .toTable 6)]

private noncomputable def p25_ent_482 : DagTree :=
  DagTree.entry 210455237324 303871034643 584136534048 [(4, .toTable 4)]

private noncomputable def p25_sub_483 : DagTree := DagTree.split p25_ent_481 794591769212 p25_ent_482

private noncomputable def p25_ent_484 : DagTree :=
  DagTree.entry 210455237332 303871034635 584136534048 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 303887811851, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2891776, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211051220, opp0 := 303887811851, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5363679, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_485 : DagTree :=
  DagTree.entry 210455237844 303871034123 584136534048 [(4, .toTable 4)]

private noncomputable def p25_sub_486 : DagTree := DagTree.split p25_ent_484 794591771380 p25_ent_485

private noncomputable def p25_sub_487 : DagTree := DagTree.split p25_sub_483 794591771372 p25_sub_486

private noncomputable def p25_ent_488 : DagTree :=
  DagTree.entry 210455238084 303871033883 584136534048 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211051972, opp0 := 303887811099, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2891776, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211051972, opp0 := 303887811099, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5363679, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_489 : DagTree :=
  DagTree.entry 210455232604 303875227651 584140722336 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455232860, opp0 := 303875227779, next0 := 584140722720, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210455232860, opp0 := 303875227779, next0 := 584140722720, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (4, .toTable 6), (6, .toTable 2)]

private noncomputable def p25_sub_490 : DagTree := DagTree.split p25_ent_488 794591772132 p25_ent_489

private noncomputable def p25_ent_491 : DagTree :=
  DagTree.entry 210455232980 303875227659 584140722720 [(1, .toTable 1)]

private noncomputable def p25_ent_492 : DagTree :=
  DagTree.entry 210455234004 303875228171 584140724256 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303875232267, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303875232267, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303892005387, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760211047892, opp0 := 303892005387, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_493 : DagTree :=
  DagTree.entry 210455234252 303875227923 584140724256 [(2, .toTable 6), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_494 : DagTree := DagTree.split p25_ent_492 794595958260 p25_ent_493

private noncomputable def p25_sub_495 : DagTree := DagTree.split p25_ent_491 794595955700 p25_sub_494

private noncomputable def p25_sub_496 : DagTree := DagTree.split p25_sub_490 794595954940 p25_sub_495

private noncomputable def p25_sub_497 : DagTree := DagTree.split p25_sub_487 794591771892 p25_sub_496

noncomputable def p25_chunk_498 : DagTree := p25_sub_497

private noncomputable def p25_ent_499 : DagTree :=
  DagTree.entry 210455234260 303875227915 584140724256 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303875232011, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303875232011, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303892005131, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303892005131, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_500 : DagTree :=
  DagTree.entry 210459426904 303871033351 584140722336 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 4))), (4, .toTable 4), (6, .toTable 2)]

private noncomputable def p25_sub_501 : DagTree := DagTree.split p25_ent_499 794595958516 p25_ent_500

private noncomputable def p25_ent_502 : DagTree :=
  DagTree.entry 210459428552 303871033623 584140724256 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p25_ent_503 : DagTree :=
  DagTree.entry 210455232924 303887810627 584153305632 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488787356, opp0 := 303892004931, next0 := 584191054368, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488787356, opp0 := 303892004931, next0 := 584191054368, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toTable 1)]

private noncomputable def p25_sub_504 : DagTree := DagTree.split p25_ent_502 794600152808 p25_ent_503

private noncomputable def p25_sub_505 : DagTree := DagTree.split p25_sub_501 794600149240 p25_sub_504

private noncomputable def p25_ent_506 : DagTree :=
  DagTree.entry 210455232972 303887810579 584153305632 [(1, .toTable 1)]

private noncomputable def p25_ent_507 : DagTree :=
  DagTree.entry 210455232980 303887810571 584153305632 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_sub_508 : DagTree := DagTree.split p25_ent_506 794608538604 p25_ent_507

private noncomputable def p25_ent_509 : DagTree :=
  DagTree.entry 210455233996 303887811091 584153307168 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788428, opp0 := 303892005395, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788428, opp0 := 303892005395, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p25_ent_510 : DagTree :=
  DagTree.entry 210455234204 303887810883 584153307168 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 303887814979, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2895937, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 303887814979, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5359518, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 303892005187, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760211048092, opp0 := 303892005187, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_ent_511 : DagTree :=
  DagTree.entry 210455234260 303887810827 584153307168 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303887814923, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2895872, 8192, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303887814923, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5359583, 790723, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303892005131, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760211048148, opp0 := 303892005131, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_sub_512 : DagTree := DagTree.split p25_ent_510 794608541372 p25_ent_511

private noncomputable def p25_sub_513 : DagTree := DagTree.split p25_ent_509 794608541164 p25_sub_512

private noncomputable def p25_sub_514 : DagTree := DagTree.split p25_sub_508 794608538612 p25_sub_513

private noncomputable def p25_sub_515 : DagTree := DagTree.split p25_sub_505 794608538556 p25_sub_514

noncomputable def p25_chunk_516 : DagTree := p25_sub_515

noncomputable def p25_node_517 : DagTree := DagTree.split p25_chunk_498 794595958508 p25_chunk_516

noncomputable def p25_node_518 : DagTree := DagTree.split p25_node_480 794591765492 p25_node_517

private noncomputable def p25_ent_519 : DagTree :=
  DagTree.entry 210455234332 303887810755 584153307168 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 303892005059, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 303892005059, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p25_ent_520 : DagTree :=
  DagTree.entry 210455234380 303887810707 584153307168 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788812, opp0 := 303892005011, next0 := 584191055904, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788812, opp0 := 303892005011, next0 := 584191055904, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p25_sub_521 : DagTree := DagTree.split p25_ent_519 794608541500 p25_ent_520

private noncomputable def p25_ent_522 : DagTree :=
  DagTree.entry 210472009812 303871033355 584153305248 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227823700, opp0 := 303871037451, next0 := 1133909123232, footprint := 72, threats := ⟨206159216640, 2629762, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760227823700, opp0 := 303871037451, next0 := 1133909123232, footprint := 55, threats := ⟨3271569603, 5625693, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_523 : DagTree :=
  DagTree.entry 210472011412 303871033675 584153307168 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 303871037771, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 2629633, 8256, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 303871037771, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 5625822, 790659, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 303875227979, next0 := 1133913315360, footprint := 68, threats := ⟨206158442496, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 760227825300, opp0 := 303875227979, next0 := 1133913315360, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_524 : DagTree := DagTree.split p25_ent_522 794625315060 p25_ent_523

private noncomputable def p25_sub_525 : DagTree := DagTree.split p25_sub_521 794608541548 p25_sub_524

private noncomputable def p25_ent_526 : DagTree :=
  DagTree.entry 210488787660 303887810835 584186860576 [(6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_527 : DagTree :=
  DagTree.entry 210488791756 303887811859 584186865696 []

private noncomputable def p25_sub_528 : DagTree := DagTree.split p25_ent_526 794675648236 p25_ent_527

private noncomputable def p25_ent_529 : DagTree :=
  DagTree.entry 210488792276 303887811339 584186865696 []

private noncomputable def p25_ent_530 : DagTree :=
  DagTree.entry 210492981336 303887810567 584191053984 [(6, .toExpr 1 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_ent_531 : DagTree :=
  DagTree.entry 210522341788 303921365059 584253968928 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559516, opp0 := 303925559363, next0 := 584392380960, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656559516, opp0 := 303925559363, next0 := 584392380960, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_532 : DagTree := DagTree.split p25_ent_530 794684035320 p25_ent_531

private noncomputable def p25_sub_533 : DagTree := DagTree.split p25_ent_529 794675657972 p25_sub_532

private noncomputable def p25_sub_534 : DagTree := DagTree.split p25_sub_528 794675657452 p25_sub_533

private noncomputable def p25_sub_535 : DagTree := DagTree.split p25_sub_525 794625318580 p25_sub_534

noncomputable def p25_chunk_536 : DagTree := p25_sub_535

private noncomputable def p25_ent_537 : DagTree :=
  DagTree.entry 210522341844 303921365003 584253968928 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_538 : DagTree :=
  DagTree.entry 210522343068 303921365315 584253970464 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 303921369411, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2109505, 12352, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 303921369411, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6145950, 786563, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 303925559619, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 303925559619, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_539 : DagTree := DagTree.split p25_ent_537 794776310772 p25_ent_538

private noncomputable def p25_ent_540 : DagTree :=
  DagTree.entry 210522343116 303921365267 584253970464 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560844, opp0 := 303921369363, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2109440, 12288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560844, opp0 := 303921369363, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6146015, 786627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560844, opp0 := 303925559571, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560844, opp0 := 303925559571, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_541 : DagTree :=
  DagTree.entry 210522343124 303921365259 584253970464 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 303921369355, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2109440, 12288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 303921369355, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6146015, 786627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 303925559563, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 303925559563, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_542 : DagTree := DagTree.split p25_ent_540 794776313580 p25_ent_541

private noncomputable def p25_sub_543 : DagTree := DagTree.split p25_sub_539 794776313532 p25_sub_542

private noncomputable def p25_ent_544 : DagTree :=
  DagTree.entry 210522343196 303921365187 584253970464 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560924, opp0 := 303925559491, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560924, opp0 := 303925559491, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_545 : DagTree :=
  DagTree.entry 210539119000 303904587847 584253968928 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336728, opp0 := 303908782151, next0 := 584392380960, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673336728, opp0 := 303908782151, next0 := 584392380960, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_546 : DagTree := DagTree.split p25_ent_544 794776313660 p25_ent_545

private noncomputable def p25_ent_547 : DagTree :=
  DagTree.entry 210539120276 303904588107 584253970464 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 303904592203, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2109505, 12352, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 303904592203, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6145950, 786563, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 303908782411, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 303908782411, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_548 : DagTree :=
  DagTree.entry 210539120280 303904588103 584253970464 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 303904592199, next0 := 584388192288, footprint := 24, threats := ⟨51118080, 2109505, 12352, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 303904592199, next0 := 584388192288, footprint := 103, threats := ⟨209379668163, 6145950, 786563, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 303908782407, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338008, opp0 := 303908782407, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_549 : DagTree :=
  DagTree.entry 210539120408 303904587975 584253970464 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338136, opp0 := 303908782279, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338136, opp0 := 303908782279, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_550 : DagTree := DagTree.split p25_ent_548 794793090744 p25_ent_549

private noncomputable def p25_sub_551 : DagTree := DagTree.split p25_ent_547 794793090740 p25_sub_550

private noncomputable def p25_sub_552 : DagTree := DagTree.split p25_sub_546 794793087928 p25_sub_551

private noncomputable def p25_sub_553 : DagTree := DagTree.split p25_sub_543 794776313588 p25_sub_552

noncomputable def p25_chunk_554 : DagTree := p25_sub_553

noncomputable def p25_node_555 : DagTree := DagTree.split p25_chunk_536 794776310716 p25_chunk_554

private noncomputable def p25_ent_556 : DagTree :=
  DagTree.entry 218109423752 296741257287 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p25_ent_557 : DagTree :=
  DagTree.entry 224514015640 289929691207 584253968928 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224648233368, opp0 := 289933885511, next0 := 584392380960, footprint := 20, threats := ⟨50343936, 2138624, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 224648233368, opp0 := 289933885511, next0 := 584392380960, footprint := 107, threats := ⟨209380442307, 6116831, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_sub_558 : DagTree := DagTree.split p25_ent_556 802770366872 p25_ent_557

private noncomputable def p25_ent_559 : DagTree :=
  DagTree.entry 224514016664 289929691719 584253970464 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224648234392, opp0 := 289933886023, next0 := 584392382496, footprint := 20, threats := ⟨50343936, 2138624, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 224648234392, opp0 := 289933886023, next0 := 584392382496, footprint := 107, threats := ⟨209380442307, 6116831, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p25_ent_560 : DagTree :=
  DagTree.entry 224514016664 290061812295 584386091040 [(3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 224516113816, opp0 := 290330247751, next0 := 584656623648, footprint := 12, threats := ⟨798720, 2130497, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 224516113816, opp0 := 290330247751, next0 := 584656623648, footprint := 115, threats := ⟨209429987523, 6124958, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p25_sub_561 : DagTree := DagTree.split p25_ent_559 808767987128 p25_ent_560

private noncomputable def p25_sub_562 : DagTree := DagTree.split p25_sub_558 808767984568 p25_sub_561

private noncomputable def p25_ent_563 : DagTree :=
  DagTree.entry 274879742215 206160528072 550850532368 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p25_ent_564 : DagTree :=
  DagTree.entry 274879742231 206160529096 550850533408 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883936535, opp0 := 206160533192, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883936535, opp0 := 206160533192, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746327, opp0 := 206164723400, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746327, opp0 := 206164723400, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234270920, next0 := 551941052448, footprint := 12, threats := ⟨798720, 533128, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234270920, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722327, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_565 : DagTree := DagTree.split p25_ent_563 825730274583 p25_ent_564

private noncomputable def p25_ent_566 : DagTree :=
  DagTree.entry 274879742235 206160529092 550850533408 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p25_ent_567 : DagTree :=
  DagTree.entry 274879742741 206160528586 550850533408 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883937045, opp0 := 206160532682, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883937045, opp0 := 206160532682, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746837, opp0 := 206164722890, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746837, opp0 := 206164722890, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519957, opp0 := 207234270410, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532610, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896519957, opp0 := 207234270410, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_568 : DagTree :=
  DagTree.entry 274879742742 206160528585 550850533408 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883937046, opp0 := 206160532681, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883937046, opp0 := 206160532681, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746838, opp0 := 206164722889, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746838, opp0 := 206164722889, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206177305801, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532673, 65, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206177305801, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722782, 798850, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234270409, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532609, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234270409, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722846, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_569 : DagTree := DagTree.split p25_ent_567 825730276149 p25_ent_568

private noncomputable def p25_sub_570 : DagTree := DagTree.split p25_ent_566 825730275643 p25_sub_569

private noncomputable def p25_sub_571 : DagTree := DagTree.split p25_sub_565 825730275639 p25_sub_570

private noncomputable def p25_sub_572 : DagTree := DagTree.split p25_sub_562 808900107704 p25_sub_571

noncomputable def p25_chunk_573 : DagTree := p25_sub_572

private noncomputable def p25_ent_574 : DagTree :=
  DagTree.entry 274879743239 206160528088 550850533408 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883937543, opp0 := 206160532184, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883937543, opp0 := 206160532184, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747335, opp0 := 206164722392, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747335, opp0 := 206164722392, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896520455, opp0 := 207234269912, next0 := 551941052448, footprint := 12, threats := ⟨798720, 533128, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896520455, opp0 := 207234269912, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722327, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_575 : DagTree :=
  DagTree.entry 274879741966 206160531473 550850535520 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883936270, opp0 := 206160531537, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883936270, opp0 := 206160531537, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742030, opp0 := 206164725777, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742030, opp0 := 206164725777, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p25_sub_576 : DagTree := DagTree.split p25_ent_574 825730276647 p25_ent_575

private noncomputable def p25_ent_577 : DagTree :=
  DagTree.entry 274879741975 206160531656 550850535712 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p25_ent_578 : DagTree :=
  DagTree.entry 274879742038 206160531593 550850535712 [(1, .toTable 1), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742294, opp0 := 206164725897, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742294, opp0 := 206164725897, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p25_sub_579 : DagTree := DagTree.split p25_ent_577 825730277687 p25_ent_578

private noncomputable def p25_sub_580 : DagTree := DagTree.split p25_sub_576 825730277486 p25_sub_579

private noncomputable def p25_ent_581 : DagTree :=
  DagTree.entry 274879742101 206160531530 550850535712 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742357, opp0 := 206164725834, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742357, opp0 := 206164725834, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_582 : DagTree :=
  DagTree.entry 274879742231 206160532168 550850536480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883936535, opp0 := 206160533192, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883936535, opp0 := 206160533192, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743255, opp0 := 206164726472, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743255, opp0 := 206164726472, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234273992, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234273992, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_583 : DagTree := DagTree.split p25_ent_581 825730277813 p25_ent_582

private noncomputable def p25_ent_584 : DagTree :=
  DagTree.entry 274879742487 206160531912 550850536480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883936791, opp0 := 206160532936, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883936791, opp0 := 206160532936, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743511, opp0 := 206164726216, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743511, opp0 := 206164726216, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519703, opp0 := 207234273736, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519703, opp0 := 207234273736, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_585 : DagTree :=
  DagTree.entry 274879742550 206160531849 550850536480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883936854, opp0 := 206160532873, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883936854, opp0 := 206160532873, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743574, opp0 := 206164726153, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743574, opp0 := 206164726153, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519766, opp0 := 207234273673, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519766, opp0 := 207234273673, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_586 : DagTree :=
  DagTree.entry 274879742613 206160531786 550850536480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883936917, opp0 := 206160532810, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883936917, opp0 := 206160532810, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743637, opp0 := 206164726090, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743637, opp0 := 206164726090, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519829, opp0 := 207234273610, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532610, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519829, opp0 := 207234273610, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_587 : DagTree := DagTree.split p25_ent_585 825730279030 p25_ent_586

private noncomputable def p25_sub_588 : DagTree := DagTree.split p25_ent_584 825730278967 p25_sub_587

private noncomputable def p25_sub_589 : DagTree := DagTree.split p25_sub_583 825730278711 p25_sub_588

private noncomputable def p25_sub_590 : DagTree := DagTree.split p25_sub_580 825730277750 p25_sub_589

noncomputable def p25_chunk_591 : DagTree := p25_sub_590

noncomputable def p25_node_592 : DagTree := DagTree.split p25_chunk_573 825730276150 p25_chunk_591

noncomputable def p25_node_593 : DagTree := DagTree.split p25_node_555 794793090872 p25_node_592

noncomputable def p25_node_594 : DagTree := DagTree.split p25_node_518 794608541428 p25_node_593

noncomputable def p25_node_595 : DagTree := DagTree.split p25_node_445 786001826664 p25_node_594

noncomputable def p25_node_596 : DagTree := DagTree.split p25_node_296 777428689340 p25_node_595

private noncomputable def p25_ent_597 : DagTree :=
  DagTree.entry 274879742742 206160531657 550850536480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883937046, opp0 := 206160532681, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883937046, opp0 := 206160532681, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 206164725961, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 206164725961, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234273481, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234273481, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_598 : DagTree :=
  DagTree.entry 274879746070 206160527561 550850535712 [(1, .toTable 1), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746326, opp0 := 206164721865, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746326, opp0 := 206164721865, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 4)]

private noncomputable def p25_sub_599 : DagTree := DagTree.split p25_ent_597 825730279222 p25_ent_598

private noncomputable def p25_ent_600 : DagTree :=
  DagTree.entry 274879746582 206160527817 550850536480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883940886, opp0 := 206160528841, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883940886, opp0 := 206160528841, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747606, opp0 := 206164722121, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747606, opp0 := 206164722121, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896523798, opp0 := 207234269641, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896523798, opp0 := 207234269641, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_601 : DagTree :=
  DagTree.entry 274879741975 206160539720 550850543776 [(1, .toTable 1), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758359, opp0 := 206164734024, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758359, opp0 := 206164734024, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p25_sub_602 : DagTree := DagTree.split p25_ent_600 825730283062 p25_ent_601

private noncomputable def p25_sub_603 : DagTree := DagTree.split p25_sub_599 825730281782 p25_sub_602

private noncomputable def p25_ent_604 : DagTree :=
  DagTree.entry 274879741981 206160539714 550850543776 [(1, .toTable 1), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758365, opp0 := 206164734018, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758365, opp0 := 206164734018, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 2)]

private noncomputable def p25_ent_605 : DagTree :=
  DagTree.entry 274879742231 206160539848 550850544160 [(2, .toTable 2)]

private noncomputable def p25_sub_606 : DagTree := DagTree.split p25_ent_604 825730285757 p25_ent_605

private noncomputable def p25_ent_607 : DagTree :=
  DagTree.entry 274879742237 206160539842 550850544160 [(2, .toTable 2)]

private noncomputable def p25_ent_608 : DagTree :=
  DagTree.entry 274879742357 206160539722 550850544160 [(2, .toTable 2)]

private noncomputable def p25_sub_609 : DagTree := DagTree.split p25_ent_607 825730286397 p25_ent_608

private noncomputable def p25_sub_610 : DagTree := DagTree.split p25_sub_606 825730286391 p25_sub_609

private noncomputable def p25_sub_611 : DagTree := DagTree.split p25_sub_603 825730285751 p25_sub_610

noncomputable def p25_chunk_612 : DagTree := p25_sub_611

private noncomputable def p25_ent_613 : DagTree :=
  DagTree.entry 274879758350 206160539665 550850560096 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952654, opp0 := 206160539729, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952654, opp0 := 206160539729, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758414, opp0 := 206164733969, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758414, opp0 := 206164733969, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535566, opp0 := 207234281489, next0 := 551941079136, footprint := 10, threats := ⟨786624, 533121, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896535566, opp0 := 207234281489, next0 := 551941079136, footprint := 117, threats := ⟨209429999619, 7722334, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_614 : DagTree :=
  DagTree.entry 274879758422 206160539785 550850560288 []

private noncomputable def p25_sub_615 : DagTree := DagTree.split p25_ent_613 825730318446 p25_ent_614

private noncomputable def p25_ent_616 : DagTree :=
  DagTree.entry 274879762454 206160535753 550850560288 []

private noncomputable def p25_ent_617 : DagTree :=
  DagTree.entry 274879758343 206160572424 550850592848 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p25_sub_618 : DagTree := DagTree.split p25_ent_616 825730322742 p25_ent_617

private noncomputable def p25_sub_619 : DagTree := DagTree.split p25_sub_615 825730318710 p25_sub_618

private noncomputable def p25_ent_620 : DagTree :=
  DagTree.entry 274879758359 206160572488 550850592928 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952663, opp0 := 206160638024, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952663, opp0 := 206160638024, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879823895, opp0 := 206164766792, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879823895, opp0 := 206164766792, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234314312, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234314312, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_621 : DagTree :=
  DagTree.entry 274879758363 206160572484 550850592928 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535579, opp0 := 207234314308, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535579, opp0 := 207234314308, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_622 : DagTree := DagTree.split p25_ent_620 825730351287 p25_ent_621

private noncomputable def p25_ent_623 : DagTree :=
  DagTree.entry 274879758407 206160572440 550850592928 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952711, opp0 := 206160637976, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952711, opp0 := 206160637976, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879823943, opp0 := 206164766744, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879823943, opp0 := 206164766744, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535623, opp0 := 207234314264, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535623, opp0 := 207234314264, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_624 : DagTree :=
  DagTree.entry 274879758414 206160572433 550850592928 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952718, opp0 := 206160637969, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952718, opp0 := 206160637969, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879823950, opp0 := 206164766737, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879823950, opp0 := 206164766737, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535630, opp0 := 207234314257, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532608, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535630, opp0 := 207234314257, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722847, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_625 : DagTree :=
  DagTree.entry 274879758426 206160572421 550850592928 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535642, opp0 := 207234314245, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532608, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535642, opp0 := 207234314245, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722847, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_626 : DagTree := DagTree.split p25_ent_624 825730351342 p25_ent_625

private noncomputable def p25_sub_627 : DagTree := DagTree.split p25_ent_623 825730351335 p25_sub_626

private noncomputable def p25_sub_628 : DagTree := DagTree.split p25_sub_622 825730351291 p25_sub_627

private noncomputable def p25_sub_629 : DagTree := DagTree.split p25_sub_619 825730351191 p25_sub_628

noncomputable def p25_chunk_630 : DagTree := p25_sub_629

noncomputable def p25_node_631 : DagTree := DagTree.split p25_chunk_612 825730286517 p25_chunk_630

private noncomputable def p25_ent_632 : DagTree :=
  DagTree.entry 274879758619 206160572612 550850593312 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_633 : DagTree :=
  DagTree.entry 274879758682 206160572549 550850593312 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_sub_634 : DagTree := DagTree.split p25_ent_632 825730351931 p25_ent_633

private noncomputable def p25_ent_635 : DagTree :=
  DagTree.entry 274879774743 206160556104 550850592928 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969047, opp0 := 206160621640, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969047, opp0 := 206160621640, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840279, opp0 := 206164750408, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840279, opp0 := 206164750408, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896551959, opp0 := 207234297928, next0 := 551941111968, footprint := 12, threats := ⟨798720, 533128, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896551959, opp0 := 207234297928, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722327, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_636 : DagTree :=
  DagTree.entry 274879774749 206160556098 550850592928 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969053, opp0 := 206160621634, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969053, opp0 := 206160621634, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840285, opp0 := 206164750402, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840285, opp0 := 206164750402, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896551965, opp0 := 207234297922, next0 := 551941111968, footprint := 12, threats := ⟨798720, 533122, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896551965, opp0 := 207234297922, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722333, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_637 : DagTree := DagTree.split p25_ent_635 825730367671 p25_ent_636

private noncomputable def p25_sub_638 : DagTree := DagTree.split p25_sub_634 825730351994 p25_sub_637

private noncomputable def p25_ent_639 : DagTree :=
  DagTree.entry 274879774875 206160556356 550850593312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969179, opp0 := 206160621892, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969179, opp0 := 206160621892, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840411, opp0 := 206164750660, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840411, opp0 := 206164750660, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552091, opp0 := 207234298180, next0 := 551941112352, footprint := 12, threats := ⟨798720, 532996, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896552091, opp0 := 207234298180, next0 := 551941112352, footprint := 115, threats := ⟨209429987523, 7722459, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_640 : DagTree :=
  DagTree.entry 274879774999 206160556232 550850593312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840535, opp0 := 206164750536, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840535, opp0 := 206164750536, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_641 : DagTree := DagTree.split p25_ent_639 825730368187 p25_ent_640

private noncomputable def p25_ent_642 : DagTree :=
  DagTree.entry 274879775005 206160556226 550850593312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969309, opp0 := 206160621762, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969309, opp0 := 206160621762, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840541, opp0 := 206164750530, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840541, opp0 := 206164750530, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552221, opp0 := 207234298050, next0 := 551941112352, footprint := 12, threats := ⟨798720, 533122, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896552221, opp0 := 207234298050, next0 := 551941112352, footprint := 115, threats := ⟨209429987523, 7722333, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_643 : DagTree :=
  DagTree.entry 274879775125 206160556106 550850593312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969429, opp0 := 206160621642, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969429, opp0 := 206160621642, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840661, opp0 := 206164750410, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840661, opp0 := 206164750410, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552341, opp0 := 207234297930, next0 := 551941112352, footprint := 12, threats := ⟨798720, 533000, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896552341, opp0 := 207234297930, next0 := 551941112352, footprint := 115, threats := ⟨209429987523, 7722455, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_644 : DagTree :=
  DagTree.entry 274879775629 206160557138 550850594848 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969933, opp0 := 206160622674, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969933, opp0 := 206160622674, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841165, opp0 := 206164751442, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841165, opp0 := 206164751442, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552845, opp0 := 207234298962, next0 := 551941113888, footprint := 12, threats := ⟨798720, 532496, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896552845, opp0 := 207234298962, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7722959, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_645 : DagTree := DagTree.split p25_ent_643 825730368437 p25_ent_644

private noncomputable def p25_sub_646 : DagTree := DagTree.split p25_ent_642 825730368317 p25_sub_645

private noncomputable def p25_sub_647 : DagTree := DagTree.split p25_sub_641 825730368311 p25_sub_646

private noncomputable def p25_sub_648 : DagTree := DagTree.split p25_sub_638 825730367677 p25_sub_647

noncomputable def p25_chunk_649 : DagTree := p25_sub_648

private noncomputable def p25_ent_650 : DagTree :=
  DagTree.entry 274879775899 206160556868 550850594848 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970203, opp0 := 206160622404, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970203, opp0 := 206160622404, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841435, opp0 := 206164751172, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841435, opp0 := 206164751172, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553115, opp0 := 207234298692, next0 := 551941113888, footprint := 12, threats := ⟨798720, 532996, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553115, opp0 := 207234298692, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7722459, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_651 : DagTree :=
  DagTree.entry 274879776029 206160556738 550850594848 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970333, opp0 := 206160622274, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970333, opp0 := 206160622274, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841565, opp0 := 206164751042, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841565, opp0 := 206164751042, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553245, opp0 := 207234298562, next0 := 551941113888, footprint := 12, threats := ⟨798720, 533122, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553245, opp0 := 207234298562, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7722333, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_652 : DagTree := DagTree.split p25_ent_650 825730370747 p25_ent_651

private noncomputable def p25_ent_653 : DagTree :=
  DagTree.entry 274879776149 206160556618 550850594848 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883970453, opp0 := 206160622154, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883970453, opp0 := 206160622154, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879841685, opp0 := 206164750922, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879841685, opp0 := 206164750922, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896553365, opp0 := 207234298442, next0 := 551941113888, footprint := 12, threats := ⟨798720, 533000, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896553365, opp0 := 207234298442, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7722455, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_654 : DagTree :=
  DagTree.entry 274879758359 206160637960 550850658400 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952663, opp0 := 206160638024, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952663, opp0 := 206160638024, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758423, opp0 := 206164832264, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758423, opp0 := 206164832264, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234379784, next0 := 551941177440, footprint := 10, threats := ⟨786624, 533128, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234379784, next0 := 551941177440, footprint := 117, threats := ⟨209429999619, 7722327, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_655 : DagTree := DagTree.split p25_ent_653 825730370997 p25_ent_654

private noncomputable def p25_sub_656 : DagTree := DagTree.split p25_sub_652 825730370877 p25_sub_655

private noncomputable def p25_ent_657 : DagTree :=
  DagTree.entry 274879758363 206160637956 550850658400 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p25_ent_658 : DagTree :=
  DagTree.entry 274879758365 206160637954 550850658400 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883952669, opp0 := 206160638018, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883952669, opp0 := 206160638018, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758429, opp0 := 206164832258, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758429, opp0 := 206164832258, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207234379778, next0 := 551941177440, footprint := 10, threats := ⟨786624, 533122, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207234379778, next0 := 551941177440, footprint := 117, threats := ⟨209429999619, 7722333, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_659 : DagTree := DagTree.split p25_ent_657 825730416763 p25_ent_658

private noncomputable def p25_ent_660 : DagTree :=
  DagTree.entry 274879758491 206160638020 550850658592 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206164832324, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206164832324, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206177415236, next0 := 550867436064, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206177415236, next0 := 550867436064, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 207234379844, next0 := 551924400672, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 207234379844, next0 := 551924400672, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_661 : DagTree :=
  DagTree.entry 274879758554 206160637957 550850658592 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206164832261, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206164832261, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206177415173, next0 := 550867436064, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206177415173, next0 := 550867436064, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 207234379781, next0 := 551924400672, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 207234379781, next0 := 551924400672, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_662 : DagTree :=
  DagTree.entry 274879758795 206160638484 550850659360 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883953099, opp0 := 206160639508, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883953099, opp0 := 206160639508, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206164832788, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206164832788, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206177415700, next0 := 550867437600, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206177415700, next0 := 550867437600, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207234380308, next0 := 551924402208, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207234380308, next0 := 551924402208, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_663 : DagTree := DagTree.split p25_ent_661 825730417146 p25_ent_662

private noncomputable def p25_sub_664 : DagTree := DagTree.split p25_ent_660 825730417083 p25_sub_663

private noncomputable def p25_sub_665 : DagTree := DagTree.split p25_sub_659 825730416765 p25_sub_664

private noncomputable def p25_sub_666 : DagTree := DagTree.split p25_sub_656 825730416759 p25_sub_665

noncomputable def p25_chunk_667 : DagTree := p25_sub_666

noncomputable def p25_node_668 : DagTree := DagTree.split p25_chunk_649 825730370477 p25_chunk_667

noncomputable def p25_node_669 : DagTree := DagTree.split p25_node_631 825730351354 p25_node_668

private noncomputable def p25_ent_670 : DagTree :=
  DagTree.entry 274879775133 206160622146 550850659360 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883969437, opp0 := 206160623170, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883969437, opp0 := 206160623170, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879776157, opp0 := 206164816450, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879776157, opp0 := 206164816450, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552349, opp0 := 207234363970, next0 := 551941178400, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896552349, opp0 := 207234363970, next0 := 551941178400, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_671 : DagTree :=
  DagTree.entry 274879742215 206164721864 550854726160 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746311, opp0 := 206164721880, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746311, opp0 := 206164721880, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484039, opp0 := 206181499080, next0 := 551945245200, footprint := 5, threats := ⟨12291, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 275953484039, opp0 := 206181499080, next0 := 551945245200, footprint := 122, threats := ⟨209430773952, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519431, opp0 := 207238463688, next0 := 551945245200, footprint := 5, threats := ⟨12291, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 274896519431, opp0 := 207238463688, next0 := 551945245200, footprint := 122, threats := ⟨209430773952, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_sub_672 : DagTree := DagTree.split p25_ent_670 825730434493 p25_ent_671

private noncomputable def p25_ent_673 : DagTree :=
  DagTree.entry 274879742231 206164722376 550854726688 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746327, opp0 := 206164723400, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746327, opp0 := 206164723400, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743255, opp0 := 206164726472, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743255, opp0 := 206164726472, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484055, opp0 := 206181499592, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484055, opp0 := 206181499592, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207238464200, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207238464200, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_674 : DagTree :=
  DagTree.entry 274879742235 206164722372 550854726688 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p25_sub_675 : DagTree := DagTree.split p25_ent_673 825734468919 p25_ent_674

private noncomputable def p25_sub_676 : DagTree := DagTree.split p25_sub_672 825734468375 p25_sub_675

private noncomputable def p25_ent_677 : DagTree :=
  DagTree.entry 274879742741 206164721866 550854726688 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746837, opp0 := 206164722890, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746837, opp0 := 206164722890, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743765, opp0 := 206164725962, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743765, opp0 := 206164725962, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484565, opp0 := 206181499082, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484565, opp0 := 206181499082, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519957, opp0 := 207238463690, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896519957, opp0 := 207238463690, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_678 : DagTree :=
  DagTree.entry 274879742742 206164721865 550854726688 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746838, opp0 := 206164722889, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746838, opp0 := 206164722889, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 206164725961, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 206164725961, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206181499081, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206181499081, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207238463689, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207238463689, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_679 : DagTree := DagTree.split p25_ent_677 825734469429 p25_ent_678

private noncomputable def p25_ent_680 : DagTree :=
  DagTree.entry 274879746323 206164721868 550854730272 [(1, .toTable 5), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_681 : DagTree :=
  DagTree.entry 274879746331 206164723396 550854731808 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879762715, opp0 := 206164731588, next0 := 550854756384, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879762715, opp0 := 206164731588, next0 := 550854756384, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_682 : DagTree :=
  DagTree.entry 274879742170 206164733957 550854738208 [(1, .toTable 2), (2, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953483994, opp0 := 206181511173, next0 := 551945257248, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 275953483994, opp0 := 206181511173, next0 := 551945257248, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519386, opp0 := 207238475781, next0 := 551945257248, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274896519386, opp0 := 207238475781, next0 := 551945257248, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_683 : DagTree := DagTree.split p25_ent_681 825734478139 p25_ent_682

private noncomputable def p25_sub_684 : DagTree := DagTree.split p25_ent_680 825734476595 p25_sub_683

private noncomputable def p25_sub_685 : DagTree := DagTree.split p25_sub_679 825734469430 p25_sub_684

private noncomputable def p25_sub_686 : DagTree := DagTree.split p25_sub_676 825734468923 p25_sub_685

noncomputable def p25_chunk_687 : DagTree := p25_sub_686

private noncomputable def p25_ent_688 : DagTree :=
  DagTree.entry 274879746835 206164730060 550854738976 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747859, opp0 := 206164746444, next0 := 550854756384, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747859, opp0 := 206164746444, next0 := 550854756384, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_689 : DagTree :=
  DagTree.entry 274879750919 206164742344 550854755344 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879751943, opp0 := 206164742360, next0 := 550854756384, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879751943, opp0 := 206164742360, next0 := 550854756384, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879750935, opp0 := 206164743368, next0 := 550854756384, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879750935, opp0 := 206164743368, next0 := 550854756384, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953492743, opp0 := 206181519560, next0 := 551945274384, footprint := 3, threats := ⟨195, 520, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 275953492743, opp0 := 206181519560, next0 := 551945274384, footprint := 124, threats := ⟨209430786048, 8254935, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896528135, opp0 := 207238484168, next0 := 551945274384, footprint := 3, threats := ⟨195, 520, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 274896528135, opp0 := 207238484168, next0 := 551945274384, footprint := 124, threats := ⟨209430786048, 8254935, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_sub_690 : DagTree := DagTree.split p25_ent_688 825734485811 p25_ent_689

private noncomputable def p25_ent_691 : DagTree :=
  DagTree.entry 274879758343 206164733960 550854754384 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758407, opp0 := 206164733976, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758407, opp0 := 206164733976, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758359, opp0 := 206164734024, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758359, opp0 := 206164734024, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953500167, opp0 := 206181511176, next0 := 551945273424, footprint := 3, threats := ⟨195, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 275953500167, opp0 := 206181511176, next0 := 551945273424, footprint := 124, threats := ⟨209430786048, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535559, opp0 := 207238475784, next0 := 551945273424, footprint := 3, threats := ⟨195, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 274896535559, opp0 := 207238475784, next0 := 551945273424, footprint := 124, threats := ⟨209430786048, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_ent_692 : DagTree :=
  DagTree.entry 274879758363 206164734020 550854754464 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758619, opp0 := 206164734148, next0 := 550854754848, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758619, opp0 := 206164734148, next0 := 550854754848, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toTable 1)]

private noncomputable def p25_sub_693 : DagTree := DagTree.split p25_ent_691 825734512727 p25_ent_692

private noncomputable def p25_sub_694 : DagTree := DagTree.split p25_sub_690 825734506263 p25_sub_693

private noncomputable def p25_ent_695 : DagTree :=
  DagTree.entry 274879758426 206164733957 550854754464 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758682, opp0 := 206164734085, next0 := 550854754848, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758682, opp0 := 206164734085, next0 := 550854754848, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toTable 1)]

private noncomputable def p25_ent_696 : DagTree :=
  DagTree.entry 274879758554 206164734213 550854754848 [(1, .toTable 2)]

private noncomputable def p25_sub_697 : DagTree := DagTree.split p25_ent_695 825734512890 p25_ent_696

private noncomputable def p25_ent_698 : DagTree :=
  DagTree.entry 274879750935 206164775112 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879816471, opp0 := 206164776136, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879816471, opp0 := 206164776136, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879751959, opp0 := 206164840648, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2195456, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879751959, opp0 := 206164840648, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6059999, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953492759, opp0 := 206181552328, next0 := 551945307168, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953492759, opp0 := 206181552328, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896528151, opp0 := 207238516936, next0 := 551945307168, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896528151, opp0 := 207238516936, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_699 : DagTree :=
  DagTree.entry 274879758359 206164766728 550854787168 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879823895, opp0 := 206164766792, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879823895, opp0 := 206164766792, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758423, opp0 := 206164832264, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758423, opp0 := 206164832264, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953500183, opp0 := 206181543944, next0 := 551945306208, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953500183, opp0 := 206181543944, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207238508552, next0 := 551945306208, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207238508552, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_700 : DagTree :=
  DagTree.entry 274879758491 206164766788 550854787360 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206164832324, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206164832324, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206181544004, next0 := 550871564832, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 206181544004, next0 := 550871564832, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 207238508612, next0 := 551928529440, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274879758747, opp0 := 207238508612, next0 := 551928529440, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_701 : DagTree := DagTree.split p25_ent_699 825734545527 p25_ent_700

private noncomputable def p25_sub_702 : DagTree := DagTree.split p25_ent_698 825734539063 p25_sub_701

private noncomputable def p25_sub_703 : DagTree := DagTree.split p25_sub_697 825734513402 p25_sub_702

private noncomputable def p25_sub_704 : DagTree := DagTree.split p25_sub_694 825734512827 p25_sub_703

noncomputable def p25_chunk_705 : DagTree := p25_sub_704

noncomputable def p25_node_706 : DagTree := DagTree.split p25_chunk_687 825734480378 p25_chunk_705

private noncomputable def p25_ent_707 : DagTree :=
  DagTree.entry 274879758554 206164766725 550854787360 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206164832261, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206164832261, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206181543941, next0 := 550871564832, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 206181543941, next0 := 550871564832, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 207238508549, next0 := 551928529440, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274879758810, opp0 := 207238508549, next0 := 551928529440, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_708 : DagTree :=
  DagTree.entry 274879758795 206164767252 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879824331, opp0 := 206164768276, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879824331, opp0 := 206164768276, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206164832788, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206164832788, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206181544468, next0 := 550871566368, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 206181544468, next0 := 550871566368, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207238509076, next0 := 551928530976, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207238509076, next0 := 551928530976, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_709 : DagTree := DagTree.split p25_ent_707 825734545914 p25_ent_708

private noncomputable def p25_ent_710 : DagTree :=
  DagTree.entry 274879774875 206164750404 550854787360 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840411, opp0 := 206164750660, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840411, opp0 := 206164750660, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879775131, opp0 := 206164815940, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879775131, opp0 := 206164815940, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953516699, opp0 := 206181527620, next0 := 551945306400, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953516699, opp0 := 206181527620, next0 := 551945306400, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552091, opp0 := 207238492228, next0 := 551945306400, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896552091, opp0 := 207238492228, next0 := 551945306400, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_711 : DagTree :=
  DagTree.entry 274879774938 206164750341 550854787360 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840474, opp0 := 206164750597, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840474, opp0 := 206164750597, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879775194, opp0 := 206164815877, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879775194, opp0 := 206164815877, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953516762, opp0 := 206181527557, next0 := 551945306400, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953516762, opp0 := 206181527557, next0 := 551945306400, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552154, opp0 := 207238492165, next0 := 551945306400, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896552154, opp0 := 207238492165, next0 := 551945306400, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_712 : DagTree := DagTree.split p25_ent_710 825734562235 p25_ent_711

private noncomputable def p25_sub_713 : DagTree := DagTree.split p25_sub_709 825734546923 p25_sub_712

private noncomputable def p25_ent_714 : DagTree :=
  DagTree.entry 274879775127 206164750920 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840663, opp0 := 206164751944, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840663, opp0 := 206164751944, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879776151, opp0 := 206164816456, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879776151, opp0 := 206164816456, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953516951, opp0 := 206181528136, next0 := 551945307168, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953516951, opp0 := 206181528136, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552343, opp0 := 207238492744, next0 := 551945307168, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896552343, opp0 := 207238492744, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_715 : DagTree :=
  DagTree.entry 274879775133 206164750914 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879840669, opp0 := 206164751938, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879840669, opp0 := 206164751938, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879776157, opp0 := 206164816450, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879776157, opp0 := 206164816450, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953516957, opp0 := 206181528130, next0 := 551945307168, footprint := 6, threats := ⟨12480, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953516957, opp0 := 206181528130, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896552349, opp0 := 207238492738, next0 := 551945307168, footprint := 6, threats := ⟨12480, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896552349, opp0 := 207238492738, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_716 : DagTree := DagTree.split p25_ent_714 825734563255 p25_ent_715

private noncomputable def p25_ent_717 : DagTree :=
  DagTree.entry 274879783191 206164742856 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879848727, opp0 := 206164743880, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879848727, opp0 := 206164743880, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879784215, opp0 := 206164808392, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2162688, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879784215, opp0 := 206164808392, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6092767, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953525015, opp0 := 206181520072, next0 := 551945307168, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953525015, opp0 := 206181520072, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896560407, opp0 := 207238484680, next0 := 551945307168, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896560407, opp0 := 207238484680, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_718 : DagTree :=
  DagTree.entry 274879791115 206164733972 550854787168 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879856651, opp0 := 206164734036, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879856651, opp0 := 206164734036, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791179, opp0 := 206164799508, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879791179, opp0 := 206164799508, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511188, next0 := 551945306208, footprint := 6, threats := ⟨12480, 528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511188, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475796, next0 := 551945306208, footprint := 6, threats := ⟨12480, 528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475796, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_719 : DagTree :=
  DagTree.entry 274879791118 206164733969 550854787168 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879856654, opp0 := 206164734033, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879856654, opp0 := 206164734033, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791182, opp0 := 206164799505, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879791182, opp0 := 206164799505, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532942, opp0 := 206181511185, next0 := 551945306208, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953532942, opp0 := 206181511185, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568334, opp0 := 207238475793, next0 := 551945306208, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896568334, opp0 := 207238475793, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_720 : DagTree := DagTree.split p25_ent_718 825734578283 p25_ent_719

private noncomputable def p25_sub_721 : DagTree := DagTree.split p25_ent_717 825734571319 p25_sub_720

private noncomputable def p25_sub_722 : DagTree := DagTree.split p25_sub_716 825734563261 p25_sub_721

private noncomputable def p25_sub_723 : DagTree := DagTree.split p25_sub_713 825734562298 p25_sub_722

noncomputable def p25_chunk_724 : DagTree := p25_sub_723

private noncomputable def p25_ent_725 : DagTree :=
  DagTree.entry 274879791115 206164734020 550854787216 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879856651, opp0 := 206164734036, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879856651, opp0 := 206164734036, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 206164799556, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 206164799556, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511236, next0 := 551945306256, footprint := 5, threats := ⟨12291, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511236, next0 := 551945306256, footprint := 122, threats := ⟨209430773952, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475844, next0 := 551945306256, footprint := 5, threats := ⟨12291, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475844, next0 := 551945306256, footprint := 122, threats := ⟨209430773952, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_ent_726 : DagTree :=
  DagTree.entry 274879791131 206164734148 550854787360 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791387, opp0 := 206164799684, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879791387, opp0 := 206164799684, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791387, opp0 := 206181511364, next0 := 550871564832, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274879791387, opp0 := 206181511364, next0 := 550871564832, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791387, opp0 := 207238475972, next0 := 551928529440, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274879791387, opp0 := 207238475972, next0 := 551928529440, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p25_sub_727 : DagTree := DagTree.split p25_ent_725 825734578331 p25_ent_726

private noncomputable def p25_ent_728 : DagTree :=
  DagTree.entry 274879791322 206164734725 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879856858, opp0 := 206164735749, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879856858, opp0 := 206164735749, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879792346, opp0 := 206164800261, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879792346, opp0 := 206164800261, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953533146, opp0 := 206181511941, next0 := 551945307168, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953533146, opp0 := 206181511941, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568538, opp0 := 207238476549, next0 := 551945307168, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896568538, opp0 := 207238476549, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_729 : DagTree :=
  DagTree.entry 274879758427 206164832260 550854852768 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758683, opp0 := 206164832388, next0 := 550854853152, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758683, opp0 := 206164832388, next0 := 550854853152, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toTable 1)]

private noncomputable def p25_sub_730 : DagTree := DagTree.split p25_ent_728 825734579450 p25_ent_729

private noncomputable def p25_sub_731 : DagTree := DagTree.split p25_sub_727 825734578491 p25_sub_730

private noncomputable def p25_ent_732 : DagTree :=
  DagTree.entry 274879791115 206164799492 550854852688 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791179, opp0 := 206164799508, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879791179, opp0 := 206164799508, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 206164799556, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 206164799556, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181576708, next0 := 551945371728, footprint := 3, threats := ⟨195, 16, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181576708, next0 := 551945371728, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238541316, next0 := 551945371728, footprint := 3, threats := ⟨195, 16, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238541316, next0 := 551945371728, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_ent_733 : DagTree :=
  DagTree.entry 274883944589 206160532306 550854738976 [(1, .toTable 5), (2, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_sub_734 : DagTree := DagTree.split p25_ent_732 825734643803 p25_ent_733

private noncomputable def p25_ent_735 : DagTree :=
  DagTree.entry 274883977357 206160548690 550854788128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274884042893, opp0 := 206160549714, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274884042893, opp0 := 206160549714, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274883978381, opp0 := 206160614226, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274883978381, opp0 := 206160614226, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274900754573, opp0 := 207234290514, next0 := 551945307168, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274900754573, opp0 := 207234290514, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_736 : DagTree :=
  DagTree.entry 274879741966 206177304593 550867308640 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953483790, opp0 := 206181498897, next0 := 551945244768, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953483790, opp0 := 206181498897, next0 := 551945244768, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p25_ent_737 : DagTree :=
  DagTree.entry 274879742038 206177304713 550867308832 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742294, opp0 := 207251046537, next0 := 551941050912, footprint := 12, threats := ⟨798720, 799368, 1, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879742294, opp0 := 207251046537, next0 := 551941050912, footprint := 115, threats := ⟨209429987523, 7456087, 798914, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_738 : DagTree := DagTree.split p25_ent_736 825747050606 p25_ent_737

private noncomputable def p25_sub_739 : DagTree := DagTree.split p25_ent_735 825738765485 p25_sub_738

private noncomputable def p25_sub_740 : DagTree := DagTree.split p25_sub_734 825738683565 p25_sub_739

private noncomputable def p25_sub_741 : DagTree := DagTree.split p25_sub_731 825734611195 p25_sub_740

noncomputable def p25_chunk_742 : DagTree := p25_sub_741

noncomputable def p25_node_743 : DagTree := DagTree.split p25_chunk_724 825734578286 p25_chunk_742

noncomputable def p25_node_744 : DagTree := DagTree.split p25_node_706 825734545851 p25_node_743

noncomputable def p25_node_745 : DagTree := DagTree.split p25_node_669 825730418155 p25_node_744

private noncomputable def p25_ent_746 : DagTree :=
  DagTree.entry 274879742042 206177304709 550867308832 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p25_ent_747 : DagTree :=
  DagTree.entry 274879742094 206177304657 550867308832 [(1, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953483918, opp0 := 206181498961, next0 := 551945244960, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 275953483918, opp0 := 206181498961, next0 := 551945244960, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742350, opp0 := 207251046481, next0 := 551941050912, footprint := 12, threats := ⟨798720, 799297, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879742350, opp0 := 207251046481, next0 := 551941050912, footprint := 115, threats := ⟨209429987523, 7456158, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_sub_748 : DagTree := DagTree.split p25_ent_746 825747050874 p25_ent_747

private noncomputable def p25_ent_749 : DagTree :=
  DagTree.entry 274879742550 206177304969 550867309600 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484374, opp0 := 206177305993, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532608, 1, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 275953484374, opp0 := 206177305993, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722847, 798914, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484374, opp0 := 206181499273, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484374, opp0 := 206181499273, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743574, opp0 := 207251046793, next0 := 551941052448, footprint := 12, threats := ⟨798720, 798848, 1, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879743574, opp0 := 207251046793, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7456607, 798914, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_750 : DagTree :=
  DagTree.entry 274879742554 206177304965 550867309600 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484378, opp0 := 206177305989, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532612, 1, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 275953484378, opp0 := 206177305989, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722843, 798914, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484378, opp0 := 206181499269, next0 := 551945245728, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484378, opp0 := 206181499269, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743578, opp0 := 207251046789, next0 := 551941052448, footprint := 12, threats := ⟨798720, 798852, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879743578, opp0 := 207251046789, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7456603, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_751 : DagTree := DagTree.split p25_ent_749 825747052150 p25_ent_750

private noncomputable def p25_sub_752 : DagTree := DagTree.split p25_sub_748 825747050926 p25_sub_751

private noncomputable def p25_ent_753 : DagTree :=
  DagTree.entry 274879742742 206177304777 550867309600 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206177305801, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532673, 65, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206177305801, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722782, 798850, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206181499081, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484566, opp0 := 206181499081, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 207251046601, next0 := 551941052448, footprint := 12, threats := ⟨798720, 798913, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 207251046601, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7456542, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_754 : DagTree :=
  DagTree.entry 274879746190 206177304913 550867313184 [(2, .toTable 2)]

private noncomputable def p25_sub_755 : DagTree := DagTree.split p25_ent_753 825747052342 p25_ent_754

private noncomputable def p25_ent_756 : DagTree :=
  DagTree.entry 274879762574 206177313105 550867337760 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879763086, opp0 := 207251054929, next0 := 551941080096, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274879763086, opp0 := 207251054929, next0 := 551941080096, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_757 : DagTree :=
  DagTree.entry 274879763598 206177313617 550867339296 [(2, .toTable 5), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879796366, opp0 := 207251055441, next0 := 551941113888, footprint := 12, threats := ⟨798720, 799297, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879796366, opp0 := 207251055441, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7456158, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_758 : DagTree := DagTree.split p25_ent_756 825747100334 p25_ent_757

private noncomputable def p25_sub_759 : DagTree := DagTree.split p25_sub_755 825747059374 p25_sub_758

private noncomputable def p25_sub_760 : DagTree := DagTree.split p25_sub_752 825747052154 p25_sub_759

noncomputable def p25_chunk_761 : DagTree := p25_sub_760

private noncomputable def p25_ent_762 : DagTree :=
  DagTree.entry 274879763086 206177345873 550867371040 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953504910, opp0 := 206181540177, next0 := 551945307168, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953504910, opp0 := 206181540177, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879764110, opp0 := 207251087697, next0 := 551941113888, footprint := 12, threats := ⟨798720, 798785, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879764110, opp0 := 207251087697, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7456670, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_763 : DagTree :=
  DagTree.entry 274879742038 206181498889 550871503008 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742166, opp0 := 207255240713, next0 := 551945244960, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274879742166, opp0 := 207255240713, next0 := 551945244960, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_764 : DagTree := DagTree.split p25_ent_762 825747134126 p25_ent_763

private noncomputable def p25_ent_765 : DagTree :=
  DagTree.entry 274879742042 206181498885 550871503008 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742170, opp0 := 207255240709, next0 := 551945244960, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274879742170, opp0 := 207255240709, next0 := 551945244960, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_766 : DagTree :=
  DagTree.entry 274879742294 206181499017 550871503392 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484118, opp0 := 206181499529, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953484118, opp0 := 206181499529, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130440, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742806, opp0 := 207255240841, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274879742806, opp0 := 207255240841, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953484118, opp0 := 755937312905, next0 := 1101701059104, footprint := 68, threats := ⟨206158442496, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 275953484118, opp0 := 755937312905, next0 := 1101701059104, footprint := 59, threats := ⟨3272343747, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_767 : DagTree := DagTree.split p25_ent_765 825751245050 p25_ent_766

private noncomputable def p25_sub_768 : DagTree := DagTree.split p25_sub_764 825751245046 p25_sub_767

private noncomputable def p25_ent_769 : DagTree :=
  DagTree.entry 274879742298 206181499013 550871503392 [(1, .toTable 1), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742810, opp0 := 207255240837, next0 := 551945245728, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274879742810, opp0 := 207255240837, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_770 : DagTree :=
  DagTree.entry 274879743322 206181499525 550871504928 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852186, opp0 := 206215053957, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852186, opp0 := 206215053957, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p25_sub_771 : DagTree := DagTree.split p25_ent_769 825751245690 p25_ent_770

private noncomputable def p25_ent_772 : DagTree :=
  DagTree.entry 274879743818 206181499029 550871504928 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852682, opp0 := 206215053461, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852682, opp0 := 206215053461, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953485642, opp0 := 755937312917, next0 := 1101701060640, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 275953485642, opp0 := 755937312917, next0 := 1101701060640, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_773 : DagTree :=
  DagTree.entry 274879746835 206181499084 550871508000 [(1, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855699, opp0 := 206215053516, next0 := 550972171296, footprint := 34, threats := ⟨3221225664, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946855699, opp0 := 206215053516, next0 := 550972171296, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953488659, opp0 := 755937312972, next0 := 1101701063712, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 275953488659, opp0 := 755937312972, next0 := 1101701063712, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_774 : DagTree :=
  DagTree.entry 274879746766 206181508369 550871517216 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855630, opp0 := 206215062801, next0 := 550972180512, footprint := 36, threats := ⟨3221237760, 2129936, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946855630, opp0 := 206215062801, next0 := 550972180512, footprint := 91, threats := ⟨206209548483, 6125519, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953488590, opp0 := 755937322257, next0 := 1101701072928, footprint := 68, threats := ⟨206158442496, 16, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 275953488590, opp0 := 755937322257, next0 := 1101701072928, footprint := 59, threats := ⟨3272343747, 8255439, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_775 : DagTree := DagTree.split p25_ent_773 825751254835 p25_ent_774

private noncomputable def p25_sub_776 : DagTree := DagTree.split p25_ent_772 825751248746 p25_sub_775

private noncomputable def p25_sub_777 : DagTree := DagTree.split p25_sub_771 825751248250 p25_sub_776

private noncomputable def p25_sub_778 : DagTree := DagTree.split p25_sub_768 825751245686 p25_sub_777

noncomputable def p25_chunk_779 : DagTree := p25_sub_778

noncomputable def p25_node_780 : DagTree := DagTree.split p25_chunk_761 825747102894 p25_chunk_779

private noncomputable def p25_ent_781 : DagTree :=
  DagTree.entry 274879763086 206181507409 550871532576 [(1, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953504910, opp0 := 206181540177, next0 := 551945307168, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953504910, opp0 := 206181540177, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946871950, opp0 := 206215061841, next0 := 550972195872, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946871950, opp0 := 206215061841, next0 := 550972195872, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953504910, opp0 := 755937321297, next0 := 1101701088288, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 275953504910, opp0 := 755937321297, next0 := 1101701088288, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_782 : DagTree :=
  DagTree.entry 274879791115 206181511172 550871564368 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511188, next0 := 551945306208, footprint := 6, threats := ⟨12480, 528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511188, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511236, next0 := 551945306256, footprint := 5, threats := ⟨12291, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181511236, next0 := 551945306256, footprint := 122, threats := ⟨209430773952, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181576708, next0 := 551945371728, footprint := 3, threats := ⟨195, 16, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 275953532939, opp0 := 206181576708, next0 := 551945371728, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 207255252996, next0 := 551945306208, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 207255252996, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_sub_783 : DagTree := DagTree.split p25_ent_781 825751295662 p25_ent_782

private noncomputable def p25_ent_784 : DagTree :=
  DagTree.entry 274879796366 206181507921 550871566368 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905230, opp0 := 206215062353, next0 := 550972229664, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946905230, opp0 := 206215062353, next0 := 550972229664, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_785 : DagTree :=
  DagTree.entry 274879742030 206210859025 550900863136 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946850894, opp0 := 206210863121, next0 := 550967976096, footprint := 40, threats := ⟨3222011904, 2928768, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946850894, opp0 := 206210863121, next0 := 550967976096, footprint := 87, threats := ⟨206208774339, 5326687, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p25_sub_786 : DagTree := DagTree.split p25_ent_784 825751362734 p25_ent_785

private noncomputable def p25_sub_787 : DagTree := DagTree.split p25_sub_783 825751355483 p25_sub_786

private noncomputable def p25_ent_788 : DagTree :=
  DagTree.entry 274879742286 206210859153 550900863520 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 206215053457, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 206215053457, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 207284600977, next0 := 552041714208, footprint := 12, threats := ⟨798720, 799360, 1, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 207284600977, next0 := 552041714208, footprint := 115, threats := ⟨209429987523, 7456095, 798914, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_789 : DagTree :=
  DagTree.entry 274879743310 206210859665 550900865056 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852174, opp0 := 206215053969, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852174, opp0 := 206215053969, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852174, opp0 := 207284601489, next0 := 552041715744, footprint := 12, threats := ⟨798720, 799360, 1, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852174, opp0 := 207284601489, next0 := 552041715744, footprint := 115, threats := ⟨209429987523, 7456095, 798914, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_sub_790 : DagTree := DagTree.split p25_ent_788 825780605806 p25_ent_789

private noncomputable def p25_ent_791 : DagTree :=
  DagTree.entry 274879743578 206210859397 550900865056 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852442, opp0 := 206210863493, next0 := 550967978016, footprint := 40, threats := ⟨3222011904, 2896000, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946852442, opp0 := 206210863493, next0 := 550967978016, footprint := 87, threats := ⟨206208774339, 5359455, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852442, opp0 := 206215053701, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852442, opp0 := 206215053701, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852442, opp0 := 207284601221, next0 := 552041715744, footprint := 12, threats := ⟨798720, 798852, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852442, opp0 := 207284601221, next0 := 552041715744, footprint := 115, threats := ⟨209429987523, 7456603, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_792 : DagTree :=
  DagTree.entry 274879746190 206210859089 550900867360 [(2, .toTable 2)]

private noncomputable def p25_ent_793 : DagTree :=
  DagTree.entry 274879762574 206210867281 550900891936 [(1, .toTable 4)]

private noncomputable def p25_sub_794 : DagTree := DagTree.split p25_ent_792 825780613550 p25_ent_793

private noncomputable def p25_sub_795 : DagTree := DagTree.split p25_ent_791 825780608634 p25_sub_794

private noncomputable def p25_sub_796 : DagTree := DagTree.split p25_sub_790 825780608366 p25_sub_795

private noncomputable def p25_sub_797 : DagTree := DagTree.split p25_sub_787 825780605166 p25_sub_796

noncomputable def p25_chunk_798 : DagTree := p25_sub_797

private noncomputable def p25_ent_799 : DagTree :=
  DagTree.entry 274879791131 206215065604 550905118816 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946899995, opp0 := 206215065668, next0 := 550972227744, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946899995, opp0 := 206215065668, next0 := 550972227744, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946899995, opp0 := 206215131140, next0 := 550972293216, footprint := 34, threats := ⟨3221225664, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946899995, opp0 := 206215131140, next0 := 550972293216, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946899995, opp0 := 207288807428, next0 := 552045969504, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274946899995, opp0 := 207288807428, next0 := 552045969504, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_800 : DagTree :=
  DagTree.entry 274914349126 206176264329 550900875536 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p25_sub_801 : DagTree := DagTree.split p25_ent_799 825784909947 p25_ent_800

private noncomputable def p25_ent_802 : DagTree :=
  DagTree.entry 274914349134 206176264593 550900875808 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981457998, opp0 := 206176280977, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392576, 8193, 4194832⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981457998, opp0 := 206176280977, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862879, 790722, 2196488⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206180458897, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206180458897, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206243373457, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206243373457, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 207250006417, next0 := 551974634016, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 207250006417, next0 := 551974634016, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_803 : DagTree :=
  DagTree.entry 274914349142 206176264585 550900875808 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981458006, opp0 := 206176280969, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392584, 8193, 4194824⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981458006, opp0 := 206176280969, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862871, 790722, 2196496⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206180458889, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206180458889, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206243373449, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206243373449, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 207250006409, next0 := 551974634016, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129928⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 207250006409, next0 := 551974634016, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261392⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_804 : DagTree := DagTree.split p25_ent_802 825815224942 p25_ent_803

private noncomputable def p25_sub_805 : DagTree := DagTree.split p25_sub_801 825815224662 p25_sub_804

private noncomputable def p25_ent_806 : DagTree :=
  DagTree.entry 274914349382 206176264345 550900875808 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918543686, opp0 := 206176280729, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918543686, opp0 := 206176280729, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365766, opp0 := 206180458649, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365766, opp0 := 206180458649, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365766, opp0 := 206243373209, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365766, opp0 := 206243373209, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365766, opp0 := 207250006169, next0 := 551974634016, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914365766, opp0 := 207250006169, next0 := 551974634016, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p25_ent_807 : DagTree :=
  DagTree.entry 274914350158 206176265105 550900877344 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981459022, opp0 := 206176281489, next0 := 550968002592, footprint := 40, threats := ⟨3222011904, 2392576, 8193, 4194832⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981459022, opp0 := 206176281489, next0 := 550968002592, footprint := 87, threats := ⟨206208774339, 5862879, 790722, 2196488⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366542, opp0 := 206180459409, next0 := 550905088032, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366542, opp0 := 206180459409, next0 := 550905088032, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366542, opp0 := 206243373969, next0 := 550968002592, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366542, opp0 := 206243373969, next0 := 550968002592, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366542, opp0 := 207250006929, next0 := 551974635552, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366542, opp0 := 207250006929, next0 := 551974635552, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_808 : DagTree := DagTree.split p25_ent_806 825815225190 p25_ent_807

private noncomputable def p25_ent_809 : DagTree :=
  DagTree.entry 274914350166 206176265097 550900877344 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981459030, opp0 := 206176281481, next0 := 550968002592, footprint := 40, threats := ⟨3222011904, 2392584, 8193, 4194824⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981459030, opp0 := 206176281481, next0 := 550968002592, footprint := 87, threats := ⟨206208774339, 5862871, 790722, 2196496⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366550, opp0 := 206180459401, next0 := 550905088032, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366550, opp0 := 206180459401, next0 := 550905088032, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366550, opp0 := 206243373961, next0 := 550968002592, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366550, opp0 := 206243373961, next0 := 550968002592, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366550, opp0 := 207250006921, next0 := 551974635552, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129928⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366550, opp0 := 207250006921, next0 := 551974635552, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261392⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_810 : DagTree :=
  DagTree.entry 274914350406 206176264857 550900877344 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918544710, opp0 := 206176281241, next0 := 550905088032, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918544710, opp0 := 206176281241, next0 := 550905088032, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366790, opp0 := 206180459161, next0 := 550905088032, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366790, opp0 := 206180459161, next0 := 550905088032, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366790, opp0 := 206243373721, next0 := 550968002592, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366790, opp0 := 206243373721, next0 := 550968002592, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366790, opp0 := 207250006681, next0 := 551974635552, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366790, opp0 := 207250006681, next0 := 551974635552, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p25_ent_811 : DagTree :=
  DagTree.entry 274914349134 206176280721 550900891936 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981457998, opp0 := 206176280977, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392576, 8193, 4194832⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981457998, opp0 := 206176280977, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862879, 790722, 2196488⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206180475025, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206180475025, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206243389585, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2408960, 8193, 6291984⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206243389585, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5846495, 790722, 99336⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 207250022545, next0 := 551974634016, footprint := 24, threats := ⟨51118080, 2925184, 129, 2130448⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 207250022545, next0 := 551974634016, footprint := 103, threats := ⟨209379668163, 5330271, 798786, 4260872⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_812 : DagTree := DagTree.split p25_ent_810 825815227750 p25_ent_811

private noncomputable def p25_sub_813 : DagTree := DagTree.split p25_ent_809 825815227510 p25_sub_812

private noncomputable def p25_sub_814 : DagTree := DagTree.split p25_sub_808 825815227502 p25_sub_813

private noncomputable def p25_sub_815 : DagTree := DagTree.split p25_sub_805 825815224950 p25_sub_814

noncomputable def p25_chunk_816 : DagTree := p25_sub_815

noncomputable def p25_node_817 : DagTree := DagTree.split p25_chunk_798 825780654510 p25_chunk_816

noncomputable def p25_node_818 : DagTree := DagTree.split p25_node_780 825751263982 p25_node_817

private noncomputable def p25_ent_819 : DagTree :=
  DagTree.entry 274914349142 206176280713 550900891936 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981458006, opp0 := 206176280969, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392584, 8193, 4194824⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981458006, opp0 := 206176280969, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862871, 790722, 2196496⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206180475017, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206180475017, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206243389577, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2408968, 8193, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206243389577, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5846487, 790722, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 207250022537, next0 := 551974634016, footprint := 24, threats := ⟨51118080, 2925192, 129, 2130432⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 207250022537, next0 := 551974634016, footprint := 103, threats := ⟨209379668163, 5330263, 798786, 4260888⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_820 : DagTree :=
  DagTree.entry 274914414670 206176313489 550900990240 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981523534, opp0 := 206176313745, next0 := 550968099360, footprint := 40, threats := ⟨3222011904, 2392576, 8193, 4194832⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981523534, opp0 := 206176313745, next0 := 550968099360, footprint := 87, threats := ⟨206208774339, 5862879, 790722, 2196488⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914414926, opp0 := 206180507793, next0 := 550905184800, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914414926, opp0 := 206180507793, next0 := 550905184800, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914414926, opp0 := 206243422353, next0 := 550968099360, footprint := 40, threats := ⟨3222011904, 2408960, 8193, 6291984⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914414926, opp0 := 206243422353, next0 := 550968099360, footprint := 87, threats := ⟨206208774339, 5846495, 790722, 99336⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914414926, opp0 := 207250055313, next0 := 551974732320, footprint := 24, threats := ⟨51118080, 2925184, 129, 2130448⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914414926, opp0 := 207250055313, next0 := 551974732320, footprint := 103, threats := ⟨209379668163, 5330271, 798786, 4260872⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_821 : DagTree := DagTree.split p25_ent_819 825815241078 p25_ent_820

private noncomputable def p25_ent_822 : DagTree :=
  DagTree.entry 274914414678 206176313481 550900990240 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981523542, opp0 := 206176313737, next0 := 550968099360, footprint := 40, threats := ⟨3222011904, 2392584, 8193, 4194824⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981523542, opp0 := 206176313737, next0 := 550968099360, footprint := 87, threats := ⟨206208774339, 5862871, 790722, 2196496⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914414934, opp0 := 206180507785, next0 := 550905184800, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914414934, opp0 := 206180507785, next0 := 550905184800, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914414934, opp0 := 206243422345, next0 := 550968099360, footprint := 40, threats := ⟨3222011904, 2408968, 8193, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914414934, opp0 := 206243422345, next0 := 550968099360, footprint := 87, threats := ⟨206208774339, 5846487, 790722, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914414934, opp0 := 207250055305, next0 := 551974732320, footprint := 24, threats := ⟨51118080, 2925192, 129, 2130432⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914414934, opp0 := 207250055305, next0 := 551974732320, footprint := 103, threats := ⟨209379668163, 5330263, 798786, 4260888⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_823 : DagTree :=
  DagTree.entry 274914349134 206180458641 550905069856 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206180458897, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206180458897, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206180475025, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206180475025, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206247567505, next0 := 550972178976, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206247567505, next0 := 550972178976, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 207254200465, next0 := 551978811936, footprint := 20, threats := ⟨50343936, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 207254200465, next0 := 551978811936, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_824 : DagTree := DagTree.split p25_ent_822 825815404918 p25_ent_823

private noncomputable def p25_sub_825 : DagTree := DagTree.split p25_sub_821 825815404910 p25_sub_824

private noncomputable def p25_ent_826 : DagTree :=
  DagTree.entry 274914349142 206180458633 550905069856 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206180458889, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206180458889, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206180475017, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206180475017, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206247567497, next0 := 550972178976, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206247567497, next0 := 550972178976, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 207254200457, next0 := 551978811936, footprint := 20, threats := ⟨50343936, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 207254200457, next0 := 551978811936, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_827 : DagTree :=
  DagTree.entry 274914349146 206180458629 550905069856 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365530, opp0 := 206180458885, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365530, opp0 := 206180458885, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206180475013, next0 := 550905086496, footprint := 48, threats := ⟨3271557120, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206180475013, next0 := 550905086496, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206247567493, next0 := 550972178976, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206247567493, next0 := 550972178976, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 207254200453, next0 := 551978811936, footprint := 20, threats := ⟨50343936, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 207254200453, next0 := 551978811936, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_828 : DagTree := DagTree.split p25_ent_826 825819418998 p25_ent_827

private noncomputable def p25_ent_829 : DagTree :=
  DagTree.entry 274914373910 206180483785 550905119776 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914439446, opp0 := 206180484809, next0 := 550905186336, footprint := 48, threats := ⟨3271557120, 0, 0, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914439446, opp0 := 206180484809, next0 := 550905186336, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914374934, opp0 := 206180549321, next0 := 550905186336, footprint := 48, threats := ⟨3271557120, 65536, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914374934, opp0 := 206180549321, next0 := 550905186336, footprint := 79, threats := ⟨206159229123, 8189919, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914374934, opp0 := 206247592649, next0 := 550972229664, footprint := 36, threats := ⟨3221237760, 16384, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914374934, opp0 := 206247592649, next0 := 550972229664, footprint := 91, threats := ⟨206209548483, 8239071, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_830 : DagTree :=
  DagTree.entry 274914349134 206243373201 550967984416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206243373457, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365518, opp0 := 206243373457, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206243389585, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2408960, 8193, 6291984⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206243389585, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5846495, 790722, 99336⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206247567505, next0 := 550972178976, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 206247567505, next0 := 550972178976, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 207317115025, next0 := 552041726496, footprint := 12, threats := ⟨798720, 2396672, 4097, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274914349390, opp0 := 207317115025, next0 := 552041726496, footprint := 115, threats := ⟨209429987523, 5858783, 794818, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_831 : DagTree :=
  DagTree.entry 274914349142 206243373193 550967984416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206243373449, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365526, opp0 := 206243373449, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206243389577, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2408968, 8193, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206243389577, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5846487, 790722, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206247567497, next0 := 550972178976, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 206247567497, next0 := 550972178976, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 207317115017, next0 := 552041726496, footprint := 12, threats := ⟨798720, 2396680, 4097, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274914349398, opp0 := 207317115017, next0 := 552041726496, footprint := 115, threats := ⟨209429987523, 5858775, 794818, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_832 : DagTree := DagTree.split p25_ent_830 825882333550 p25_ent_831

private noncomputable def p25_sub_833 : DagTree := DagTree.split p25_ent_829 825819493686 p25_sub_832

private noncomputable def p25_sub_834 : DagTree := DagTree.split p25_sub_828 825819419002 p25_sub_833

private noncomputable def p25_sub_835 : DagTree := DagTree.split p25_sub_825 825819418990 p25_sub_834

noncomputable def p25_chunk_836 : DagTree := p25_sub_835

private noncomputable def p25_ent_837 : DagTree :=
  DagTree.entry 274914349146 206243373189 550967984416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365530, opp0 := 206243373445, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365530, opp0 := 206243373445, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206243389573, next0 := 550968001056, footprint := 40, threats := ⟨3222011904, 2408960, 8193, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206243389573, next0 := 550968001056, footprint := 87, threats := ⟨206208774339, 5846495, 790722, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206247567493, next0 := 550972178976, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 206247567493, next0 := 550972178976, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 207317115013, next0 := 552041726496, footprint := 12, threats := ⟨798720, 2396672, 4097, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274914349402, opp0 := 207317115013, next0 := 552041726496, footprint := 115, threats := ⟨209429987523, 5858783, 794818, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_838 : DagTree :=
  DagTree.entry 274946850902 206210859145 550967972128 [(1, .toTable 1), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206210863241, next0 := 550967976480, footprint := 40, threats := ⟨3222011904, 2896000, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206210863241, next0 := 550967976480, footprint := 87, threats := ⟨206208774339, 5359455, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130440, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 207284600969, next0 := 552041714208, footprint := 12, threats := ⟨798720, 799368, 1, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 207284600969, next0 := 552041714208, footprint := 115, threats := ⟨209429987523, 7456087, 798914, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_839 : DagTree := DagTree.split p25_ent_837 825882333562 p25_ent_838

private noncomputable def p25_ent_840 : DagTree :=
  DagTree.entry 274946850906 206210859141 550967972128 [(1, .toTable 4), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206210863237, next0 := 550967976480, footprint := 40, threats := ⟨3222011904, 2896000, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206210863237, next0 := 550967976480, footprint := 87, threats := ⟨206208774339, 5359455, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 207284600965, next0 := 552041714208, footprint := 12, threats := ⟨798720, 799360, 1, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 207284600965, next0 := 552041714208, footprint := 115, threats := ⟨209429987523, 7456095, 798914, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_841 : DagTree :=
  DagTree.entry 274946851414 206210859401 550967972896 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855510, opp0 := 206210860425, next0 := 550967978016, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855510, opp0 := 206210860425, next0 := 550967978016, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852438, opp0 := 206210863497, next0 := 550967978016, footprint := 40, threats := ⟨3222011904, 2896000, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946852438, opp0 := 206210863497, next0 := 550967978016, footprint := 87, threats := ⟨206208774339, 5359455, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852438, opp0 := 206215053705, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852438, opp0 := 206215053705, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852438, opp0 := 207284601225, next0 := 552041715744, footprint := 12, threats := ⟨798720, 798848, 1, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852438, opp0 := 207284601225, next0 := 552041715744, footprint := 115, threats := ⟨209429987523, 7456607, 798914, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_842 : DagTree := DagTree.split p25_ent_840 825914823034 p25_ent_841

private noncomputable def p25_sub_843 : DagTree := DagTree.split p25_sub_839 825914823030 p25_sub_842

private noncomputable def p25_ent_844 : DagTree :=
  DagTree.entry 274946851606 206210859209 550967972896 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855702, opp0 := 206210860233, next0 := 550967978016, footprint := 40, threats := ⟨3222011904, 2891904, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855702, opp0 := 206210860233, next0 := 550967978016, footprint := 87, threats := ⟨206208774339, 5363551, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852630, opp0 := 206210863305, next0 := 550967978016, footprint := 40, threats := ⟨3222011904, 2896065, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946852630, opp0 := 206210863305, next0 := 550967978016, footprint := 87, threats := ⟨206208774339, 5359390, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852630, opp0 := 206215053513, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852630, opp0 := 206215053513, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852630, opp0 := 207284601033, next0 := 552041715744, footprint := 12, threats := ⟨798720, 798913, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852630, opp0 := 207284601033, next0 := 552041715744, footprint := 115, threats := ⟨209429987523, 7456542, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_845 : DagTree :=
  DagTree.entry 274946871438 206210867537 550968001056 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946871950, opp0 := 206215061841, next0 := 550972195872, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946871950, opp0 := 206215061841, next0 := 550972195872, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946871950, opp0 := 207284609361, next0 := 552041743392, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274946871950, opp0 := 207284609361, next0 := 552041743392, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_846 : DagTree := DagTree.split p25_ent_844 825914824502 p25_ent_845

private noncomputable def p25_ent_847 : DagTree :=
  DagTree.entry 274946872462 206210868049 550968002592 [(2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905230, opp0 := 206215062353, next0 := 550972229664, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946905230, opp0 := 206215062353, next0 := 550972229664, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905230, opp0 := 207284609873, next0 := 552041777184, footprint := 12, threats := ⟨798720, 799297, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946905230, opp0 := 207284609873, next0 := 552041777184, footprint := 115, threats := ⟨209429987523, 7456158, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_848 : DagTree :=
  DagTree.entry 274946871950 206210900305 550968034336 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946937486, opp0 := 206210901329, next0 := 550968100896, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946937486, opp0 := 206210901329, next0 := 550968100896, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206210965841, next0 := 550968100896, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206210965841, next0 := 550968100896, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206215094609, next0 := 550972229664, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206215094609, next0 := 550972229664, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 207284642129, next0 := 552041777184, footprint := 12, threats := ⟨798720, 798785, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 207284642129, next0 := 552041777184, footprint := 115, threats := ⟨209429987523, 7456670, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_ent_849 : DagTree :=
  DagTree.entry 274946850894 206215053329 550972166304 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 206215053457, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 206215053457, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081068622, opp0 := 206215057425, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081068622, opp0 := 206215057425, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 206349271057, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 206349271057, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851022, opp0 := 207288795153, next0 := 552045908256, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274946851022, opp0 := 207288795153, next0 := 552045908256, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 755970867217, next0 := 1100727984288, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 755970867217, next0 := 1100727984288, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_850 : DagTree := DagTree.split p25_ent_848 825914906286 p25_ent_849

private noncomputable def p25_sub_851 : DagTree := DagTree.split p25_ent_847 825914875054 p25_sub_850

private noncomputable def p25_sub_852 : DagTree := DagTree.split p25_sub_846 825914872494 p25_sub_851

private noncomputable def p25_sub_853 : DagTree := DagTree.split p25_sub_843 825914824310 p25_sub_852

noncomputable def p25_chunk_854 : DagTree := p25_sub_853

noncomputable def p25_node_855 : DagTree := DagTree.split p25_chunk_836 825882333558 p25_chunk_854

private noncomputable def p25_ent_856 : DagTree :=
  DagTree.entry 274946850902 206215053321 550972166304 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130440, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081068630, opp0 := 206215057417, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081068630, opp0 := 206215057417, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 206349271049, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 206349271049, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851030, opp0 := 207288795145, next0 := 552045908256, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274946851030, opp0 := 207288795145, next0 := 552045908256, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 755970867209, next0 := 1100727984288, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 755970867209, next0 := 1100727984288, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_857 : DagTree :=
  DagTree.entry 274946850906 206215053317 550972166304 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081068634, opp0 := 206215057413, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081068634, opp0 := 206215057413, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 206349271045, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 206349271045, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851034, opp0 := 207288795141, next0 := 552045908256, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274946851034, opp0 := 207288795141, next0 := 552045908256, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 755970867205, next0 := 1100727984288, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 755970867205, next0 := 1100727984288, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_858 : DagTree := DagTree.split p25_ent_856 825919017206 p25_ent_857

private noncomputable def p25_ent_859 : DagTree :=
  DagTree.entry 274914349390 206377590929 551102202400 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918543694, opp0 := 206377607313, next0 := 551106413088, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918543694, opp0 := 206377607313, next0 := 551106413088, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365774, opp0 := 206381785233, next0 := 551106413088, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365774, opp0 := 206381785233, next0 := 551106413088, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365774, opp0 := 206646026385, next0 := 551370654240, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365774, opp0 := 206646026385, next0 := 551370654240, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365774, opp0 := 207451332753, next0 := 552175960608, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914365774, opp0 := 207451332753, next0 := 552175960608, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p25_ent_860 : DagTree :=
  DagTree.entry 274914349398 206377590921 551102202400 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918543702, opp0 := 206377607305, next0 := 551106413088, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918543702, opp0 := 206377607305, next0 := 551106413088, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 206381785225, next0 := 551106413088, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 206381785225, next0 := 551106413088, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 206646026377, next0 := 551370654240, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 206646026377, next0 := 551370654240, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 207451332745, next0 := 552175960608, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914365782, opp0 := 207451332745, next0 := 552175960608, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p25_sub_861 : DagTree := DagTree.split p25_ent_859 826016551790 p25_ent_860

private noncomputable def p25_sub_862 : DagTree := DagTree.split p25_sub_858 825919017210 p25_sub_861

private noncomputable def p25_ent_863 : DagTree :=
  DagTree.entry 274914349402 206377590917 551102202400 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918543706, opp0 := 206377607301, next0 := 551106413088, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918543706, opp0 := 206377607301, next0 := 551106413088, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365786, opp0 := 206381785221, next0 := 551106413088, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914365786, opp0 := 206381785221, next0 := 551106413088, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365786, opp0 := 206646026373, next0 := 551370654240, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914365786, opp0 := 206646026373, next0 := 551370654240, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914365786, opp0 := 207451332741, next0 := 552175960608, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914365786, opp0 := 207451332741, next0 := 552175960608, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p25_ent_864 : DagTree :=
  DagTree.entry 274914350414 206377591441 551102203936 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918544718, opp0 := 206377607825, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918544718, opp0 := 206377607825, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366798, opp0 := 206381785745, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366798, opp0 := 206381785745, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366798, opp0 := 206646026897, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366798, opp0 := 206646026897, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366798, opp0 := 207451333265, next0 := 552175962144, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366798, opp0 := 207451333265, next0 := 552175962144, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p25_sub_865 : DagTree := DagTree.split p25_ent_863 826016551802 p25_ent_864

private noncomputable def p25_ent_866 : DagTree :=
  DagTree.entry 274914350422 206377591433 551102203936 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918544726, opp0 := 206377607817, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918544726, opp0 := 206377607817, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 206381785737, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 206381785737, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 206646026889, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 206646026889, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 207451333257, next0 := 552175962144, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366806, opp0 := 207451333257, next0 := 552175962144, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p25_ent_867 : DagTree :=
  DagTree.entry 274914350426 206377591429 551102203936 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274918544730, opp0 := 206377607813, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274918544730, opp0 := 206377607813, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366810, opp0 := 206381785733, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914366810, opp0 := 206381785733, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366810, opp0 := 206646026885, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274914366810, opp0 := 206646026885, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914366810, opp0 := 207451333253, next0 := 552175962144, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274914366810, opp0 := 207451333253, next0 := 552175962144, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p25_ent_868 : DagTree :=
  DagTree.entry 274914897948 206381285379 551106445408 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914963484, opp0 := 206381285443, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914963484, opp0 := 206381285443, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914898012, opp0 := 206381350915, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274914898012, opp0 := 206381350915, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914898012, opp0 := 206649720835, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 65538, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274914898012, opp0 := 206649720835, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914898012, opp0 := 207455027203, next0 := 552180187296, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274914898012, opp0 := 207455027203, next0 := 552180187296, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_869 : DagTree := DagTree.split p25_ent_867 826016554362 p25_ent_868

private noncomputable def p25_sub_870 : DagTree := DagTree.split p25_ent_866 826016554358 p25_sub_869

private noncomputable def p25_sub_871 : DagTree := DagTree.split p25_sub_865 826016554350 p25_sub_870

private noncomputable def p25_sub_872 : DagTree := DagTree.split p25_sub_862 826016551798 p25_sub_871

noncomputable def p25_chunk_873 : DagTree := p25_sub_872

private noncomputable def p25_ent_874 : DagTree :=
  DagTree.entry 274946850894 206345076753 551102189728 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951045198, opp0 := 206345080849, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951045198, opp0 := 206345080849, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 206349271057, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 206349271057, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 206613512209, next0 := 551370629280, footprint := 40, threats := ⟨3222011904, 2924672, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 206613512209, next0 := 551370629280, footprint := 87, threats := ⟨206208774339, 5330783, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 207418818577, next0 := 552175935648, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 207418818577, next0 := 552175935648, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_875 : DagTree :=
  DagTree.entry 274946850902 206345076745 551102189728 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951045206, opp0 := 206345080841, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951045206, opp0 := 206345080841, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 206349271049, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 206349271049, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 206613512201, next0 := 551370629280, footprint := 40, threats := ⟨3222011904, 2924672, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 206613512201, next0 := 551370629280, footprint := 87, threats := ⟨206208774339, 5330783, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 207418818569, next0 := 552175935648, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946854998, opp0 := 207418818569, next0 := 552175935648, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_876 : DagTree := DagTree.split p25_ent_874 826049040622 p25_ent_875

private noncomputable def p25_ent_877 : DagTree :=
  DagTree.entry 274946850906 206345076741 551102189728 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951045210, opp0 := 206345080837, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951045210, opp0 := 206345080837, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 206349271045, next0 := 551106388128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 206349271045, next0 := 551106388128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 206613512197, next0 := 551370629280, footprint := 40, threats := ⟨3222011904, 2924672, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 206613512197, next0 := 551370629280, footprint := 87, threats := ⟨206208774339, 5330783, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 207418818565, next0 := 552175935648, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946855002, opp0 := 207418818565, next0 := 552175935648, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_878 : DagTree :=
  DagTree.entry 274946851150 206345076881 551102190112 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855246, opp0 := 206349271185, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855246, opp0 := 206349271185, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855246, opp0 := 206613512337, next0 := 551370629664, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855246, opp0 := 206613512337, next0 := 551370629664, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855246, opp0 := 207418818705, next0 := 552175936032, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946855246, opp0 := 207418818705, next0 := 552175936032, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_879 : DagTree := DagTree.split p25_ent_877 826049040634 p25_ent_878

private noncomputable def p25_sub_880 : DagTree := DagTree.split p25_sub_876 826049040630 p25_sub_879

private noncomputable def p25_ent_881 : DagTree :=
  DagTree.entry 274946851158 206345076873 551102190112 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951045462, opp0 := 206345080969, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951045462, opp0 := 206345080969, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855254, opp0 := 206349271177, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855254, opp0 := 206349271177, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855254, opp0 := 206613512329, next0 := 551370629664, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855254, opp0 := 206613512329, next0 := 551370629664, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855254, opp0 := 207418818697, next0 := 552175936032, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946855254, opp0 := 207418818697, next0 := 552175936032, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_882 : DagTree :=
  DagTree.entry 274946851162 206345076869 551102190112 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855258, opp0 := 206349271173, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855258, opp0 := 206349271173, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855258, opp0 := 206613512325, next0 := 551370629664, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855258, opp0 := 206613512325, next0 := 551370629664, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855258, opp0 := 207418818693, next0 := 552175936032, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946855258, opp0 := 207418818693, next0 := 552175936032, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_883 : DagTree := DagTree.split p25_ent_881 826049041270 p25_ent_882

private noncomputable def p25_ent_884 : DagTree :=
  DagTree.entry 274946851607 206345077960 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951045911, opp0 := 206345082056, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951045911, opp0 := 206345082056, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206349272264, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206349272264, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206613513416, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206613513416, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 207418819784, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 207418819784, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_885 : DagTree :=
  DagTree.entry 274946852174 206345077393 551102191648 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856270, opp0 := 206349271697, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856270, opp0 := 206349271697, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856270, opp0 := 206613512849, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856270, opp0 := 206613512849, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856270, opp0 := 207418819217, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856270, opp0 := 207418819217, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_886 : DagTree :=
  DagTree.entry 274946852182 206345077385 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951046486, opp0 := 206345081481, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951046486, opp0 := 206345081481, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856278, opp0 := 206349271689, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856278, opp0 := 206349271689, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856278, opp0 := 206613512841, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856278, opp0 := 206613512841, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856278, opp0 := 207418819209, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856278, opp0 := 207418819209, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_887 : DagTree := DagTree.split p25_ent_885 826049043822 p25_ent_886

private noncomputable def p25_sub_888 : DagTree := DagTree.split p25_ent_884 826049043255 p25_sub_887

private noncomputable def p25_sub_889 : DagTree := DagTree.split p25_sub_883 826049041274 p25_sub_888

private noncomputable def p25_sub_890 : DagTree := DagTree.split p25_sub_880 826049041262 p25_sub_889

noncomputable def p25_chunk_891 : DagTree := p25_sub_890

noncomputable def p25_node_892 : DagTree := DagTree.split p25_chunk_873 826021343356 p25_chunk_891

noncomputable def p25_node_893 : DagTree := DagTree.split p25_node_855 825919017198 p25_node_892

noncomputable def p25_node_894 : DagTree := DagTree.split p25_node_818 825815241070 p25_node_893

noncomputable def p25_node_895 : DagTree := DagTree.split p25_node_745 825747050870 p25_node_894

private noncomputable def p25_ent_896 : DagTree :=
  DagTree.entry 274946852186 206345077381 551102191648 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856282, opp0 := 206349271685, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856282, opp0 := 206349271685, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856282, opp0 := 206613512837, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856282, opp0 := 206613512837, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856282, opp0 := 207418819205, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856282, opp0 := 207418819205, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_897 : DagTree :=
  DagTree.entry 274946852438 206345077129 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951046742, opp0 := 206345081225, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951046742, opp0 := 206345081225, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856534, opp0 := 206349271433, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856534, opp0 := 206349271433, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856534, opp0 := 206613512585, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856534, opp0 := 206613512585, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856534, opp0 := 207418818953, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856534, opp0 := 207418818953, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_898 : DagTree := DagTree.split p25_ent_896 826049043834 p25_ent_897

private noncomputable def p25_ent_899 : DagTree :=
  DagTree.entry 274946852630 206345076937 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951046934, opp0 := 206345081033, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951046934, opp0 := 206345081033, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856726, opp0 := 206349271241, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856726, opp0 := 206349271241, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856726, opp0 := 206613512393, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856726, opp0 := 206613512393, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856726, opp0 := 207418818761, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856726, opp0 := 207418818761, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_900 : DagTree :=
  DagTree.entry 274946855575 206345101640 551102219296 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951049879, opp0 := 206345102664, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951049879, opp0 := 206345102664, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856599, opp0 := 206349295944, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856599, opp0 := 206349295944, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856599, opp0 := 206613537096, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227080⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856599, opp0 := 206613537096, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164240⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856599, opp0 := 207418843464, next0 := 552175962144, footprint := 24, threats := ⟨51118080, 794880, 64, 2129928⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856599, opp0 := 207418843464, next0 := 552175962144, footprint := 103, threats := ⟨209379668163, 7460575, 798851, 4261392⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_sub_901 : DagTree := DagTree.split p25_ent_899 826049044278 p25_ent_900

private noncomputable def p25_sub_902 : DagTree := DagTree.split p25_sub_898 826049044086 p25_sub_901

private noncomputable def p25_ent_903 : DagTree :=
  DagTree.entry 274946855579 206345101636 551102219296 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951049883, opp0 := 206345102660, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951049883, opp0 := 206345102660, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856603, opp0 := 206349295940, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946856603, opp0 := 206349295940, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856603, opp0 := 206613537092, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 2924548, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946856603, opp0 := 206613537092, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 5330907, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946856603, opp0 := 207418843460, next0 := 552175962144, footprint := 24, threats := ⟨51118080, 794884, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946856603, opp0 := 207418843460, next0 := 552175962144, footprint := 103, threats := ⟨209379668163, 7460571, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_ent_904 : DagTree :=
  DagTree.entry 274946871950 206345085265 551102219296 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951066254, opp0 := 206345086289, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951066254, opp0 := 206345086289, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206349279569, next0 := 551106414624, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206349279569, next0 := 551106414624, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206613520721, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 206613520721, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 207418827089, next0 := 552175962144, footprint := 24, threats := ⟨51118080, 794624, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946872974, opp0 := 207418827089, next0 := 552175962144, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_sub_905 : DagTree := DagTree.split p25_ent_903 826049074875 p25_ent_904

private noncomputable def p25_ent_906 : DagTree :=
  DagTree.entry 274946905230 206345085777 551102253088 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951099534, opp0 := 206345151313, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951099534, opp0 := 206345151313, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946970766, opp0 := 206349280081, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946970766, opp0 := 206349280081, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946970766, opp0 := 206613521233, next0 := 551370754080, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946970766, opp0 := 206613521233, next0 := 551370754080, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946970766, opp0 := 207418827601, next0 := 552176060448, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946970766, opp0 := 207418827601, next0 := 552176060448, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_ent_907 : DagTree :=
  DagTree.entry 274946921111 206345134408 551102317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951115415, opp0 := 206345135432, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951115415, opp0 := 206345135432, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946922135, opp0 := 206349328712, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946922135, opp0 := 206349328712, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946922135, opp0 := 206613569864, next0 := 551370754080, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227080⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946922135, opp0 := 206613569864, next0 := 551370754080, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164240⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946922135, opp0 := 207418876232, next0 := 552176060448, footprint := 24, threats := ⟨51118080, 794880, 64, 2129928⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946922135, opp0 := 207418876232, next0 := 552176060448, footprint := 103, threats := ⟨209379668163, 7460575, 798851, 4261392⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p25_sub_908 : DagTree := DagTree.split p25_ent_906 826049158318 p25_ent_907

private noncomputable def p25_sub_909 : DagTree := DagTree.split p25_sub_905 826049091246 p25_sub_908

private noncomputable def p25_sub_910 : DagTree := DagTree.split p25_sub_902 826049074871 p25_sub_909

noncomputable def p25_chunk_911 : DagTree := p25_sub_910

private noncomputable def p25_ent_912 : DagTree :=
  DagTree.entry 274946921115 206345134404 551102317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274951115419, opp0 := 206345135428, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274951115419, opp0 := 206345135428, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946922139, opp0 := 206349328708, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946922139, opp0 := 206349328708, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946922139, opp0 := 206613569860, next0 := 551370754080, footprint := 40, threats := ⟨3222011904, 2924548, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946922139, opp0 := 206613569860, next0 := 551370754080, footprint := 87, threats := ⟨206208774339, 5330907, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946922139, opp0 := 207418876228, next0 := 552176060448, footprint := 24, threats := ⟨51118080, 794884, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946922139, opp0 := 207418876228, next0 := 552176060448, footprint := 103, threats := ⟨209379668163, 7460571, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p25_ent_913 : DagTree :=
  DagTree.entry 274946851607 206349271240 551106384928 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206349272264, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206349272264, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206349275336, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206349275336, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206617706696, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206617706696, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 207423013064, next0 := 552180127776, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 207423013064, next0 := 552180127776, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_914 : DagTree := DagTree.split p25_ent_912 826049238715 p25_ent_913

private noncomputable def p25_ent_915 : DagTree :=
  DagTree.entry 274946872014 206349312273 551106446368 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946937550, opp0 := 206349313297, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946937550, opp0 := 206349313297, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 206349377809, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 206349377809, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 206617747729, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 206617747729, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 207423054097, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274946873038, opp0 := 207423054097, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_916 : DagTree :=
  DagTree.entry 274946904270 206349280017 551106446368 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946969806, opp0 := 206349281041, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946969806, opp0 := 206349281041, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 206349345553, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 206349345553, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 206617715473, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 206617715473, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 207423021841, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 512, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274946905294, opp0 := 207423021841, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_917 : DagTree := DagTree.split p25_ent_915 826053318382 p25_ent_916

private noncomputable def p25_sub_918 : DagTree := DagTree.split p25_sub_914 826053236535 p25_sub_917

private noncomputable def p25_ent_919 : DagTree :=
  DagTree.entry 274979881351 206312047176 551102190608 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p25_ent_920 : DagTree :=
  DagTree.entry 274979881367 206312048200 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274984075671, opp0 := 206312052296, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274984075671, opp0 := 206312052296, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206316242504, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206316242504, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206580483656, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2359296, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206580483656, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5896159, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 207385790024, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 207385790024, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_921 : DagTree := DagTree.split p25_ent_919 826082071959 p25_ent_920

private noncomputable def p25_ent_922 : DagTree :=
  DagTree.entry 274979881814 206312047753 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274984076118, opp0 := 206312051849, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629760, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274984076118, opp0 := 206312051849, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625695, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206316242057, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629760, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206316242057, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206580483209, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2359296, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206580483209, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5896159, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 207385789577, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 207385789577, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_923 : DagTree :=
  DagTree.entry 274979882375 206312047192 551102191648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274984076679, opp0 := 206312051288, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274984076679, opp0 := 206312051288, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979886471, opp0 := 206316241496, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979886471, opp0 := 206316241496, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979886471, opp0 := 206580482648, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2359296, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979886471, opp0 := 206580482648, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5896159, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979886471, opp0 := 207385789016, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274979886471, opp0 := 207385789016, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_924 : DagTree :=
  DagTree.entry 274981986317 206310002690 551102251088 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p25_sub_925 : DagTree := DagTree.split p25_ent_923 826082074023 p25_ent_924

private noncomputable def p25_sub_926 : DagTree := DagTree.split p25_ent_922 826082073462 p25_sub_925

private noncomputable def p25_sub_927 : DagTree := DagTree.split p25_sub_921 826082073015 p25_sub_926

private noncomputable def p25_sub_928 : DagTree := DagTree.split p25_sub_918 826053350638 p25_sub_927

noncomputable def p25_chunk_929 : DagTree := p25_sub_928

noncomputable def p25_node_930 : DagTree := DagTree.split p25_chunk_911 826049238711 p25_chunk_929

private noncomputable def p25_ent_931 : DagTree :=
  DagTree.entry 274981986381 206310002706 551102251168 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986180685, opp0 := 206310068242, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274986180685, opp0 := 206310068242, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051917, opp0 := 206314197010, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274982051917, opp0 := 206314197010, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051917, opp0 := 206578438162, next0 := 551370752160, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274982051917, opp0 := 206578438162, next0 := 551370752160, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051917, opp0 := 207383744530, next0 := 552176058528, footprint := 24, threats := ⟨51118080, 790528, 128, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274982051917, opp0 := 207383744530, next0 := 552176058528, footprint := 103, threats := ⟨209379668163, 7464927, 798787, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p25_ent_932 : DagTree :=
  DagTree.entry 274981986333 206310068226 551102316640 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986180637, opp0 := 206310068290, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274986180637, opp0 := 206310068290, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206314262530, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206314262530, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206578503682, next0 := 551370752160, footprint := 40, threats := ⟨3222011904, 2461696, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206578503682, next0 := 551370752160, footprint := 87, threats := ⟨206208774339, 5793759, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 207383810050, next0 := 552176058528, footprint := 24, threats := ⟨51118080, 790528, 128, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 207383810050, next0 := 552176058528, footprint := 103, threats := ⟨209379668163, 7464927, 798787, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_933 : DagTree := DagTree.split p25_ent_931 826084237549 p25_ent_932

private noncomputable def p25_ent_934 : DagTree :=
  DagTree.entry 274979881367 206316241480 551106384928 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206316242504, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206316242504, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206316245576, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206316245576, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206584676936, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206584676936, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 207389983304, next0 := 552180127776, footprint := 20, threats := ⟨50343936, 533000, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 207389983304, next0 := 552180127776, footprint := 107, threats := ⟨209380442307, 7722455, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_935 : DagTree :=
  DagTree.entry 274979881690 206316241157 551106384928 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885786, opp0 := 206316242181, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979885786, opp0 := 206316242181, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882714, opp0 := 206316245253, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2662400, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979882714, opp0 := 206316245253, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5593055, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882714, opp0 := 206584676613, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882714, opp0 := 206584676613, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882714, opp0 := 207389982981, next0 := 552180127776, footprint := 20, threats := ⟨50343936, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274979882714, opp0 := 207389982981, next0 := 552180127776, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_936 : DagTree := DagTree.split p25_ent_934 826086266295 p25_ent_935

private noncomputable def p25_sub_937 : DagTree := DagTree.split p25_sub_933 826084302973 p25_sub_936

private noncomputable def p25_ent_938 : DagTree :=
  DagTree.entry 274979881814 206316241033 551106384928 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206316242057, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629760, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206316242057, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625695, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206316245129, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2629760, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206316245129, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 5625695, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206584676489, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206584676489, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 207389982857, next0 := 552180127776, footprint := 20, threats := ⟨50343936, 532608, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 207389982857, next0 := 552180127776, footprint := 107, threats := ⟨209380442307, 7722847, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_939 : DagTree :=
  DagTree.entry 274979902158 206316282129 551106446368 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979967694, opp0 := 206316283153, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979967694, opp0 := 206316283153, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979903182, opp0 := 206316347665, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2727936, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979903182, opp0 := 206316347665, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 5527519, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979903182, opp0 := 206584717585, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979903182, opp0 := 206584717585, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979903182, opp0 := 207390023953, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274979903182, opp0 := 207390023953, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_940 : DagTree := DagTree.split p25_ent_938 826086266742 p25_ent_939

private noncomputable def p25_ent_941 : DagTree :=
  DagTree.entry 274979902170 206316282117 551106446368 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979967706, opp0 := 206316283141, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979967706, opp0 := 206316283141, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979903194, opp0 := 206316347653, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2727936, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274979903194, opp0 := 206316347653, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 5527519, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979903194, opp0 := 206584717573, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979903194, opp0 := 206584717573, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979903194, opp0 := 207390023941, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274979903194, opp0 := 207390023941, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_942 : DagTree :=
  DagTree.entry 274981986333 206314196994 551106445408 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051869, opp0 := 206314197058, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274982051869, opp0 := 206314197058, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206314262530, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206314262530, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206582632450, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206582632450, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 207387938818, next0 := 552180187296, footprint := 20, threats := ⟨50343936, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 207387938818, next0 := 552180187296, footprint := 107, threats := ⟨209380442307, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_943 : DagTree :=
  DagTree.entry 274998239511 206297944776 551106446368 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274998305047, opp0 := 206297945800, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 16384, 0, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274998305047, opp0 := 206297945800, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274998240535, opp0 := 206298010312, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 81920, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274998240535, opp0 := 206298010312, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8173535, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274998240535, opp0 := 206566380232, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 65536, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274998240535, opp0 := 206566380232, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 8189919, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_944 : DagTree := DagTree.split p25_ent_942 826088431741 p25_ent_943

private noncomputable def p25_sub_945 : DagTree := DagTree.split p25_ent_941 826086348538 p25_sub_944

private noncomputable def p25_sub_946 : DagTree := DagTree.split p25_sub_940 826086348526 p25_sub_945

private noncomputable def p25_sub_947 : DagTree := DagTree.split p25_sub_937 826086266618 p25_sub_946

noncomputable def p25_chunk_948 : DagTree := p25_sub_947

private noncomputable def p25_ent_949 : DagTree :=
  DagTree.entry 275013959758 206277967889 551102189728 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282395214, opp0 := 206282162193, next0 := 551374819488, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282395214, opp0 := 206282162193, next0 := 551374819488, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018154062, opp0 := 206546403345, next0 := 551374819488, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018154062, opp0 := 206546403345, next0 := 551374819488, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p25_ent_950 : DagTree :=
  DagTree.entry 275013960014 206277968017 551102190112 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282395470, opp0 := 206282162321, next0 := 551374819872, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282395470, opp0 := 206282162321, next0 := 551374819872, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018154318, opp0 := 206546403473, next0 := 551374819872, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018154318, opp0 := 206546403473, next0 := 551374819872, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p25_sub_951 : DagTree := DagTree.split p25_ent_949 826116149486 p25_ent_950

private noncomputable def p25_ent_952 : DagTree :=
  DagTree.entry 275013961038 206277968529 551102191648 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282396494, opp0 := 206282162833, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282396494, opp0 := 206282162833, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155342, opp0 := 206546403985, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155342, opp0 := 206546403985, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p25_ent_953 : DagTree :=
  DagTree.entry 275013961306 206277968261 551102191648 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282396762, opp0 := 206282162565, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275282396762, opp0 := 206282162565, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155610, opp0 := 206546403717, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155610, opp0 := 206546403717, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p25_sub_954 : DagTree := DagTree.split p25_ent_952 826116152686 p25_ent_953

private noncomputable def p25_sub_955 : DagTree := DagTree.split p25_sub_951 826116150126 p25_sub_954

private noncomputable def p25_ent_956 : DagTree :=
  DagTree.entry 275014008859 206282174468 551106445408 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282444315, opp0 := 206282240004, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275282444315, opp0 := 206282240004, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275014074395, opp0 := 206550609924, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275014074395, opp0 := 206550609924, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p25_ent_957 : DagTree :=
  DagTree.entry 275014008987 206282174532 551106445600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282444443, opp0 := 206282240068, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275282444443, opp0 := 206282240068, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275014074523, opp0 := 206550609988, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275014074523, opp0 := 206550609988, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p25_sub_958 : DagTree := DagTree.split p25_ent_956 826120454267 p25_ent_957

private noncomputable def p25_ent_959 : DagTree :=
  DagTree.entry 275081068622 206210859409 551102190112 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072718, opp0 := 206215053713, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081072718, opp0 := 206215053713, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072718, opp0 := 206479294865, next0 := 551370629664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081072718, opp0 := 206479294865, next0 := 551370629664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072718, opp0 := 207284601233, next0 := 552175936032, footprint := 24, threats := ⟨51118080, 795264, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081072718, opp0 := 207284601233, next0 := 552175936032, footprint := 103, threats := ⟨209379668163, 7460191, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_ent_960 : DagTree :=
  DagTree.entry 275081068634 206210859397 551102190112 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072730, opp0 := 206215053701, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081072730, opp0 := 206215053701, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072730, opp0 := 206479294853, next0 := 551370629664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081072730, opp0 := 206479294853, next0 := 551370629664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081072730, opp0 := 207284601221, next0 := 552175936032, footprint := 24, threats := ⟨51118080, 795264, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081072730, opp0 := 207284601221, next0 := 552175936032, footprint := 103, threats := ⟨209379668163, 7460191, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_ent_961 : DagTree :=
  DagTree.entry 275081069646 206210859921 551102191648 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081073742, opp0 := 206215054225, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081073742, opp0 := 206215054225, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081073742, opp0 := 206479295377, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 794752, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081073742, opp0 := 206479295377, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081073742, opp0 := 207284601745, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 795264, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081073742, opp0 := 207284601745, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460191, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_sub_962 : DagTree := DagTree.split p25_ent_960 826183258746 p25_ent_961

private noncomputable def p25_sub_963 : DagTree := DagTree.split p25_ent_959 826183258734 p25_sub_962

private noncomputable def p25_sub_964 : DagTree := DagTree.split p25_sub_958 826120454587 p25_sub_963

private noncomputable def p25_sub_965 : DagTree := DagTree.split p25_sub_955 826116152954 p25_sub_964

noncomputable def p25_chunk_966 : DagTree := p25_sub_965

noncomputable def p25_node_967 : DagTree := DagTree.split p25_chunk_948 826104685879 p25_chunk_966

noncomputable def p25_node_968 : DagTree := DagTree.split p25_node_930 826084237405 p25_node_967

private noncomputable def p25_ent_969 : DagTree :=
  DagTree.entry 275081069658 206210859909 551102191648 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081073754, opp0 := 206215054213, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081073754, opp0 := 206215054213, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081073754, opp0 := 206479295365, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 794752, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081073754, opp0 := 206479295365, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081073754, opp0 := 207284601733, next0 := 552175937568, footprint := 24, threats := ⟨51118080, 795264, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081073754, opp0 := 207284601733, next0 := 552175937568, footprint := 103, threats := ⟨209379668163, 7460191, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p25_ent_970 : DagTree :=
  DagTree.entry 275081090190 206210900817 551102253088 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275085284494, opp0 := 206210966353, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275085284494, opp0 := 206210966353, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081155726, opp0 := 206215095121, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275081155726, opp0 := 206215095121, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081155726, opp0 := 206479336273, next0 := 551370754080, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275081155726, opp0 := 206479336273, next0 := 551370754080, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275081155726, opp0 := 207284642641, next0 := 552176060448, footprint := 24, threats := ⟨51118080, 795136, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275081155726, opp0 := 207284642641, next0 := 552176060448, footprint := 103, threats := ⟨209379668163, 7460319, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_sub_971 : DagTree := DagTree.split p25_ent_969 826183261306 p25_ent_970

private noncomputable def p25_ent_972 : DagTree :=
  DagTree.entry 274946851607 206613512392 551370626080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206613513416, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2891904, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946855703, opp0 := 206613513416, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5363551, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206613516488, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2896064, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206613516488, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5359391, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206617706696, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 206617706696, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 207687254216, next0 := 552444368928, footprint := 12, threats := ⟨798720, 798912, 192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946852631, opp0 := 207687254216, next0 := 552444368928, footprint := 115, threats := ⟨209429987523, 7456543, 798723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_973 : DagTree :=
  DagTree.entry 274979881367 206580482632 551370626080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206580483656, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2359296, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979885463, opp0 := 206580483656, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5896159, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206580486728, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2363456, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206580486728, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5891999, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206584676936, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 206584676936, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 207654224456, next0 := 552444368928, footprint := 12, threats := ⟨798720, 266824, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274979882391, opp0 := 207654224456, next0 := 552444368928, footprint := 115, threats := ⟨209429987523, 7988631, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_974 : DagTree := DagTree.split p25_ent_972 826317477687 p25_ent_973

private noncomputable def p25_sub_975 : DagTree := DagTree.split p25_sub_971 826183343278 p25_sub_974

private noncomputable def p25_ent_976 : DagTree :=
  DagTree.entry 274979881814 206580482185 551370626080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206580483209, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2359296, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979885910, opp0 := 206580483209, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5896159, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206580486281, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2363392, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206580486281, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 5892063, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206584676489, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 206584676489, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 207654224009, next0 := 552444368928, footprint := 12, threats := ⟨798720, 266240, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274979882838, opp0 := 207654224009, next0 := 552444368928, footprint := 115, threats := ⟨209429987523, 7989215, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_977 : DagTree :=
  DagTree.entry 274981986333 206578438146 551370686560 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982051869, opp0 := 206578438210, next0 := 551370752160, footprint := 40, threats := ⟨3222011904, 2396224, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274982051869, opp0 := 206578438210, next0 := 551370752160, footprint := 87, threats := ⟨206208774339, 5859231, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206578503682, next0 := 551370752160, footprint := 40, threats := ⟨3222011904, 2461696, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206578503682, next0 := 551370752160, footprint := 87, threats := ⟨206208774339, 5793759, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206582632450, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 206582632450, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 207652179970, next0 := 552444428448, footprint := 12, threats := ⟨798720, 266242, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274981986397, opp0 := 207652179970, next0 := 552444428448, footprint := 115, threats := ⟨209429987523, 7989213, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_sub_978 : DagTree := DagTree.split p25_ent_976 826350507894 p25_ent_977

private noncomputable def p25_ent_979 : DagTree :=
  DagTree.entry 275018154070 206546403337 551374819488 [(1, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p25_ent_980 : DagTree :=
  DagTree.entry 275018154326 206546403465 551374819872 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165637974, opp0 := 207620145289, next0 := 554596045344, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277165637974, opp0 := 207620145289, next0 := 554596045344, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p25_ent_981 : DagTree :=
  DagTree.entry 275018154763 206546403524 551374820368 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155787, opp0 := 206546403540, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155787, opp0 := 206546403540, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018154779, opp0 := 206546404548, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018154779, opp0 := 206546404548, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p25_sub_982 : DagTree := DagTree.split p25_ent_980 826392974198 p25_ent_981

private noncomputable def p25_sub_983 : DagTree := DagTree.split p25_ent_979 826392973558 p25_sub_982

private noncomputable def p25_sub_984 : DagTree := DagTree.split p25_sub_978 826352672893 p25_sub_983

private noncomputable def p25_sub_985 : DagTree := DagTree.split p25_sub_975 826350507447 p25_sub_984

noncomputable def p25_chunk_986 : DagTree := p25_sub_985

private noncomputable def p25_ent_987 : DagTree :=
  DagTree.entry 275018155350 206546403977 551374821408 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165638998, opp0 := 207620145801, next0 := 554596046880, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277165638998, opp0 := 207620145801, next0 := 554596046880, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p25_ent_988 : DagTree :=
  DagTree.entry 275018155787 206546407620 551374825488 [(2, .toTable 2)]

private noncomputable def p25_sub_989 : DagTree := DagTree.split p25_ent_987 826392976758 p25_ent_988

private noncomputable def p25_ent_990 : DagTree :=
  DagTree.entry 275018158859 206546404548 551374825488 [(2, .toTable 2)]

private noncomputable def p25_ent_991 : DagTree :=
  DagTree.entry 275018172171 206546415812 551374850064 []

private noncomputable def p25_sub_992 : DagTree := DagTree.split p25_ent_990 826392984347 p25_ent_991

private noncomputable def p25_sub_993 : DagTree := DagTree.split p25_sub_989 826392981275 p25_sub_992

private noncomputable def p25_ent_994 : DagTree :=
  DagTree.entry 275018175243 206546412740 551374850064 []

private noncomputable def p25_ent_995 : DagTree :=
  DagTree.entry 275049095822 206511280465 551370638368 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275053290126, opp0 := 206511281489, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275053290126, opp0 := 206511281489, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275049096846, opp0 := 206515474769, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275049096846, opp0 := 206515474769, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (6, .toTable 3)]

private noncomputable def p25_sub_996 : DagTree := DagTree.split p25_ent_994 826393025307 p25_ent_995

private noncomputable def p25_ent_997 : DagTree :=
  DagTree.entry 275113575175 206446789832 551370627088 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113579271, opp0 := 206446789848, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275113579271, opp0 := 206446789848, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206446793928, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 266304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206446793928, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 7989151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206450984136, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 66560, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206450984136, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8188895, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 207520531656, next0 := 552444368928, footprint := 12, threats := ⟨798720, 267328, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 207520531656, next0 := 552444368928, footprint := 115, threats := ⟨209429987523, 7988127, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_ent_998 : DagTree :=
  DagTree.entry 275113575175 206450983112 551374820368 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113576199, opp0 := 206450983128, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 275113576199, opp0 := 206450983128, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206450984136, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 66560, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206450984136, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8188895, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206450987208, next0 := 551374824480, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 206450987208, next0 := 551374824480, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 207524724936, next0 := 552448562208, footprint := 6, threats := ⟨12480, 1032, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275113575191, opp0 := 207524724936, next0 := 552448562208, footprint := 121, threats := ⟨209430773763, 8254423, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p25_ent_999 : DagTree :=
  DagTree.entry 275204300808 206360317959 551374880848 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204366344, opp0 := 206360317975, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204366344, opp0 := 206360317975, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300824, opp0 := 206360383495, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300824, opp0 := 206360383495, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p25_sub_1000 : DagTree := DagTree.split p25_ent_998 826488395543 p25_ent_999

private noncomputable def p25_sub_1001 : DagTree := DagTree.split p25_ent_997 826484202263 p25_sub_1000

private noncomputable def p25_sub_1002 : DagTree := DagTree.split p25_sub_996 826419734190 p25_sub_1001

private noncomputable def p25_sub_1003 : DagTree := DagTree.split p25_sub_993 826393022235 p25_sub_1002

noncomputable def p25_chunk_1004 : DagTree := p25_sub_1003

noncomputable def p25_node_1005 : DagTree := DagTree.split p25_chunk_986 826392975131 p25_chunk_1004

private noncomputable def p25_ent_1006 : DagTree :=
  DagTree.entry 275233693704 206326796295 551370752080 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275237888008, opp0 := 206326796311, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275237888008, opp0 := 206326796311, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p25_ent_1007 : DagTree :=
  DagTree.entry 275233693768 206330990599 551374946448 []

private noncomputable def p25_sub_1008 : DagTree := DagTree.split p25_ent_1006 826604445784 p25_ent_1007

private noncomputable def p25_ent_1009 : DagTree :=
  DagTree.entry 275282395222 206282162185 551374819488 [(1, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p25_ent_1010 : DagTree :=
  DagTree.entry 275282395478 206282162313 551374819872 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277429879126, opp0 := 207355904137, next0 := 554596045344, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277429879126, opp0 := 207355904137, next0 := 554596045344, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p25_sub_1011 : DagTree := DagTree.split p25_ent_1009 826657214710 p25_ent_1010

private noncomputable def p25_sub_1012 : DagTree := DagTree.split p25_sub_1008 826608640216 p25_sub_1011

private noncomputable def p25_ent_1013 : DagTree :=
  DagTree.entry 275282396502 206282162825 551374821408 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277429880150, opp0 := 207355904649, next0 := 554596046880, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277429880150, opp0 := 207355904649, next0 := 554596046880, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p25_ent_1014 : DagTree :=
  DagTree.entry 275286589703 206277968088 551374819872 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277434073351, opp0 := 207351709912, next0 := 554596045344, footprint := 36, threats := ⟨3221237760, 8, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277434073351, opp0 := 207351709912, next0 := 554596045344, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_sub_1015 : DagTree := DagTree.split p25_ent_1013 826657217910 p25_ent_1014

private noncomputable def p25_ent_1016 : DagTree :=
  DagTree.entry 275286590215 206277972184 551374824480 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275286598407, opp0 := 206277973208, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275286598407, opp0 := 206277973208, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277434073863, opp0 := 207351714008, next0 := 554596049952, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 277434073863, opp0 := 207351714008, next0 := 554596049952, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_1017 : DagTree :=
  DagTree.entry 275286593799 206277968600 551374824480 [(1, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277434077447, opp0 := 207351710424, next0 := 554596049952, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 277434077447, opp0 := 207351710424, next0 := 554596049952, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p25_ent_1018 : DagTree :=
  DagTree.entry 275286593803 206277976772 551374832656 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275286594827, opp0 := 206277976788, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275286594827, opp0 := 206277976788, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275286593819, opp0 := 206277977796, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275286593819, opp0 := 206277977796, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p25_sub_1019 : DagTree := DagTree.split p25_ent_1017 826661418279 p25_ent_1018

private noncomputable def p25_sub_1020 : DagTree := DagTree.split p25_ent_1016 826661414695 p25_sub_1019

private noncomputable def p25_sub_1021 : DagTree := DagTree.split p25_sub_1015 826661409575 p25_sub_1020

private noncomputable def p25_sub_1022 : DagTree := DagTree.split p25_sub_1012 826657215350 p25_sub_1021

noncomputable def p25_chunk_1023 : DagTree := p25_sub_1022

private noncomputable def p25_ent_1024 : DagTree :=
  DagTree.entry 275286601991 206277969624 551374833696 []

private noncomputable def p25_ent_1025 : DagTree :=
  DagTree.entry 274879742231 207234269896 551924274208 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234270920, next0 := 551941052448, footprint := 12, threats := ⟨798720, 533128, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234270920, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722327, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234273992, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207234273992, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207238464200, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896519447, opp0 := 207238464200, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743255, opp0 := 207251047112, next0 := 551941052448, footprint := 12, threats := ⟨798720, 799432, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879743255, opp0 := 207251047112, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7456023, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p25_sub_1026 : DagTree := DagTree.split p25_ent_1024 826661435687 p25_ent_1025

private noncomputable def p25_ent_1027 : DagTree :=
  DagTree.entry 274879742742 207234269385 551924274208 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234270409, next0 := 551941052448, footprint := 12, threats := ⟨798720, 532609, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234270409, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7722846, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234273481, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207234273481, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207238463689, next0 := 551945245728, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896519958, opp0 := 207238463689, next0 := 551945245728, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 207251046601, next0 := 551941052448, footprint := 12, threats := ⟨798720, 798913, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879743766, opp0 := 207251046601, next0 := 551941052448, footprint := 115, threats := ⟨209429987523, 7456542, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_1028 : DagTree :=
  DagTree.entry 274879742357 207234273354 551924277792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519573, opp0 := 207234273866, next0 := 551941055520, footprint := 10, threats := ⟨786624, 532610, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896519573, opp0 := 207234273866, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742869, opp0 := 207251050570, next0 := 551941055520, footprint := 10, threats := ⟨786624, 798914, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274879742869, opp0 := 207251050570, next0 := 551941055520, footprint := 117, threats := ⟨209429999619, 7456541, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174709653, opp0 := 209381757002, next0 := 558366728736, footprint := 24, threats := ⟨51118080, 2895936, 4160, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174709653, opp0 := 209381757002, next0 := 558366728736, footprint := 103, threats := ⟨209379668163, 5359519, 794755, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896519573, opp0 := 756990087242, next0 := 1101696868896, footprint := 72, threats := ⟨206159216640, 532480, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 274896519573, opp0 := 756990087242, next0 := 1101696868896, footprint := 55, threats := ⟨3271569603, 7722975, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_1029 : DagTree := DagTree.split p25_ent_1027 826804016950 p25_ent_1028

private noncomputable def p25_sub_1030 : DagTree := DagTree.split p25_sub_1026 826804016439 p25_sub_1029

private noncomputable def p25_ent_1031 : DagTree :=
  DagTree.entry 274879758359 207234314248 551924334688 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234314312, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234314312, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234379784, next0 := 551941177440, footprint := 10, threats := ⟨786624, 533128, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207234379784, next0 := 551941177440, footprint := 117, threats := ⟨209429999619, 7722327, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207238508552, next0 := 551945306208, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896535575, opp0 := 207238508552, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758423, opp0 := 207251091464, next0 := 551941111968, footprint := 12, threats := ⟨798720, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879758423, opp0 := 207251091464, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p25_ent_1032 : DagTree :=
  DagTree.entry 274879758365 207234314242 551924334688 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207234314306, next0 := 551941111968, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207234314306, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207234379778, next0 := 551941177440, footprint := 10, threats := ⟨786624, 533122, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207234379778, next0 := 551941177440, footprint := 117, threats := ⟨209429999619, 7722333, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207238508546, next0 := 551945306208, footprint := 6, threats := ⟨12480, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896535581, opp0 := 207238508546, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758429, opp0 := 207251091458, next0 := 551941111968, footprint := 12, threats := ⟨798720, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879758429, opp0 := 207251091458, next0 := 551941111968, footprint := 115, threats := ⟨209429987523, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p25_sub_1033 : DagTree := DagTree.split p25_ent_1031 826804093047 p25_ent_1032

private noncomputable def p25_ent_1034 : DagTree :=
  DagTree.entry 274879758795 207234314772 551924335648 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879824331, opp0 := 207234315796, next0 := 551924402208, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274879824331, opp0 := 207234315796, next0 := 551924402208, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207234380308, next0 := 551924402208, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207234380308, next0 := 551924402208, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207238509076, next0 := 551928530976, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207238509076, next0 := 551928530976, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207251091988, next0 := 551941113888, footprint := 12, threats := ⟨798720, 798720, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274879759819, opp0 := 207251091988, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 7456735, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_1035 : DagTree :=
  DagTree.entry 274879746835 207238463692 551928472608 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174714131, opp0 := 209385947340, next0 := 558370923552, footprint := 18, threats := ⟨50331840, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 279174714131, opp0 := 209385947340, next0 := 558370923552, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896524051, opp0 := 756994277580, next0 := 1101701063712, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 274896524051, opp0 := 756994277580, next0 := 1101701063712, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1036 : DagTree :=
  DagTree.entry 274879791115 207238475780 551928528976 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475796, next0 := 551945306208, footprint := 6, threats := ⟨12480, 528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475796, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475844, next0 := 551945306256, footprint := 5, threats := ⟨12291, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238475844, next0 := 551945306256, footprint := 122, threats := ⟨209430773952, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238541316, next0 := 551945371728, footprint := 3, threats := ⟨195, 16, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 274896568331, opp0 := 207238541316, next0 := 551945371728, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 207255252996, next0 := 551945306208, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 274879791131, opp0 := 207255252996, next0 := 551945306208, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p25_sub_1037 : DagTree := DagTree.split p25_ent_1035 826808219443 p25_ent_1036

private noncomputable def p25_sub_1038 : DagTree := DagTree.split p25_ent_1034 826804094443 p25_sub_1037

private noncomputable def p25_sub_1039 : DagTree := DagTree.split p25_sub_1033 826804093053 p25_sub_1038

private noncomputable def p25_sub_1040 : DagTree := DagTree.split p25_sub_1030 826804020149 p25_sub_1039

noncomputable def p25_chunk_1041 : DagTree := p25_sub_1040

noncomputable def p25_node_1042 : DagTree := DagTree.split p25_chunk_1023 826661426459 p25_chunk_1041

noncomputable def p25_node_1043 : DagTree := DagTree.split p25_node_1005 826579181656 p25_node_1042

noncomputable def p25_node_1044 : DagTree := DagTree.split p25_node_968 826183261294 p25_node_1043

private noncomputable def p25_ent_1045 : DagTree :=
  DagTree.entry 274883938066 207234269389 551928469536 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178905362, opp0 := 209381753037, next0 := 558370920480, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279178905362, opp0 := 209381753037, next0 := 558370920480, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274900715282, opp0 := 756990083277, next0 := 1101701060640, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 274900715282, opp0 := 756990083277, next0 := 1101701060640, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1046 : DagTree :=
  DagTree.entry 274883945613 207234274130 551928481824 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178912909, opp0 := 209381757778, next0 := 558370932768, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279178912909, opp0 := 209381757778, next0 := 558370932768, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p25_sub_1047 : DagTree := DagTree.split p25_ent_1045 826812407602 p25_ent_1046

private noncomputable def p25_ent_1048 : DagTree :=
  DagTree.entry 274883978381 207234290514 551928530976 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274884043917, opp0 := 209381774162, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 274884043917, opp0 := 209381774162, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274900755597, opp0 := 756990104402, next0 := 1101701122080, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 274900755597, opp0 := 756990104402, next0 := 1101701122080, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1049 : DagTree :=
  DagTree.entry 274900734093 207234310994 551945307168 [(1, .toTable 5), (2, .toTable 1), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279195701389, opp0 := 209381794642, next0 := 558387758112, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 279195701389, opp0 := 209381794642, next0 := 558387758112, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p25_sub_1050 : DagTree := DagTree.split p25_ent_1048 826812509357 p25_ent_1049

private noncomputable def p25_sub_1051 : DagTree := DagTree.split p25_sub_1047 826812427437 p25_sub_1050

private noncomputable def p25_ent_1052 : DagTree :=
  DagTree.entry 274900735117 207234376530 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 5)]

private noncomputable def p25_ent_1053 : DagTree :=
  DagTree.entry 274945848028 207285667075 552041777184 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207285732611, next0 := 552176060448, footprint := 24, threats := ⟨51118080, 2884864, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207285732611, next0 := 552176060448, footprint := 103, threats := ⟨209379668163, 5370591, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289861379, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 2131200, 2, 2196480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289861379, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 6124255, 798913, 4194840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p25_sub_1054 : DagTree := DagTree.split p25_ent_1052 826846108845 p25_ent_1053

private noncomputable def p25_ent_1055 : DagTree :=
  DagTree.entry 274945848028 207285731587 552041841696 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207285732611, next0 := 552176060448, footprint := 24, threats := ⟨51118080, 2884864, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207285732611, next0 := 552176060448, footprint := 103, threats := ⟨209379668163, 5370591, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289925891, next0 := 552180253728, footprint := 18, threats := ⟨50331840, 2098432, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289925891, next0 := 552180253728, footprint := 109, threats := ⟨209380454403, 6157023, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_1056 : DagTree :=
  DagTree.entry 274946850894 207284600849 552041713824 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 207284600977, next0 := 552041714208, footprint := 12, threats := ⟨798720, 799360, 1, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 207284600977, next0 := 552041714208, footprint := 115, threats := ⟨209429987523, 7456095, 798914, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851022, opp0 := 207288795153, next0 := 552045908256, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 274946851022, opp0 := 207288795153, next0 := 552045908256, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 207418818577, next0 := 552175935648, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 207418818577, next0 := 552175935648, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 757040414737, next0 := 1101797531808, footprint := 72, threats := ⟨206159216640, 794752, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 274946854990, opp0 := 757040414737, next0 := 1101797531808, footprint := 55, threats := ⟨3271569603, 7460703, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_1057 : DagTree := DagTree.split p25_ent_1055 826987689724 p25_ent_1056

private noncomputable def p25_sub_1058 : DagTree := DagTree.split p25_sub_1054 826987625212 p25_sub_1057

private noncomputable def p25_sub_1059 : DagTree := DagTree.split p25_sub_1051 826846041261 p25_sub_1058

noncomputable def p25_chunk_1060 : DagTree := p25_sub_1059

private noncomputable def p25_ent_1061 : DagTree :=
  DagTree.entry 274945848028 207289860355 552045970464 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289861379, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 2131200, 2, 2196480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289861379, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 6124255, 798913, 4194840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289925891, next0 := 552180253728, footprint := 18, threats := ⟨50331840, 2098432, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 275080065756, opp0 := 207289925891, next0 := 552180253728, footprint := 109, threats := ⟨209380454403, 6157023, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p25_ent_1062 : DagTree :=
  DagTree.entry 275065864922 207572447493 552448574496 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277213348570, opp0 := 207572448517, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 277213348570, opp0 := 207572448517, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275065865946, opp0 := 209719931141, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275065865946, opp0 := 209719931141, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p25_sub_1063 : DagTree := DagTree.split p25_ent_1061 826991818492 p25_ent_1062

private noncomputable def p25_ent_1064 : DagTree :=
  DagTree.entry 275953484043 206160532164 551924278288 [(2, .toTable 0)]

private noncomputable def p25_ent_1065 : DagTree :=
  DagTree.entry 275953484059 206160540356 551924286496 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953500443, opp0 := 206160541380, next0 := 551924303904, footprint := 24, threats := ⟨51118080, 2663104, 4160, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275953500443, opp0 := 206160541380, next0 := 551924303904, footprint := 103, threats := ⟨209379668163, 5592351, 794755, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953500443, opp0 := 206164734660, next0 := 551928497184, footprint := 18, threats := ⟨50331840, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 275953500443, opp0 := 206164734660, next0 := 551928497184, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p25_sub_1066 : DagTree := DagTree.split p25_ent_1064 827877762331 p25_ent_1065

private noncomputable def p25_sub_1067 : DagTree := DagTree.split p25_sub_1063 827514439418 p25_sub_1066

private noncomputable def p25_ent_1068 : DagTree :=
  DagTree.entry 275953516827 206160556740 551924335648 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275970294043, opp0 := 206164751044, next0 := 551945307168, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 275970294043, opp0 := 206164751044, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1069 : DagTree :=
  DagTree.entry 275953488147 206164722380 551928472608 [(4, .toTable 4)]

private noncomputable def p25_sub_1070 : DagTree := DagTree.split p25_ent_1068 827877852475 p25_ent_1069

private noncomputable def p25_ent_1071 : DagTree :=
  DagTree.entry 275957686413 206160533330 551928481824 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280252653709, opp0 := 208308016978, next0 := 558370932768, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 280252653709, opp0 := 208308016978, next0 := 558370932768, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p25_ent_1072 : DagTree :=
  DagTree.entry 275957719181 206160549714 551928530976 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275957784717, opp0 := 208308033362, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 275957784717, opp0 := 208308033362, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275974496397, opp0 := 755916363602, next0 := 1101701122080, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 275974496397, opp0 := 755916363602, next0 := 1101701122080, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1073 : DagTree :=
  DagTree.entry 275953484043 206177305284 551941051408 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p25_sub_1074 : DagTree := DagTree.split p25_ent_1072 827886250157 p25_ent_1073

private noncomputable def p25_sub_1075 : DagTree := DagTree.split p25_ent_1071 827886168237 p25_sub_1074

private noncomputable def p25_sub_1076 : DagTree := DagTree.split p25_sub_1070 827881960755 p25_sub_1075

private noncomputable def p25_sub_1077 : DagTree := DagTree.split p25_sub_1067 827877770555 p25_sub_1076

noncomputable def p25_chunk_1078 : DagTree := p25_sub_1077

noncomputable def p25_node_1079 : DagTree := DagTree.split p25_chunk_1060 826988564718 p25_chunk_1078

private noncomputable def p25_ent_1080 : DagTree :=
  DagTree.entry 275953505422 206177346385 551941113888 [(2, .toTable 3), (3, .toTable 2), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280248472718, opp0 := 208324830033, next0 := 558383564832, footprint := 12, threats := ⟨798720, 532545, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 280248472718, opp0 := 208324830033, next0 := 558383564832, footprint := 115, threats := ⟨209429987523, 7722910, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p25_ent_1081 : DagTree :=
  DagTree.entry 275953570958 206181540689 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p25_sub_1082 : DagTree := DagTree.split p25_ent_1080 827894619310 p25_ent_1081

private noncomputable def p25_ent_1083 : DagTree :=
  DagTree.entry 275953570970 206181540677 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p25_ent_1084 : DagTree :=
  DagTree.entry 275953571018 206181540629 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p25_sub_1085 : DagTree := DagTree.split p25_ent_1083 827898944698 p25_ent_1084

private noncomputable def p25_sub_1086 : DagTree := DagTree.split p25_sub_1082 827898944686 p25_sub_1085

private noncomputable def p25_ent_1087 : DagTree :=
  DagTree.entry 275957699726 206177411921 551945373728 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p25_ent_1088 : DagTree :=
  DagTree.entry 275953488139 206210859716 551974609936 [(2, .toTable 4)]

private noncomputable def p25_sub_1089 : DagTree := DagTree.split p25_ent_1087 827903073454 p25_ent_1088

private noncomputable def p25_ent_1090 : DagTree :=
  DagTree.entry 275987042579 206181499596 551978804256 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (2, .toTable 4), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276054151443, opp0 := 755937313484, next0 := 1101801727008, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 276054151443, opp0 := 755937313484, next0 := 1101801727008, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1091 : DagTree :=
  DagTree.entry 276005396488 206226067463 552041726032 [(0, .toTable 1), (1, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (3, .toMirror 6), (4, .toTable 2), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p25_ent_1092 : DagTree :=
  DagTree.entry 276005396552 206226067479 552041726112 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p25_sub_1093 : DagTree := DagTree.split p25_ent_1091 828047122520 p25_ent_1092

private noncomputable def p25_sub_1094 : DagTree := DagTree.split p25_ent_1090 827965846835 p25_sub_1093

private noncomputable def p25_sub_1095 : DagTree := DagTree.split p25_sub_1089 827928098075 p25_sub_1094

private noncomputable def p25_sub_1096 : DagTree := DagTree.split p25_sub_1086 827898944746 p25_sub_1095

noncomputable def p25_chunk_1097 : DagTree := p25_sub_1096

private noncomputable def p25_ent_1098 : DagTree :=
  DagTree.entry 276020597003 206210867908 552041726992 [(2, .toTable 2)]

private noncomputable def p25_ent_1099 : DagTree :=
  DagTree.entry 276020629771 206210884292 552041776144 [(3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276020629787, opp0 := 206215078596, next0 := 552045970464, footprint := 6, threats := ⟨12480, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 276020629787, opp0 := 206215078596, next0 := 552045970464, footprint := 121, threats := ⟨209430773763, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_1100 : DagTree := DagTree.split p25_ent_1098 828062323995 p25_ent_1099

private noncomputable def p25_ent_1101 : DagTree :=
  DagTree.entry 276024787094 206210859849 552045909024 [(1, .toTable 2), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p25_ent_1102 : DagTree :=
  DagTree.entry 276024791190 206210860873 552045914144 [(2, .toTable 4)]

private noncomputable def p25_sub_1103 : DagTree := DagTree.split p25_ent_1101 828070696118 p25_ent_1102

private noncomputable def p25_sub_1104 : DagTree := DagTree.split p25_sub_1100 828062405915 p25_sub_1103

private noncomputable def p25_ent_1105 : DagTree :=
  DagTree.entry 276054151443 206181507788 552045921312 []

private noncomputable def p25_ent_1106 : DagTree :=
  DagTree.entry 276005396552 206360285191 552175943824 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (5, .toTable 3), (6, .toMirror 6)]

private noncomputable def p25_sub_1107 : DagTree := DagTree.split p25_ent_1105 828100072755 p25_ent_1106

private noncomputable def p25_ent_1108 : DagTree :=
  DagTree.entry 276005412872 206360285191 552175960144 [(2, .toTable 4)]

private noncomputable def p25_ent_1109 : DagTree :=
  DagTree.entry 276024788118 206345077577 552180127776 [(4, .toTable 2), (6, .toTable 2)]

private noncomputable def p25_ent_1110 : DagTree :=
  DagTree.entry 276154811542 206215054153 552180127776 [(4, .toTable 2), (6, .toTable 2)]

private noncomputable def p25_sub_1111 : DagTree := DagTree.split p25_ent_1109 828204915894 p25_ent_1110

private noncomputable def p25_sub_1112 : DagTree := DagTree.split p25_ent_1108 828181373016 p25_sub_1111

private noncomputable def p25_sub_1113 : DagTree := DagTree.split p25_sub_1107 828181340376 p25_sub_1112

private noncomputable def p25_sub_1114 : DagTree := DagTree.split p25_sub_1104 828070705334 p25_sub_1113

noncomputable def p25_chunk_1115 : DagTree := p25_sub_1114

noncomputable def p25_node_1116 : DagTree := DagTree.split p25_chunk_1097 828047122664 p25_chunk_1115

noncomputable def p25_node_1117 : DagTree := DagTree.split p25_node_1079 827894535451 p25_node_1116

private noncomputable def p25_ent_1118 : DagTree :=
  DagTree.entry 276159008918 206210869065 552180140064 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276159041686, opp0 := 206210885449, next0 := 552180189216, footprint := 20, threats := ⟨50343936, 520, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 276159041686, opp0 := 206210885449, next0 := 552180189216, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278306492566, opp0 := 206479304521, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 278306492566, opp0 := 206479304521, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p25_ent_1119 : DagTree :=
  DagTree.entry 276024792214 206613513033 552448567328 [(2, .toTable 5)]

private noncomputable def p25_sub_1120 : DagTree := DagTree.split p25_ent_1118 828339148982 p25_ent_1119

private noncomputable def p25_ent_1121 : DagTree :=
  DagTree.entry 276154815638 206483489609 552448567328 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278302299286, opp0 := 206483497801, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 278302299286, opp0 := 206483497801, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1122 : DagTree :=
  DagTree.entry 276273848328 206360317959 552444428368 [(0, .toTable 1), (2, .toMirror 6), (3, .toMirror 6), (5, .toTable 3), (6, .toMirror 6)]

private noncomputable def p25_sub_1123 : DagTree := DagTree.split p25_ent_1121 828603382966 p25_ent_1122

private noncomputable def p25_sub_1124 : DagTree := DagTree.split p25_sub_1120 828473359542 p25_sub_1123

private noncomputable def p25_ent_1125 : DagTree :=
  DagTree.entry 276273848392 206360317975 552444428448 []

private noncomputable def p25_ent_1126 : DagTree :=
  DagTree.entry 276328362056 206310064263 552448688400 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276328362568, opp0 := 206310064519, next0 := 552448689168, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 276328362568, opp0 := 206310064519, next0 := 552448689168, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_1127 : DagTree := DagTree.split p25_ent_1125 828718276840 p25_ent_1126

private noncomputable def p25_ent_1128 : DagTree :=
  DagTree.entry 274879743255 209381753544 554071758880 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174710551, opp0 := 209381757640, next0 := 558366730272, footprint := 24, threats := ⟨51118080, 2896064, 4160, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174710551, opp0 := 209381757640, next0 := 558366730272, footprint := 103, threats := ⟨209379668163, 5359391, 794755, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174710551, opp0 := 209385947848, next0 := 558370920480, footprint := 20, threats := ⟨50343936, 2130440, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174710551, opp0 := 209385947848, next0 := 558370920480, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p25_ent_1129 : DagTree :=
  DagTree.entry 274879743766 209381753033 554071758880 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209381757129, next0 := 558366730272, footprint := 24, threats := ⟨51118080, 2896065, 4160, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209381757129, next0 := 558366730272, footprint := 103, threats := ⟨209379668163, 5359390, 794755, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209385947337, next0 := 558370920480, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209385947337, next0 := 558370920480, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209398530249, next0 := 558383503392, footprint := 12, threats := ⟨798720, 798913, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209398530249, next0 := 558383503392, footprint := 115, threats := ⟨209429987523, 7456542, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p25_ent_1130 : DagTree :=
  DagTree.entry 274879758423 209381797896 554071818400 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174725719, opp0 := 209381863432, next0 := 558366851232, footprint := 24, threats := ⟨51118080, 2928768, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174725719, opp0 := 209381863432, next0 := 558366851232, footprint := 103, threats := ⟨209379668163, 5326687, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174725719, opp0 := 209385992200, next0 := 558370980000, footprint := 20, threats := ⟨50343936, 2129920, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174725719, opp0 := 209385992200, next0 := 558370980000, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p25_sub_1131 : DagTree := DagTree.split p25_ent_1129 828951502646 p25_ent_1130

private noncomputable def p25_sub_1132 : DagTree := DagTree.split p25_ent_1128 828951502135 p25_sub_1131

private noncomputable def p25_sub_1133 : DagTree := DagTree.split p25_sub_1127 828777050456 p25_sub_1132

private noncomputable def p25_sub_1134 : DagTree := DagTree.split p25_sub_1124 828718276696 p25_sub_1133

noncomputable def p25_chunk_1135 : DagTree := p25_sub_1134

private noncomputable def p25_ent_1136 : DagTree :=
  DagTree.entry 274879759819 209381798420 554071820320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896537035, opp0 := 209381863956, next0 := 554088663072, footprint := 40, threats := ⟨3222011904, 532480, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 274896537035, opp0 := 209381863956, next0 := 554088663072, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274896537035, opp0 := 209385992724, next0 := 554092791840, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 274896537035, opp0 := 209385992724, next0 := 554092791840, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879825355, opp0 := 209398575636, next0 := 554088663072, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 274879825355, opp0 := 209398575636, next0 := 554088663072, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_1137 : DagTree :=
  DagTree.entry 274879747859 209385947340 554075957280 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469682451, opp0 := 213680914636, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283469682451, opp0 := 213680914636, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715155, opp0 := 759141761228, next0 := 1108126738464, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279174715155, opp0 := 759141761228, next0 := 1108126738464, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_sub_1138 : DagTree := DagTree.split p25_ent_1136 828951580139 p25_ent_1137

private noncomputable def p25_ent_1139 : DagTree :=
  DagTree.entry 274883952669 209381797890 554076012640 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_1140 : DagTree :=
  DagTree.entry 274945849052 209433215235 554189326368 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080066780, opp0 := 209437409539, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2179328, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 275080066780, opp0 := 209437409539, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6076127, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.safePairs 134341))), (6, .toTable 5)]

private noncomputable def p25_sub_1141 : DagTree := DagTree.split p25_ent_1139 828959965309 p25_ent_1140

private noncomputable def p25_sub_1142 : DagTree := DagTree.split p25_sub_1138 828955705139 p25_sub_1141

private noncomputable def p25_ent_1143 : DagTree :=
  DagTree.entry 274945913564 209433150723 554189326368 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080131292, opp0 := 209437345027, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 275080131292, opp0 := 209437345027, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.safePairs 134341))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 199844)))]

private noncomputable def p25_ent_1144 : DagTree :=
  DagTree.entry 274945849052 209437344003 554193455136 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275080066780, opp0 := 209437409539, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2179328, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 275080066780, opp0 := 209437409539, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6076127, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (6, .toTable 5)]

private noncomputable def p25_sub_1145 : DagTree := DagTree.split p25_ent_1143 829135239932 p25_ent_1144

private noncomputable def p25_ent_1146 : DagTree :=
  DagTree.entry 274984089294 209533387025 554327738400 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p25_ent_1147 : DagTree :=
  DagTree.entry 274984089306 209533387013 554327738400 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p25_ent_1148 : DagTree :=
  DagTree.entry 274984089308 209533387011 554327738400 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p25_sub_1149 : DagTree := DagTree.split p25_ent_1147 829311827706 p25_ent_1148

private noncomputable def p25_sub_1150 : DagTree := DagTree.split p25_ent_1146 829311827694 p25_sub_1149

private noncomputable def p25_sub_1151 : DagTree := DagTree.split p25_sub_1145 829139304188 p25_sub_1150

private noncomputable def p25_sub_1152 : DagTree := DagTree.split p25_sub_1142 829135175420 p25_sub_1151

noncomputable def p25_chunk_1153 : DagTree := p25_sub_1152

noncomputable def p25_node_1154 : DagTree := DagTree.split p25_chunk_1135 828951576823 p25_chunk_1153

private noncomputable def p25_ent_1155 : DagTree :=
  DagTree.entry 274935849180 209849946371 554596057632 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935850204, opp0 := 209849946883, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 274935850204, opp0 := 209849946883, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p25_ent_1156 : DagTree :=
  DagTree.entry 274935849692 209849962755 554596074528 [(2, .toTable 2)]

private noncomputable def p25_sub_1157 : DagTree := DagTree.split p25_ent_1155 829531906812 p25_ent_1156

private noncomputable def p25_ent_1158 : DagTree :=
  DagTree.entry 274935915228 209849995523 554596172832 [(1, .toTable 6)]

private noncomputable def p25_ent_1159 : DagTree :=
  DagTree.entry 274984089294 209801756945 554596108320 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p25_sub_1160 : DagTree := DagTree.split p25_ent_1158 829532088060 p25_ent_1159

private noncomputable def p25_sub_1161 : DagTree := DagTree.split p25_sub_1157 829531924220 p25_sub_1160

private noncomputable def p25_ent_1162 : DagTree :=
  DagTree.entry 275065864410 209715736581 554591863072 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p25_ent_1163 : DagTree :=
  DagTree.entry 275065864922 209715736837 554591863840 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059226, opp0 := 209715737861, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059226, opp0 := 209715737861, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275065865946, opp0 := 209719931141, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275065865946, opp0 := 209719931141, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 3)]

private noncomputable def p25_sub_1164 : DagTree := DagTree.split p25_ent_1162 829657727482 p25_ent_1163

private noncomputable def p25_ent_1165 : DagTree :=
  DagTree.entry 275065864666 209719930885 554596057632 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275065865690, opp0 := 209719931397, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275065865690, opp0 := 209719931397, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p25_ent_1166 : DagTree :=
  DagTree.entry 275953500443 208308024004 554071786528 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275957694747, opp0 := 208308025028, next0 := 554075981856, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275957694747, opp0 := 208308025028, next0 := 554075981856, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953501467, opp0 := 208312218308, next0 := 554075981856, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275953501467, opp0 := 208312218308, next0 := 554075981856, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953501467, opp0 := 208324801220, next0 := 554088564768, footprint := 40, threats := ⟨3222011904, 798912, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275953501467, opp0 := 208324801220, next0 := 554088564768, footprint := 87, threats := ⟨206208774339, 7456543, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275953501467, opp0 := 212602991300, next0 := 558366754848, footprint := 24, threats := ⟨51118080, 2663104, 266304, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 275953501467, opp0 := 212602991300, next0 := 558366754848, footprint := 103, threats := ⟨209379668163, 5592351, 532611, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p25_ent_1167 : DagTree :=
  DagTree.entry 275970261259 208308015812 554088539152 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p25_sub_1168 : DagTree := DagTree.split p25_ent_1166 830025286971 p25_ent_1167

private noncomputable def p25_sub_1169 : DagTree := DagTree.split p25_ent_1165 829661922298 p25_sub_1168

private noncomputable def p25_sub_1170 : DagTree := DagTree.split p25_sub_1164 829657728762 p25_sub_1169

private noncomputable def p25_sub_1171 : DagTree := DagTree.split p25_sub_1161 829580197614 p25_sub_1170

noncomputable def p25_chunk_1172 : DagTree := p25_sub_1171

private noncomputable def p25_ent_1173 : DagTree :=
  DagTree.entry 275988115780 208323773067 554122150928 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_ent_1174 : DagTree :=
  DagTree.entry 275988115734 208323774153 554122151968 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 208323839689, next0 := 554126411808, footprint := 48, threats := ⟨3271557120, 0, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 208323839689, next0 := 554126411808, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283083030, opp0 := 208327968457, next0 := 558421313568, footprint := 20, threats := ⟨50343936, 1024, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 280283083030, opp0 := 208327968457, next0 := 558421313568, footprint := 107, threats := ⟨209380442307, 8254431, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275988181270, opp0 := 208390883017, next0 := 554189326368, footprint := 40, threats := ⟨3222011904, 2392584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275988181270, opp0 := 208390883017, next0 := 554189326368, footprint := 87, threats := ⟨206208774339, 5862871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 212618741449, next0 := 558421313568, footprint := 20, threats := ⟨50343936, 16384, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 212618741449, next0 := 558421313568, footprint := 107, threats := ⟨209380442307, 8239071, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_sub_1175 : DagTree := DagTree.split p25_ent_1173 830110266708 p25_ent_1174

private noncomputable def p25_ent_1176 : DagTree :=
  DagTree.entry 275988115734 208323838665 554122216480 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 208323839689, next0 := 554126411808, footprint := 48, threats := ⟨3271557120, 0, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 208323839689, next0 := 554126411808, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283083030, opp0 := 208328032969, next0 := 558421378080, footprint := 18, threats := ⟨50331840, 1024, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 280283083030, opp0 := 208328032969, next0 := 558421378080, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275988116758, opp0 := 208390947529, next0 := 554189326368, footprint := 40, threats := ⟨3222011904, 2392584, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 275988116758, opp0 := 208390947529, next0 := 554189326368, footprint := 87, threats := ⟨206208774339, 5862871, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 212618805961, next0 := 558421378080, footprint := 18, threats := ⟨50331840, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 275992310038, opp0 := 212618805961, next0 := 558421378080, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p25_ent_1177 : DagTree :=
  DagTree.entry 275988115796 208327967371 554126345248 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283083092, opp0 := 208327968395, next0 := 558421313568, footprint := 20, threats := ⟨50343936, 1024, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 280283083092, opp0 := 208327968395, next0 := 558421313568, footprint := 107, threats := ⟨209380442307, 8254431, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283083092, opp0 := 208328032907, next0 := 558421378080, footprint := 18, threats := ⟨50331840, 1024, 2, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 280283083092, opp0 := 208328032907, next0 := 558421378080, footprint := 109, threats := ⟨209380454403, 8254431, 798913, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283083092, opp0 := 208395076235, next0 := 558488421408, footprint := 6, threats := ⟨12480, 256, 66, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 280283083092, opp0 := 208395076235, next0 := 558488421408, footprint := 121, threats := ⟨209430773763, 8255199, 798849, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p25_sub_1178 : DagTree := DagTree.split p25_ent_1176 830110332214 p25_ent_1177

private noncomputable def p25_sub_1179 : DagTree := DagTree.split p25_sub_1175 830110267702 p25_sub_1178

private noncomputable def p25_ent_1180 : DagTree :=
  DagTree.entry 276005396504 208373551111 554189209696 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276009590808, opp0 := 208373551175, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276009590808, opp0 := 208373551175, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 3), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p25_ent_1181 : DagTree :=
  DagTree.entry 276005412888 208377745415 554193420384 [(2, .toTable 4)]

private noncomputable def p25_sub_1182 : DagTree := DagTree.split p25_ent_1180 830194606200 p25_ent_1181

private noncomputable def p25_ent_1183 : DagTree :=
  DagTree.entry 276054151443 208328983244 554193396768 []

private noncomputable def p25_ent_1184 : DagTree :=
  DagTree.entry 276009590808 208507768839 554327621728 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276278026264, opp0 := 208507768903, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276278026264, opp0 := 208507768903, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276009590872, opp0 := 208776204295, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276009590872, opp0 := 208776204295, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p25_ent_1185 : DagTree :=
  DagTree.entry 276009590856 208507768839 554327621776 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276278026312, opp0 := 208507768855, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276278026312, opp0 := 208507768855, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276009590872, opp0 := 208776204295, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276009590872, opp0 := 208776204295, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p25_sub_1186 : DagTree := DagTree.split p25_ent_1184 830337212536 p25_ent_1185

private noncomputable def p25_sub_1187 : DagTree := DagTree.split p25_ent_1183 830247548211 p25_sub_1186

private noncomputable def p25_sub_1188 : DagTree := DagTree.split p25_sub_1182 830198833272 p25_sub_1187

private noncomputable def p25_sub_1189 : DagTree := DagTree.split p25_sub_1179 830114461044 p25_sub_1188

noncomputable def p25_chunk_1190 : DagTree := p25_sub_1189

noncomputable def p25_node_1191 : DagTree := DagTree.split p25_chunk_1172 830058800411 p25_chunk_1190

noncomputable def p25_node_1192 : DagTree := DagTree.split p25_node_1154 829311827708 p25_node_1191

noncomputable def p25_node_1193 : DagTree := DagTree.split p25_node_1117 828334939318 p25_node_1192

noncomputable def p25_node_1194 : DagTree := DagTree.split p25_node_1044 826808320091 p25_node_1193

noncomputable def p25_node_1195 : DagTree := DagTree.split p25_node_895 826049043830 p25_node_1194

noncomputable def p25_node_1196 : DagTree := DagTree.split p25_node_596 825730279093 p25_node_1195

noncomputable def part_25 : DagTree := p25_node_1196

end LeanC4PL.Exports.B7x5Draw1
