//! Track A decompilation, CEGAR state quotienting, canonicalization (modulo shift/mirror),
//! and ROI benchmarking of `C4Lang` discovered rules against `slean-connect4`'s `Groups(SIZE=300)` baseline.

use crate::strategy::parse_strategy_tokens;
use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::*;
use c4pl_oracle::compose::{synthesize_plan, PlanConfig};
use c4pl_oracle::duel_solver::{solve_duel, DuelSolveConfig};
use std::collections::{HashMap, HashSet};

#[derive(Clone, Debug)]
pub struct DiscoveredRule {
    pub id: String,
    pub rule_family: String,
    pub board_name: String,
    pub goal: Goal,
    pub expr: C4Expr,
    pub baseline_settled: bool,
    pub baseline_states: Option<usize>,
    pub c4pl_states: usize,
    pub est_kernel_ops: usize,
    pub roi: f64,
    pub canonical_key: String,
    pub hits: usize,
}

#[derive(Clone, Debug, Default)]
pub struct CorpusStats {
    pub board_name: String,
    pub w: u32,
    pub h: u32,
    pub total_positions: usize,
    pub baseline_settled: usize,
    pub c4pl_settled: usize,
    pub newly_settled: usize,
    pub baseline_unsettled_pct_solved: f64,
    pub shared_settled_count: usize,
    pub baseline_total_states_shared: usize,
    pub c4pl_total_states_shared: usize,
    pub baseline_total_ops_shared: usize,
    pub c4pl_total_ops_shared: usize,
    pub breakdown_by_family: HashMap<String, usize>,
}

#[derive(Clone, Debug)]
pub struct MiningSummary {
    pub total_positions: usize,
    pub total_baseline_settled: usize,
    pub total_c4pl_settled: usize,
    pub total_newly_settled: usize,
    pub pct_unsettled_newly_settled: f64,
    pub mean_witness_reduction_ratio: f64,
    pub mean_kernel_ops_ratio: f64,
    pub unique_canonical_rules: usize,
}

#[derive(Clone, Debug)]
pub struct MiningReport {
    pub corpora: Vec<CorpusStats>,
    pub top_rules: Vec<DiscoveredRule>,
    pub summary: MiningSummary,
}

/// Estimate Lean kernel check cost (abstract op count proportional to `typecheck` reductions).
pub fn estimate_kernel_ops(e: &C4Expr) -> usize {
    match e {
        C4Expr::ClaimEven(_) => 15,
        C4Expr::Pair(_, _) => 45,
        C4Expr::Switch(_, _) => 75,
        C4Expr::StaticThreat(StaticTag::TooLate) => 20,
        C4Expr::StaticThreat(StaticTag::SafePairs(_)) => 55,
        C4Expr::StaticThreat(StaticTag::Steady(_)) => 40,
        C4Expr::Duel(t) => {
            let mut ops = 25;
            for st in &t.states {
                ops += match st.exit {
                    Some(DuelExit::Win) => 8,
                    Some(DuelExit::OnTop) => 25,
                    Some(DuelExit::Pair(_, _)) => 45,
                    Some(DuelExit::Switch(_, _)) => 70,
                    None => 18 + 12 * st.moves.len(),
                };
            }
            ops
        }
        C4Expr::Frame(_, e1, _, e2)
        | C4Expr::Handoff(_, e1, _, e2)
        | C4Expr::Exchange(_, e1, _, e2) => 15 + estimate_kernel_ops(e1) + estimate_kernel_ops(e2),
        C4Expr::CaseOpp(bs) => 10 + bs.iter().map(|(_, _, s)| estimate_kernel_ops(s)).sum::<usize>(),
        C4Expr::Dag(t) => 20 * t.entry_count(),
        C4Expr::Weaken(_, s) | C4Expr::Mirror(s) | C4Expr::Shift(_, s) => 10 + estimate_kernel_ops(s),
    }
}

/// Count effective witness size (states/leaves) of a `C4Expr`.
pub fn witness_size(e: &C4Expr) -> usize {
    match e {
        C4Expr::Duel(t) => t.states.len().max(1),
        C4Expr::Frame(_, e1, _, e2)
        | C4Expr::Handoff(_, e1, _, e2)
        | C4Expr::Exchange(_, e1, _, e2) => witness_size(e1) + witness_size(e2),
        C4Expr::Weaken(_, s) | C4Expr::Mirror(s) | C4Expr::Shift(_, s) => witness_size(s),
        C4Expr::CaseOpp(bs) => bs.iter().map(|(_, _, s)| witness_size(s)).sum::<usize>().max(1),
        C4Expr::Dag(t) => t.entry_count(),
        _ => 1,
    }
}

/// Classify a synthesized `C4Expr` into a human-readable PL rule family.
pub fn classify_expr(e: &C4Expr) -> String {
    match e {
        C4Expr::StaticThreat(StaticTag::TooLate) => "StaticThreat.TooLate".into(),
        C4Expr::StaticThreat(StaticTag::SafePairs(_)) => "StaticThreat.SafePairs".into(),
        C4Expr::StaticThreat(StaticTag::Steady(_)) => "StaticThreat.Steady".into(),
        C4Expr::ClaimEven(_) => "ClaimEven".into(),
        C4Expr::Pair(_, _) => "Pair".into(),
        C4Expr::Switch(_, _) => "Switch".into(),
        C4Expr::Duel(t) => {
            let has_ps = t
                .states
                .iter()
                .any(|s| matches!(s.exit, Some(DuelExit::Pair(_, _)) | Some(DuelExit::Switch(_, _))));
            let has_swap = t.states.iter().any(|s| s.tempo == TempoKind::Swap);
            let ncols = t.cols.len();
            if has_ps {
                format!("Duel({}c+PairSwitchExit)", ncols)
            } else if has_swap {
                format!("Duel({}c+SwapTempo)", ncols)
            } else {
                format!("Duel({}c)", ncols)
            }
        }
        C4Expr::Handoff(_, _, _, _) => "Handoff(OddSpill->Receive)".into(),
        C4Expr::Exchange(_, _, _, _) => "Exchange(SwapTempo)".into(),
        C4Expr::Frame(_, e1, _, e2) => {
            let c1 = classify_expr(e1);
            let c2 = classify_expr(e2);
            if c1.contains("Duel") || c2.contains("Duel") {
                if c1.contains("PairSwitchExit") || c2.contains("PairSwitchExit") {
                    "Frame+Duel(PairSwitchExit)".into()
                } else if c1.contains("4c") || c2.contains("4c") {
                    "Frame+Duel(4c)".into()
                } else {
                    "Frame+Duel".into()
                }
            } else if c1.contains("Handoff") || c2.contains("Handoff") {
                "Frame+Handoff".into()
            } else if c1.contains("Exchange") || c2.contains("Exchange") {
                "Frame+Exchange".into()
            } else if c1 == "Pair" || c2 == "Pair" {
                "Frame+Pair".into()
            } else if c1 == "Switch" || c2 == "Switch" {
                "Frame+Switch".into()
            } else {
                format!("Frame({}+{})", c1, c2)
            }
        }
        C4Expr::Weaken(_, s) => classify_expr(s),
        C4Expr::Mirror(s) => format!("Mirror({})", classify_expr(s)),
        C4Expr::Shift(_, s) => format!("Shift({})", classify_expr(s)),
        C4Expr::CaseOpp(_) => "CaseOpp".into(),
        C4Expr::Dag(_) => "Dag".into(),
    }
}

/// CEGAR state-quotienting / exit-upgrading pass for `DuelTable` using `check_duel_detailed`:
/// For each non-exit state (from topologically highest down), try replacing its entire subtree
/// with a direct `DuelExit::{OnTop, Pair, Switch}` and pruning unreachable states.
/// If `check_duel_detailed` rejects with a `DuelCounterexample`, revert that state and continue!
pub fn cegar_minimize_duel(g: &Goal, table: &DuelTable) -> DuelTable {
    let mut best = table.clone();
    if best.states.len() <= 2 {
        return best;
    }

    // Try upgrading non-exit states to compact exits (OnTop / Pair / Switch)
    let mut candidate_exits = vec![DuelExit::OnTop];
    for i in 0..best.cols.len() {
        for j in (i + 1)..best.cols.len() {
            candidate_exits.push(DuelExit::Pair(best.cols[i], best.cols[j]));
            candidate_exits.push(DuelExit::Switch(best.cols[i], best.cols[j]));
        }
    }

    let mut idx = best.states.len();
    while idx > 0 {
        idx -= 1;
        if idx >= best.states.len() || best.states[idx].exit.is_some() {
            continue;
        }
        for &ex in &candidate_exits {
            let mut trial = best.clone();
            trial.states[idx].exit = Some(ex);
            trial.states[idx].moves.clear();
            trial.states[idx].handoff = None;
            let compacted = compact_duel_table(&trial);
            if compacted.states.len() < best.states.len()
                && check_duel_detailed(&compacted, g).is_ok()
            {
                best = compacted;
                idx = best.states.len();
                break;
            }
        }
    }
    best
}

/// Reachability-compact a `DuelTable` from its root (last state), preserving topological order `j < idx`.
fn compact_duel_table(t: &DuelTable) -> DuelTable {
    let n = t.states.len();
    if n == 0 {
        return t.clone();
    }
    let mut reach = vec![false; n];
    reach[n - 1] = true;
    for i in (0..n).rev() {
        if !reach[i] {
            continue;
        }
        let st = &t.states[i];
        if st.exit.is_some() {
            continue;
        }
        if let Some((_, Some(j))) = st.handoff {
            if j < i {
                reach[j] = true;
            }
        }
        for (_, br) in &st.moves {
            match *br {
                DuelBranch::Reply(_, j) | DuelBranch::Spill(j) if j < i => {
                    reach[j] = true;
                }
                _ => {}
            }
        }
    }
    let mut remap = vec![0usize; n];
    let mut new_states = Vec::new();
    for i in 0..n {
        if reach[i] {
            remap[i] = new_states.len();
            let mut st = t.states[i].clone();
            if let Some((d, Some(j))) = st.handoff {
                st.handoff = Some((d, Some(remap[j])));
            }
            for (_, br) in &mut st.moves {
                match br {
                    DuelBranch::Reply(_, j) | DuelBranch::Spill(j) => *j = remap[*j],
                    _ => {}
                }
            }
            new_states.push(st);
        }
    }
    DuelTable {
        cols: t.cols.clone(),
        states: new_states,
    }
}

/// Apply CEGAR minimization recursively inside any `C4Expr`.
pub fn cegar_minimize_expr(g: &Goal, e: &C4Expr) -> C4Expr {
    match e {
        C4Expr::Duel(t) => {
            let mt = cegar_minimize_duel(g, t);
            let me = C4Expr::Duel(mt);
            if typecheck(&me, g) {
                me
            } else {
                e.clone()
            }
        }
        C4Expr::Frame(g1, e1, g2, e2) => {
            let me1 = cegar_minimize_expr(g1, e1);
            let me2 = cegar_minimize_expr(g2, e2);
            let res = C4Expr::Frame(g1.clone(), Box::new(me1), g2.clone(), Box::new(me2));
            if typecheck(&res, g) { res } else { e.clone() }
        }
        C4Expr::Handoff(g1, e1, g2, e2) => {
            let me1 = cegar_minimize_expr(g1, e1);
            let me2 = cegar_minimize_expr(g2, e2);
            let res = C4Expr::Handoff(g1.clone(), Box::new(me1), g2.clone(), Box::new(me2));
            if typecheck(&res, g) { res } else { e.clone() }
        }
        C4Expr::Exchange(g1, e1, g2, e2) => {
            let me1 = cegar_minimize_expr(g1, e1);
            let me2 = cegar_minimize_expr(g2, e2);
            let res = C4Expr::Exchange(g1.clone(), Box::new(me1), g2.clone(), Box::new(me2));
            if typecheck(&res, g) { res } else { e.clone() }
        }
        C4Expr::Weaken(gi, s) => {
            let ms = cegar_minimize_expr(gi, s);
            let res = C4Expr::Weaken(gi.clone(), Box::new(ms));
            if typecheck(&res, g) { res } else { e.clone() }
        }
        _ => e.clone(),
    }
}

/// Canonical signature of a local rule modulo column shift and horizontal reflection.
fn canonical_rule_key(g: &Goal, e: &C4Expr) -> String {
    let fam = classify_expr(e);
    let mut active_heights: Vec<u32> = Vec::new();
    for c in 0..g.w {
        if ((g.footprint >> c) & 1) != 0 {
            let m = landing(g.h, g.next0, c);
            let r = if m == 0 { g.h } else { log2(m) % (g.h + 1) };
            active_heights.push(g.h - r);
        }
    }
    let mut rev = active_heights.clone();
    rev.reverse();
    let norm = if active_heights <= rev {
        active_heights
    } else {
        rev
    };
    format!(
        "{}|h={}|k={:?}|t={:?}|rem={:?}",
        fam, g.h, g.kappa, g.tempo, norm
    )
}

/// Extract a deterministic sample of midgame positions from a `slean-connect4` strategy file.
pub fn extract_midgame_positions(
    w: u32,
    h: u32,
    has_opening: bool,
    kappa: Polarity,
    text: &str,
    max_positions: usize,
) -> Result<Vec<Goal>, String> {
    let parsed = parse_strategy_tokens(text, has_opening)?;
    let root = match parsed.open_col {
        Some(c) => Goal::first(w, h, c, kappa),
        None => Goal::second(w, h, kappa),
    };
    let board = rows(h, h, w);
    let mut positions: Vec<Goal> = Vec::new();
    let mut seen: HashSet<Mask> = HashSet::new();
    let mut level: Vec<(Mask, Mask, Mask)> = vec![(root.mine0, root.opp0, root.next0)];
    seen.insert(root.mine0 + root.next0);

    let mut tok_idx = 0usize;
    while !level.is_empty() && positions.len() < max_positions * 4 {
        let mut next_level = Vec::new();
        for (mine, opp, next) in level {
            let empties_cnt = {
                let mut e = 0u32;
                for c in 0..w {
                    let m = landing(h, next, c);
                    if m != 0 {
                        e += h - (log2(m) % (h + 1));
                    }
                }
                e
            };
            // Focus on real midgame/endgame positions (6..=26 empty cells remaining)
            if (4..=26).contains(&empties_cnt) {
                positions.push(Goal::full_board(w, h, mine, opp, next, kappa));
            }
            let wins = winning(h, mine) & board;
            for c in 0..w {
                let m = landing(h, next, c);
                if m == 0 || (wins & after(next, m)) != 0 {
                    continue;
                }
                if tok_idx >= parsed.tokens.len() {
                    break;
                }
                let tok = &parsed.tokens[tok_idx];
                tok_idx += 1;
                let d = tok.col;
                let opp1 = opp | m;
                let next1 = after(next, m);
                let r = landing(h, next1, d);
                if r == 0 {
                    continue;
                }
                let mine2 = mine | r;
                let next2 = after(next1, r);

                // Also collect explicitly plan-annotated leaves!
                if !matches!(tok.plan, crate::strategy::ParsedPlan::Normal) {
                    positions.push(Goal::full_board(w, h, mine2, opp1, next2, kappa));
                    continue;
                }
                let g2 = Goal::full_board(w, h, mine2, opp1, next2, kappa);
                if crate::strategy::slean_settled_exact(&g2) != crate::strategy::SleanSettled::No {
                    continue;
                }
                let k = mine2 + next2;
                let mk = mirror_mask(h, w, mine2) + mirror_mask(h, w, next2);
                if !seen.contains(&k) && !seen.contains(&mk) {
                    seen.insert(k);
                    next_level.push((mine2, opp1, next2));
                }
            }
        }
        level = next_level;
    }

    // Deterministically stride-sample down to `max_positions`
    if positions.len() > max_positions {
        let step = positions.len() as f64 / max_positions as f64;
        let mut sampled = Vec::with_capacity(max_positions);
        for i in 0..max_positions {
            sampled.push(positions[(i as f64 * step) as usize].clone());
        }
        Ok(sampled)
    } else {
        Ok(positions)
    }
}

/// Extract local 2–4 column duel subproblems directly from midgame whole-board positions
/// (specifically testing odd-parity groups, 3–4 column clusters, and tempo-exchange pairs
/// where `slean-connect4`'s `Groups(SIZE=300)` fails or blows up!).
fn extract_local_duel_goals(pos: &Goal) -> Vec<(Goal, Vec<u32>)> {
    let mut out = Vec::new();
    let mut active = Vec::new();
    for c in 0..pos.w {
        let m = landing(pos.h, pos.next0, c);
        if m != 0 {
            let rem = pos.h - (log2(m) % (pos.h + 1));
            if rem >= 2 {
                active.push(c);
            }
        }
    }
    if active.len() < 2 {
        return out;
    }
    // Pick up to 2 contiguous 2-col or 3-col clusters with non-trivial opponent threats
    for win_sz in [2usize, 3] {
        if active.len() >= win_sz {
            let cols = active[0..win_sz].to_vec();
            let mut f: Mask = 0;
            for &c in &cols {
                f |= 1u128 << c;
            }
            let cells = col_cells(pos.h, f, pos.w);
            let g_local = Goal {
                footprint: f,
                threats: ThreatMask {
                    v: pos.threats.v & lines_at(1, cells),
                    h: pos.threats.h & lines_at(pos.h + 1, cells),
                    u: pos.threats.u & lines_at(pos.h + 2, cells),
                    d: pos.threats.d & lines_at(pos.h, cells),
                },
                ..*pos
            };
            if g_local.threats != ThreatMask::EMPTY {
                out.push((g_local, cols));
            }
        }
    }
    out
}

/// Run Gate 3 automated rule discovery, CEGAR state quotienting, and ROI benchmarking across
/// a list of `(board_name, w, h, has_opening, kappa, strategy_text)` corpora!
pub fn discover_and_benchmark(
    corpora_specs: &[(&str, u32, u32, bool, Polarity, &str)],
    max_per_corpus: usize,
) -> Result<MiningReport, String> {
    // Baseline: `slean-connect4` `Groups(SIZE=300)` — 2-3 cols, onTop/win exits ONLY, no handoff/exchange/swap.
    let baseline_duel_cfg = DuelSolveConfig {
        allow_pair_exit: false,
        allow_switch_exit: false,
        max_nodes: 20_000,
        max_states: 300,
    };
    let baseline_cfg = PlanConfig {
        try_steady: true,
        try_safe_pairs: true,
        try_pair_switch: true,
        try_duel_groups: true,
        try_handoff_exchange: false,
        max_duel_cols: 3,
        duel_cfg: baseline_duel_cfg,
    };

    // Full C4Lang discovery config: 2-4 cols, Pair/Switch exits inside Duel, Handoff, Exchange, CEGAR minimization!
    let c4pl_duel_cfg = DuelSolveConfig {
        allow_pair_exit: true,
        allow_switch_exit: true,
        max_nodes: 40_000,
        max_states: 600,
    };
    let c4pl_cfg = PlanConfig {
        try_steady: true,
        try_safe_pairs: true,
        try_pair_switch: true,
        try_duel_groups: true,
        try_handoff_exchange: true,
        max_duel_cols: 4,
        duel_cfg: c4pl_duel_cfg,
    };

    let mut all_corpora = Vec::new();
    let mut canonical_rules: HashMap<String, DiscoveredRule> = HashMap::new();

    let mut total_pos = 0usize;
    let mut total_base_set = 0usize;
    let mut total_c4pl_set = 0usize;
    let mut total_new_set = 0usize;
    let mut total_base_states_shared = 0usize;
    let mut total_c4pl_states_shared = 0usize;
    let mut total_base_ops_shared = 0usize;
    let mut total_c4pl_ops_shared = 0usize;

    for &(name, w, h, has_open, kappa, text) in corpora_specs {
        let positions = extract_midgame_positions(w, h, has_open, kappa, text, max_per_corpus)?;
        let mut cstat = CorpusStats {
            board_name: name.to_string(),
            w,
            h,
            ..Default::default()
        };

        for (pi, g) in positions.iter().enumerate() {
            // 1. Whole-board evaluation: baseline vs C4PL
            cstat.total_positions += 1;
            total_pos += 1;

            let base_expr = synthesize_plan(g, baseline_cfg);
            let c4_raw = synthesize_plan(g, c4pl_cfg).map(|e| cegar_minimize_expr(g, &e));
            let c4_expr = match (&base_expr, c4_raw) {
                (Some(be), Some(ce)) => {
                    let be_min = cegar_minimize_expr(g, be);
                    if estimate_kernel_ops(&be_min) < estimate_kernel_ops(&ce) {
                        Some(be_min)
                    } else {
                        Some(ce)
                    }
                }
                (Some(be), None) => Some(cegar_minimize_expr(g, be)),
                (None, ce) => ce,
            };

            if let Some(ref e) = c4_expr {
                debug_assert!(typecheck(e, g), "CEGAR-minimized expr failed typecheck!");
            }

            let base_ok = base_expr.is_some();
            let c4_ok = c4_expr.is_some();
            if base_ok {
                cstat.baseline_settled += 1;
                total_base_set += 1;
            }
            if c4_ok {
                cstat.c4pl_settled += 1;
                total_c4pl_set += 1;
            }
            if !base_ok && c4_ok {
                cstat.newly_settled += 1;
                total_new_set += 1;
            }

            if let (Some(ref be), Some(ref ce)) = (&base_expr, &c4_expr) {
                let bs = witness_size(be);
                let cs = witness_size(ce);
                let bo = estimate_kernel_ops(be);
                let co = estimate_kernel_ops(ce);
                cstat.shared_settled_count += 1;
                cstat.baseline_total_states_shared += bs;
                cstat.c4pl_total_states_shared += cs;
                cstat.baseline_total_ops_shared += bo;
                cstat.c4pl_total_ops_shared += co;
                total_base_states_shared += bs;
                total_c4pl_states_shared += cs;
                total_base_ops_shared += bo;
                total_c4pl_ops_shared += co;
            }

            if let Some(ref ce) = c4_expr {
                let fam = classify_expr(ce);
                *cstat.breakdown_by_family.entry(fam.clone()).or_insert(0) += 1;

                // Record interesting (newly settled or strictly smaller) rules in canonical catalog
                let bs_opt = base_expr.as_ref().map(witness_size);
                let cs = witness_size(ce);
                let is_gain = !base_ok || bs_opt.map_or(false, |bs| cs < bs);
                if is_gain {
                    let ckey = canonical_rule_key(g, ce);
                    let ops = estimate_kernel_ops(ce).max(1);
                    let gain_val = if !base_ok {
                        10.0
                    } else {
                        (bs_opt.unwrap() - cs) as f64
                    };
                    let entry = canonical_rules.entry(ckey.clone()).or_insert_with(|| {
                        DiscoveredRule {
                            id: format!("{}_p{}", name.replace('-', "_"), pi),
                            rule_family: fam,
                            board_name: name.to_string(),
                            goal: g.clone(),
                            expr: ce.clone(),
                            baseline_settled: base_ok,
                            baseline_states: bs_opt,
                            c4pl_states: cs,
                            est_kernel_ops: ops,
                            roi: gain_val / (ops as f64) * 100.0,
                            canonical_key: ckey,
                            hits: 0,
                        }
                    });
                    entry.hits += 1;
                    entry.roi = (entry.hits as f64 * gain_val) / (entry.est_kernel_ops as f64) * 100.0;
                }
            }

            // 2. Also probe local 2-3 column Duel subproblems to directly measure Duel witness compression!
            for (li, (lg, _lcols)) in extract_local_duel_goals(g).into_iter().enumerate() {
                let b_duel = solve_duel(&lg, baseline_duel_cfg);
                let c_duel = solve_duel(&lg, c4pl_duel_cfg)
                    .map(|t| cegar_minimize_duel(&lg, &t));
                match (b_duel, c_duel) {
                    (Some(bt), Some(ct)) => {
                        if ct.states.len() < bt.states.len() {
                            let ce = C4Expr::Duel(ct.clone());
                            if typecheck(&ce, &lg) {
                                let ckey = canonical_rule_key(&lg, &ce);
                                let ops = estimate_kernel_ops(&ce).max(1);
                                let saved = (bt.states.len() - ct.states.len()) as f64;
                                let entry = canonical_rules.entry(ckey.clone()).or_insert_with(|| {
                                    DiscoveredRule {
                                        id: format!("{}_p{}_d{}", name.replace('-', "_"), pi, li),
                                        rule_family: classify_expr(&ce),
                                        board_name: name.to_string(),
                                        goal: lg.clone(),
                                        expr: ce.clone(),
                                        baseline_settled: true,
                                        baseline_states: Some(bt.states.len()),
                                        c4pl_states: ct.states.len(),
                                        est_kernel_ops: ops,
                                        roi: saved / (ops as f64) * 100.0,
                                        canonical_key: ckey,
                                        hits: 0,
                                    }
                                });
                                entry.hits += 1;
                                entry.roi =
                                    (entry.hits as f64 * saved) / (entry.est_kernel_ops as f64) * 100.0;
                            }
                        }
                    }
                    (None, Some(ct)) => {
                        let ce = C4Expr::Duel(ct.clone());
                        if typecheck(&ce, &lg) {
                            let ckey = canonical_rule_key(&lg, &ce);
                            let ops = estimate_kernel_ops(&ce).max(1);
                            let entry = canonical_rules.entry(ckey.clone()).or_insert_with(|| {
                                DiscoveredRule {
                                    id: format!("{}_p{}_newd{}", name.replace('-', "_"), pi, li),
                                    rule_family: classify_expr(&ce),
                                    board_name: name.to_string(),
                                    goal: lg.clone(),
                                    expr: ce.clone(),
                                    baseline_settled: false,
                                    baseline_states: None,
                                    c4pl_states: ct.states.len(),
                                    est_kernel_ops: ops,
                                    roi: 10.0 / (ops as f64) * 100.0,
                                    canonical_key: ckey,
                                    hits: 0,
                                }
                            });
                            entry.hits += 1;
                            entry.roi =
                                (entry.hits as f64 * 10.0) / (entry.est_kernel_ops as f64) * 100.0;
                        }
                    }
                    _ => {}
                }
            }
        }

        let base_unsettled = cstat.total_positions.saturating_sub(cstat.baseline_settled);
        cstat.baseline_unsettled_pct_solved = if base_unsettled == 0 {
            0.0
        } else {
            (cstat.newly_settled as f64) * 100.0 / (base_unsettled as f64)
        };
        all_corpora.push(cstat);
    }

    let mut top_rules: Vec<DiscoveredRule> = canonical_rules.into_values().collect();
    top_rules.sort_by(|a, b| {
        b.roi
            .partial_cmp(&a.roi)
            .unwrap_or(std::cmp::Ordering::Equal)
            .then_with(|| a.id.cmp(&b.id))
    });

    let total_base_unsettled = total_pos.saturating_sub(total_base_set);
    let pct_unsettled_newly_settled = if total_base_unsettled == 0 {
        0.0
    } else {
        (total_new_set as f64) * 100.0 / (total_base_unsettled as f64)
    };
    let mean_witness_reduction_ratio = if total_c4pl_states_shared == 0 {
        1.0
    } else {
        (total_base_states_shared as f64) / (total_c4pl_states_shared as f64)
    };
    let mean_kernel_ops_ratio = if total_base_ops_shared == 0 {
        1.0
    } else {
        (total_c4pl_ops_shared as f64) / (total_base_ops_shared as f64)
    };

    let summary = MiningSummary {
        total_positions: total_pos,
        total_baseline_settled: total_base_set,
        total_c4pl_settled: total_c4pl_set,
        total_newly_settled: total_new_set,
        pct_unsettled_newly_settled,
        mean_witness_reduction_ratio,
        mean_kernel_ops_ratio,
        unique_canonical_rules: top_rules.len(),
    };

    Ok(MiningReport {
        corpora: all_corpora,
        top_rules,
        summary,
    })
}
