import LeanC4PL.Exports.Band5x3m0First.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band5x3m0First
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2

private theorem p1_c0 : checkBandTree2 5 3 0 false rootTable p1_s0 = true := Eq.refl true
private theorem p1_c1 : checkBandTree2 5 3 0 false rootTable p1_s1 = true := Eq.refl true
private theorem p1_c2 : checkBandTree2 5 3 0 false rootTable p1_s2 = true := Eq.refl true
private theorem p1_c3 : checkBandTree2 5 3 0 false rootTable p1_s3 = true := Eq.refl true
private theorem p1_c4 : checkBandTree2 5 3 0 false rootTable p1_s4 = true := Eq.refl true
private theorem p1_c5 : checkBandTree2 5 3 0 false rootTable p1_s5 = true := Eq.refl true
private theorem p1_c6 : checkBandTree2 5 3 0 false rootTable p1_s6 = true := Eq.refl true
private theorem p1_c7 : checkBandTree2 5 3 0 false rootTable p1_s7 = true := Eq.refl true
private theorem p1_c8 : checkBandTree2 5 3 0 false rootTable p1_s8 = true := Eq.refl true
private theorem p1_c9 : checkBandTree2 5 3 0 false rootTable p1_s9 = true := Eq.refl true
private theorem p1_c10 : checkBandTree2 5 3 0 false rootTable p1_s10 = true := Eq.refl true
private theorem p1_c11 : checkBandTree2 5 3 0 false rootTable p1_s11 = true := Eq.refl true
private theorem p1_c12 : checkBandTree2 5 3 0 false rootTable p1_s12 = true := Eq.refl true
private theorem p1_c13 : checkBandTree2 5 3 0 false rootTable p1_s13 = true := Eq.refl true
private theorem p1_c14 : checkBandTree2 5 3 0 false rootTable p1_s14 = true := Eq.refl true
private theorem p1_c15 : checkBandTree2 5 3 0 false rootTable p1_s15 = true := Eq.refl true
private theorem p1_c16 : checkBandTree2 5 3 0 false rootTable p1_s16 = true := Eq.refl true
private theorem p1_c17 : checkBandTree2 5 3 0 false rootTable p1_s17 = true := Eq.refl true
private theorem p1_c18 : checkBandTree2 5 3 0 false rootTable p1_s18 = true := Eq.refl true
private theorem p1_c19 : checkBandTree2 5 3 0 false rootTable p1_s19 = true := Eq.refl true
private theorem p1_c20 : checkBandTree2 5 3 0 false rootTable p1_s20 = true := Eq.refl true
private theorem p1_c21 : checkBandTree2 5 3 0 false rootTable p1_s21 = true := Eq.refl true
private theorem p1_c22 : checkBandTree2 5 3 0 false rootTable p1_s22 = true := Eq.refl true
private theorem p1_c23 : checkBandTree2 5 3 0 false rootTable p1_s23 = true := Eq.refl true
private theorem p1_c24 : checkBandTree2 5 3 0 false rootTable p1_s24 = true := Eq.refl true
private theorem p1_c25 : checkBandTree2 5 3 0 false rootTable p1_s25 = true := Eq.refl true

theorem chk_part_1 : checkBandTree2 5 3 0 false rootTable part_1 = true :=
  (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node p1_c0 p1_c1) (checkBandTree2_node p1_c2 p1_c3)) (checkBandTree2_node (checkBandTree2_node p1_c4 p1_c5) (checkBandTree2_node p1_c6 p1_c7))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node p1_c8 p1_c9) (checkBandTree2_node p1_c10 p1_c11)) (checkBandTree2_node (checkBandTree2_node p1_c12 p1_c13) (checkBandTree2_node p1_c14 p1_c15)))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node p1_c16 p1_c17) (checkBandTree2_node p1_c18 p1_c19)) (checkBandTree2_node (checkBandTree2_node p1_c20 p1_c21) (checkBandTree2_node p1_c22 p1_c23))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node p1_c24 p1_c25) rfl) rfl))) rfl)

end LeanC4PL.Exports.Band5x3m0First
