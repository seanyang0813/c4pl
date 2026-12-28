//! Compositional `C4Lang` plan synthesizer: discovers `Frame`, `Handoff`, `Exchange`,
//! `StaticThreat` (`TooLate`, `SafePairs`, `Steady`), `Pair`, `Switch`, and 2-4 column
//! DAG `Duel` plans for whole-board or regional goals, self-verified by `c4pl_core::typecheck`.

use crate::duel_solver::{solve_duel, DuelSolveConfig};
use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::*;

#[derive(Clone, Copy, Debug)]
pub struct PlanConfig {
    pub try_steady: bool,
    pub try_safe_pairs: bool,
    pub try_pair_switch: bool,
    pub try_duel_groups: bool,
    pub try_handoff_exchange: bool,
    pub max_duel_cols: usize,
    pub duel_cfg: DuelSolveConfig,
}

impl Default for PlanConfig {
    fn default() -> Self {
        Self {
            try_steady: true,
            try_safe_pairs: true,
            try_pair_switch: true,
            try_duel_groups: true,
            try_handoff_exchange: true,
            max_duel_cols: 4,
            duel_cfg: DuelSolveConfig::default(),
        }
    }
}

/// All active (non-full) columns inside footprint `f`.
fn active_cols(g: &Goal, f: Mask) -> Vec<u32> {
    let mut res = Vec::new();
    for c in 0..g.w {
        if ((f >> c) & 1) != 0 && landing(g.h, g.next0, c) != 0 {
            res.push(c);
        }
    }
    res
}

/// Active columns with odd number of empty cells remaining (landing bit is on `stripes_mask`).
fn odd_cols(g: &Goal, f: Mask) -> Vec<u32> {
    let st = stripes_mask(g.h, g.w);
    let mut res = Vec::new();
    for c in 0..g.w {
        if ((f >> c) & 1) != 0 {
            let m = landing(g.h, g.next0, c);
            if m != 0 && (m & st) != 0 {
                res.push(c);
            }
        }
    }
    res
}

/// Compute the maximal threat subset `G_sub ⊆ g.threats` that `onTop` on footprint `f` blocks!
pub fn threats_blocked_by_ontop(g: &Goal, f: Mask) -> ThreatMask {
    let board = rows(g.h, g.h, g.w);
    let cells = col_cells(g.h, f, g.w);
    let outside = board ^ cells;
    let start = g.next0 & cells;
    let low = on_top(g.w, g.h, winning(g.h, g.mine0), start);
    let top = rows(g.h, g.h.saturating_sub(1), g.w);
    let low_ans = low & top;
    let theirs = outside | ((g.opp0 & cells) | low);
    let filter_dir = |d: u32, th: Mask, allow_late: bool| -> Mask {
        let bad = lines_in(d, theirs) & th;
        if !allow_late {
            return th & !bad;
        }
        let mut keep = th;
        let mut s = bad;
        while s != 0 {
            let i = log2(s);
            s ^= 1u128 << i;
            if !late(g.h, g.mine0, low_ans, d, i) {
                keep &= !(1u128 << i);
            }
        }
        keep
    };
    ThreatMask {
        v: filter_dir(1, g.threats.v, false),
        h: filter_dir(g.h + 1, g.threats.h, true),
        u: filter_dir(g.h + 2, g.threats.u, true),
        d: filter_dir(g.h, g.threats.d, true),
    }
}

/// Compute threats blocked by `pair c1 c2` on footprint `f`.
pub fn threats_blocked_by_pair(g: &Goal, f: Mask, c1: u32, c2: u32) -> ThreatMask {
    let board = rows(g.h, g.h, g.w);
    let cells = col_cells(g.h, f, g.w);
    let outside = board ^ cells;
    let m1 = landing(g.h, g.next0, c1);
    let m2 = landing(g.h, g.next0, c2);
    if m1 == 0 || m2 == 0 {
        return ThreatMask::EMPTY;
    }
    let pcells = m1 | m2;
    let start = after(g.next0, pcells) & cells;
    let low = on_top(g.w, g.h, winning(g.h, g.mine0), start);
    let theirs = outside | ((g.opp0 & cells) | (pcells | low));
    let filter_dir = |d: u32, th: Mask| -> Mask {
        let both_pair = lines_at(d, m1) & lines_at(d, m2);
        let bad = (lines_in(d, theirs) & th) & !both_pair;
        let mut keep = th;
        let mut s = bad;
        while s != 0 {
            let i = log2(s);
            s ^= 1u128 << i;
            if !late(g.h, g.mine0, low, d, i) {
                keep &= !(1u128 << i);
            }
        }
        keep
    };
    ThreatMask {
        v: g.threats.v & !(lines_in(1, theirs) & g.threats.v),
        h: filter_dir(g.h + 1, g.threats.h),
        u: filter_dir(g.h + 2, g.threats.u),
        d: filter_dir(g.h, g.threats.d),
    }
}

/// Compute threats blocked by `switch c1 c2` on footprint `f`.
pub fn threats_blocked_by_switch(g: &Goal, f: Mask, c1: u32, c2: u32) -> ThreatMask {
    let board = rows(g.h, g.h, g.w);
    let cells = col_cells(g.h, f, g.w);
    let outside = board ^ cells;
    let m1 = landing(g.h, g.next0, c1);
    let m2 = landing(g.h, g.next0, c2);
    if m1 == 0 || m2 == 0 {
        return ThreatMask::EMPTY;
    }
    let fi = firsts_col(g.h, g.next0, c1);
    let si = seconds_col(g.h, g.next0, c1);
    let fj = firsts_col(g.h, g.next0, c2);
    let sj = seconds_col(g.h, g.next0, c2);
    let c12 = column(g.h, g.h, c1) | column(g.h, g.h, c2);
    let rest_cells = cells ^ (cells & c12);
    let low = on_top(g.w, g.h, winning(g.h, g.mine0), g.next0 & rest_cells);
    let base_theirs = outside | ((g.opp0 & cells) | (low | (fi | fj)));
    let all_theirs = base_theirs | (si | sj);
    let filter_dir = |d: u32, th: Mask| -> Mask {
        let mut keep = th;
        let mut s = lines_in(d, all_theirs) & th;
        while s != 0 {
            let i = log2(s);
            s ^= 1u128 << i;
            if !late_switch(g.h, g.mine0, low, fi, si, fj, sj, d, i) {
                keep &= !(1u128 << i);
            }
        }
        keep
    };
    ThreatMask {
        v: g.threats.v & !(lines_in(1, base_theirs) & g.threats.v),
        h: filter_dir(g.h + 1, g.threats.h),
        u: filter_dir(g.h + 2, g.threats.u),
        d: filter_dir(g.h, g.threats.d),
    }
}

/// Compute threats blocked by `swap` (`claimEven c` with `TempoKind::Swap`).
pub fn threats_blocked_by_swap_col(g: &Goal, c: u32) -> ThreatMask {
    let f = pow2(c);
    let board = rows(g.h, g.h, g.w);
    let cells = col_cells(g.h, f, g.w);
    let outside = board ^ cells;
    let fi = firsts_col(g.h, g.next0, c);
    let si = seconds_col(g.h, g.next0, c);
    let all = outside | ((g.opp0 & cells) | (fi | si));
    let theirs_norm = outside | ((g.opp0 & cells) | fi);
    ThreatMask {
        v: g.threats.v & !(lines_in(1, theirs_norm) & g.threats.v),
        h: g.threats.h & !(lines_in(g.h + 1, all) & g.threats.h),
        u: g.threats.u & !(lines_in(g.h + 2, all) & g.threats.u),
        d: g.threats.d & !(lines_in(g.h, all) & g.threats.d),
    }
}

/// Compute threats that touch footprint `f` (any line with at least one cell in `f`).
pub fn threats_touching(w: u32, h: u32, f: Mask, threats: ThreatMask) -> ThreatMask {
    let cells = col_cells(h, f, w);
    ThreatMask {
        v: threats.v & lines_at(1, cells),
        h: threats.h & lines_at(h + 1, cells),
        u: threats.u & lines_at(h + 2, cells),
        d: threats.d & lines_at(h, cells),
    }
}

/// Try to find a `StaticThreat::Steady(C)` proof for `g`.
fn try_steady(g: &Goal) -> Option<C4Expr> {
    if g.tempo != TempoKind::ZERO {
        return None;
    }
    let cells_f = col_cells(g.h, g.footprint, g.w);
    let room = g.next0 & cells_f;
    let low_all = on_top(g.w, g.h, winning(g.h, g.mine0), room);
    let top = rows(g.h, g.h.saturating_sub(1), g.w);

    // 1. Try empty steady set `Steady(0)`
    if check_static_threat(StaticTag::Steady(0), g) {
        return Some(C4Expr::StaticThreat(StaticTag::Steady(0)));
    }

    // 2. For full-board `Nu`, any single column in `footprint` is allowed even if `low` touches `top`!
    if g.kappa == Polarity::Nu && (g.footprint & all_cols(g.w)) == all_cols(g.w) {
        for c in 0..g.w {
            let c_bits = pow2(c);
            if check_static_threat(StaticTag::Steady(c_bits), g) {
                return Some(C4Expr::StaticThreat(StaticTag::Steady(c_bits)));
            }
        }
    }

    // 3. Eligible steady columns: in `g.footprint` and `low` doesn't touch row `h - 1`.
    let mut elig = Vec::new();
    for c in 0..g.w {
        if ((g.footprint >> c) & 1) != 0 {
            let col_low = low_all & column(g.h, g.h, c);
            if (col_low | top) == top {
                elig.push(c);
            }
        }
    }
    if elig.is_empty() {
        return None;
    }
    // Try subsets of eligible columns (preferring smaller subsets or all eligible, up to 2^w for w<=10).
    let max_mask = 1usize << elig.len().min(10);
    for mask in 1..max_mask {
        let mut c_bits = 0u128;
        for (i, &c) in elig.iter().enumerate() {
            if (mask >> i) & 1 != 0 {
                c_bits |= pow2(c);
            }
        }
        let expr = C4Expr::StaticThreat(StaticTag::Steady(c_bits));
        if check_static_threat(StaticTag::Steady(c_bits), g) {
            return Some(expr);
        }
    }
    None
}

/// Try to find a `StaticThreat::SafePairs(q)` proof for a `Nu` goal `g`.
fn try_safe_pairs(g: &Goal) -> Option<C4Expr> {
    if g.kappa != Polarity::Nu {
        return None;
    }
    let act = active_cols(g, g.footprint);
    if act.len() < 2 {
        return None;
    }
    let board = rows(g.h, g.h, g.w);
    let cells = col_cells(g.h, g.footprint, g.w);
    let theirs = (board ^ cells) | (cells ^ (cells & g.mine0));
    if (lines_in(1, theirs) & g.threats.v) != 0 {
        return None;
    }
    let mut rem_h = lines_in(g.h + 1, theirs) & g.threats.h;
    let mut rem_u = lines_in(g.h + 2, theirs) & g.threats.u;
    let mut rem_d = lines_in(g.h, theirs) & g.threats.d;
    if (rem_h | rem_u | rem_d) == 0 {
        let e = C4Expr::StaticThreat(StaticTag::SafePairs(0));
        if check_static_threat(StaticTag::SafePairs(0), g) {
            return Some(e);
        }
        return None;
    }
    // Greedy disjoint pairing: pick the pair of unused columns that kills the most remaining lines!
    let mut used = 0u128;
    let mut pairs_vec = Vec::new();
    while (rem_h | rem_u | rem_d) != 0 {
        let mut best = None;
        let mut best_gain = 0u32;
        for i in 0..act.len() {
            let ca = act[i];
            if ((used >> ca) & 1) != 0 {
                continue;
            }
            let ma = landing(g.h, g.next0, ca);
            for j in (i + 1)..act.len() {
                let cb = act[j];
                if ((used >> cb) & 1) != 0 {
                    continue;
                }
                let mb = landing(g.h, g.next0, cb);
                let kh = rem_h & lines_at(g.h + 1, ma) & lines_at(g.h + 1, mb);
                let ku = rem_u & lines_at(g.h + 2, ma) & lines_at(g.h + 2, mb);
                let kd = rem_d & lines_at(g.h, ma) & lines_at(g.h, mb);
                let gain = kh.count_ones() + ku.count_ones() + kd.count_ones();
                if gain > best_gain {
                    best_gain = gain;
                    best = Some((ca, cb, kh, ku, kd));
                }
            }
        }
        let Some((ca, cb, kh, ku, kd)) = best else {
            return None;
        };
        used |= pow2(ca) | pow2(cb);
        rem_h ^= kh;
        rem_u ^= ku;
        rem_d ^= kd;
        pairs_vec.push((ca, cb));
    }
    let mut q = 0u128;
    for &(ca, cb) in pairs_vec.iter().rev() {
        q = (q << 10) | ((cb as u128) << 5) | (ca as u128);
    }
    let e = C4Expr::StaticThreat(StaticTag::SafePairs(q));
    if check_static_threat(StaticTag::SafePairs(q), g) {
        Some(e)
    } else {
        None
    }
}

/// Try `Frame(Pair/Switch on {c1, c2}, TooLate on rest)` or `Duel` with `Pair`/`Switch` exit.
fn try_pair_or_switch_frame(g: &Goal) -> Option<C4Expr> {
    let odds = odd_cols(g, g.footprint);
    if odds.len() != 2 {
        return None;
    }
    let (c1, c2) = (odds[0], odds[1]);
    // 1. Direct pair/switch on full footprint `g` (via `duel` with single exit state if `cols.len() <= 4`,
    //    or via `frame` splitting `{c1, c2}` vs `g.footprint \ {c1, c2}`!).
    let f_pair = pow2(c1) | pow2(c2);
    let f_rest = g.footprint & !f_pair;
    if f_rest == 0 {
        let ep = C4Expr::Pair(c1, c2);
        if typecheck(&ep, g) {
            return Some(ep);
        }
        let es = C4Expr::Switch(c1, c2);
        if typecheck(&es, g) {
            return Some(es);
        }
        return None;
    }

    // Try framing `TooLate` on `f_rest` with `Pair(c1, c2)` or `Switch(c1, c2)` on `f_pair`!
    let g_rest_blocked = threats_blocked_by_ontop(g, f_rest);
    let g_need_pair = g.threats.diff(g_rest_blocked);
    for (k1, k2) in [(g.kappa, Polarity::Nu), (Polarity::Nu, g.kappa)] {
        let g_rest = Goal {
            footprint: f_rest,
            threats: g_rest_blocked,
            kappa: k2,
            ..*g
        };
        let e_rest = C4Expr::StaticThreat(StaticTag::TooLate);
        if !typecheck(&e_rest, &g_rest) {
            continue;
        }
        let g_p = Goal {
            footprint: f_pair,
            threats: g_need_pair,
            kappa: k1,
            ..*g
        };
        let ep = C4Expr::Pair(c1, c2);
        if typecheck(&ep, &g_p) {
            let expr = C4Expr::Frame(Box::new(g_p), Box::new(ep), Box::new(g_rest), Box::new(e_rest.clone()));
            if typecheck(&expr, g) {
                return Some(expr);
            }
        }
        let es = C4Expr::Switch(c1, c2);
        if typecheck(&es, &g_p) {
            let expr = C4Expr::Frame(Box::new(g_p), Box::new(es), Box::new(g_rest), Box::new(e_rest));
            if typecheck(&expr, g) {
                return Some(expr);
            }
        }
    }
    None
}

/// Try `Handoff(g1 [0->1], g2 [1->0])` framed with `TooLate` on the remaining even columns!
/// Specifically targets odd-parity columns / groups (the #1 failure mode in Gate 0!).
fn try_handoff_or_exchange(g: &Goal, cfg: PlanConfig) -> Option<C4Expr> {
    if g.tempo != TempoKind::ZERO {
        return None;
    }
    let odds = odd_cols(g, g.footprint);
    let act = active_cols(g, g.footprint);

    // Case A: 2 odd columns `(c1, c2)` -> try `Exchange(Swap(c1), Swap(c2))` framed with `TooLate(rest)`!
    // Also try `Handoff(Duel_or_ClaimEven(0->1), Duel_or_ClaimEven(1->0))`!
    if odds.len() >= 1 && odds.len() <= 2 {
        // A1: Try single-column `Exchange(claimEven c1 [swap], claimEven c2 [swap])` when 2 odd cols.
        if odds.len() == 2 {
            let (c1, c2) = (odds[0], odds[1]);
            let f1 = pow2(c1);
            let f2 = pow2(c2);
            let f_pair = f1 | f2;
            let f_rest = g.footprint & !f_pair;
            let g_rest_t = if f_rest != 0 {
                threats_blocked_by_ontop(g, f_rest)
            } else {
                ThreatMask::EMPTY
            };
            let rem = g.threats.diff(g_rest_t);
            let t1 = threats_blocked_by_swap_col(g, c1);
            let t2 = rem.diff(t1);
            let g1 = Goal { footprint: f1, threats: t1, tempo: TempoKind::Swap, kappa: g.kappa, ..*g };
            let g2 = Goal { footprint: f2, threats: t2, tempo: TempoKind::Swap, kappa: g.kappa, ..*g };
            let e1 = C4Expr::ClaimEven(c1);
            let e2 = C4Expr::ClaimEven(c2);
            if typecheck(&e1, &g1) && typecheck(&e2, &g2) {
                let g_ex = Goal { footprint: f_pair, threats: rem, tempo: TempoKind::ZERO, kappa: g.kappa, ..*g };
                let e_ex = C4Expr::Exchange(Box::new(g1), Box::new(e1), Box::new(g2), Box::new(e2));
                if f_rest == 0 {
                    if typecheck(&e_ex, g) {
                        return Some(e_ex);
                    }
                } else {
                    let g_rest = Goal { footprint: f_rest, threats: g_rest_t, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                    let e_rest = C4Expr::StaticThreat(StaticTag::TooLate);
                    let expr = C4Expr::Frame(Box::new(g_ex), Box::new(e_ex), Box::new(g_rest), Box::new(e_rest));
                    if typecheck(&expr, g) {
                        return Some(expr);
                    }
                }
            }
        }

        // A2: Try `Handoff(c_odd [0->1, Nu], absorber_group [1->0, kappa])` framed with `TooLate`!
        // Absorber can be 1 column (`ClaimEven` or `Duel`) or 2-3 column `Duel`!
        for &c_odd in &odds {
            let f_odd = pow2(c_odd);
            let t_odd = threats_blocked_by_ontop(g, f_odd);
            let g_odd = Goal {
                footprint: f_odd,
                threats: t_odd,
                tempo: TempoKind::Linear { tin: false, tout: true },
                kappa: Polarity::Nu,
                ..*g
            };
            let e_odd = C4Expr::ClaimEven(c_odd);
            if !typecheck(&e_odd, &g_odd) {
                continue;
            }
            // Candidate absorbers: single columns (with winning threat right above landing) or 2-column groups
            let other_odds: Vec<u32> = odds.iter().copied().filter(|&x| x != c_odd).collect();
            let mut abs_footprints: Vec<Mask> = Vec::new();
            if other_odds.is_empty() {
                // Odd total empties! Absorber must have a winning threat (so `1 -> 0` finishes before filling)
                for &a in &act {
                    if a != c_odd {
                        abs_footprints.push(pow2(a));
                    }
                }
                for i in 0..act.len() {
                    if act[i] == c_odd { continue; }
                    for j in (i + 1)..act.len() {
                        if act[j] == c_odd { continue; }
                        abs_footprints.push(pow2(act[i]) | pow2(act[j]));
                    }
                }
            } else if other_odds.len() == 1 {
                let c2 = other_odds[0];
                abs_footprints.push(pow2(c2));
                for &a in &act {
                    if a != c_odd && a != c2 {
                        abs_footprints.push(pow2(c2) | pow2(a));
                    }
                }
            }
            for f_abs in abs_footprints {
                let f_ho = f_odd | f_abs;
                let f_rest = g.footprint & !f_ho;
                let (t_rest, rest_ok) = if f_rest == 0 {
                    (ThreatMask::EMPTY, true)
                } else {
                    let tr = threats_blocked_by_ontop(g, f_rest);
                    let gr = Goal { footprint: f_rest, threats: tr, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                    (tr, typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &gr))
                };
                if !rest_ok {
                    continue;
                }
                let t_need = g.threats.diff(t_rest).diff(t_odd);
                // Check if `t_need` only touches `f_abs` (otherwise `f_abs` can't block lines completely outside it!)
                if !t_need.subset(threats_touching(g.w, g.h, f_abs, g.threats)) {
                    continue;
                }
                let g_abs = Goal {
                    footprint: f_abs,
                    threats: t_need,
                    tempo: TempoKind::Linear { tin: true, tout: false },
                    kappa: g.kappa,
                    ..*g
                };
                // Try ClaimEven first if single column, else solve_duel!
                let e_abs = if f_abs.count_ones() == 1 {
                    let c_a = log2(f_abs);
                    let ce = C4Expr::ClaimEven(c_a);
                    if typecheck(&ce, &g_abs) {
                        Some(ce)
                    } else {
                        solve_duel(&g_abs, cfg.duel_cfg).map(C4Expr::Duel)
                    }
                } else {
                    solve_duel(&g_abs, cfg.duel_cfg).map(C4Expr::Duel)
                };
                if let Some(e_abs) = e_abs {
                    let g_ho = Goal {
                        footprint: f_ho,
                        threats: t_odd.union(t_need),
                        tempo: TempoKind::ZERO,
                        kappa: g.kappa,
                        ..*g
                    };
                    let e_ho = C4Expr::Handoff(Box::new(g_odd), Box::new(e_odd.clone()), Box::new(g_abs), Box::new(e_abs));
                    if f_rest == 0 {
                        if typecheck(&e_ho, g) {
                            return Some(e_ho);
                        }
                    } else {
                        let g_rest = Goal { footprint: f_rest, threats: t_rest, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                        let e_rest = C4Expr::StaticThreat(StaticTag::TooLate);
                        let expr = C4Expr::Frame(Box::new(g_ho), Box::new(e_ho), Box::new(g_rest), Box::new(e_rest));
                        if typecheck(&expr, g) {
                            return Some(expr);
                        }
                    }
                }
            }
        }
    }

    // Case B: Odd-parity 2-column `Duel(0 -> 1, Nu)` handed off to a 1-2 column `Duel(1 -> 0, kappa)`!
    // This handles positions with 1 or 3 odd columns where a single `ClaimEven(0 -> 1)` isn't safe!
    if odds.len() >= 1 && odds.len() <= 3 && act.len() >= 2 {
        // Pick a 2-column group containing 1 odd column to emit `0 -> 1`, and a 2-column absorber containing remaining odd col(s).
        for &c_odd in &odds {
            for &c_even in &act {
                if c_even == c_odd || odds.contains(&c_even) {
                    continue;
                }
                let f1 = pow2(c_odd) | pow2(c_even);
                let rem_odds: Vec<u32> = odds.iter().copied().filter(|&x| x != c_odd).collect();
                if rem_odds.len() > 2 {
                    continue;
                }
                let f2 = if rem_odds.len() == 2 {
                    pow2(rem_odds[0]) | pow2(rem_odds[1])
                } else if rem_odds.len() == 1 {
                    // Single remaining odd col + optionally one even col
                    pow2(rem_odds[0])
                } else {
                    // Pick an active column with a winning cell if any
                    let win_m = winning(g.h, g.mine0);
                    let Some(&c_win) = act.iter().find(|&&x| x != c_odd && x != c_even && (win_m & column(g.h, g.h, x)) != 0) else {
                        continue;
                    };
                    pow2(c_win)
                };
                if (f1 & f2) != 0 {
                    continue;
                }
                let f_ho = f1 | f2;
                let f_rest = g.footprint & !f_ho;
                let (t_rest, rest_ok) = if f_rest == 0 {
                    (ThreatMask::EMPTY, true)
                } else {
                    let tr = threats_blocked_by_ontop(g, f_rest);
                    let gr = Goal { footprint: f_rest, threats: tr, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                    (tr, typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &gr))
                };
                if !rest_ok {
                    continue;
                }
                let rem_t = g.threats.diff(t_rest);
                // Partition `rem_t`: lines touching ONLY `f1` must go to `f1`, lines touching ONLY `f2` to `f2`,
                // lines touching both go to `f1` first.
                let touch1 = threats_touching(g.w, g.h, f1, rem_t);
                let touch2 = threats_touching(g.w, g.h, f2, rem_t);
                let t1 = touch1;
                let t2 = rem_t.diff(t1);
                if !t2.subset(touch2) {
                    continue;
                }
                let g1 = Goal { footprint: f1, threats: t1, tempo: TempoKind::Linear { tin: false, tout: true }, kappa: Polarity::Nu, ..*g };
                let g2 = Goal { footprint: f2, threats: t2, tempo: TempoKind::Linear { tin: true, tout: false }, kappa: g.kappa, ..*g };
                if let (Some(d1), Some(d2)) = (solve_duel(&g1, cfg.duel_cfg), solve_duel(&g2, cfg.duel_cfg)) {
                    let g_ho = Goal { footprint: f_ho, threats: rem_t, tempo: TempoKind::ZERO, kappa: g.kappa, ..*g };
                    let e_ho = C4Expr::Handoff(Box::new(g1), Box::new(C4Expr::Duel(d1)), Box::new(g2), Box::new(C4Expr::Duel(d2)));
                    if f_rest == 0 {
                        if typecheck(&e_ho, g) {
                            return Some(e_ho);
                        }
                    } else {
                        let g_rest = Goal { footprint: f_rest, threats: t_rest, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                        let expr = C4Expr::Frame(
                            Box::new(g_ho),
                            Box::new(e_ho),
                            Box::new(g_rest),
                            Box::new(C4Expr::StaticThreat(StaticTag::TooLate)),
                        );
                        if typecheck(&expr, g) {
                            return Some(expr);
                        }
                    }
                }
            }
        }
    }
    None
}

/// Try `Frame(Duel(F_grp), TooLate(rest))` for 2..=max_duel_cols groups `F_grp`!
fn try_single_duel_frame(g: &Goal, cfg: PlanConfig) -> Option<C4Expr> {
    if g.tempo != TempoKind::ZERO {
        return None;
    }
    let odds = odd_cols(g, g.footprint);
    let act = active_cols(g, g.footprint);

    // Any odd column NOT inside `F_grp` would break `TooLate` on `F_rest` (unless halted early by a winning cell).
    // Compute columns where `onTop` reaches the top row `h-1` — ALL such columns MUST be inside `F_grp`!
    let board = rows(g.h, g.h, g.w);
    let cells = col_cells(g.h, g.footprint, g.w);
    let low_all = on_top(g.w, g.h, winning(g.h, g.mine0), g.next0 & cells);
    let top = rows(g.h, g.h.saturating_sub(1), g.w);
    let mut must_cols = Vec::new();
    for c in 0..g.w {
        if ((g.footprint >> c) & 1) != 0 {
            let col_low = low_all & column(g.h, g.h, c);
            if (col_low | top) != top {
                must_cols.push(c);
            }
        }
    }
    if must_cols.len() > cfg.max_duel_cols {
        return None;
    }

    // Also find columns touched by threats that `onTop` on `g.footprint` fails to block!
    let blocked_all = threats_blocked_by_ontop(g, g.footprint);
    let unblocked = g.threats.diff(blocked_all);
    let mut hot_cols: Vec<u32> = must_cols.clone();
    for &c in &act {
        if !hot_cols.contains(&c) && !threats_touching(g.w, g.h, pow2(c), unblocked).is_empty() {
            hot_cols.push(c);
        }
    }
    // Add any remaining odd cols
    for &c in &odds {
        if !hot_cols.contains(&c) {
            hot_cols.push(c);
        }
    }

    // Build candidate footprints of size `max(2, must_cols.len()) ..= cfg.max_duel_cols` containing `must_cols`.
    let mut cand_footprints: Vec<Mask> = Vec::new();
    let must_mask = cols_mask(&must_cols);
    let extras: Vec<u32> = hot_cols.iter().copied().filter(|c| !must_cols.contains(c)).collect();
    let other_act: Vec<u32> = act.iter().copied().filter(|c| !must_cols.contains(c) && !extras.contains(c)).collect();

    // Prioritize hot extras, then other active cols
    let mut pool = extras;
    pool.extend(other_act);
    pool.truncate(7);

    let need_min = 1usize.max(must_cols.len());
    let need_max = cfg.max_duel_cols.min(act.len().max(must_cols.len()));
    for target_sz in need_min..=need_max {
        let add = target_sz.saturating_sub(must_cols.len());
        if add == 0 {
            if must_mask != 0 {
                cand_footprints.push(must_mask);
            }
        } else if add == 1 {
            for &c in &pool {
                cand_footprints.push(must_mask | pow2(c));
            }
        } else if add == 2 {
            for i in 0..pool.len() {
                for j in (i + 1)..pool.len() {
                    cand_footprints.push(must_mask | pow2(pool[i]) | pow2(pool[j]));
                }
            }
        } else if add == 3 {
            for i in 0..pool.len() {
                for j in (i + 1)..pool.len() {
                    for k in (j + 1)..pool.len() {
                        cand_footprints.push(must_mask | pow2(pool[i]) | pow2(pool[j]) | pow2(pool[k]));
                    }
                }
            }
        } else if add == 4 {
            for i in 0..pool.len() {
                for j in (i + 1)..pool.len() {
                    for k in (j + 1)..pool.len() {
                        for l in (k + 1)..pool.len() {
                            cand_footprints.push(must_mask | pow2(pool[i]) | pow2(pool[j]) | pow2(pool[k]) | pow2(pool[l]));
                        }
                    }
                }
            }
        }
    }

    let _ = board;
    for f_grp in cand_footprints {
        let f_rest = g.footprint & !f_grp;
        let (t_rest, rest_k, rest_ok) = if f_rest == 0 {
            (ThreatMask::EMPTY, Polarity::Nu, true)
        } else {
            let tr = threats_blocked_by_ontop(g, f_rest);
            let gr_mu = Goal { footprint: f_rest, threats: tr, tempo: TempoKind::ZERO, kappa: Polarity::Mu, ..*g };
            if g.kappa == Polarity::Mu && typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &gr_mu) {
                (tr, Polarity::Mu, true)
            } else {
                let gr_nu = Goal { footprint: f_rest, threats: tr, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                (tr, Polarity::Nu, typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &gr_nu))
            }
        };
        if !rest_ok {
            continue;
        }
        let t_grp = g.threats.diff(t_rest);
        if !t_grp.subset(threats_touching(g.w, g.h, f_grp, g.threats)) {
            continue;
        }
        let grp_k = if rest_k == Polarity::Mu { Polarity::Nu } else { g.kappa };
        let g_grp = Goal {
            footprint: f_grp,
            threats: t_grp,
            tempo: TempoKind::ZERO,
            kappa: grp_k,
            ..*g
        };
        if let Some(duel) = solve_duel(&g_grp, cfg.duel_cfg) {
            let e_grp = C4Expr::Duel(duel);
            if f_rest == 0 {
                if typecheck(&e_grp, g) {
                    return Some(e_grp);
                }
            } else {
                let g_rest = Goal {
                    footprint: f_rest,
                    threats: t_rest,
                    tempo: TempoKind::ZERO,
                    kappa: rest_k,
                    ..*g
                };
                let expr = C4Expr::Frame(
                    Box::new(g_grp),
                    Box::new(e_grp),
                    Box::new(g_rest),
                    Box::new(C4Expr::StaticThreat(StaticTag::TooLate)),
                );
                if typecheck(&expr, g) {
                    return Some(expr);
                }
            }
        }
    }
    None
}

/// Try decomposing `g` into TWO disjoint 2-column `Duel` groups + `TooLate` on remaining columns!
fn try_two_duel_frame(g: &Goal, cfg: PlanConfig) -> Option<C4Expr> {
    if g.tempo != TempoKind::ZERO {
        return None;
    }
    let cells = col_cells(g.h, g.footprint, g.w);
    let low_all = on_top(g.w, g.h, winning(g.h, g.mine0), g.next0 & cells);
    let top = rows(g.h, g.h.saturating_sub(1), g.w);
    let mut must_cols = Vec::new();
    for c in 0..g.w {
        if ((g.footprint >> c) & 1) != 0 {
            let col_low = low_all & column(g.h, g.h, c);
            if (col_low | top) != top {
                must_cols.push(c);
            }
        }
    }
    if must_cols.len() != 4 {
        return None;
    }
    // 3 pairings of 4 odd columns into two 2-column groups!
    let pairings = [
        (pow2(must_cols[0]) | pow2(must_cols[1]), pow2(must_cols[2]) | pow2(must_cols[3])),
        (pow2(must_cols[0]) | pow2(must_cols[2]), pow2(must_cols[1]) | pow2(must_cols[3])),
        (pow2(must_cols[0]) | pow2(must_cols[3]), pow2(must_cols[1]) | pow2(must_cols[2])),
    ];
    for (f1, f2) in pairings {
        let f_both = f1 | f2;
        let f_rest = g.footprint & !f_both;
        let (t_rest, rest_k, rest_ok) = if f_rest == 0 {
            (ThreatMask::EMPTY, Polarity::Nu, true)
        } else {
            let tr = threats_blocked_by_ontop(g, f_rest);
            let gr_mu = Goal { footprint: f_rest, threats: tr, tempo: TempoKind::ZERO, kappa: Polarity::Mu, ..*g };
            if g.kappa == Polarity::Mu && typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &gr_mu) {
                (tr, Polarity::Mu, true)
            } else {
                let gr_nu = Goal { footprint: f_rest, threats: tr, tempo: TempoKind::ZERO, kappa: Polarity::Nu, ..*g };
                (tr, Polarity::Nu, typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &gr_nu))
            }
        };
        if !rest_ok {
            continue;
        }
        let rem_t = g.threats.diff(t_rest);
        let touch1 = threats_touching(g.w, g.h, f1, rem_t);
        let touch2 = threats_touching(g.w, g.h, f2, rem_t);
        // Try both threat priority assignments: f1 takes overlap or f2 takes overlap
        for (t1, t2) in [(touch1, rem_t.diff(touch1)), (rem_t.diff(touch2), touch2)] {
            if !t1.subset(touch1) || !t2.subset(touch2) {
                continue;
            }
            let k_pairs = if rest_k == Polarity::Mu || g.kappa == Polarity::Nu {
                vec![(Polarity::Nu, Polarity::Nu)]
            } else {
                vec![(Polarity::Mu, Polarity::Nu), (Polarity::Nu, Polarity::Mu)]
            };
            for (k1, k2) in k_pairs {
                let g1 = Goal { footprint: f1, threats: t1, tempo: TempoKind::ZERO, kappa: k1, ..*g };
                let g2 = Goal { footprint: f2, threats: t2, tempo: TempoKind::ZERO, kappa: k2, ..*g };
                if let (Some(d1), Some(d2)) = (solve_duel(&g1, cfg.duel_cfg), solve_duel(&g2, cfg.duel_cfg)) {
                    let g_both = Goal {
                        footprint: f_both,
                        threats: rem_t,
                        tempo: TempoKind::ZERO,
                        kappa: k1.join(k2),
                        ..*g
                    };
                    let e_both = C4Expr::Frame(Box::new(g1), Box::new(C4Expr::Duel(d1)), Box::new(g2), Box::new(C4Expr::Duel(d2)));
                    if f_rest == 0 {
                        if typecheck(&e_both, g) {
                            return Some(e_both);
                        }
                    } else {
                        let g_rest = Goal { footprint: f_rest, threats: t_rest, tempo: TempoKind::ZERO, kappa: rest_k, ..*g };
                        let expr = C4Expr::Frame(
                            Box::new(g_both),
                            Box::new(e_both),
                            Box::new(g_rest),
                            Box::new(C4Expr::StaticThreat(StaticTag::TooLate)),
                        );
                        if typecheck(&expr, g) {
                            return Some(expr);
                        }
                    }
                }
            }
        }
    }
    None
}

/// Master plan synthesizer for a goal `g`. Every returned `C4Expr` passes `c4pl_core::typecheck`.
pub fn synthesize_plan(g: &Goal, cfg: PlanConfig) -> Option<C4Expr> {
    // 1. Whole-footprint `TooLate` (fastest leaf)
    let tl = C4Expr::StaticThreat(StaticTag::TooLate);
    if typecheck(&tl, g) {
        return Some(tl);
    }
    // 2. `Pair` / `Switch` framed with `TooLate`
    if cfg.try_pair_switch {
        if let Some(e) = try_pair_or_switch_frame(g) {
            return Some(e);
        }
    }
    // 3. `Steady` columns
    if cfg.try_steady {
        if let Some(e) = try_steady(g) {
            return Some(e);
        }
    }
    // 4. `SafePairs` (for `Nu`)
    if cfg.try_safe_pairs {
        if let Some(e) = try_safe_pairs(g) {
            return Some(e);
        }
    }
    // 5. Generalized 1..4 column DAG `Duel` framed with `TooLate`
    if cfg.try_duel_groups {
        if let Some(e) = try_single_duel_frame(g, cfg) {
            return Some(e);
        }
        if let Some(e) = try_two_duel_frame(g, cfg) {
            return Some(e);
        }
    }
    // 6. Linear `Handoff` (`0->1` -o `1->0`) and mutual odd `Exchange` (`swap` <-> `swap`)
    if cfg.try_handoff_exchange {
        if let Some(e) = try_handoff_or_exchange(g, cfg) {
            return Some(e);
        }
    }
    None
}
