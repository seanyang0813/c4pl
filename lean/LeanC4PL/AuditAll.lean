import LeanC4PL.Soundness
import LeanC4PL.Band
import LeanC4PL.DiffTest
import LeanC4PL.Exports.B7x4
import LeanC4PL.Exports.B6x5
import LeanC4PL.Exports.B7x6CompactCert
import LeanC4PL.Exports.DiscoveredRules
import LeanC4PL.Exports.InfiniteHeights
import LeanC4PL.Exports.Band4x3m2Cert
import LeanC4PL.Exports.Band5x2m2Cert
import LeanC4PL.Exports.Band6x2m2Cert
import LeanC4PL.Exports.Band4xOddDrawCert
import LeanC4PL.BandV2Sound
import LeanC4PL.BandV3Sound
import LeanC4PL.BandV4Sound
import LeanC4PL.Exports.Band4x4m0FirstCert
import LeanC4PL.Exports.Band4xAllDrawCert
import LeanC4PL.Exports.Band5x3m0FirstCert
import LeanC4PL.Exports.Band6x3m0FirstCert
import LeanC4PL.Exports.Band7x3m0FirstCert
import LeanC4PL.Exports.Band5x6m0FirstCert
import LeanC4PL.Exports.Band5xEvenDrawCert
import LeanC4PL.Exports.Band5x7m0SecondCert
import LeanC4PL.Exports.Band5xAllDrawCert

/-!
# Complete Axiom & Kernel Audit (`LeanC4PL.AuditAll`)

Every theorem below depends strictly on `{propext, Classical.choice, Quot.sound}`
with zero `sorry`, zero `native_decide`, zero custom axioms, and unchanged
`Connect4/Rules.lean`.
-/

-- 1. Core C4Lang Soundness
#print axioms LeanC4PL.typecheck_sound
#print axioms LeanC4PL.checkDagTree_sound
#print axioms LeanC4PL.firstWins_of_typecheck
#print axioms LeanC4PL.secondWins_of_typecheck
#print axioms LeanC4PL.draw_of_typecheck

-- 2. Two-Ended Symbolic Infinite-Height Band Calculus Soundness (v1, v2, v3 & v4)
#print axioms LeanC4PL.Band.band_table_sound
#print axioms LeanC4PL.Band.band_firstWins_all
#print axioms LeanC4PL.Band.band_secondWins_all
#print axioms LeanC4PL.Band.band_not_firstWins_all
#print axioms LeanC4PL.Band.band_not_secondWins_all
#print axioms LeanC4PL.Band.band_draw_all
#print axioms LeanC4PL.Band.band_draw_of_tables
#print axioms LeanC4PL.BandV2.band2_table_sound
#print axioms LeanC4PL.BandV2.band2_firstWins_all
#print axioms LeanC4PL.BandV2.band2_secondWins_all
#print axioms LeanC4PL.BandV2.band2_not_firstWins_all
#print axioms LeanC4PL.BandV2.band2_not_secondWins_all
#print axioms LeanC4PL.BandV2.band2_draw_of_tables
#print axioms LeanC4PL.BandV3.band3_table_sound
#print axioms LeanC4PL.BandV3.band3_firstWins_all
#print axioms LeanC4PL.BandV3.band3_secondWins_all
#print axioms LeanC4PL.BandV3.band3_not_firstWins_all
#print axioms LeanC4PL.BandV3.band3_not_secondWins_all
#print axioms LeanC4PL.BandV3.band3_draw_of_tables
#print axioms LeanC4PL.BandV4.band4_table_sound
#print axioms LeanC4PL.BandV4.band4_firstWins_all
#print axioms LeanC4PL.BandV4.band4_secondWins_all
#print axioms LeanC4PL.BandV4.band4_not_firstWins_all
#print axioms LeanC4PL.BandV4.band4_not_secondWins_all
#print axioms LeanC4PL.BandV4.band4_draw_of_tables

-- 3. Gate 1 & Gate 4A Certified Board Proofs
#print axioms LeanC4PL.Exports.B7x4.board_7x4
#print axioms LeanC4PL.Exports.B6x5.board_6x5
#print axioms LeanC4PL.Exports.B7x6CompactCert.firstWins_7x6_compact

-- 4. Gate 3 Certified Discovered Rules (sample + endpoints)
#print axioms LeanC4PL.Exports.DiscoveredRules.rule_01_8x8_second_wins_p20
#print axioms LeanC4PL.Exports.DiscoveredRules.rule_10_7x6_first_wins_p77
#print axioms LeanC4PL.Exports.DiscoveredRules.rule_30_6x5_second_draws_p46_d1

-- 5. Gate 4B Certified Infinite-Height Two-Ended Theorems (Band v1, v2, v3 & v4)
#print axioms LeanC4PL.Exports.InfiniteHeights.not_firstWins_4_even_all
#print axioms LeanC4PL.Exports.InfiniteHeights.not_firstWins_5_even_all
#print axioms LeanC4PL.Exports.InfiniteHeights.not_firstWins_4_even_band
#print axioms LeanC4PL.Exports.Band4x3m2Cert.not_firstWins_4_odd_band
#print axioms LeanC4PL.Exports.Band5x2m2Cert.not_firstWins_5_even_band
#print axioms LeanC4PL.Exports.Band6x2m2Cert.not_firstWins_6_even_band
#print axioms LeanC4PL.Exports.Band4x3m0FirstCert.not_secondWins_4_odd_all
#print axioms LeanC4PL.Exports.Band4xOddDrawCert.draw_4_odd_band
#print axioms LeanC4PL.Exports.Band4x4m0FirstCert.not_secondWins_4_even_band
#print axioms LeanC4PL.Exports.Band4xAllDrawCert.draw_4_even_band
#print axioms LeanC4PL.Exports.Band4xAllDrawCert.draw_4_all_ge_8
#print axioms LeanC4PL.Exports.Band5x3m0FirstCert.not_secondWins_5_odd_band
#print axioms LeanC4PL.Exports.Band6x3m0FirstCert.not_secondWins_6_odd_band
#print axioms LeanC4PL.Exports.Band7x3m0FirstCert.not_secondWins_7_odd_band
#print axioms LeanC4PL.Exports.Band5x6m0FirstCert.not_secondWins_5_6_2m
#print axioms LeanC4PL.Exports.Band5xEvenDrawCert.draw_5_even_band
#print axioms LeanC4PL.Exports.Band5xEvenDrawCert.draw_5_even_ge_10
#print axioms LeanC4PL.Exports.Band5x7m0SecondCert.not_firstWins_5_7_2m
#print axioms LeanC4PL.Exports.Band5xAllDrawCert.draw_5_odd_band
#print axioms LeanC4PL.Exports.Band5xAllDrawCert.draw_5_odd_ge_11
#print axioms LeanC4PL.Exports.Band5xAllDrawCert.draw_5_all_ge_10
