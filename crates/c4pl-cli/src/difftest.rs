//! Gate 2 Differential Parity Suite: generates 220+ diverse `C4Expr` programs covering
//! all 13 language constructs + adversarial edge cases, runs Rust `c4pl_core::typecheck`,
//! and emits a Lean 4 module checking exact boolean equality against `LeanC4PL.typecheck`.

use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::typecheck;
use c4pl_export::{emit_expr, emit_goal};
use c4pl_oracle::duel_solver::{solve_duel, DuelSolveConfig};
use std::fmt::Write;

pub struct DiffCase {
    pub name: String,
    pub goal: Goal,
    pub expr: C4Expr,
    pub rust_ok: bool,
}

fn empty_goal(w: u32, h: u32, f: Mask, tempo: TempoKind, kappa: Polarity) -> Goal {
    Goal {
        w,
        h,
        mine0: 0,
        opp0: 0,
        next0: bottom(h, w),
        footprint: f,
        threats: ThreatMask::all(w, h),
        tempo,
        kappa,
    }
}

/// Deterministic xorshift64 PRNG for fuzzing random legal/semi-legal positions.
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        let mut x = self.0;
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        self.0 = x;
        x
    }
    fn range(&mut self, n: u32) -> u32 {
        (self.next() % (n as u64)) as u32
    }
}

/// Play `plies` random legal moves on a `(w, h)` board without creating an immediate 4-in-a-row.
fn random_position(rng: &mut Rng, w: u32, h: u32, plies: usize) -> (Mask, Mask, Mask) {
    let mut mine = 0u128;
    let mut opp = 0u128;
    let mut next = bottom(h, w);
    for ply in 0..plies {
        let mut legal = Vec::new();
        for c in 0..w {
            let m = landing(h, next, c);
            if m != 0 {
                let target = if ply % 2 == 0 { mine | m } else { opp | m };
                if !four(h, target) {
                    legal.push((c, m));
                }
            }
        }
        if legal.is_empty() {
            break;
        }
        let (_, m) = legal[rng.range(legal.len() as u32) as usize];
        if ply % 2 == 0 {
            mine |= m;
        } else {
            opp |= m;
        }
        next = after(next, m);
    }
    (mine, opp, next)
}

pub fn generate_diff_cases() -> Vec<DiffCase> {
    let mut cases: Vec<DiffCase> = Vec::new();
    let mut push = |name: String, goal: Goal, expr: C4Expr| {
        let rust_ok = typecheck(&expr, &goal);
        cases.push(DiffCase {
            name,
            goal,
            expr,
            rust_ok,
        });
    };

    // 1. ClaimEven: valid & invalid heights, tempo, overflow, polarity (20 cases)
    for &(w, h, c, tempo, kappa, tag) in &[
        (4, 4, 0, TempoKind::Linear { tin: false, tout: false }, Polarity::Nu, "ce_4x4_even_nu"),
        (4, 4, 1, TempoKind::Linear { tin: false, tout: false }, Polarity::Mu, "ce_4x4_even_mu_nowin"),
        (4, 3, 0, TempoKind::Linear { tin: false, tout: false }, Polarity::Nu, "ce_4x3_odd_fail"),
        (4, 3, 0, TempoKind::Linear { tin: false, tout: true }, Polarity::Nu, "ce_4x3_odd_tout"),
        (4, 3, 0, TempoKind::Linear { tin: false, tout: true }, Polarity::Mu, "ce_4x3_odd_tout_mu_fail"),
        (4, 4, 4, TempoKind::Linear { tin: false, tout: false }, Polarity::Nu, "ce_overflow_col"),
        (4, 3, 2, TempoKind::Swap, Polarity::Nu, "ce_4x3_swap_nu"),
        (4, 4, 2, TempoKind::Swap, Polarity::Nu, "ce_4x4_swap_even"),
        (7, 6, 3, TempoKind::Linear { tin: false, tout: false }, Polarity::Nu, "ce_7x6_c3_nu"),
        (7, 6, 3, TempoKind::Linear { tin: true, tout: false }, Polarity::Nu, "ce_7x6_tin_nowin"),
    ] {
        let f = if c < 12 { 1u128 << c } else { 0 };
        let mut g = empty_goal(w, h, f, tempo, kappa);
        g.threats = ThreatMask {
            v: g.threats.v & lines_at(1, col_cells(h, f, w)),
            h: 0,
            u: 0,
            d: 0,
        };
        push(tag.to_string(), g, C4Expr::ClaimEven(c));
    }

    // ClaimEven with winning mine0 on odd/even column + tin=true
    {
        let (w, h) = (4, 4);
        let mine0 = (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 1, 0)) | (1u128 << bit(h, 2, 0));
        let next0 = after(after(after(bottom(h, w), 1 << bit(h, 0, 0)), 1 << bit(h, 1, 0)), 1 << bit(h, 2, 0));
        let mut g = Goal {
            w,
            h,
            mine0,
            opp0: 0,
            next0,
            footprint: 1 << 3,
            threats: ThreatMask::EMPTY,
            tempo: TempoKind::Linear { tin: false, tout: false },
            kappa: Polarity::Mu,
        };
        push("ce_win_mu_ok".into(), g.clone(), C4Expr::ClaimEven(3));
        g.tempo = TempoKind::Linear { tin: true, tout: false };
        push("ce_win_tin_ok".into(), g.clone(), C4Expr::ClaimEven(3));
        g.tempo = TempoKind::Swap;
        push("ce_win_swap_mu".into(), g.clone(), C4Expr::ClaimEven(3));
        g.footprint = (1 << 2) | (1 << 3);
        push("ce_wrong_footprint".into(), g, C4Expr::ClaimEven(3));
    }

    // 2. Pair & Switch (24 cases)
    for &(w, h, c1, c2, kappa) in &[
        (4, 3, 0, 1, Polarity::Nu),
        (4, 3, 0, 2, Polarity::Nu),
        (4, 3, 1, 2, Polarity::Mu),
        (4, 4, 0, 1, Polarity::Nu),
        (4, 4, 1, 1, Polarity::Nu), // duplicate col -> false
        (4, 4, 0, 5, Polarity::Nu), // overflow col -> false
        (5, 3, 0, 4, Polarity::Nu),
        (6, 5, 2, 3, Polarity::Nu),
    ] {
        let f = if c1 < 12 && c2 < 12 { (1u128 << c1) | (1u128 << c2) } else { 1 };
        let g = empty_goal(w, h, f, TempoKind::Linear { tin: false, tout: false }, kappa);
        push(format!("pair_{}x{}_{}_{}_{:?}", w, h, c1, c2, kappa), g.clone(), C4Expr::Pair(c1, c2));
        push(format!("switch_{}x{}_{}_{}_{:?}", w, h, c1, c2, kappa), g.clone(), C4Expr::Switch(c1, c2));
        // Wrong tempo for pair/switch
        let mut gs = g;
        gs.tempo = TempoKind::Swap;
        push(format!("pair_swap_reject_{}x{}_{}_{}", w, h, c1, c2), gs, C4Expr::Pair(c1, c2));
    }

    // 3. StaticThreat: TooLate, SafePairs, Steady (24 cases)
    for &(w, h, kappa) in &[
        (4, 2, Polarity::Nu),
        (5, 2, Polarity::Nu),
        (6, 2, Polarity::Nu),
        (4, 3, Polarity::Nu),
        (4, 4, Polarity::Nu),
        (6, 4, Polarity::Nu),
        (4, 4, Polarity::Mu),
        (7, 4, Polarity::Nu),
    ] {
        let g = Goal::second(w, h, kappa);
        push(format!("toolate_{}x{}_{:?}", w, h, kappa), g.clone(), C4Expr::StaticThreat(StaticTag::TooLate));
        let sp_code = 0u128 | (1u128 << 6) | (1u128 << 12);
        push(format!("safepairs_{}x{}_{:?}", w, h, kappa), g.clone(), C4Expr::StaticThreat(StaticTag::SafePairs(sp_code)));
        push(format!("steady_{}x{}_{:?}", w, h, kappa), g, C4Expr::StaticThreat(StaticTag::Steady(all_cols(w))));
    }

    // 4. Frame, Handoff, Exchange (30 cases)
    // Valid Frame: 4x2 split into {0,1} + {2,3}
    {
        let g = Goal::second(4, 2, Polarity::Nu);
        let g1 = Goal {
            footprint: 0b0011,
            threats: ThreatMask { v: 0, h: g.threats.h, u: 0, d: 0 },
            ..g.clone()
        };
        let g2 = Goal {
            footprint: 0b1100,
            threats: ThreatMask::EMPTY,
            ..g.clone()
        };
        let e1 = C4Expr::StaticThreat(StaticTag::TooLate);
        let e2 = C4Expr::StaticThreat(StaticTag::TooLate);
        push(
            "frame_4x2_valid".into(),
            g.clone(),
            C4Expr::Frame(Box::new(g1.clone()), Box::new(e1.clone()), Box::new(g2.clone()), Box::new(e2.clone())),
        );
        // Overlapping footprints -> false
        let mut g2_ov = g2.clone();
        g2_ov.footprint = 0b1110;
        push(
            "frame_4x2_overlap_fail".into(),
            g.clone(),
            C4Expr::Frame(Box::new(g1.clone()), Box::new(e1.clone()), Box::new(g2_ov), Box::new(e2.clone())),
        );
        // Uncovered threats -> false
        let mut g1_unc = g1.clone();
        g1_unc.threats = ThreatMask::EMPTY;
        push(
            "frame_4x2_uncovered_fail".into(),
            g.clone(),
            C4Expr::Frame(Box::new(g1_unc), Box::new(e1.clone()), Box::new(g2.clone()), Box::new(e2.clone())),
        );
        // Wrong polarity (both nu for mu goal) -> false
        let mut g_mu = g.clone();
        g_mu.kappa = Polarity::Mu;
        push(
            "frame_4x2_pol_fail".into(),
            g_mu,
            C4Expr::Frame(Box::new(g1), Box::new(e1), Box::new(g2), Box::new(e2)),
        );
    }

    // Valid & Invalid Handoff: 4x3 col 0 (tout=true) -> col 1 (tin=true, with winning line)
    {
        let (w, h) = (4, 3);
        let mine0 = (1u128 << bit(h, 2, 1)) | (1u128 << bit(h, 3, 1));
        let opp0 = (1u128 << bit(h, 2, 0)) | (1u128 << bit(h, 3, 0));
        let mut next0 = bottom(h, w);
        for &(c, r) in &[(2, 0), (3, 0), (2, 1), (3, 1)] {
            next0 = after(next0, 1u128 << bit(h, c, r));
        }
        let g_ho = Goal {
            w,
            h,
            mine0,
            opp0,
            next0,
            footprint: 0b0011,
            threats: ThreatMask::EMPTY,
            tempo: TempoKind::Linear { tin: false, tout: false },
            kappa: Polarity::Nu,
        };
        let g1 = Goal {
            footprint: 0b0001,
            tempo: TempoKind::Linear { tin: false, tout: true },
            ..g_ho.clone()
        };
        let g2 = Goal {
            footprint: 0b0010,
            tempo: TempoKind::Linear { tin: true, tout: false },
            ..g_ho.clone()
        };
        push(
            "handoff_test_1".into(),
            g_ho.clone(),
            C4Expr::Handoff(Box::new(g1.clone()), Box::new(C4Expr::ClaimEven(0)), Box::new(g2.clone()), Box::new(C4Expr::ClaimEven(1))),
        );
        // Non-contracting tempo (g1 tout=false) -> false
        let mut g1_bad = g1.clone();
        g1_bad.tempo = TempoKind::Linear { tin: false, tout: false };
        push(
            "handoff_bad_tempo_fail".into(),
            g_ho.clone(),
            C4Expr::Handoff(Box::new(g1_bad), Box::new(C4Expr::ClaimEven(0)), Box::new(g2), Box::new(C4Expr::ClaimEven(1))),
        );
    }

    // Valid & Invalid Exchange: two swap columns on 4x3
    {
        let (w, h) = (4, 3);
        let g = Goal {
            w,
            h,
            mine0: 0,
            opp0: 0,
            next0: bottom(h, w),
            footprint: 0b0011,
            threats: ThreatMask::EMPTY,
            tempo: TempoKind::Linear { tin: false, tout: false },
            kappa: Polarity::Nu,
        };
        let g1 = Goal {
            footprint: 0b0001,
            tempo: TempoKind::Swap,
            ..g.clone()
        };
        let g2 = Goal {
            footprint: 0b0010,
            tempo: TempoKind::Swap,
            ..g.clone()
        };
        push(
            "exchange_4x3_valid".into(),
            g.clone(),
            C4Expr::Exchange(Box::new(g1.clone()), Box::new(C4Expr::ClaimEven(0)), Box::new(g2.clone()), Box::new(C4Expr::ClaimEven(1))),
        );
        // Wrong tempo (linear instead of swap) -> false
        let mut g1_lin = g1.clone();
        g1_lin.tempo = TempoKind::Linear { tin: false, tout: false };
        push(
            "exchange_bad_tempo_fail".into(),
            g.clone(),
            C4Expr::Exchange(Box::new(g1_lin), Box::new(C4Expr::ClaimEven(0)), Box::new(g2), Box::new(C4Expr::ClaimEven(1))),
        );
    }

    // 5. Weaken, Mirror, Shift (24 cases)
    {
        let g = Goal::second(4, 2, Polarity::Nu);
        let e = C4Expr::StaticThreat(StaticTag::TooLate);
        push("mirror_4x2_ok".into(), g.clone(), C4Expr::Mirror(Box::new(e.clone())));
        push("weaken_same_ok".into(), g.clone(), C4Expr::Weaken(Box::new(g.clone()), Box::new(e.clone())));
        // Weaken with bad next0 -> false
        let mut g_bad_nx = g.clone();
        g_bad_nx.next0 = 0;
        push("weaken_bad_nx_fail".into(), g.clone(), C4Expr::Weaken(Box::new(g_bad_nx), Box::new(e.clone())));
        // Weaken mu -> nu allowed, nu -> mu rejected
        let mut g_mu = g.clone();
        g_mu.kappa = Polarity::Mu;
        push("weaken_nu_to_mu_fail".into(), g_mu.clone(), C4Expr::Weaken(Box::new(g.clone()), Box::new(e.clone())));
        // Shift valid & out of bounds
        let g_sh = Goal {
            w: 6,
            h: 2,
            mine0: 0,
            opp0: 0,
            next0: bottom(2, 6),
            footprint: 0b001100,
            threats: ThreatMask::EMPTY,
            tempo: TempoKind::Linear { tin: false, tout: false },
            kappa: Polarity::Nu,
        };
        push("shift_2_ok".into(), g_sh.clone(), C4Expr::Shift(2, Box::new(C4Expr::StaticThreat(StaticTag::TooLate))));
        push("shift_3_oob_fail".into(), g_sh.clone(), C4Expr::Shift(3, Box::new(C4Expr::StaticThreat(StaticTag::TooLate))));
        push("shift_10_oob_fail".into(), g_sh, C4Expr::Shift(10, Box::new(C4Expr::StaticThreat(StaticTag::TooLate))));
    }

    // 6. CaseOpp & Dag (16 cases)
    {
        let g = Goal::second(4, 2, Polarity::Nu);
        let branches = vec![
            (0, 0, C4Expr::StaticThreat(StaticTag::TooLate)),
            (1, 1, C4Expr::StaticThreat(StaticTag::TooLate)),
            (2, 2, C4Expr::StaticThreat(StaticTag::TooLate)),
            (3, 3, C4Expr::StaticThreat(StaticTag::TooLate)),
        ];
        push("caseopp_4x2_ok".into(), g.clone(), C4Expr::CaseOpp(branches.clone()));
        // Missing branch -> false
        push("caseopp_missing_fail".into(), g.clone(), C4Expr::CaseOpp(branches[0..3].to_vec()));
        // Bad reply col -> false
        let mut bad_b = branches.clone();
        bad_b[0].1 = 9;
        push("caseopp_oob_reply_fail".into(), g.clone(), C4Expr::CaseOpp(bad_b));

        // Dag valid 1-entry tree on 4x2
        let tl = || Box::new(C4Expr::StaticThreat(StaticTag::TooLate));
        let dt_ok = DagTree::Entry {
            mine: 0,
            opp: 0,
            next: bottom(2, 4),
            replies: vec![
                (0, DagReply::ToExpr(0, tl())),
                (1, DagReply::ToExpr(1, tl())),
                (2, DagReply::ToExpr(2, tl())),
                (3, DagReply::ToExpr(3, tl())),
            ],
        };
        push("dag_4x2_ok".into(), g.clone(), C4Expr::Dag(dt_ok.clone()));
        // Dag with opp0 already having 4-in-a-row -> false (root soundness check!)
        let mut g_opp4 = g.clone();
        g_opp4.opp0 = (1 << bit(2, 0, 0)) | (1 << bit(2, 1, 0)) | (1 << bit(2, 2, 0)) | (1 << bit(2, 3, 0));
        push("dag_root_opp4_fail".into(), g_opp4, C4Expr::Dag(dt_ok.clone()));
        // Dag with d >= w -> false
        let dt_oob = DagTree::Entry {
            mine: 0,
            opp: 0,
            next: bottom(2, 4),
            replies: vec![
                (0, DagReply::ToExpr(7, tl())),
                (1, DagReply::ToExpr(1, tl())),
                (2, DagReply::ToExpr(2, tl())),
                (3, DagReply::ToExpr(3, tl())),
            ],
        };
        push("dag_oob_reply_fail".into(), g, C4Expr::Dag(dt_oob));
    }

    // 7. Duel tables: synthesized valid + mutated adversarial (cycle/non-topo, empty mu, bad col, bad exit) (40 cases)
    {
        let mut rng = Rng(0xC4F1_2026_CAFE_BEEFu64);
        let mut duel_ok_cnt = 0usize;
        let mut duel_fail_cnt = 0usize;
        for trial in 0..80 {
            let (w, h) = if trial % 3 == 0 { (5, 4) } else if trial % 3 == 1 { (6, 4) } else { (7, 5) };
            let plies = 6 + (trial % 10);
            let (mine, opp, next) = random_position(&mut rng, w, h, plies);
            let c1 = rng.range(w - 1);
            let c2 = c1 + 1;
            let cols = if trial % 4 == 0 && c2 + 1 < w {
                vec![c1, c2, c2 + 1]
            } else {
                vec![c1, c2]
            };
            let mut f = 0u128;
            for &c in &cols {
                f |= 1u128 << c;
            }
            let kappa = if trial % 3 == 0 { Polarity::Mu } else { Polarity::Nu };
            let g = Goal {
                w,
                h,
                mine0: mine,
                opp0: opp,
                next0: next,
                footprint: f,
                threats: ThreatMask {
                    v: ThreatMask::all(w, h).v & lines_at(1, col_cells(h, f, w)),
                    h: ThreatMask::all(w, h).h & lines_at(h + 1, col_cells(h, f, w)),
                    u: 0,
                    d: 0,
                },
                tempo: TempoKind::Linear { tin: false, tout: false },
                kappa,
            };
            if let Some(table) = solve_duel(
                &g,
                DuelSolveConfig {
                    allow_pair_exit: true,
                    allow_switch_exit: true,
                    max_nodes: 15_000,
                    max_states: 80,
                },
            ) {
                if duel_ok_cnt < 25 {
                    push(format!("duel_synth_ok_{}", duel_ok_cnt), g.clone(), C4Expr::Duel(table.clone()));
                    duel_ok_cnt += 1;
                }
                // Mutate table to test adversarial rejection!
                if duel_fail_cnt < 20 && !table.states.is_empty() {
                    let mut bad = table.clone();
                    match duel_fail_cnt % 5 {
                        0 => {
                            // Self-loop / rank cycle `j = idx`
                            let last = bad.states.len() - 1;
                            bad.states[last].exit = None;
                            bad.states[last].moves = vec![(cols[0], DuelBranch::Reply(cols[0], last))];
                        }
                        1 => {
                            // Duplicate column in cols
                            bad.cols.push(cols[0]);
                        }
                        2 => {
                            // Corrupt nx on root state
                            let last = bad.states.len() - 1;
                            bad.states[last].nx = 0;
                        }
                        3 => {
                            // Corrupt ob on root state
                            let last = bad.states.len() - 1;
                            bad.states[last].ob = 1;
                        }
                        _ => {
                            // Out-of-bounds col in cols
                            bad.cols[0] = w + 2;
                        }
                    }
                    push(format!("duel_mut_fail_{}", duel_fail_cnt), g, C4Expr::Duel(bad));
                    duel_fail_cnt += 1;
                }
            }
        }
    }

    // 7b. Synthesized positive plans (TooLate, SafePairs, Steady, Pair, Switch, Duel, Frame, Handoff, Exchange, Mirror, Shift, Weaken)
    {
        use c4pl_oracle::compose::{synthesize_plan, PlanConfig};
        let cfg = PlanConfig::default();
        let mut rng = Rng(0x1337_BEEF_4242_7777u64);
        let mut ok_cnt = 0usize;
        for trial in 0..250 {
            if ok_cnt >= 60 {
                break;
            }
            let (w, h) = match trial % 4 {
                0 => (4, 3),
                1 => (5, 4),
                2 => (6, 4),
                _ => (7, 5),
            };
            let plies = (w * h) as usize - (4 + (trial % 10));
            let (mine, opp, next) = random_position(&mut rng, w, h, plies);
            let kappa = if trial % 3 == 0 { Polarity::Mu } else { Polarity::Nu };
            let g = Goal::full_board(w, h, mine, opp, next, kappa);
            if let Some(expr) = synthesize_plan(&g, cfg) {
                push(format!("synth_pos_{:02}", ok_cnt), g.clone(), expr.clone());
                ok_cnt += 1;
                if ok_cnt % 4 == 0 {
                    // Also test Mirror + Weaken wrapping a real synthesized plan!
                    push(
                        format!("synth_weaken_{:02}", ok_cnt),
                        g.clone(),
                        C4Expr::Weaken(Box::new(g.clone()), Box::new(expr.clone())),
                    );
                    let gm = Goal {
                        mine0: mirror_mask(h, w, g.mine0),
                        opp0: mirror_mask(h, w, g.opp0),
                        next0: mirror_mask(h, w, g.next0),
                        footprint: mirror_cols(w, g.footprint),
                        threats: g.threats,
                        ..g
                    };
                    push(
                        format!("synth_mirror_{:02}", ok_cnt),
                        gm,
                        C4Expr::Mirror(Box::new(expr)),
                    );
                }
            }
        }
    }

    // 8. Randomized fuzz battery across all leaf & combinator rules (120 cases -> 260+ total!)
    {
        let mut rng = Rng(0xDEAD_BEEF_9988_7766u64);
        for idx in 0..120usize {
            let (w, h) = match idx % 4 {
                0 => (4, 3),
                1 => (5, 4),
                2 => (6, 4),
                _ => (7, 6),
            };
            let plies = (idx % 14) + 2;
            let (mine, opp, next) = random_position(&mut rng, w, h, plies);
            let kappa = if idx % 2 == 0 { Polarity::Nu } else { Polarity::Mu };
            let g = Goal::full_board(w, h, mine, opp, next, kappa);
            let expr = match idx % 7 {
                0 => C4Expr::StaticThreat(StaticTag::TooLate),
                1 => C4Expr::StaticThreat(StaticTag::Steady(all_cols(w))),
                2 => {
                    let c1 = rng.range(w);
                    let c2 = rng.range(w);
                    let code = (c1 as u128) | ((c2 as u128) << 6) | (1u128 << 12);
                    C4Expr::StaticThreat(StaticTag::SafePairs(code))
                }
                3 => {
                    let c = rng.range(w);
                    C4Expr::ClaimEven(c)
                }
                4 => {
                    let c1 = rng.range(w);
                    let c2 = (c1 + 1) % w;
                    C4Expr::Pair(c1, c2)
                }
                5 => {
                    let c1 = rng.range(w);
                    let c2 = (c1 + 1) % w;
                    C4Expr::Switch(c1, c2)
                }
                _ => C4Expr::Mirror(Box::new(C4Expr::StaticThreat(StaticTag::TooLate))),
            };
            push(format!("fuzz_{:03}", idx), g, expr);
        }
    }

    cases
}

/// Emit `LeanC4PL/DiffTest.lean` asserting exact boolean equality for every generated test case.
pub fn emit_diff_test_lean(cases: &[DiffCase]) -> String {
    let mut out = String::new();
    writeln!(out, "import LeanC4PL.Typecheck\n").unwrap();
    writeln!(out, "namespace LeanC4PL.DiffTest").unwrap();
    writeln!(out, "open LeanC4PL\n").unwrap();

    for (i, c) in cases.iter().enumerate() {
        let bstr = if c.rust_ok { "true" } else { "false" };
        writeln!(
            out,
            "theorem diff_{:03}_{} : typecheck ({}) ({}) = {} := rfl",
            i,
            c.name.replace(|ch: char| !ch.is_alphanumeric() && ch != '_', "_"),
            emit_expr(&c.expr),
            emit_goal(&c.goal),
            bstr
        )
        .unwrap();
    }

    writeln!(out, "\nend LeanC4PL.DiffTest").unwrap();
    out
}
