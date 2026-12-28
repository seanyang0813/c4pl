import LeanC4PL.Exports.Band5x2m2.Def0
import LeanC4PL.Exports.Band5x2m2.Def1
import LeanC4PL.Exports.Band5x2m2.Def2
import LeanC4PL.Exports.Band5x2m2.Def3

namespace LeanC4PL.Exports.Band5x2m2
open Connect4 LeanC4PL LeanC4PL.Band

def rootTree : BandTree := (.node (.node part_0 part_1) (.node part_2 part_3))
def rootTable : BandTable := { depth := 12, tree := rootTree }

end LeanC4PL.Exports.Band5x2m2
