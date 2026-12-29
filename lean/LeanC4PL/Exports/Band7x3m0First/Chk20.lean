import LeanC4PL.Exports.Band7x3m0First.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band7x3m0First
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2

private theorem p20_c0 : checkBandTree2 7 3 0 false rootTable p20_s0 = true := Eq.refl true
private theorem p20_c1 : checkBandTree2 7 3 0 false rootTable p20_s1 = true := Eq.refl true
private theorem p20_c2 : checkBandTree2 7 3 0 false rootTable p20_s2 = true := Eq.refl true
private theorem p20_c3 : checkBandTree2 7 3 0 false rootTable p20_s3 = true := Eq.refl true
private theorem p20_c4 : checkBandTree2 7 3 0 false rootTable p20_s4 = true := Eq.refl true
private theorem p20_c5 : checkBandTree2 7 3 0 false rootTable p20_s5 = true := Eq.refl true
private theorem p20_c6 : checkBandTree2 7 3 0 false rootTable p20_s6 = true := Eq.refl true
private theorem p20_c7 : checkBandTree2 7 3 0 false rootTable p20_s7 = true := Eq.refl true
private theorem p20_c8 : checkBandTree2 7 3 0 false rootTable p20_s8 = true := Eq.refl true
private theorem p20_c9 : checkBandTree2 7 3 0 false rootTable p20_s9 = true := Eq.refl true
private theorem p20_c10 : checkBandTree2 7 3 0 false rootTable p20_s10 = true := Eq.refl true
private theorem p20_c11 : checkBandTree2 7 3 0 false rootTable p20_s11 = true := Eq.refl true

theorem chk_part_20 : checkBandTree2 7 3 0 false rootTable part_20 = true :=
  (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node p20_c0 p20_c1) (checkBandTree2_node p20_c2 p20_c3)) (checkBandTree2_node (checkBandTree2_node p20_c4 p20_c5) (checkBandTree2_node p20_c6 p20_c7))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node p20_c8 p20_c9) (checkBandTree2_node p20_c10 p20_c11)) rfl)) rfl) rfl) rfl) rfl)

end LeanC4PL.Exports.Band7x3m0First
