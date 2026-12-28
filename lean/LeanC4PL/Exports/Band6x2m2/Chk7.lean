import LeanC4PL.Exports.Band6x2m2.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.Band6x2m2
open Connect4 LeanC4PL LeanC4PL.Band


theorem chk_part_7 : checkBandTree 6 2 2 false rootTable part_7 = true :=
  rfl

end LeanC4PL.Exports.Band6x2m2
