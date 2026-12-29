import LeanC4PL.Exports.Band5x6m0First.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band5x6m0First
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3


theorem chk_part_29 : checkBandTree3 5 6 0 false rootTable part_29 = true :=
  rfl

end LeanC4PL.Exports.Band5x6m0First
