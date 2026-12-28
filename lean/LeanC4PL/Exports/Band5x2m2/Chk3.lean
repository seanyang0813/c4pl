import LeanC4PL.Exports.Band5x2m2.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band5x2m2
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p3_c0 : checkBandTree 5 2 2 false rootTable p3_s0 = true := by rfl
private theorem p3_c1 : checkBandTree 5 2 2 false rootTable p3_s1 = true := by rfl
private theorem p3_c2 : checkBandTree 5 2 2 false rootTable p3_s2 = true := by rfl
private theorem p3_c3 : checkBandTree 5 2 2 false rootTable p3_s3 = true := by rfl
private theorem p3_c4 : checkBandTree 5 2 2 false rootTable p3_s4 = true := by rfl
private theorem p3_c5 : checkBandTree 5 2 2 false rootTable p3_s5 = true := by rfl
private theorem p3_c6 : checkBandTree 5 2 2 false rootTable p3_s6 = true := by rfl
private theorem p3_c7 : checkBandTree 5 2 2 false rootTable p3_s7 = true := by rfl
private theorem p3_c8 : checkBandTree 5 2 2 false rootTable p3_s8 = true := by rfl
private theorem p3_c9 : checkBandTree 5 2 2 false rootTable p3_s9 = true := by rfl
private theorem p3_c10 : checkBandTree 5 2 2 false rootTable p3_s10 = true := by rfl
private theorem p3_c11 : checkBandTree 5 2 2 false rootTable p3_s11 = true := by rfl
private theorem p3_c12 : checkBandTree 5 2 2 false rootTable p3_s12 = true := by rfl
private theorem p3_c13 : checkBandTree 5 2 2 false rootTable p3_s13 = true := by rfl
private theorem p3_c14 : checkBandTree 5 2 2 false rootTable p3_s14 = true := by rfl
private theorem p3_c15 : checkBandTree 5 2 2 false rootTable p3_s15 = true := by rfl
private theorem p3_c16 : checkBandTree 5 2 2 false rootTable p3_s16 = true := by rfl
private theorem p3_c17 : checkBandTree 5 2 2 false rootTable p3_s17 = true := by rfl
private theorem p3_c18 : checkBandTree 5 2 2 false rootTable p3_s18 = true := by rfl

theorem chk_part_3 : checkBandTree 5 2 2 false rootTable part_3 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p3_c0 p3_c1) (checkBandTree_node p3_c2 p3_c3)) (checkBandTree_node (checkBandTree_node p3_c4 p3_c5) (checkBandTree_node p3_c6 p3_c7))) (checkBandTree_node (checkBandTree_node (checkBandTree_node p3_c8 p3_c9) (checkBandTree_node p3_c10 p3_c11)) (checkBandTree_node (checkBandTree_node p3_c12 p3_c13) (checkBandTree_node p3_c14 p3_c15)))) (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p3_c16 p3_c17) (checkBandTree_node p3_c18 rfl)) rfl) rfl))

end LeanC4PL.Exports.Band5x2m2
