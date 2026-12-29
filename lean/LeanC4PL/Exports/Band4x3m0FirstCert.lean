import LeanC4PL.Exports.Band4x3m0First.Chk0
import LeanC4PL.Exports.Band4x3m0First.Chk1

namespace LeanC4PL.Exports.Band4x3m0FirstCert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.Exports.Band4x3m0First

private theorem chk_root : checkBandTree 4 3 0 false rootTable rootTable.tree = true :=
  (checkBandTree_node chk_part_0 chk_part_1)
private theorem chk_init : checkStateMatch rootTable 0 (2 ^ bit (3 + 3) 1 0) 0 0 0 ((initCols 4).set 1 (.low 1) (by decide)) = true := by rfl

theorem check_ok : checkBandFirst 4 3 0 false 1 rootTable = true :=
  checkBandFirst_intro (by decide) chk_root chk_init

theorem not_secondWins_4_odd_all : ∀ m, 2 ≤ m → ¬SecondWins 4 (3 + 2 * m + 0) :=
  band_not_secondWins_all (c := 1) (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band4x3m0FirstCert
