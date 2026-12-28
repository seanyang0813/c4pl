import LeanC4PL.Exports.Band4x3m2.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band4x3m2
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p1_c0 : checkBandTree 4 3 2 false rootTable p1_s0 = true := by rfl
private theorem p1_c1 : checkBandTree 4 3 2 false rootTable p1_s1 = true := by rfl
private theorem p1_c2 : checkBandTree 4 3 2 false rootTable p1_s2 = true := by rfl
private theorem p1_c3 : checkBandTree 4 3 2 false rootTable p1_s3 = true := by rfl
private theorem p1_c4 : checkBandTree 4 3 2 false rootTable p1_s4 = true := by rfl
private theorem p1_c5 : checkBandTree 4 3 2 false rootTable p1_s5 = true := by rfl
private theorem p1_c6 : checkBandTree 4 3 2 false rootTable p1_s6 = true := by rfl
private theorem p1_c7 : checkBandTree 4 3 2 false rootTable p1_s7 = true := by rfl
private theorem p1_c8 : checkBandTree 4 3 2 false rootTable p1_s8 = true := by rfl
private theorem p1_c9 : checkBandTree 4 3 2 false rootTable p1_s9 = true := by rfl
private theorem p1_c10 : checkBandTree 4 3 2 false rootTable p1_s10 = true := by rfl

theorem chk_part_1 : checkBandTree 4 3 2 false rootTable part_1 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c0 p1_c1) (checkBandTree_node p1_c2 p1_c3)) (checkBandTree_node (checkBandTree_node p1_c4 p1_c5) (checkBandTree_node p1_c6 p1_c7))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c8 p1_c9) (checkBandTree_node p1_c10 rfl)) rfl))

end LeanC4PL.Exports.Band4x3m2
