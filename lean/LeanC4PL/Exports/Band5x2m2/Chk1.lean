import LeanC4PL.Exports.Band5x2m2.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band5x2m2
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p1_c0 : checkBandTree 5 2 2 false rootTable p1_s0 = true := by rfl
private theorem p1_c1 : checkBandTree 5 2 2 false rootTable p1_s1 = true := by rfl
private theorem p1_c2 : checkBandTree 5 2 2 false rootTable p1_s2 = true := by rfl
private theorem p1_c3 : checkBandTree 5 2 2 false rootTable p1_s3 = true := by rfl
private theorem p1_c4 : checkBandTree 5 2 2 false rootTable p1_s4 = true := by rfl
private theorem p1_c5 : checkBandTree 5 2 2 false rootTable p1_s5 = true := by rfl
private theorem p1_c6 : checkBandTree 5 2 2 false rootTable p1_s6 = true := by rfl
private theorem p1_c7 : checkBandTree 5 2 2 false rootTable p1_s7 = true := by rfl
private theorem p1_c8 : checkBandTree 5 2 2 false rootTable p1_s8 = true := by rfl
private theorem p1_c9 : checkBandTree 5 2 2 false rootTable p1_s9 = true := by rfl
private theorem p1_c10 : checkBandTree 5 2 2 false rootTable p1_s10 = true := by rfl
private theorem p1_c11 : checkBandTree 5 2 2 false rootTable p1_s11 = true := by rfl
private theorem p1_c12 : checkBandTree 5 2 2 false rootTable p1_s12 = true := by rfl
private theorem p1_c13 : checkBandTree 5 2 2 false rootTable p1_s13 = true := by rfl
private theorem p1_c14 : checkBandTree 5 2 2 false rootTable p1_s14 = true := by rfl
private theorem p1_c15 : checkBandTree 5 2 2 false rootTable p1_s15 = true := by rfl
private theorem p1_c16 : checkBandTree 5 2 2 false rootTable p1_s16 = true := by rfl
private theorem p1_c17 : checkBandTree 5 2 2 false rootTable p1_s17 = true := by rfl
private theorem p1_c18 : checkBandTree 5 2 2 false rootTable p1_s18 = true := by rfl
private theorem p1_c19 : checkBandTree 5 2 2 false rootTable p1_s19 = true := by rfl
private theorem p1_c20 : checkBandTree 5 2 2 false rootTable p1_s20 = true := by rfl
private theorem p1_c21 : checkBandTree 5 2 2 false rootTable p1_s21 = true := by rfl
private theorem p1_c22 : checkBandTree 5 2 2 false rootTable p1_s22 = true := by rfl
private theorem p1_c23 : checkBandTree 5 2 2 false rootTable p1_s23 = true := by rfl
private theorem p1_c24 : checkBandTree 5 2 2 false rootTable p1_s24 = true := by rfl
private theorem p1_c25 : checkBandTree 5 2 2 false rootTable p1_s25 = true := by rfl
private theorem p1_c26 : checkBandTree 5 2 2 false rootTable p1_s26 = true := by rfl
private theorem p1_c27 : checkBandTree 5 2 2 false rootTable p1_s27 = true := by rfl
private theorem p1_c28 : checkBandTree 5 2 2 false rootTable p1_s28 = true := by rfl
private theorem p1_c29 : checkBandTree 5 2 2 false rootTable p1_s29 = true := by rfl
private theorem p1_c30 : checkBandTree 5 2 2 false rootTable p1_s30 = true := by rfl
private theorem p1_c31 : checkBandTree 5 2 2 false rootTable p1_s31 = true := by rfl

theorem chk_part_1 : checkBandTree 5 2 2 false rootTable part_1 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c0 p1_c1) (checkBandTree_node p1_c2 p1_c3)) (checkBandTree_node (checkBandTree_node p1_c4 p1_c5) (checkBandTree_node p1_c6 p1_c7))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c8 p1_c9) (checkBandTree_node p1_c10 p1_c11)) (checkBandTree_node (checkBandTree_node p1_c12 p1_c13) (checkBandTree_node p1_c14 p1_c15)))) (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c16 p1_c17) (checkBandTree_node p1_c18 p1_c19)) (checkBandTree_node (checkBandTree_node p1_c20 p1_c21) (checkBandTree_node p1_c22 p1_c23))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c24 p1_c25) (checkBandTree_node p1_c26 p1_c27)) (checkBandTree_node (checkBandTree_node p1_c28 p1_c29) (checkBandTree_node p1_c30 p1_c31)))))

end LeanC4PL.Exports.Band5x2m2
