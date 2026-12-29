import LeanC4PL.Exports.Band6x3m0First.Def0
import LeanC4PL.Exports.Band6x3m0First.Def1
import LeanC4PL.Exports.Band6x3m0First.Def2
import LeanC4PL.Exports.Band6x3m0First.Def3
import LeanC4PL.Exports.Band6x3m0First.Def4
import LeanC4PL.Exports.Band6x3m0First.Def5
import LeanC4PL.Exports.Band6x3m0First.Def6
import LeanC4PL.Exports.Band6x3m0First.Def7

namespace LeanC4PL.Exports.Band6x3m0First
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2

def rootTree : BandTree2 := (.node (.node (.node part_0 part_1) (.node part_2 part_3)) (.node (.node part_4 part_5) (.node part_6 part_7)))
def rootTable : BandTable2 := { depth := 15, tree := rootTree }

end LeanC4PL.Exports.Band6x3m0First
