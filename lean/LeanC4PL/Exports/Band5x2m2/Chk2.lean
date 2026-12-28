import LeanC4PL.Exports.Band5x2m2.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band5x2m2
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p2_c0 : checkBandTree 5 2 2 false rootTable p2_s0 = true := by rfl
private theorem p2_c1 : checkBandTree 5 2 2 false rootTable p2_s1 = true := by rfl
private theorem p2_c2 : checkBandTree 5 2 2 false rootTable p2_s2 = true := by rfl
private theorem p2_c3 : checkBandTree 5 2 2 false rootTable p2_s3 = true := by rfl
private theorem p2_c4 : checkBandTree 5 2 2 false rootTable p2_s4 = true := by rfl
private theorem p2_c5 : checkBandTree 5 2 2 false rootTable p2_s5 = true := by rfl
private theorem p2_c6 : checkBandTree 5 2 2 false rootTable p2_s6 = true := by rfl
private theorem p2_c7 : checkBandTree 5 2 2 false rootTable p2_s7 = true := by rfl
private theorem p2_c8 : checkBandTree 5 2 2 false rootTable p2_s8 = true := by rfl
private theorem p2_c9 : checkBandTree 5 2 2 false rootTable p2_s9 = true := by rfl
private theorem p2_c10 : checkBandTree 5 2 2 false rootTable p2_s10 = true := by rfl
private theorem p2_c11 : checkBandTree 5 2 2 false rootTable p2_s11 = true := by rfl
private theorem p2_c12 : checkBandTree 5 2 2 false rootTable p2_s12 = true := by rfl
private theorem p2_c13 : checkBandTree 5 2 2 false rootTable p2_s13 = true := by rfl
private theorem p2_c14 : checkBandTree 5 2 2 false rootTable p2_s14 = true := by rfl
private theorem p2_c15 : checkBandTree 5 2 2 false rootTable p2_s15 = true := by rfl
private theorem p2_c16 : checkBandTree 5 2 2 false rootTable p2_s16 = true := by rfl
private theorem p2_c17 : checkBandTree 5 2 2 false rootTable p2_s17 = true := by rfl
private theorem p2_c18 : checkBandTree 5 2 2 false rootTable p2_s18 = true := by rfl
private theorem p2_c19 : checkBandTree 5 2 2 false rootTable p2_s19 = true := by rfl
private theorem p2_c20 : checkBandTree 5 2 2 false rootTable p2_s20 = true := by rfl
private theorem p2_c21 : checkBandTree 5 2 2 false rootTable p2_s21 = true := by rfl
private theorem p2_c22 : checkBandTree 5 2 2 false rootTable p2_s22 = true := by rfl
private theorem p2_c23 : checkBandTree 5 2 2 false rootTable p2_s23 = true := by rfl
private theorem p2_c24 : checkBandTree 5 2 2 false rootTable p2_s24 = true := by rfl
private theorem p2_c25 : checkBandTree 5 2 2 false rootTable p2_s25 = true := by rfl
private theorem p2_c26 : checkBandTree 5 2 2 false rootTable p2_s26 = true := by rfl
private theorem p2_c27 : checkBandTree 5 2 2 false rootTable p2_s27 = true := by rfl
private theorem p2_c28 : checkBandTree 5 2 2 false rootTable p2_s28 = true := by rfl
private theorem p2_c29 : checkBandTree 5 2 2 false rootTable p2_s29 = true := by rfl
private theorem p2_c30 : checkBandTree 5 2 2 false rootTable p2_s30 = true := by rfl
private theorem p2_c31 : checkBandTree 5 2 2 false rootTable p2_s31 = true := by rfl

theorem chk_part_2 : checkBandTree 5 2 2 false rootTable part_2 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p2_c0 p2_c1) (checkBandTree_node p2_c2 p2_c3)) (checkBandTree_node (checkBandTree_node p2_c4 p2_c5) (checkBandTree_node p2_c6 p2_c7))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p2_c8 p2_c9) (checkBandTree_node p2_c10 p2_c11)) (checkBandTree_node (checkBandTree_node p2_c12 p2_c13) (checkBandTree_node p2_c14 p2_c15)))) (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p2_c16 p2_c17) (checkBandTree_node p2_c18 p2_c19)) (checkBandTree_node (checkBandTree_node p2_c20 p2_c21) (checkBandTree_node p2_c22 p2_c23))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p2_c24 p2_c25) (checkBandTree_node p2_c26 p2_c27)) (checkBandTree_node (checkBandTree_node p2_c28 p2_c29) (checkBandTree_node p2_c30 p2_c31)))))

end LeanC4PL.Exports.Band5x2m2
