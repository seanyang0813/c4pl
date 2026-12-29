import LeanC4PL.Exports.Band4x3m0First.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band4x3m0First
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p0_c0 : checkBandTree 4 3 0 false rootTable p0_s0 = true := by rfl
private theorem p0_c1 : checkBandTree 4 3 0 false rootTable p0_s1 = true := by rfl
private theorem p0_c2 : checkBandTree 4 3 0 false rootTable p0_s2 = true := by rfl
private theorem p0_c3 : checkBandTree 4 3 0 false rootTable p0_s3 = true := by rfl
private theorem p0_c4 : checkBandTree 4 3 0 false rootTable p0_s4 = true := by rfl
private theorem p0_c5 : checkBandTree 4 3 0 false rootTable p0_s5 = true := by rfl
private theorem p0_c6 : checkBandTree 4 3 0 false rootTable p0_s6 = true := by rfl
private theorem p0_c7 : checkBandTree 4 3 0 false rootTable p0_s7 = true := by rfl
private theorem p0_c8 : checkBandTree 4 3 0 false rootTable p0_s8 = true := by rfl
private theorem p0_c9 : checkBandTree 4 3 0 false rootTable p0_s9 = true := by rfl
private theorem p0_c10 : checkBandTree 4 3 0 false rootTable p0_s10 = true := by rfl
private theorem p0_c11 : checkBandTree 4 3 0 false rootTable p0_s11 = true := by rfl
private theorem p0_c12 : checkBandTree 4 3 0 false rootTable p0_s12 = true := by rfl
private theorem p0_c13 : checkBandTree 4 3 0 false rootTable p0_s13 = true := by rfl
private theorem p0_c14 : checkBandTree 4 3 0 false rootTable p0_s14 = true := by rfl
private theorem p0_c15 : checkBandTree 4 3 0 false rootTable p0_s15 = true := by rfl

theorem chk_part_0 : checkBandTree 4 3 0 false rootTable part_0 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p0_c0 p0_c1) (checkBandTree_node p0_c2 p0_c3)) (checkBandTree_node (checkBandTree_node p0_c4 p0_c5) (checkBandTree_node p0_c6 p0_c7))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p0_c8 p0_c9) (checkBandTree_node p0_c10 p0_c11)) (checkBandTree_node (checkBandTree_node p0_c12 p0_c13) (checkBandTree_node p0_c14 p0_c15))))

end LeanC4PL.Exports.Band4x3m0First
