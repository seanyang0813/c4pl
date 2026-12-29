import LeanC4PL.Exports.Band4x3m0First.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band4x3m0First
open Connect4 LeanC4PL LeanC4PL.Band

private theorem p1_c0 : checkBandTree 4 3 0 false rootTable p1_s0 = true := by rfl

theorem chk_part_1 : checkBandTree 4 3 0 false rootTable part_1 = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node (checkBandTree_node p1_c0 rfl) rfl) rfl) rfl)

end LeanC4PL.Exports.Band4x3m0First
