import LeanC4PL.Exports.Band6x2m2.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band6x2m2
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p4_c0 : checkBandTree 6 2 2 false rootTable p4_s0 = true := by rfl
private theorem p4_c1 : checkBandTree 6 2 2 false rootTable p4_s1 = true := by rfl
private theorem p4_c2 : checkBandTree 6 2 2 false rootTable p4_s2 = true := by rfl
private theorem p4_c3 : checkBandTree 6 2 2 false rootTable p4_s3 = true := by rfl
private theorem p4_c4 : checkBandTree 6 2 2 false rootTable p4_s4 = true := by rfl
private theorem p4_c5 : checkBandTree 6 2 2 false rootTable p4_s5 = true := by rfl
private theorem p4_c6 : checkBandTree 6 2 2 false rootTable p4_s6 = true := by rfl
private theorem p4_c7 : checkBandTree 6 2 2 false rootTable p4_s7 = true := by rfl
private theorem p4_c8 : checkBandTree 6 2 2 false rootTable p4_s8 = true := by rfl
private theorem p4_c9 : checkBandTree 6 2 2 false rootTable p4_s9 = true := by rfl
private theorem p4_c10 : checkBandTree 6 2 2 false rootTable p4_s10 = true := by rfl
private theorem p4_c11 : checkBandTree 6 2 2 false rootTable p4_s11 = true := by rfl
private theorem p4_c12 : checkBandTree 6 2 2 false rootTable p4_s12 = true := by rfl
private theorem p4_c13 : checkBandTree 6 2 2 false rootTable p4_s13 = true := by rfl
private theorem p4_c14 : checkBandTree 6 2 2 false rootTable p4_s14 = true := by rfl
private theorem p4_c15 : checkBandTree 6 2 2 false rootTable p4_s15 = true := by rfl
private theorem p4_c16 : checkBandTree 6 2 2 false rootTable p4_s16 = true := by rfl
private theorem p4_c17 : checkBandTree 6 2 2 false rootTable p4_s17 = true := by rfl
private theorem p4_c18 : checkBandTree 6 2 2 false rootTable p4_s18 = true := by rfl
private theorem p4_c19 : checkBandTree 6 2 2 false rootTable p4_s19 = true := by rfl
private theorem p4_c20 : checkBandTree 6 2 2 false rootTable p4_s20 = true := by rfl
private theorem p4_c21 : checkBandTree 6 2 2 false rootTable p4_s21 = true := by rfl
private theorem p4_c22 : checkBandTree 6 2 2 false rootTable p4_s22 = true := by rfl
private theorem p4_c23 : checkBandTree 6 2 2 false rootTable p4_s23 = true := by rfl
private theorem p4_c24 : checkBandTree 6 2 2 false rootTable p4_s24 = true := by rfl
private theorem p4_c25 : checkBandTree 6 2 2 false rootTable p4_s25 = true := by rfl
private theorem p4_c26 : checkBandTree 6 2 2 false rootTable p4_s26 = true := by rfl
private theorem p4_c27 : checkBandTree 6 2 2 false rootTable p4_s27 = true := by rfl
private theorem p4_c28 : checkBandTree 6 2 2 false rootTable p4_s28 = true := by rfl
private theorem p4_c29 : checkBandTree 6 2 2 false rootTable p4_s29 = true := by rfl
private theorem p4_c30 : checkBandTree 6 2 2 false rootTable p4_s30 = true := by rfl
private theorem p4_c31 : checkBandTree 6 2 2 false rootTable p4_s31 = true := by rfl
private theorem p4_c32 : checkBandTree 6 2 2 false rootTable p4_s32 = true := by rfl

theorem chk_part_4 : checkBandTree 6 2 2 false rootTable part_4 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p4_c0 p4_c1) (checkBandTree_node p4_c2 p4_c3)) (checkBandTree_node (checkBandTree_node p4_c4 p4_c5) (checkBandTree_node p4_c6 p4_c7))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p4_c8 p4_c9) (checkBandTree_node p4_c10 p4_c11)) (checkBandTree_node (checkBandTree_node p4_c12 p4_c13) (checkBandTree_node p4_c14 p4_c15)))) (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p4_c16 p4_c17) (checkBandTree_node p4_c18 p4_c19)) (checkBandTree_node (checkBandTree_node p4_c20 p4_c21) (checkBandTree_node p4_c22 p4_c23))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p4_c24 p4_c25) (checkBandTree_node p4_c26 p4_c27)) (checkBandTree_node (checkBandTree_node p4_c28 p4_c29) (checkBandTree_node p4_c30 p4_c31))))) (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p4_c32 rfl) rfl) rfl) rfl) rfl))

end LeanC4PL.Exports.Band6x2m2
