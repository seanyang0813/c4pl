import LeanC4PL.Exports.Band6x2m2.Def0
import LeanC4PL.Exports.Band6x2m2.Def1
import LeanC4PL.Exports.Band6x2m2.Def2
import LeanC4PL.Exports.Band6x2m2.Def3
import LeanC4PL.Exports.Band6x2m2.Def4
import LeanC4PL.Exports.Band6x2m2.Def5
import LeanC4PL.Exports.Band6x2m2.Def6
import LeanC4PL.Exports.Band6x2m2.Def7

namespace LeanC4PL.Exports.Band6x2m2
open Connect4 LeanC4PL LeanC4PL.Band

def rootTree : BandTree := (.node (.node (.node part_0 part_1) (.node part_2 part_3)) (.node (.node part_4 part_5) (.node part_6 part_7)))
def rootTable : BandTable := { depth := 14, tree := rootTree }

end LeanC4PL.Exports.Band6x2m2
