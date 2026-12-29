import LeanC4PL.Exports.Band4x3m2.Chk0
import LeanC4PL.Exports.Band4x3m2.Chk1

namespace LeanC4PL.Exports.Band4x3m2Cert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.Exports.Band4x3m2

private theorem chk_root : checkBandTree 4 3 2 false rootTable rootTable.tree = true :=
  (checkBandTree_node chk_part_0 chk_part_1)
private theorem chk_init : checkStateMatch rootTable 0 0 0 0 0 (initCols 4) = true := by rfl

theorem check_ok : checkBandSecond 4 3 2 false rootTable = true :=
  checkBandSecond_intro chk_root chk_init

theorem not_firstWins_4_odd_band : ∀ m, 2 ≤ m → ¬FirstWins 4 (3 + 2 * m + 2) :=
  band_not_firstWins_all (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band4x3m2Cert
