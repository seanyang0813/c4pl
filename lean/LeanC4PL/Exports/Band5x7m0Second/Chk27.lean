import LeanC4PL.Exports.Band5x7m0Second.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band5x7m0Second
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.BandV4


theorem chk_part_27 : checkBandTree4 5 7 0 false rootTable part_27 = true :=
  rfl

end LeanC4PL.Exports.Band5x7m0Second
