import LeanC4PL.Exports.B7x6Compact.Chk0
import LeanC4PL.Exports.B7x6Compact.Chk1
import LeanC4PL.Exports.B7x6Compact.Chk2
import LeanC4PL.Exports.B7x6Compact.Chk3
import LeanC4PL.Exports.B7x6Compact.Chk4
import LeanC4PL.Exports.B7x6Compact.Chk5
import LeanC4PL.Exports.B7x6Compact.Chk6
import LeanC4PL.Exports.B7x6Compact.Chk7

/-!
# Certified 1,512-Entry Proof of `FirstWins 7 6`

Combines the 8 parallel-verified `DagTree` proof chunks (`Chk0`..`Chk7`, 1,512 entries total —
41.0% smaller than `slean-connect4`'s 2,562-entry proof) into `FirstWins 7 6` against the
unchanged TCB `Connect4/Rules.lean`. Placed outside the `B7x6Compact/` subdirectory so
`leanchecker LeanC4PL.Exports.B7x6CompactCert` checks this module cleanly on its own.
-/

namespace LeanC4PL.Exports.B7x6CompactCert
open Connect4 LeanC4PL LeanC4PL.Exports.B7x6Compact

private theorem chk_top_0 : checkDagTree 7 6 .mu rootTree top_0 = true :=
  checkDagTree_split chk_part_0 chk_part_1

private theorem chk_top_1 : checkDagTree 7 6 .mu rootTree top_1 = true :=
  checkDagTree_split chk_part_2 chk_part_3

private theorem chk_top_2 : checkDagTree 7 6 .mu rootTree top_2 = true :=
  checkDagTree_split chk_top_0 chk_top_1

private theorem chk_top_3 : checkDagTree 7 6 .mu rootTree top_3 = true :=
  checkDagTree_split chk_part_4 chk_part_5

private theorem chk_top_4 : checkDagTree 7 6 .mu rootTree top_4 = true :=
  checkDagTree_split chk_part_6 chk_part_7

private theorem chk_top_5 : checkDagTree 7 6 .mu rootTree top_5 = true :=
  checkDagTree_split chk_top_3 chk_top_4

private theorem chk_root : checkDagTree 7 6 .mu rootTree rootTree = true :=
  checkDagTree_split chk_top_2 chk_top_5

private theorem typecheck_dag_intro {tree : DagTree} {g : Goal}
    (h1 : (g.tempo == .linear false false) = true)
    (h2 : Nat.beq g.footprint (allCols g.w) = true)
    (h3 : (g.threats == ThreatMask.all g.w g.h) = true)
    (h4 : Bool.not (four g.h g.opp0) = true)
    (h5 : tree.find (Nat.add g.mine0 g.next0) g.mine0 g.opp0 g.next0 = true)
    (h6 : checkDagTree g.w g.h g.kappa tree tree = true) :
    typecheck (.dag tree) g = true :=
  both_iff.2 ⟨h1, both_iff.2 ⟨h2, both_iff.2 ⟨h3, both_iff.2 ⟨h4, both_iff.2 ⟨h5, h6⟩⟩⟩⟩⟩

private theorem find_root :
    rootTree.find (Nat.add (firstGoal 7 6 3 .mu).mine0 (firstGoal 7 6 3 .mu).next0)
      (firstGoal 7 6 3 .mu).mine0 (firstGoal 7 6 3 .mu).opp0 (firstGoal 7 6 3 .mu).next0 = true := by
  rfl

theorem firstWins_7x6_compact : FirstWins 7 6 :=
  firstWins_of_typecheck (c := 3) (by decide) (by decide)
    (typecheck_dag_intro rfl rfl rfl rfl find_root chk_root)

end LeanC4PL.Exports.B7x6CompactCert
