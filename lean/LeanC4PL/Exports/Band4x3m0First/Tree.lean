import LeanC4PL.Exports.Band4x3m0First.Def0
import LeanC4PL.Exports.Band4x3m0First.Def1

namespace LeanC4PL.Exports.Band4x3m0First
open Connect4 LeanC4PL LeanC4PL.Band

def rootTree : BandTree := (.node part_0 part_1)
def rootTable : BandTable := { depth := 10, tree := rootTree }

end LeanC4PL.Exports.Band4x3m0First
