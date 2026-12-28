import Connect4.Rules
import LeanC4PL.Bits
import LeanC4PL.Syntax
import LeanC4PL.Semantics
import LeanC4PL.Typecheck
import LeanC4PL.Soundness

/-!
# LeanC4PL Audit & Top-Level Entry Points

Verifies the TCB boundary and axiom hygiene of the entire `C4Lang` soundness
proof (`typecheck_sound`, `firstWins_of_typecheck`, `secondWins_of_typecheck`,
`draw_of_typecheck`).
-/

#print axioms LeanC4PL.typecheck_sound
#print axioms LeanC4PL.firstWins_of_typecheck
#print axioms LeanC4PL.secondWins_of_typecheck
#print axioms LeanC4PL.draw_of_typecheck
