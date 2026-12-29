import LeanC4PL.Exports.Band5x3m0First.Def0
import LeanC4PL.Exports.Band5x3m0First.Def1

namespace LeanC4PL.Exports.Band5x3m0First
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2

def rootTree : BandTree2 := (.node part_0 part_1)
def rootTable : BandTable2 := { depth := 11, tree := rootTree }

end LeanC4PL.Exports.Band5x3m0First
