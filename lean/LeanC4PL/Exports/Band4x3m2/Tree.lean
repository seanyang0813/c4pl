import LeanC4PL.Exports.Band4x3m2.Def0
import LeanC4PL.Exports.Band4x3m2.Def1

namespace LeanC4PL.Exports.Band4x3m2
open Connect4 LeanC4PL LeanC4PL.Band

def rootTree : BandTree := (.node part_0 part_1)
def rootTable : BandTable := { depth := 10, tree := rootTree }

end LeanC4PL.Exports.Band4x3m2
