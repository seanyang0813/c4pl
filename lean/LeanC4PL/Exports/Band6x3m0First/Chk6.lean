import LeanC4PL.Exports.Band6x3m0First.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band6x3m0First
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2


theorem chk_part_6 : checkBandTree2 6 3 0 false rootTable part_6 = true :=
  rfl

end LeanC4PL.Exports.Band6x3m0First
