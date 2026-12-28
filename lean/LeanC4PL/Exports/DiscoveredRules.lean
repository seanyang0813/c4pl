import LeanC4PL.Soundness

namespace LeanC4PL.Exports.DiscoveredRules
open Connect4 LeanC4PL

-- Family: Frame+Duel(4c), Corpus: 8x8-second-wins, ROI: 39.68
def goal_rule_01_8x8_second_wins_p20 : Goal :=
  { w := 8, h := 8, mine0 := 70575305261056, opp0 := 18049582881833473, next0 := 9259541846777398274, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_01_8x8_second_wins_p20 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 70575305261056, opp0 := 18049582881833473, next0 := 9259541846777398274, footprint := 71, threats := ⟨558446353802083871, 5783732398164, 10, 160⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [0, 1, 2, 6], states := #[{ ob := 0, pb := 0, nx := 36028797019489282, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(0, .replyWin 2), (1, .replyWin 2), (2, .replyWin 6), (6, .replyWin 2)] }] })) ({ w := 8, h := 8, mine0 := 70575305261056, opp0 := 18049582881833473, next0 := 9259541846777398274, footprint := 184, threats := ⟨285925625992497332224, 11774026667691, 2134472670741, 17075781365848⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_01_8x8_second_wins_p20 : Valid goal_rule_01_8x8_second_wins_p20 :=
  typecheck_sound (e := expr_rule_01_8x8_second_wins_p20) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 8x8-second-wins, ROI: 19.83
def goal_rule_02_8x8_second_wins_p4 : Goal :=
  { w := 8, h := 8, mine0 := 787458, opp0 := 3146241, next0 := 9241421688594237444, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_02_8x8_second_wins_p4 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 787458, opp0 := 3146241, next0 := 9241421688594237444, footprint := 48, threats := ⟨1092845838532608, 5841289740288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [4, 5], states := #[{ ob := 68719476736, pb := 35184372088832, nx := 70506183131136, tempo := .linear false false, kappa := .nu, exit? := some (.switch 4 5), handoff? := none, moves := [] }, { ob := 35184372088832, pb := 68719476736, nx := 70506183131136, tempo := .linear false false, kappa := .nu, exit? := some (.switch 4 5), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 35253091565568, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(4, .reply 5 0), (5, .reply 4 1)] }] })) ({ w := 8, h := 8, mine0 := 787458, opp0 := 3146241, next0 := 9241421688594237444, footprint := 207, threats := ⟨286482979500460883487, 11716469325567, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_02_8x8_second_wins_p4 : Valid goal_rule_02_8x8_second_wins_p4 :=
  typecheck_sound (e := expr_rule_02_8x8_second_wins_p4) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 8x8-second-wins, ROI: 19.83
def goal_rule_03_8x8_second_wins_p45 : Goal :=
  { w := 8, h := 8, mine0 := 137439740936, opp0 := 68719477255, next0 := 9241421894749521936, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_03_8x8_second_wins_p45 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 137439740936, opp0 := 68719477255, next0 := 9241421894749521936, footprint := 96, threats := ⟨559537069328695296, 5841289740288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [5, 6], states := #[{ ob := 35184372088832, pb := 18014398509481984, nx := 36099165763141632, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 18014398509481984, pb := 35184372088832, nx := 36099165763141632, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 18049582881570816, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(5, .reply 6 0), (6, .reply 5 1)] }] })) ({ w := 8, h := 8, mine0 := 137439740936, opp0 := 68719477255, next0 := 9241421894749521936, footprint := 159, threats := ⟨285924535276970720799, 11716469325567, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_03_8x8_second_wins_p45 : Valid goal_rule_03_8x8_second_wins_p45 :=
  typecheck_sound (e := expr_rule_03_8x8_second_wins_p45) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 8x8-second-wins, ROI: 19.83
def goal_rule_04_8x8_second_wins_p94 : Goal :=
  { w := 8, h := 8, mine0 := 9259471203020570624, opp0 := 18464793656591908864, next0 := 36965686548202783233, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_04_8x8_second_wins_p94 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 9259471203020570624, opp0 := 18464793656591908864, next0 := 36965686548202783233, footprint := 3, threats := ⟨15903, 84, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 1], states := #[{ ob := 1, pb := 512, nx := 1026, tempo := .linear false false, kappa := .nu, exit? := some (.switch 0 1), handoff? := none, moves := [] }, { ob := 512, pb := 1, nx := 1026, tempo := .linear false false, kappa := .nu, exit? := some (.switch 0 1), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 513, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .reply 1 0), (1, .reply 0 1)] }] })) ({ w := 8, h := 8, mine0 := 9259471203020570624, opp0 := 18464793656591908864, next0 := 36965686548202783233, footprint := 252, threats := ⟨286484072346299400192, 17557759065771, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_04_8x8_second_wins_p94 : Valid goal_rule_04_8x8_second_wins_p94 :=
  typecheck_sound (e := expr_rule_04_8x8_second_wins_p94) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 8x8-second-wins, ROI: 15.70
def goal_rule_05_8x8_second_wins_p37 : Goal :=
  { w := 8, h := 8, mine0 := 36029003445829634, opp0 := 27688130509208027137, next0 := 36965581201244160516, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_05_8x8_second_wins_p37 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 36029003445829634, opp0 := 27688130509208027137, next0 := 36965581201244160516, footprint := 6, threats := ⟨8142336, 43093, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [1, 2], states := #[{ ob := 512, pb := 262144, nx := 525312, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 262144, pb := 512, nx := 525312, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 262656, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 2 0), (2, .reply 1 1)] }] })) ({ w := 8, h := 8, mine0 := 36029003445829634, opp0 := 27688130509208027137, next0 := 36965581201244160516, footprint := 249, threats := ⟨286484072346291273759, 17557759022762, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_05_8x8_second_wins_p37 : Valid goal_rule_05_8x8_second_wins_p37 :=
  typecheck_sound (e := expr_rule_05_8x8_second_wins_p37) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x4-first-draws, ROI: 12.37
def goal_rule_06_7x4_first_draws_p29 : Goal :=
  { w := 7, h := 4, mine0 := 1148224, opp0 := 33554595, next0 := 1143081476, footprint := 127, threats := ⟨1108378657, 507375, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_06_7x4_first_draws_p29 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 4, mine0 := 1148224, opp0 := 33554595, next0 := 1143081476, footprint := 112, threats := ⟨1108344832, 131072, 32, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [4, 5, 6], states := #[{ ob := 2097152, pb := 1073741824, nx := 2218786816, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 67108864, pb := 134217728, nx := 1344274432, tempo := .linear false false, kappa := .nu, exit? := some (.pair 4 5), handoff? := none, moves := [] }, { ob := 1073741824, pb := 2097152, nx := 2218786816, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 1142947840, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(4, .reply 6 0), (5, .reply 5 1), (6, .reply 4 2)] }] })) ({ w := 7, h := 4, mine0 := 1148224, opp0 := 33554595, next0 := 1143081476, footprint := 15, threats := ⟨33825, 376303, 33793, 270600⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_06_7x4_first_draws_p29 : Valid goal_rule_06_7x4_first_draws_p29 :=
  typecheck_sound (e := expr_rule_06_7x4_first_draws_p29) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x4-first-draws, ROI: 10.70
def goal_rule_07_7x4_first_draws_p81 : Goal :=
  { w := 7, h := 4, mine0 := 1174765568, opp0 := 1182752, next0 := 2284326977, footprint := 127, threats := ⟨1108378657, 507375, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_07_7x4_first_draws_p81 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 4, mine0 := 1174765568, opp0 := 1182752, next0 := 2284326977, footprint := 67, threats := ⟨1073741857, 4, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 1, 6], states := #[{ ob := 1, pb := 2147483648, nx := 4294967362, tempo := .linear false false, kappa := .nu, exit? := some (.switch 0 1), handoff? := none, moves := [] }, { ob := 64, pb := 128, nx := 2147483905, tempo := .linear false false, kappa := .nu, exit? := some (.pair 1 6), handoff? := none, moves := [] }, { ob := 2147483648, pb := 1, nx := 4294967362, tempo := .linear false false, kappa := .nu, exit? := some (.switch 0 1), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 2147483713, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .reply 6 0), (1, .reply 1 1), (6, .reply 0 2)] }] })) ({ w := 7, h := 4, mine0 := 1174765568, opp0 := 1182752, next0 := 2284326977, footprint := 60, threats := ⟨34636800, 507371, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_07_7x4_first_draws_p81 : Valid goal_rule_07_7x4_first_draws_p81 :=
  typecheck_sound (e := expr_rule_07_7x4_first_draws_p81) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x4-first-draws, ROI: 10.03
def goal_rule_08_7x4_first_draws_p78 : Goal :=
  { w := 7, h := 4, mine0 := 1147201, opp0 := 1073743010, next0 := 2183268868, footprint := 127, threats := ⟨1108378657, 507375, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_08_7x4_first_draws_p78 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 4, mine0 := 1147201, opp0 := 1073743010, next0 := 2183268868, footprint := 112, threats := ⟨1108344832, 131072, 32, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [4, 5, 6], states := #[{ ob := 2097152, pb := 33554432, nx := 2218786816, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 33554432, pb := 2097152, nx := 2218786816, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 2147483648, pb := 4294967296, nx := 8625586176, tempo := .linear false false, kappa := .nu, exit? := some (.pair 4 6), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 2183135232, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(4, .reply 5 0), (5, .reply 4 1), (6, .reply 6 2)] }] })) ({ w := 7, h := 4, mine0 := 1147201, opp0 := 1073743010, next0 := 2183268868, footprint := 15, threats := ⟨33825, 376303, 33793, 270600⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_08_7x4_first_draws_p78 : Valid goal_rule_08_7x4_first_draws_p78 :=
  typecheck_sound (e := expr_rule_08_7x4_first_draws_p78) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 8x8-second-wins, ROI: 9.56
def goal_rule_09_8x8_second_wins_p32 : Goal :=
  { w := 8, h := 8, mine0 := 206427652096, opp0 := 275012125187, next0 := 9241422170030081028, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_09_8x8_second_wins_p32 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 206427652096, opp0 := 275012125187, next0 := 9241422170030081028, footprint := 22, threats := ⟨2130311921152, 68854000213, 10754, 2138112⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [1, 2, 4], states := #[{ ob := 2110464, pb := 549761058816, nx := 1099520032768, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 6296576, pb := 549756872704, nx := 1099520032768, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 1099513738240, pb := 2748784314368, nx := 4398054916096, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 1099517924352, pb := 2748780128256, nx := 4398054916096, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 5497560249344, pb := 11544877336576, nx := 8404992, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 5497564435456, pb := 11544873150464, nx := 8404992, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 5497560241152, pb := 11544873142272, nx := 4202496, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 2 4), (2, .reply 1 5)] }, { ob := 1099513730048, pb := 2748780120064, nx := 4398050713600, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 2 2), (2, .reply 1 3), (4, .reply 4 6)] }, { ob := 2102272, pb := 549756864512, nx := 1099515830272, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 2 0), (2, .reply 1 1), (4, .reply 4 7)] }, { ob := 5120, pb := 1050624, nx := 549757919232, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .replyWin 2), (2, .reply 4 8), (4, .replyWin 2)] }, { ob := 1049600, pb := 549755815936, nx := 1099513729024, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 549756879872, pb := 47104, nx := 1099513790464, tempo := .linear false false, kappa := .nu, exit? := some (.pair 1 2), handoff? := none, moves := [] }, { ob := 549756863488, pb := 14336, nx := 1099513741312, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 1 11), (2, .replyWin 1), (4, .replyWin 1)] }, { ob := 549755814912, pb := 6144, nx := 1099512684544, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .replyWin 2), (2, .reply 1 12), (4, .replyWin 2)] }, { ob := 1024, pb := 2048, nx := 549756866560, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 2 9), (2, .reply 4 10), (4, .reply 1 13)] }, { ob := 0, pb := 0, nx := 549756863488, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 1 14), (2, .replyWin 1), (4, .replyWin 1)] }] })) ({ w := 8, h := 8, mine0 := 206427652096, opp0 := 275012125187, next0 := 9241422170030081028, footprint := 233, threats := ⟨286484070215987494943, 17488905065642, 2134472659997, 17075779227896⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_09_8x8_second_wins_p32 : Valid goal_rule_09_8x8_second_wins_p32 :=
  typecheck_sound (e := expr_rule_09_8x8_second_wins_p32) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x6-first-wins, ROI: 9.03
def goal_rule_10_7x6_first_wins_p77 : Goal :=
  { w := 7, h := 6, mine0 := 13195760697346, opp0 := 289456257, next0 := 17628726952196, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_10_7x6_first_wins_p77 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 13195760697346, opp0 := 289456257, next0 := 17628726952196, footprint := 52, threats := ⟨242397331456, 33980672, 4276481, 786432⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [2, 4, 5], states := #[{ ob := 131072, pb := 34359738368, nx := 70867222528, tempo := .linear false false, kappa := .nu, exit? := some (.switch 4 5), handoff? := none, moves := [] }, { ob := 2147483648, pb := 4294967296, nx := 42949804032, tempo := .linear false false, kappa := .nu, exit? := some (.pair 2 4), handoff? := none, moves := [] }, { ob := 34359738368, pb := 131072, nx := 70867222528, tempo := .linear false false, kappa := .nu, exit? := some (.switch 4 5), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 36507353088, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(2, .reply 5 0), (4, .reply 4 1), (5, .reply 2 2)] }] })) ({ w := 7, h := 6, mine0 := 13195760697346, opp0 := 289456257, next0 := 17628726952196, footprint := 75, threats := ⟨30786340258695, 99180223, 10519174, 117578808⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_10_7x6_first_wins_p77 : Valid goal_rule_10_7x6_first_wins_p77 :=
  typecheck_sound (e := expr_rule_10_7x6_first_wins_p77) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 8x7-first-wins, ROI: 8.13
def goal_rule_11_8x7_first_wins_p47 : Goal :=
  { w := 8, h := 7, mine0 := 566248672854017, opp0 := 72339069350379520, next0 := 145245490861310210, footprint := 255, threats := ⟨1085102592571150095, 547599908735, 64677154575, 517417236600⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_11_8x7_first_wins_p47 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 7, mine0 := 566248672854017, opp0 := 72339069350379520, next0 := 145245490861310210, footprint := 102, threats := ⟨4238617326063360, 4294967328, 4294967298, 32⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.frame ({ w := 8, h := 7, mine0 := 566248672854017, opp0 := 72339069350379520, next0 := 145245490861310210, footprint := 6, threats := ⟨986880, 32, 2, 32⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [1, 2], states := #[{ ob := 262400, pb := 524800, nx := 1049600, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 256, pb := 512, nx := 263168, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .replyWin 2), (2, .reply 2 0)] }, { ob := 262144, pb := 524288, nx := 1048832, tempo := .linear false false, kappa := .nu, exit? := some (.switch 1 2), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 262400, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 1 1), (2, .reply 2 2)] }] })) ({ w := 8, h := 7, mine0 := 566248672854017, opp0 := 72339069350379520, next0 := 145245490861310210, footprint := 96, threats := ⟨4238617325076480, 4294967296, 4294967296, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [5, 6], states := #[{ ob := 0, pb := 0, nx := 1130297953353728, tempo := .linear false false, kappa := .nu, exit? := some (.pair 5 6), handoff? := none, moves := [] }] }))) ({ w := 8, h := 7, mine0 := 566248672854017, opp0 := 72339069350379520, next0 := 145245490861310210, footprint := 153, threats := ⟨1080863975245086735, 543304941407, 60382187277, 517417236568⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_11_8x7_first_wins_p47 : Valid goal_rule_11_8x7_first_wins_p47 :=
  typecheck_sound (e := expr_rule_11_8x7_first_wins_p47) rfl


-- Family: Frame+Duel(4c), Corpus: 7x6-first-wins, ROI: 7.94
def goal_rule_12_7x6_first_wins_p18 : Goal :=
  { w := 7, h := 6, mine0 := 4401815126016, opp0 := 34649161729, next0 := 8869141086338, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_12_7x6_first_wins_p18 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 4401815126016, opp0 := 34649161729, next0 := 8869141086338, footprint := 83, threats := ⟨30788204626823, 20973584, 4210945, 17044496⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 1, 4, 6], states := #[{ ob := 0, pb := 0, nx := 8800387989634, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .replyWin 1), (1, .replyWin 4), (4, .replyWin 1), (6, .replyWin 1)] }] })) ({ w := 7, h := 6, mine0 := 4401815126016, opp0 := 34649161729, next0 := 8869141086338, footprint := 44, threats := ⟨240532963328, 112187311, 10584710, 101320744⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_12_7x6_first_wins_p18 : Valid goal_rule_12_7x6_first_wins_p18 :=
  typecheck_sound (e := expr_rule_12_7x6_first_wins_p18) rfl


-- Family: Frame+Duel(4c), Corpus: 7x6-first-wins, ROI: 7.94
def goal_rule_13_7x6_first_wins_p31 : Goal :=
  { w := 7, h := 6, mine0 := 22196405665792, opp0 := 9106135990272, next0 := 35735218454657, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_13_7x6_first_wins_p31 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 22196405665792, opp0 := 9106135990272, next0 := 35735218454657, footprint := 92, threats := ⟨30788219420672, 52841109, 12632704, 67241984⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [2, 3, 4, 6], states := #[{ ob := 0, pb := 0, nx := 35185462640640, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(2, .replyWin 3), (3, .replyWin 4), (4, .replyWin 3), (6, .replyWin 3)] }] })) ({ w := 7, h := 6, mine0 := 22196405665792, opp0 := 9106135990272, next0 := 35735218454657, footprint := 35, threats := ⟨240518169479, 80319786, 2162951, 51123256⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_13_7x6_first_wins_p31 : Valid goal_rule_13_7x6_first_wins_p31 :=
  typecheck_sound (e := expr_rule_13_7x6_first_wins_p31) rfl


-- Family: Frame+Duel(4c), Corpus: 7x6-first-wins, ROI: 7.94
def goal_rule_14_7x6_first_wins_p56 : Goal :=
  { w := 7, h := 6, mine0 := 378500301824, opp0 := 137715778433, next0 := 4948892878850, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_14_7x6_first_wins_p56 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 378500301824, opp0 := 137715778433, next0 := 4948892878850, footprint := 29, threats := ⟨1893842951, 330647, 33667, 526376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 2, 3, 4], states := #[{ ob := 0, pb := 0, nx := 1090551810, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .replyWin 2), (2, .replyWin 4), (3, .replyWin 2), (4, .replyWin 2)] }] })) ({ w := 7, h := 6, mine0 := 378500301824, opp0 := 137715778433, next0 := 4948892878850, footprint := 98, threats := ⟨31026843747200, 132830248, 14761988, 117838864⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_14_7x6_first_wins_p56 : Valid goal_rule_14_7x6_first_wins_p56 :=
  typecheck_sound (e := expr_rule_14_7x6_first_wins_p56) rfl


-- Family: Frame+Duel(4c), Corpus: 7x6-first-wins, ROI: 7.94
def goal_rule_15_7x6_first_wins_p6 : Goal :=
  { w := 7, h := 6, mine0 := 4399449505792, opp0 := 608190467, next0 := 8832734494852, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_15_7x6_first_wins_p6 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 4399449505792, opp0 := 608190467, next0 := 8832734494852, footprint := 116, threats := ⟨31028722909184, 71860224, 4210688, 67108864⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [2, 4, 5, 6], states := #[{ ob := 0, pb := 0, nx := 8832600276992, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(2, .replyWin 5), (4, .replyWin 5), (5, .winTop), (6, .replyWin 5)] }] })) ({ w := 7, h := 6, mine0 := 4399449505792, opp0 := 608190467, next0 := 8832734494852, footprint := 11, threats := ⟨14680967, 61300671, 10584967, 51256376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_15_7x6_first_wins_p6 : Valid goal_rule_15_7x6_first_wins_p6 :=
  typecheck_sound (e := expr_rule_15_7x6_first_wins_p6) rfl


-- Family: Frame+Duel(4c), Corpus: 7x6-first-wins, ROI: 7.94
def goal_rule_16_7x6_first_wins_p65 : Goal :=
  { w := 7, h := 6, mine0 := 13435196801024, opp0 := 17867332501505, next0 := 35735206101122, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_16_7x6_first_wins_p65 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 13435196801024, opp0 := 17867332501505, next0 := 35735206101122, footprint := 89, threats := ⟨30788219305991, 50596501, 12632192, 67108872⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [0, 3, 4, 6], states := #[{ ob := 0, pb := 0, nx := 35185450024962, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(0, .replyWin 3), (3, .winTop), (4, .replyWin 3), (6, .replyWin 3)] }] })) ({ w := 7, h := 6, mine0 := 13435196801024, opp0 := 17867332501505, next0 := 35735206101122, footprint := 38, threats := ⟨240518284160, 82564394, 2163463, 51256368⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_16_7x6_first_wins_p65 : Valid goal_rule_16_7x6_first_wins_p65 :=
  typecheck_sound (e := expr_rule_16_7x6_first_wins_p65) rfl


-- Family: Frame+Duel(4c), Corpus: 7x6-first-wins, ROI: 7.94
def goal_rule_17_7x6_first_wins_p68 : Goal :=
  { w := 7, h := 6, mine0 := 4638579425280, opp0 := 9071776284673, next0 := 18143032508546, footprint := 127, threats := ⟨31028737590151, 133160895, 14795655, 118365240⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_17_7x6_first_wins_p68 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 6, mine0 := 4638579425280, opp0 := 9071776284673, next0 := 18143032508546, footprint := 29, threats := ⟨1893842951, 33950357, 4244098, 67110952⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [0, 2, 3, 4], states := #[{ ob := 0, pb := 0, nx := 1090650114, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(0, .replyWin 3), (2, .replyWin 3), (3, .replyWin 4), (4, .replyWin 3)] }] })) ({ w := 7, h := 6, mine0 := 4638579425280, opp0 := 9071776284673, next0 := 18143032508546, footprint := 98, threats := ⟨31026843747200, 99210538, 10551557, 51254288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_17_7x6_first_wins_p68 : Valid goal_rule_17_7x6_first_wins_p68 :=
  typecheck_sound (e := expr_rule_17_7x6_first_wins_p68) rfl


-- Family: Frame+Duel(4c), Corpus: 8x7-first-wins, ROI: 7.94
def goal_rule_18_8x7_first_wins_p17 : Goal :=
  { w := 8, h := 7, mine0 := 2224977608704, opp0 := 5502188650496, next0 := 72347900004335873, footprint := 255, threats := ⟨1085102592571150095, 547599908735, 64677154575, 517417236600⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_18_8x7_first_wins_p17 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 7, mine0 := 2224977608704, opp0 := 5502188650496, next0 := 72347900004335873, footprint := 195, threats := ⟨1085086035219582735, 176630530048, 0, 34628173824⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 1, 6, 7], states := #[{ ob := 0, pb := 0, nx := 72339069014638849, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .replyWin 6), (1, .replyWin 6), (6, .winTop), (7, .replyWin 6)] }] })) ({ w := 8, h := 7, mine0 := 2224977608704, opp0 := 5502188650496, next0 := 72347900004335873, footprint := 60, threats := ⟨16557351567360, 370969378687, 64677154575, 482789062776⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_18_8x7_first_wins_p17 : Valid goal_rule_18_8x7_first_wins_p17 :=
  typecheck_sound (e := expr_rule_18_8x7_first_wins_p17) rfl


-- Family: Frame+Duel(4c), Corpus: 8x7-first-wins, ROI: 7.94
def goal_rule_19_8x7_first_wins_p33 : Goal :=
  { w := 8, h := 7, mine0 := 283678479613952, opp0 := 72058693885165569, next0 := 144682545202856194, footprint := 255, threats := ⟨1085102592571150095, 547599908735, 64677154575, 517417236600⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_19_8x7_first_wins_p33 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 7, mine0 := 283678479613952, opp0 := 72058693885165569, next0 := 144682545202856194, footprint := 54, threats := ⟨16557099912960, 180928918560, 67767554, 34635010080⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [1, 2, 4, 5], states := #[{ ob := 0, pb := 0, nx := 4406636708096, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(1, .replyWin 4), (2, .replyWin 4), (4, .winTop), (5, .replyWin 4)] }] })) ({ w := 8, h := 7, mine0 := 283678479613952, opp0 := 72058693885165569, next0 := 144682545202856194, footprint := 201, threats := ⟨1085086035471237135, 366670990175, 64609387021, 482782226520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_19_8x7_first_wins_p33 : Valid goal_rule_19_8x7_first_wins_p33 :=
  typecheck_sound (e := expr_rule_19_8x7_first_wins_p33) rfl


-- Family: Frame+Duel(4c), Corpus: 8x7-first-wins, ROI: 7.94
def goal_rule_20_8x7_first_wins_p39 : Goal :=
  { w := 8, h := 7, mine0 := 283678479613952, opp0 := 1099847237889, next0 := 72624951164928514, footprint := 255, threats := ⟨1085102592571150095, 547599908735, 64677154575, 517417236600⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_20_8x7_first_wins_p39 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 7, mine0 := 283678479613952, opp0 := 1099847237889, next0 := 72624951164928514, footprint := 180, threats := ⟨1080880467668828160, 180928913440, 43017439488, 172073943040⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [2, 4, 5, 7], states := #[{ ob := 0, pb := 0, nx := 72062000674635776, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(2, .replyWin 4), (4, .winTop), (5, .replyWin 4), (7, .replyWin 4)] }] })) ({ w := 8, h := 7, mine0 := 283678479613952, opp0 := 1099847237889, next0 := 72624951164928514, footprint := 75, threats := ⟨4222124902321935, 366670995295, 21659715087, 345343293560⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_20_8x7_first_wins_p39 : Valid goal_rule_20_8x7_first_wins_p39 :=
  typecheck_sound (e := expr_rule_20_8x7_first_wins_p39) rfl


-- Family: Frame+Duel(4c), Corpus: 8x7-first-wins, ROI: 7.94
def goal_rule_21_8x7_first_wins_p5 : Goal :=
  { w := 8, h := 7, mine0 := 2211958489344, opp0 := 1151118344193, next0 := 72343535914910210, footprint := 255, threats := ⟨1085102592571150095, 547599908735, 64677154575, 517417236600⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_21_8x7_first_wins_p5 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 7, mine0 := 2211958489344, opp0 := 1151118344193, next0 := 72343535914910210, footprint := 180, threats := ⟨1080880467668828160, 4297861160, 395777, 139993088⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [2, 4, 5, 7], states := #[{ ob := 0, pb := 0, nx := 72062060803981312, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(2, .winTop), (4, .replyWin 2), (5, .replyWin 2), (7, .replyWin 2)] }] })) ({ w := 8, h := 7, mine0 := 2211958489344, opp0 := 1151118344193, next0 := 72343535914910210, footprint := 75, threats := ⟨4222124902321935, 543302047575, 64676758798, 517277243512⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.staticThreat (.tooLate))

theorem rule_21_8x7_first_wins_p5 : Valid goal_rule_21_8x7_first_wins_p5 :=
  typecheck_sound (e := expr_rule_21_8x7_first_wins_p5) rfl


-- Family: Frame+Duel(4c), Corpus: 8x8-second-wins, ROI: 7.94
def goal_rule_22_8x8_second_wins_p0 : Goal :=
  { w := 8, h := 8, mine0 := 68853956608, opp0 := 137439477761, next0 := 9241421894883738114, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_22_8x8_second_wins_p0 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 68853956608, opp0 := 137439477761, next0 := 9241421894883738114, footprint := 43, threats := ⟨1090719695519263, 5783732923478, 1347425301, 22569631832⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [0, 1, 3, 5], states := #[{ ob := 0, pb := 0, nx := 35184640524802, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(0, .replyWin 1), (1, .replyWin 5), (3, .replyWin 1), (5, .replyWin 1)] }] })) ({ w := 8, h := 8, mine0 := 68853956608, opp0 := 137439477761, next0 := 9241421894883738114, footprint := 212, threats := ⟨286482981626603896832, 11774026142377, 2133125245450, 17053211734176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_22_8x8_second_wins_p0 : Valid goal_rule_22_8x8_second_wins_p0 :=
  typecheck_sound (e := expr_rule_22_8x8_second_wins_p0) rfl


-- Family: Frame+Duel(4c), Corpus: 8x8-second-wins, ROI: 7.94
def goal_rule_23_8x8_second_wins_p71 : Goal :=
  { w := 8, h := 8, mine0 := 206427652096, opp0 := 9223407221362131456, next0 := 18464829116380087297, footprint := 255, threats := ⟨286484072346299416095, 17557759065855, 2134472670751, 17075781366008⟩, tempo := .linear false false, kappa := .mu }

def expr_rule_23_8x8_second_wins_p71 : C4Expr :=
  C4Expr.frame ({ w := 8, h := 8, mine0 := 206427652096, opp0 := 9223407221362131456, next0 := 18464829116380087297, footprint := 166, threats := ⟨285925623858040946176, 5783732398165, 1374389534720, 5497558138880⟩, tempo := .linear false false, kappa := .mu }) (C4Expr.duel ({ cols := [1, 2, 5, 7], states := #[{ ob := 0, pb := 0, nx := 18446814442455827456, tempo := .linear false false, kappa := .mu, exit? := none, handoff? := none, moves := [(1, .replyWin 5), (2, .replyWin 1), (5, .replyWin 1), (7, .replyWin 1)] }] })) ({ w := 8, h := 8, mine0 := 206427652096, opp0 := 9223407221362131456, next0 := 18464829116380087297, footprint := 89, threats := ⟨558448488258469919, 11774026667690, 760083136031, 11578223227128⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_23_8x8_second_wins_p71 : Valid goal_rule_23_8x8_second_wins_p71 :=
  typecheck_sound (e := expr_rule_23_8x8_second_wins_p71) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 6x5-second-draws, ROI: 7.37
def goal_rule_24_6x5_second_draws_p32 : Goal :=
  { w := 6, h := 5, mine0 := 20868, opp0 := 16785475, next0 := 1107591688, footprint := 63, threats := ⟨3272356035, 128991, 12483, 99864⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_24_6x5_second_draws_p32 : C4Expr :=
  C4Expr.frame ({ w := 6, h := 5, mine0 := 20868, opp0 := 16785475, next0 := 1107591688, footprint := 56, threats := ⟨3272343552, 41480, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [3, 4, 5], states := #[{ ob := 262144, pb := 33554432, nx := 1141374976, tempo := .linear false false, kappa := .nu, exit? := some (.pair 4 5), handoff? := none, moves := [] }, { ob := 2517630976, pb := 1210843136, nx := 4299161600, tempo := .linear false false, kappa := .nu, exit? := some (.pair 3 5), handoff? := none, moves := [] }, { ob := 2516582400, pb := 1208745984, nx := 4296015872, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(3, .reply 3 1), (5, .replyWin 3)] }, { ob := 369098752, pb := 1208221696, nx := 2148007936, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(3, .winTop), (5, .reply 3 2)] }, { ob := 1174405120, pb := 2281963520, nx := 4563927040, tempo := .linear false false, kappa := .nu, exit? := some (.pair 4 5), handoff? := none, moves := [] }, { ob := 100663296, pb := 134479872, nx := 1342701568, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(3, .winTop), (4, .reply 5 3), (5, .reply 5 4)] }, { ob := 1107296256, pb := 2147745792, nx := 4362600448, tempo := .linear false false, kappa := .nu, exit? := some (.switch 4 5), handoff? := none, moves := [] }, { ob := 33554432, pb := 262144, nx := 1141374976, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(3, .winTop), (4, .reply 4 5), (5, .reply 5 6)] }, { ob := 1073741824, pb := 2147483648, nx := 4328783872, tempo := .linear false false, kappa := .nu, exit? := some (.pair 3 5), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 1107558400, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(3, .reply 4 0), (4, .reply 3 7), (5, .reply 5 8)] }] })) ({ w := 6, h := 5, mine0 := 20868, opp0 := 16785475, next0 := 1107591688, footprint := 7, threats := ⟨12483, 87511, 4227, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_24_6x5_second_draws_p32 : Valid goal_rule_24_6x5_second_draws_p32 :=
  typecheck_sound (e := expr_rule_24_6x5_second_draws_p32) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x4-first-draws, ROI: 6.35
def goal_rule_25_7x4_first_draws_p37 : Goal :=
  { w := 7, h := 4, mine0 := 1147200, opp0 := 35651744, next0 := 1145177601, footprint := 127, threats := ⟨1108378657, 507375, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_25_7x4_first_draws_p37 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 4, mine0 := 1147200, opp0 := 35651744, next0 := 1145177601, footprint := 100, threats := ⟨1107297280, 135300, 0, 8192⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [2, 5, 6], states := #[{ ob := 1024, pb := 1073741824, nx := 2214594560, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 67108864, pb := 134217728, nx := 1342178304, tempo := .linear false false, kappa := .nu, exit? := some (.pair 2 5), handoff? := none, moves := [] }, { ob := 1073741824, pb := 1024, nx := 2214594560, tempo := .linear false false, kappa := .nu, exit? := some (.switch 5 6), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 1140851712, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(2, .reply 6 0), (5, .reply 5 1), (6, .reply 2 2)] }] })) ({ w := 7, h := 4, mine0 := 1147200, opp0 := 35651744, next0 := 1145177601, footprint := 27, threats := ⟨1081377, 372075, 33825, 262408⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_25_7x4_first_draws_p37 : Valid goal_rule_25_7x4_first_draws_p37 :=
  typecheck_sound (e := expr_rule_25_7x4_first_draws_p37) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x4-first-draws, ROI: 6.12
def goal_rule_26_7x4_first_draws_p86 : Goal :=
  { w := 7, h := 4, mine0 := 33732608, opp0 := 1075119104, next0 := 2217230369, footprint := 127, threats := ⟨1108378657, 507375, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_26_7x4_first_draws_p86 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 4, mine0 := 33732608, opp0 := 1075119104, next0 := 2217230369, footprint := 114, threats := ⟨1108344864, 327680, 1024, 262144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [1, 4, 5, 6], states := #[{ ob := 2097184, pb := 12582912, nx := 2214592576, tempo := .linear false false, kappa := .nu, exit? := some (.pair 5 6), handoff? := none, moves := [] }, { ob := 10485760, pb := 4194336, nx := 2214592576, tempo := .linear false false, kappa := .nu, exit? := some (.pair 5 6), handoff? := none, moves := [] }, { ob := 2149580800, pb := 71303168, nx := 4437573664, tempo := .linear false false, kappa := .nu, exit? := some (.pair 1 4), handoff? := none, moves := [] }, { ob := 2097152, pb := 4194304, nx := 2222981152, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .reply 4 0), (4, .reply 1 1), (5, .winTop), (6, .reply 5 2)] }, { ob := 0, pb := 0, nx := 2216689696, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .replyWin 4), (4, .reply 4 3), (5, .replyWin 4), (6, .replyWin 4)] }] })) ({ w := 7, h := 4, mine0 := 33732608, opp0 := 1075119104, next0 := 2217230369, footprint := 13, threats := ⟨33793, 179695, 32801, 8456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_26_7x4_first_draws_p86 : Valid goal_rule_26_7x4_first_draws_p86 :=
  typecheck_sound (e := expr_rule_26_7x4_first_draws_p86) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 6x5-second-draws, ROI: 5.85
def goal_rule_27_6x5_second_draws_p84 : Goal :=
  { w := 6, h := 5, mine0 := 34914432, opp0 := 17313857, next0 := 1143013634, footprint := 63, threats := ⟨3272356035, 128991, 12483, 99864⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_27_6x5_second_draws_p84 : C4Expr :=
  C4Expr.frame ({ w := 6, h := 5, mine0 := 34914432, opp0 := 17313857, next0 := 1143013634, footprint := 54, threats := ⟨3271569600, 41610, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [1, 2, 4, 5], states := #[{ ob := 1073741824, pb := 67108864, nx := 2281767168, tempo := .linear false false, kappa := .nu, exit? := some (.pair 1 2), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 1140916480, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(1, .replyWin 5), (2, .replyWin 5), (4, .replyWin 5), (5, .reply 4 0)] }] })) ({ w := 6, h := 5, mine0 := 34914432, opp0 := 17313857, next0 := 1143013634, footprint := 9, threats := ⟨786435, 87381, 8258, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_27_6x5_second_draws_p84 : Valid goal_rule_27_6x5_second_draws_p84 :=
  typecheck_sound (e := expr_rule_27_6x5_second_draws_p84) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 6x5-second-draws, ROI: 5.85
def goal_rule_28_6x5_second_draws_p98 : Goal :=
  { w := 6, h := 5, mine0 := 2148278275, opp0 := 1073860672, next0 := 4312924292, footprint := 63, threats := ⟨3272356035, 128991, 12483, 99864⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_28_6x5_second_draws_p98 : C4Expr :=
  C4Expr.frame ({ w := 6, h := 5, mine0 := 2148278275, opp0 := 1073860672, next0 := 4312924292, footprint := 43, threats := ⟨3222012099, 4189, 3, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 1, 3, 5], states := #[{ ob := 128, pb := 256, nx := 4296016388, tempo := .linear false false, kappa := .nu, exit? := some (.pair 3 5), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 4296016004, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .replyWin 1), (1, .reply 1 0), (3, .replyWin 1), (5, .replyWin 1)] }] })) ({ w := 6, h := 5, mine0 := 2148278275, opp0 := 1073860672, next0 := 4312924292, footprint := 20, threats := ⟨50343936, 124802, 12480, 99336⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_28_6x5_second_draws_p98 : Valid goal_rule_28_6x5_second_draws_p98 :=
  typecheck_sound (e := expr_rule_28_6x5_second_draws_p98) rfl


-- Family: Frame+Duel(PairSwitchExit), Corpus: 7x4-first-draws, ROI: 5.85
def goal_rule_29_7x4_first_draws_p53 : Goal :=
  { w := 7, h := 4, mine0 := 40128, opp0 := 3145763, next0 := 1111564548, footprint := 127, threats := ⟨1108378657, 507375, 33825, 270600⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_29_7x4_first_draws_p53 : C4Expr :=
  C4Expr.frame ({ w := 7, h := 4, mine0 := 40128, opp0 := 3145763, next0 := 1111564548, footprint := 15, threats := ⟨33825, 169199, 1, 8456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.duel ({ cols := [0, 1, 2, 3], states := #[{ ob := 8192, pb := 4, nx := 65800, tempo := .linear false false, kappa := .nu, exit? := some (.pair 0 1), handoff? := none, moves := [] }, { ob := 0, pb := 0, nx := 73988, tempo := .linear false false, kappa := .nu, exit? := none, handoff? := none, moves := [(0, .winTop), (1, .replyWin 2), (2, .reply 0 0), (3, .replyWin 2)] }] })) ({ w := 7, h := 4, mine0 := 40128, opp0 := 3145763, next0 := 1111564548, footprint := 112, threats := ⟨1108344832, 338176, 33824, 262144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))

theorem rule_29_7x4_first_draws_p53 : Valid goal_rule_29_7x4_first_draws_p53 :=
  typecheck_sound (e := expr_rule_29_7x4_first_draws_p53) rfl


-- Family: Duel(3c+PairSwitchExit), Corpus: 6x5-second-draws, ROI: 5.71
def goal_rule_30_6x5_second_draws_p46_d1 : Goal :=
  { w := 6, h := 5, mine0 := 34340992, opp0 := 16778048, next0 := 1141904385, footprint := 13, threats := ⟨798723, 128991, 12483, 99864⟩, tempo := .linear false false, kappa := .nu }

def expr_rule_30_6x5_second_draws_p46_d1 : C4Expr :=
  C4Expr.duel ({ cols := [0, 2, 3], states := #[{ ob := 0, pb := 0, nx := 1052673, tempo := .linear false false, kappa := .nu, exit? := some (.pair 0 3), handoff? := none, moves := [] }] })

theorem rule_30_6x5_second_draws_p46_d1 : Valid goal_rule_30_6x5_second_draws_p46_d1 :=
  typecheck_sound (e := expr_rule_30_6x5_second_draws_p46_d1) rfl


end LeanC4PL.Exports.DiscoveredRules
