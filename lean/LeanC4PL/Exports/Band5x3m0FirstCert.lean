import LeanC4PL.BandV2Sound
import LeanC4PL.Exports.Band5x3m0First.Chk0
import LeanC4PL.Exports.Band5x3m0First.Chk1

namespace LeanC4PL.Exports.Band5x3m0FirstCert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.Exports.Band5x3m0First

private theorem chk_root : checkBandTree2 5 3 0 false rootTable rootTable.tree = true :=
  (checkBandTree2_node chk_part_0 chk_part_1)
private theorem chk_init : checkStateMatch2 rootTable 0 (2 ^ bit (3 + 4) 0 0) 0 0 0 0 0 ((initCols2 5).set 0 (.low 1) (by decide)) = true := by rfl

theorem check_ok : checkBandFirst2 5 3 0 false 0 rootTable = true :=
  checkBandFirst2_intro (by decide) chk_root chk_init

theorem not_secondWins_5_odd_band : ∀ m, 2 ≤ m → ¬SecondWins 5 (3 + 2 * m + 0) :=
  band2_not_secondWins_all (c := 0) (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band5x3m0FirstCert
