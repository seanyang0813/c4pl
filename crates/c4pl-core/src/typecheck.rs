//! Bit-for-bit mirror of `LeanC4PL/Typecheck.lean`, plus structured counterexample witness
//! diagnostics for failed `duel` transitions (SPEC-001 §4.1.1).

use crate::bits::*;
use crate::syntax::*;

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum DuelCounterexample {
    InvalidCols,
    FootprintMismatch,
    EmptyStates,
    RootMismatch,
    ExitFailed { state_idx: usize, exit: DuelExit },
    DirectThreatAtState { state_idx: usize, ob: Mask, pb: Mask, nx: Mask },
    EmptyMuState { state_idx: usize, ob: Mask, pb: Mask, nx: Mask },
    HandoffFailed { state_idx: usize, ob: Mask, pb: Mask, nx: Mask },
    OppDirectThreat { state_idx: usize, opp_col: u32, ob1: Mask, pb: Mask, nx1: Mask },
    MissingMove { state_idx: usize, opp_col: u32, ob1: Mask, pb: Mask, nx1: Mask },
    BranchFailed { state_idx: usize, opp_col: u32, branch: DuelBranch, ob1: Mask, pb: Mask, nx1: Mask },
}

#[inline]
pub fn under_line(h: u32, d: u32, i: u32) -> Mask {
    under(h, i) | under(h, i + d) | under(h, i + 2 * d) | under(h, i + 3 * d)
}

#[inline]
pub fn late(h: u32, mine: Mask, low: Mask, d: u32, i: u32) -> bool {
    four(h, mine | ((low & under_line(h, d, i)) << 1))
}

#[inline]
pub fn no_direct_threats(h: u32, theirs: Mask, g: ThreatMask) -> bool {
    (lines_in(1, theirs) & g.v) == 0
        && (lines_in(h + 1, theirs) & g.h) == 0
        && (lines_in(h + 2, theirs) & g.u) == 0
        && (lines_in(h, theirs) & g.d) == 0
}

#[inline]
pub fn threats_safe_late(h: u32, mine: Mask, low: Mask, theirs: Mask, g: ThreatMask) -> bool {
    (lines_in(1, theirs) & g.v) == 0
        && every(|i| late(h, mine, low, h + 1, i), 64, lines_in(h + 1, theirs) & g.h)
        && every(|i| late(h, mine, low, h + 2, i), 64, lines_in(h + 2, theirs) & g.u)
        && every(|i| late(h, mine, low, h, i), 64, lines_in(h, theirs) & g.d)
}

#[inline]
pub fn odds_mask(n: u32) -> Mask {
    let mut x = 0u128;
    for k in 0..n {
        let all_k = if k + 1 >= 128 { u128::MAX } else { (1u128 << (k + 1)) - 1 };
        x ^= all_k;
    }
    x
}

#[inline]
pub fn stripes_mask(h: u32, w: u32) -> Mask {
    let o = odds_mask(h);
    let mut x = 0u128;
    for c in 0..w {
        let sh = c * (h + 1);
        if sh < 128 {
            x |= o << sh;
        }
    }
    x
}

#[inline]
pub fn firsts_col(h: u32, next: Mask, c: u32) -> Mask {
    let e = column(h, h, c);
    let land = landing(h, next, c);
    let o = odds_mask(h) << (c * (h + 1));
    (e ^ (e & under(h, log2(land)))) & o
}

#[inline]
pub fn seconds_col(h: u32, next: Mask, c: u32) -> Mask {
    let e = column(h, h, c);
    let land = landing(h, next, c);
    let f = e ^ (e & under(h, log2(land)));
    let o = odds_mask(h) << (c * (h + 1));
    f ^ (f & o)
}

#[inline]
fn cells_if(c: bool, x: Mask) -> Mask {
    if c { x } else { 0 }
}

pub fn evenly_in_f(h: u32, odd: Mask, f: Mask, c_mask: Mask, w: u32) -> bool {
    let mut r = true;
    for c in 0..w {
        if ((f >> c) & 1) != 0 && ((c_mask >> c) & 1) == 0 {
            if (odd & column(h, h, c)) != 0 {
                r = !r;
            }
        }
    }
    r
}

pub fn check_on_top_core(
    w: u32,
    h: u32,
    mine0: Mask,
    opp0: Mask,
    next0: Mask,
    f: Mask,
    threats: ThreatMask,
    tempo: TempoKind,
    kappa: Polarity,
) -> bool {
    let board = rows(h, h, w);
    let cells = col_cells(h, f, w);
    let outside = board ^ cells;
    let start = next0 & cells;
    let low = on_top(w, h, winning(h, mine0), start);
    let top = rows(h, h.saturating_sub(1), w);
    let low_ans = low & top;
    let theirs = outside | ((opp0 & cells) | low);
    let ours = mine0 | (low_ans << 1);
    match tempo {
        TempoKind::Linear { tin: false, tout: false } => {
            (low | top) == top
                && threats_safe_late(h, mine0, low_ans, theirs, threats)
                && (kappa != Polarity::Mu || four(h, ours))
        }
        TempoKind::Linear { tin: false, tout: true } => {
            kappa == Polarity::Nu
                && (f & f.saturating_sub(1)) == 0
                && (f & all_cols(w)) != 0
                && threats_safe_late(h, mine0, low_ans, theirs, threats)
        }
        TempoKind::Linear { tin: true, tout } => {
            let c = log2(f);
            let m = landing(h, next0, c);
            let u = (m << 1) & column(h, h, c);
            let next1 = after(next0, m);
            if f != pow2(c)
                || c >= w
                || m == 0
                || (winning(h, mine0) & u) == 0
                || !no_direct_threats(h, outside | (opp0 & cells) | m, threats)
            {
                return false;
            }
            let low1 = on_top(w, h, winning(h, mine0 | m), next1 & cells);
            let low1_ans = low1 & top;
            let theirs1 = outside | ((opp0 & cells) | low1);
            let ours1 = (mine0 | m) | (low1_ans << 1);
            if !tout {
                (low1 | top) == top
                    && threats_safe_late(h, mine0 | m, low1_ans, theirs1, threats)
                    && (kappa != Polarity::Mu || four(h, ours1))
            } else {
                kappa == Polarity::Nu && threats_safe_late(h, mine0 | m, low1_ans, theirs1, threats)
            }
        }
        TempoKind::Swap => {
            let c = log2(f);
            let land = landing(h, next0, c);
            let fi = firsts_col(h, next0, c);
            let si = seconds_col(h, next0, c);
            let all = outside | ((opp0 & cells) | (fi | si));
            let theirs_norm = outside | ((opp0 & cells) | fi);
            let win_every_switch = every(
                |k| four(h, mine0 | ((si & under(h, k)) | (fi ^ (fi & under(h, k))))),
                h,
                fi,
            );
            f == pow2(c)
                && c < w
                && land != 0
                && (land & fi) != 0
                && (lines_in(1, theirs_norm) & threats.v) == 0
                && (lines_in(h + 1, all) & threats.h) == 0
                && (lines_in(h + 2, all) & threats.u) == 0
                && (lines_in(h, all) & threats.d) == 0
                && (kappa != Polarity::Mu || win_every_switch)
        }
    }
}

pub fn check_claim_even(c: u32, g: &Goal) -> bool {
    c < g.w
        && g.footprint == pow2(c)
        && check_on_top_core(
            g.w, g.h, g.mine0, g.opp0, g.next0, g.footprint, g.threats, g.tempo, g.kappa,
        )
}

pub fn check_pair_in_f(
    w: u32,
    h: u32,
    mine0: Mask,
    opp0: Mask,
    next0: Mask,
    f: Mask,
    threats: ThreatMask,
    tempo: TempoKind,
    kappa: Polarity,
    c1: u32,
    c2: u32,
) -> bool {
    if tempo != TempoKind::ZERO {
        return false;
    }
    let board = rows(h, h, w);
    let cells = col_cells(h, f, w);
    let outside = board ^ cells;
    let m1 = landing(h, next0, c1);
    let m2 = landing(h, next0, c2);
    let pcells = m1 | m2;
    let start = after(next0, pcells) & cells;
    let low = on_top(w, h, winning(h, mine0), start);
    let top = rows(h, h.saturating_sub(1), w);
    let theirs = outside | ((opp0 & cells) | (pcells | low));
    let ours = mine0 | (low << 1);
    let unblocked = |d: u32, s: Mask| -> Mask {
        let both_pair = lines_at(d, m1) & lines_at(d, m2);
        s ^ (s & both_pair)
    };
    c1 < w
        && c2 < w
        && c1 != c2
        && ((f >> c1) & 1) != 0
        && ((f >> c2) & 1) != 0
        && m1 != 0
        && m2 != 0
        && (low | top) == top
        && (lines_in(1, theirs) & threats.v) == 0
        && every(|i| late(h, mine0, low, h + 1, i), 64, unblocked(h + 1, lines_in(h + 1, theirs) & threats.h))
        && every(|i| late(h, mine0, low, h + 2, i), 64, unblocked(h + 2, lines_in(h + 2, theirs) & threats.u))
        && every(|i| late(h, mine0, low, h, i), 64, unblocked(h, lines_in(h, theirs) & threats.d))
        && (kappa != Polarity::Mu || four(h, ours) || (four(h, ours | m1) && four(h, ours | m2)))
}

pub fn check_pair(c1: u32, c2: u32, g: &Goal) -> bool {
    g.footprint == (pow2(c1) | pow2(c2))
        && check_pair_in_f(
            g.w, g.h, g.mine0, g.opp0, g.next0, g.footprint, g.threats, g.tempo, g.kappa, c1, c2,
        )
}

#[allow(clippy::too_many_arguments)]
pub fn late_switch(
    h: u32,
    mine: Mask,
    low: Mask,
    fi: Mask,
    si: Mask,
    fj: Mask,
    sj: Mask,
    d: u32,
    i: u32,
) -> bool {
    let line = pow2(i) | pow2(i + d) | pow2(i + 2 * d) | pow2(i + 3 * d);
    let below = under_line(h, d, i);
    let ti = (line & si) != 0;
    let tj = (line & sj) != 0;
    if ti && tj {
        return true;
    }
    let extra = low | (cells_if(!ti, fi) | cells_if(!tj, fj));
    let m = (mine | ((extra & below) << 1)) | cells_if(tj, si) | cells_if(ti, sj);
    four(h, m)
}

fn line_anyway(h: u32, ours: Mask, f: Mask, s: Mask, other: Mask) -> bool {
    every(
        |k| four(h, (ours | other) | ((s & under(h, k)) | (f ^ (f & under(h, k))))),
        h,
        f,
    )
}

#[allow(clippy::too_many_arguments)]
pub fn check_switch_in_f(
    w: u32,
    h: u32,
    mine0: Mask,
    opp0: Mask,
    next0: Mask,
    f: Mask,
    threats: ThreatMask,
    tempo: TempoKind,
    kappa: Polarity,
    c1: u32,
    c2: u32,
) -> bool {
    if tempo != TempoKind::ZERO {
        return false;
    }
    let board = rows(h, h, w);
    let cells = col_cells(h, f, w);
    let outside = board ^ cells;
    let fi = firsts_col(h, next0, c1);
    let si = seconds_col(h, next0, c1);
    let fj = firsts_col(h, next0, c2);
    let sj = seconds_col(h, next0, c2);
    let sw_cols = column(h, h, c1) | column(h, h, c2);
    let start = (next0 & cells) ^ ((next0 & cells) & sw_cols);
    let low = on_top(w, h, winning(h, mine0), start);
    let top = rows(h, h.saturating_sub(1), w);
    let theirs = outside | ((opp0 & cells) | (low | (fi | fj)));
    let all = theirs | (si | sj);
    let ours = mine0 | (low << 1);
    c1 < w
        && c2 < w
        && c1 != c2
        && ((f >> c1) & 1) != 0
        && ((f >> c2) & 1) != 0
        && (landing(h, next0, c1) & fi) != 0
        && (landing(h, next0, c2) & fj) != 0
        && (low | top) == top
        && (lines_in(1, theirs) & threats.v) == 0
        && every(|i| late_switch(h, mine0, low, fi, si, fj, sj, h + 1, i), 64, lines_in(h + 1, all) & threats.h)
        && every(|i| late_switch(h, mine0, low, fi, si, fj, sj, h + 2, i), 64, lines_in(h + 2, all) & threats.u)
        && every(|i| late_switch(h, mine0, low, fi, si, fj, sj, h, i), 64, lines_in(h, all) & threats.d)
        && (kappa != Polarity::Mu
            || four(h, ours)
            || (line_anyway(h, ours, fi, si, sj) && line_anyway(h, ours, fj, sj, si)))
}

pub fn check_switch(c1: u32, c2: u32, g: &Goal) -> bool {
    g.footprint == (pow2(c1) | pow2(c2))
        && check_switch_in_f(
            g.w, g.h, g.mine0, g.opp0, g.next0, g.footprint, g.threats, g.tempo, g.kappa, c1, c2,
        )
}

fn with_pairs_in_f(w: u32, h: u32, next: Mask, f: Mask, n: u32, mut q: u128) -> bool {
    let mut cells = 0u128;
    for _ in 0..n {
        if q == 0 {
            return true;
        }
        let ca = (q % 32) as u32;
        let cb = ((q / 32) % 32) as u32;
        let a = landing(h, next, ca);
        let b = landing(h, next, cb);
        if ca >= w
            || cb >= w
            || ((f >> ca) & 1) == 0
            || ((f >> cb) & 1) == 0
            || a == 0
            || b == 0
            || (cells & a) != 0
            || ((cells | a) & b) != 0
        {
            return false;
        }
        cells = (cells | a) | b;
        q /= 1024;
    }
    true
}

fn blocked_by_pairs(h: u32, next: Mask, d: u32, n: u32, mut q: u128, mut s: Mask) -> bool {
    for _ in 0..n {
        if s == 0 {
            return true;
        }
        if q == 0 {
            return false;
        }
        let a = lines_at(d, landing(h, next, (q % 32) as u32));
        let b = lines_at(d, landing(h, next, ((q / 32) % 32) as u32));
        s ^= s & (a & b);
        q /= 1024;
    }
    s == 0
}

pub fn check_static_threat(tag: StaticTag, g: &Goal) -> bool {
    match tag {
        StaticTag::TooLate => check_on_top_core(
            g.w, g.h, g.mine0, g.opp0, g.next0, g.footprint, g.threats, g.tempo, g.kappa,
        ),
        StaticTag::SafePairs(pairs) => match (g.tempo, g.kappa) {
            (TempoKind::Linear { tin: false, tout }, Polarity::Nu) => {
                let board = rows(g.h, g.h, g.w);
                let cells = col_cells(g.h, g.footprint, g.w);
                let room = g.next0 & cells;
                let full_board = (g.footprint & all_cols(g.w)) == all_cols(g.w);
                let parity_ok =
                    tout || full_board || evenly_in_f(g.h, room & stripes_mask(g.h, g.w), g.footprint, 0, g.w);
                if !parity_ok || !with_pairs_in_f(g.w, g.h, g.next0, g.footprint, g.w + 1, pairs) {
                    return false;
                }
                let theirs = (board ^ cells) | (cells ^ (cells & g.mine0));
                (lines_in(1, theirs) & g.threats.v) == 0
                    && blocked_by_pairs(g.h, g.next0, g.h + 1, g.w + 1, pairs, lines_in(g.h + 1, theirs) & g.threats.h)
                    && blocked_by_pairs(g.h, g.next0, g.h + 2, g.w + 1, pairs, lines_in(g.h + 2, theirs) & g.threats.u)
                    && blocked_by_pairs(g.h, g.next0, g.h, g.w + 1, pairs, lines_in(g.h, theirs) & g.threats.d)
            }
            _ => false,
        },
        StaticTag::Steady(steady_cols) => match g.tempo {
            TempoKind::Linear { tin: false, tout } => {
                let board = rows(g.h, g.h, g.w);
                let cells_f = col_cells(g.h, g.footprint, g.w);
                let cells_c = col_cells(g.h, steady_cols, g.w);
                let outside_f = board ^ cells_f;
                let room = g.next0 & cells_f;
                let free_f = cells_f ^ (cells_f & (g.mine0 | g.opp0));
                let low = on_top(g.w, g.h, winning(g.h, g.mine0), room) & cells_c;
                let top = rows(g.h, g.h.saturating_sub(1), g.w);
                let low_ans = low & top;
                let theirs = outside_f | ((g.opp0 & cells_f) | (low | (free_f ^ (free_f & cells_c))));
                let v_theirs = outside_f | ((g.opp0 & cells_f) | room);
                let loose = ((g.opp0 & cells_f) | room)
                    ^ (((g.opp0 & cells_f) | room) & ((g.mine0 & top) << 1));
                let single_c = steady_cols == pow2(log2(steady_cols)) && steady_cols != 0;
                let full_board = (g.footprint & all_cols(g.w)) == all_cols(g.w);
                let bad_dir = |d: u32, th: Mask| -> bool {
                    let l = lines_in(d, theirs) & th;
                    let v2 = loose | (loose >> d);
                    let touch = v2 | (v2 >> (d + d));
                    let cross_out = lines_at(d, outside_f);
                    (l & (touch | cross_out)) != 0
                };
                mask_sub(steady_cols, g.footprint)
                    && evenly_in_f(g.h, room & stripes_mask(g.h, g.w), g.footprint, steady_cols, g.w)
                    && if tout {
                        g.kappa == Polarity::Nu && single_c
                    } else {
                        (low | top) == top || (full_board && g.kappa == Polarity::Nu && single_c)
                    }
                    && (g.kappa != Polarity::Mu || four(g.h, g.mine0 | (low_ans << 1)))
                    && (lines_in(1, v_theirs) & g.threats.v) == 0
                    && !bad_dir(g.h + 1, g.threats.h)
                    && !bad_dir(g.h + 2, g.threats.u)
                    && !bad_dir(g.h, g.threats.d)
            }
            _ => false,
        },
    }
}

fn lookup_branch(c: u32, moves: &[(u32, DuelBranch)]) -> Option<DuelBranch> {
    for &(c2, br) in moves {
        if c == c2 {
            return Some(br);
        }
    }
    None
}

pub fn check_duel_exit(
    g: &Goal,
    mine_s: Mask,
    opp_s: Mask,
    nx_s: Mask,
    tempo: TempoKind,
    kappa: Polarity,
    ex: DuelExit,
) -> bool {
    match ex {
        DuelExit::OnTop => {
            check_on_top_core(g.w, g.h, mine_s, opp_s, nx_s, g.footprint, g.threats, tempo, kappa)
        }
        DuelExit::Pair(c1, c2) => check_pair_in_f(
            g.w, g.h, mine_s, opp_s, nx_s, g.footprint, g.threats, tempo, kappa, c1, c2,
        ),
        DuelExit::Switch(c1, c2) => check_switch_in_f(
            g.w, g.h, mine_s, opp_s, nx_s, g.footprint, g.threats, tempo, kappa, c1, c2,
        ),
        DuelExit::Win => four(g.h, mine_s),
    }
}

/// Checks a `DuelTable` against `g`, returning the first counterexample witness on failure.
pub fn check_duel_detailed(t: &DuelTable, g: &Goal) -> Result<(), DuelCounterexample> {
    let n = t.states.len();
    let cells = col_cells(g.h, g.footprint, g.w);
    if t.cols.is_empty() || t.cols.len() > 4 || !cols_distinct_in_bounds(g.w, &t.cols) {
        return Err(DuelCounterexample::InvalidCols);
    }
    if cols_mask(&t.cols) != g.footprint {
        return Err(DuelCounterexample::FootprintMismatch);
    }
    if n == 0 {
        return Err(DuelCounterexample::EmptyStates);
    }
    let board = rows(g.h, g.h, g.w);
    let outside = board ^ cells;
    for (idx, st) in t.states.iter().enumerate() {
        let mine_s = g.mine0 | st.pb;
        let opp_s = (g.opp0 & cells) | st.ob;
        let win_m = winning(g.h, mine_s);
        if let Some(ex) = st.exit {
            if !check_duel_exit(g, mine_s, opp_s, st.nx, st.tempo, st.kappa, ex) {
                return Err(DuelCounterexample::ExitFailed { state_idx: idx, exit: ex });
            }
            continue;
        }
        if !no_direct_threats(g.h, outside | opp_s, g.threats) {
            return Err(DuelCounterexample::DirectThreatAtState {
                state_idx: idx,
                ob: st.ob,
                pb: st.pb,
                nx: st.nx,
            });
        }
        if st.kappa == Polarity::Mu && !st.tempo.can_spill() && (st.nx & cells) == 0 {
            return Err(DuelCounterexample::EmptyMuState {
                state_idx: idx,
                ob: st.ob,
                pb: st.pb,
                nx: st.nx,
            });
        }
        if st.tempo.can_handoff() {
            let ok = match st.handoff {
                None => false,
                Some((d, next_opt)) => {
                    let y = landing(g.h, st.nx, d);
                    t.cols.contains(&d)
                        && y != 0
                        && match next_opt {
                            None => (win_m & y) != 0,
                            Some(j) => {
                                j < idx
                                    && t.states.get(j).map_or(false, |sj| {
                                        sj.ob == st.ob
                                            && sj.pb == (st.pb | y)
                                            && sj.nx == next_in_col(g.h, st.nx, y, d)
                                            && sj.tempo == st.tempo.after_handoff()
                                            && sj.kappa == st.kappa
                                    })
                            }
                        }
                }
            };
            if !ok {
                return Err(DuelCounterexample::HandoffFailed {
                    state_idx: idx,
                    ob: st.ob,
                    pb: st.pb,
                    nx: st.nx,
                });
            }
        }
        for &c in &t.cols {
            let m = landing(g.h, st.nx, c);
            if m == 0 {
                continue;
            }
            let ob1 = st.ob | m;
            let nx1 = next_in_col(g.h, st.nx, m, c);
            if !no_direct_threats(g.h, outside | (g.opp0 & cells) | ob1, g.threats) {
                return Err(DuelCounterexample::OppDirectThreat {
                    state_idx: idx,
                    opp_col: c,
                    ob1,
                    pb: st.pb,
                    nx1,
                });
            }
            let Some(br) = lookup_branch(c, &st.moves) else {
                return Err(DuelCounterexample::MissingMove {
                    state_idx: idx,
                    opp_col: c,
                    ob1,
                    pb: st.pb,
                    nx1,
                });
            };
            let br_ok = match br {
                DuelBranch::WinTop => (win_m & ((m << 1) & column(g.h, g.h, c))) != 0,
                DuelBranch::ReplyWin(d) => {
                    let y = landing(g.h, nx1, d);
                    t.cols.contains(&d) && y != 0 && (win_m & y) != 0
                }
                DuelBranch::Reply(d, j) => {
                    let y = landing(g.h, nx1, d);
                    t.cols.contains(&d)
                        && y != 0
                        && j < idx
                        && t.states.get(j).map_or(false, |sj| {
                            sj.ob == ob1
                                && sj.pb == (st.pb | y)
                                && sj.nx == next_in_col(g.h, nx1, y, d)
                                && sj.tempo == st.tempo
                                && sj.kappa == st.kappa
                        })
                }
                DuelBranch::Spill(j) => {
                    st.tempo.can_spill()
                        && j < idx
                        && t.states.get(j).map_or(false, |sj| {
                            sj.ob == ob1
                                && sj.pb == st.pb
                                && sj.nx == nx1
                                && sj.tempo == st.tempo.after_spill()
                                && sj.kappa == st.tempo.spill_kappa(st.kappa)
                        })
                }
            };
            if !br_ok {
                return Err(DuelCounterexample::BranchFailed {
                    state_idx: idx,
                    opp_col: c,
                    branch: br,
                    ob1,
                    pb: st.pb,
                    nx1,
                });
            }
        }
    }
    let root = &t.states[n - 1];
    if root.ob != 0
        || root.pb != 0
        || root.nx != (g.next0 & cells)
        || root.tempo != g.tempo
        || root.kappa != g.kappa
    {
        return Err(DuelCounterexample::RootMismatch);
    }
    Ok(())
}

pub fn check_duel(t: &DuelTable, g: &Goal) -> bool {
    check_duel_detailed(t, g).is_ok()
}

pub fn mirror_threats(w: u32, h: u32, g: ThreatMask) -> ThreatMask {
    ThreatMask {
        v: mirror_mask(h, w, g.v),
        h: mirror_mask(h, w, g.h) >> (3 * (h + 1)),
        u: mirror_mask(h, w, g.d) >> (3 * (h + 2)),
        d: mirror_mask(h, w, g.u) >> (3 * h),
    }
}

pub fn mirror_goal(g: &Goal) -> Goal {
    Goal {
        w: g.w,
        h: g.h,
        mine0: mirror_mask(g.h, g.w, g.mine0),
        opp0: mirror_mask(g.h, g.w, g.opp0),
        next0: mirror_mask(g.h, g.w, g.next0),
        footprint: mirror_cols(g.w, g.footprint),
        threats: mirror_threats(g.w, g.h, g.threats),
        tempo: g.tempo,
        kappa: g.kappa,
    }
}

pub fn shift_threats(h: u32, k: u32, g: ThreatMask) -> ThreatMask {
    let s = k * (h + 1);
    if s >= 128 {
        ThreatMask::EMPTY
    } else {
        ThreatMask {
            v: g.v >> s,
            h: g.h >> s,
            u: g.u >> s,
            d: g.d >> s,
        }
    }
}

pub fn shift_threats_exact(h: u32, k: u32, g: ThreatMask) -> bool {
    let s = k * (h + 1);
    if s >= 128 {
        return g.is_empty();
    }
    ((g.v >> s) << s) == g.v
        && ((g.h >> s) << s) == g.h
        && ((g.u >> s) << s) == g.u
        && ((g.d >> s) << s) == g.d
}

pub fn shift_goal(k: u32, g: &Goal) -> Goal {
    let s = k * (g.h + 1);
    let shr = |x: Mask| if s >= 128 { 0 } else { x >> s };
    Goal {
        w: g.w.saturating_sub(k),
        h: g.h,
        mine0: shr(g.mine0),
        opp0: shr(g.opp0),
        next0: shr(g.next0),
        footprint: if k >= 128 { 0 } else { g.footprint >> k },
        threats: shift_threats(g.h, k, g.threats),
        tempo: g.tempo,
        kappa: g.kappa,
    }
}

fn check_case_lookup(g: &Goal, c: u32, opp1: Mask, nx1: Mask, branches: &[(u32, u32, C4Expr)]) -> bool {
    for (c2, d, e_sub) in branches {
        if c == *c2 {
            let r = landing(g.h, nx1, *d);
            if *d >= g.w || ((g.footprint >> *d) & 1) == 0 || r == 0 {
                return false;
            }
            let mut g_sub = *g;
            g_sub.mine0 = g.mine0 | r;
            g_sub.opp0 = opp1;
            g_sub.next0 = after(nx1, r);
            return typecheck(e_sub, &g_sub);
        }
    }
    false
}

#[allow(clippy::too_many_arguments)]
fn check_dag_reply_lookup(
    w: u32,
    h: u32,
    kappa: Polarity,
    root: &DagTree,
    mine: Mask,
    opp1: Mask,
    nx1: Mask,
    c: u32,
    replies: &[(u32, DagReply)],
) -> bool {
    for (c2, rep) in replies {
        if c == *c2 {
            return match rep {
                DagReply::ToTable(d) => {
                    let r = landing(h, nx1, *d);
                    let mine2 = mine | r;
                    let nx2 = after(nx1, r);
                    *d < w && r != 0 && root.find(mine2.wrapping_add(nx2), mine2, opp1, nx2)
                }
                DagReply::ToMirror(d) => {
                    let r = landing(h, nx1, *d);
                    let mm = mirror_mask(h, w, mine | r);
                    let mo = mirror_mask(h, w, opp1);
                    let mn = mirror_mask(h, w, after(nx1, r));
                    *d < w && r != 0 && root.find(mm.wrapping_add(mn), mm, mo, mn)
                }
                DagReply::ToExpr(d, e_sub) => {
                    let r = landing(h, nx1, *d);
                    *d < w
                        && r != 0
                        && typecheck(
                            e_sub,
                            &Goal {
                                w,
                                h,
                                mine0: mine | r,
                                opp0: opp1,
                                next0: after(nx1, r),
                                footprint: all_cols(w),
                                threats: ThreatMask::all(w, h),
                                tempo: TempoKind::ZERO,
                                kappa,
                            },
                        )
                }
            };
        }
    }
    false
}

pub fn check_dag_tree(w: u32, h: u32, kappa: Polarity, root: &DagTree, t: &DagTree) -> bool {
    match t {
        DagTree::Entry { mine, opp, next, replies } => {
            let board = rows(h, h, w);
            let wins = winning(h, *mine) & board;
            if (winning(h, *opp) & board & *next) != 0 {
                return false;
            }
            if kappa == Polarity::Mu && (*next & board) == 0 {
                return false;
            }
            for c in 0..w {
                let m = landing(h, *next, c);
                if m == 0 {
                    continue;
                }
                let opp1 = *opp | m;
                let nx1 = after(*next, m);
                if (wins & nx1) != 0 {
                    continue;
                }
                if kappa == Polarity::Nu && (nx1 & board) == 0 {
                    continue;
                }
                if !check_dag_reply_lookup(w, h, kappa, root, *mine, opp1, nx1, c, replies) {
                    return false;
                }
            }
            true
        }
        DagTree::Split { left, right, .. } => {
            check_dag_tree(w, h, kappa, root, left) && check_dag_tree(w, h, kappa, root, right)
        }
    }
}

/// Master bidirectional typechecker — exact mirror of `LeanC4PL.typecheck`.
pub fn typecheck(e: &C4Expr, g: &Goal) -> bool {
    match e {
        C4Expr::ClaimEven(c) => check_claim_even(*c, g),
        C4Expr::Pair(c1, c2) => check_pair(*c1, *c2, g),
        C4Expr::Switch(c1, c2) => check_switch(*c1, *c2, g),
        C4Expr::StaticThreat(tag) => check_static_threat(*tag, g),
        C4Expr::Duel(t) => check_duel(t, g),
        C4Expr::Frame(g1, e1, g2, e2) => {
            g.tempo == TempoKind::ZERO
                && g1.tempo == TempoKind::ZERO
                && g2.tempo == TempoKind::ZERO
                && g1.w == g.w
                && g2.w == g.w
                && g1.h == g.h
                && g2.h == g.h
                && g1.mine0 == g.mine0
                && g2.mine0 == g.mine0
                && g1.opp0 == g.opp0
                && g2.opp0 == g.opp0
                && g1.next0 == g.next0
                && g2.next0 == g.next0
                && (g1.footprint & g2.footprint) == 0
                && (g1.footprint | g2.footprint) == g.footprint
                && (g1.footprint & all_cols(g.w)) != 0
                && (g2.footprint & all_cols(g.w)) != 0
                && g.threats.subset(g1.threats.union(g2.threats))
                && g1.kappa.join(g2.kappa).ge(g.kappa)
                && typecheck(e1, g1)
                && typecheck(e2, g2)
        }
        C4Expr::Handoff(g1, e1, g2, e2) => match (g.tempo, g1.tempo, g2.tempo) {
            (
                TempoKind::Linear { tin: false, tout: tout2 },
                TempoKind::Linear { tin: false, tout: true },
                TempoKind::Linear { tin: true, tout: tout2b },
            ) => {
                tout2 == tout2b
                    && g1.w == g.w
                    && g2.w == g.w
                    && g1.h == g.h
                    && g2.h == g.h
                    && g1.mine0 == g.mine0
                    && g2.mine0 == g.mine0
                    && g1.opp0 == g.opp0
                    && g2.opp0 == g.opp0
                    && g1.next0 == g.next0
                    && g2.next0 == g.next0
                    && (g1.footprint & g2.footprint) == 0
                    && (g1.footprint | g2.footprint) == g.footprint
                    && (g1.footprint & all_cols(g.w)) != 0
                    && (g2.footprint & all_cols(g.w)) != 0
                    && g.threats.subset(g1.threats.union(g2.threats))
                    && g1.kappa.join(g2.kappa).ge(g.kappa)
                    && typecheck(e1, g1)
                    && typecheck(e2, g2)
            }
            _ => false,
        },
        C4Expr::Exchange(g1, e1, g2, e2) => {
            g.tempo == TempoKind::ZERO
                && g1.tempo == TempoKind::Swap
                && g2.tempo == TempoKind::Swap
                && g1.w == g.w
                && g2.w == g.w
                && g1.h == g.h
                && g2.h == g.h
                && g1.mine0 == g.mine0
                && g2.mine0 == g.mine0
                && g1.opp0 == g.opp0
                && g2.opp0 == g.opp0
                && g1.next0 == g.next0
                && g2.next0 == g.next0
                && (g1.footprint & g2.footprint) == 0
                && (g1.footprint | g2.footprint) == g.footprint
                && (g1.footprint & all_cols(g.w)) != 0
                && (g2.footprint & all_cols(g.w)) != 0
                && g.threats.subset(g1.threats.union(g2.threats))
                && g1.kappa.meet(g2.kappa).ge(g.kappa)
                && typecheck(e1, g1)
                && typecheck(e2, g2)
        }
        C4Expr::CaseOpp(branches) => {
            if g.tempo != TempoKind::ZERO {
                return false;
            }
            let board = rows(g.h, g.h, g.w);
            let cells = col_cells(g.h, g.footprint, g.w);
            let outside = board ^ cells;
            let wins = winning(g.h, g.mine0) & cells;
            if !no_direct_threats(g.h, outside | (g.opp0 & cells), g.threats) {
                return false;
            }
            if g.kappa == Polarity::Mu && (g.next0 & cells) == 0 {
                return false;
            }
            for c in 0..g.w {
                if ((g.footprint >> c) & 1) == 0 {
                    continue;
                }
                let m = landing(g.h, g.next0, c);
                if m == 0 {
                    continue;
                }
                let opp1 = g.opp0 | m;
                let nx1 = after(g.next0, m);
                if !no_direct_threats(g.h, outside | (opp1 & cells), g.threats) {
                    return false;
                }
                if (wins & nx1) != 0 {
                    continue;
                }
                if !check_case_lookup(g, c, opp1, nx1, branches) {
                    return false;
                }
            }
            true
        }
        C4Expr::Dag(tree) => {
            g.tempo == TempoKind::ZERO
                && g.footprint == all_cols(g.w)
                && g.threats == ThreatMask::all(g.w, g.h)
                && !four(g.h, g.opp0)
                && tree.find(g.mine0.wrapping_add(g.next0), g.mine0, g.opp0, g.next0)
                && check_dag_tree(g.w, g.h, g.kappa, tree, tree)
        }
        C4Expr::Weaken(g_inner, e_sub) => {
            let cells = col_cells(g.h, g.footprint, g.w);
            g_inner.w == g.w
                && g_inner.h == g.h
                && g_inner.footprint == g.footprint
                && g_inner.tempo == g.tempo
                && g_inner.kappa.ge(g.kappa)
                && g.threats.subset(g_inner.threats)
                && mask_sub(g_inner.mine0, g.mine0)
                && mask_sub(g.opp0 & cells, g_inner.opp0 & cells)
                && g_inner.next0 == g.next0
                && typecheck(e_sub, g_inner)
        }
        C4Expr::Mirror(e_sub) => {
            g.threats.subset(ThreatMask::all(g.w, g.h))
                && mask_sub(g.footprint, all_cols(g.w))
                && typecheck(e_sub, &mirror_goal(g))
        }
        C4Expr::Shift(k, e_sub) => {
            let rem_w = g.w.saturating_sub(*k);
            let shifted_f = if *k >= 128 { 0 } else { g.footprint >> *k };
            *k <= g.w
                && (g.footprint & all_cols(*k)) == 0
                && (*k == 0 || (shifted_f & all_cols(rem_w)) != all_cols(rem_w))
                && shift_threats_exact(g.h, *k, g.threats)
                && typecheck(e_sub, &shift_goal(*k, g))
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn empty_col_goal(w: u32, h: u32, footprint: Mask, threats: ThreatMask) -> Goal {
        let (mine0, opp0, next0) = second_start(w, h);
        Goal {
            w,
            h,
            mine0,
            opp0,
            next0,
            footprint,
            threats,
            tempo: TempoKind::ZERO,
            kappa: Polarity::Nu,
        }
    }

    #[test]
    fn valid_claim_even_and_frame_on_narrow_board() {
        // On a 3x4 board, no horizontal/diagonal 4-in-a-row exists; only vertical threats exist.
        // Partitioning columns {0} and {1, 2} via Frame with vertical threats split per region passes.
        let g = Goal::second(3, 4, Polarity::Nu);
        let t_all = ThreatMask::all(3, 4);
        assert_eq!(t_all.h, 0);
        assert_eq!(t_all.u, 0);
        assert_eq!(t_all.d, 0);

        let f0 = 1u128 << 0;
        let f1 = 1u128 << 1;
        let f2 = 1u128 << 2;
        let v0 = lines_in(1, column(4, 4, 0));
        let v1 = lines_in(1, column(4, 4, 1));
        let v2 = lines_in(1, column(4, 4, 2));

        let g0 = empty_col_goal(3, 4, f0, ThreatMask { v: v0, h: 0, u: 0, d: 0 });
        let g1 = empty_col_goal(3, 4, f1, ThreatMask { v: v1, h: 0, u: 0, d: 0 });
        let g2 = empty_col_goal(3, 4, f2, ThreatMask { v: v2, h: 0, u: 0, d: 0 });
        let g12 = empty_col_goal(3, 4, f1 | f2, ThreatMask { v: v1 | v2, h: 0, u: 0, d: 0 });

        assert!(typecheck(&C4Expr::ClaimEven(0), &g0));
        assert!(typecheck(&C4Expr::ClaimEven(1), &g1));
        assert!(typecheck(&C4Expr::ClaimEven(2), &g2));

        let e12 = C4Expr::Frame(
            Box::new(g1),
            Box::new(C4Expr::ClaimEven(1)),
            Box::new(g2),
            Box::new(C4Expr::ClaimEven(2)),
        );
        assert!(typecheck(&e12, &g12));

        let e012 = C4Expr::Frame(
            Box::new(g0),
            Box::new(C4Expr::ClaimEven(0)),
            Box::new(g12),
            Box::new(e12),
        );
        assert!(typecheck(&e012, &g));
        assert!(typecheck(&C4Expr::Mirror(Box::new(e012)), &g));
    }

    #[test]
    fn reject_claim_even_on_odd_height_column() {
        // On a 3x5 board, each column has odd remaining height (5), so ClaimEven must be rejected.
        let g0 = empty_col_goal(3, 5, 1u128 << 0, ThreatMask { v: lines_in(1, column(5, 5, 0)), h: 0, u: 0, d: 0 });
        assert!(!typecheck(&C4Expr::ClaimEven(0), &g0));
    }

    #[test]
    fn reject_frame_with_cross_boundary_horizontal_threat() {
        // On a 4x4 board, columns {0, 1} and {2, 3} are disjoint, BUT horizontal 4-in-a-row
        // lines cross the boundary between {0, 1} and {2, 3}! Even if each side tries to claim
        // vertical + horizontal threats locally, neither region can stop the opponent from
        // completing a cross-boundary horizontal threat at row 0 (even row).
        let g = Goal::second(4, 4, Polarity::Nu);
        let t_all = ThreatMask::all(4, 4);
        assert_ne!(t_all.h, 0, "4x4 must have cross-boundary horizontal threats");

        let f_left = (1u128 << 0) | (1u128 << 1);
        let f_right = (1u128 << 2) | (1u128 << 3);

        // Attempt 1: omit cross-boundary horizontal threats from both subgoals -> Frame must reject (union doesn't cover g.threats).
        let t_v_left = ThreatMask { v: lines_in(1, column(4, 4, 0) | column(4, 4, 1)), h: 0, u: 0, d: 0 };
        let t_v_right = ThreatMask { v: lines_in(1, column(4, 4, 2) | column(4, 4, 3)), h: 0, u: 0, d: 0 };
        let g_left = empty_col_goal(4, 4, f_left, t_v_left);
        let g_right = empty_col_goal(4, 4, f_right, t_v_right);
        let e_left = C4Expr::Pair(0, 1);
        let e_right = C4Expr::Pair(2, 3);
        let bad_frame_uncovered = C4Expr::Frame(
            Box::new(g_left),
            Box::new(e_left.clone()),
            Box::new(g_right),
            Box::new(e_right.clone()),
        );
        assert!(!typecheck(&bad_frame_uncovered, &g));

        // Attempt 2: assign cross-boundary horizontal threats to left subgoal -> left Pair(0, 1) must reject
        // because opponent can play row 0 in cols 0,1 and outside cols 2,3!
        let mut g_left_all_h = g_left;
        g_left_all_h.threats.h = t_all.h;
        g_left_all_h.threats.u = t_all.u;
        g_left_all_h.threats.d = t_all.d;
        let bad_frame_assigned = C4Expr::Frame(
            Box::new(g_left_all_h),
            Box::new(e_left),
            Box::new(g_right),
            Box::new(e_right),
        );
        assert!(!typecheck(&bad_frame_assigned, &g));
    }

    #[test]
    fn reject_frame_with_overlapping_footprints() {
        let g = Goal::second(3, 4, Polarity::Nu);
        let v01 = ThreatMask { v: lines_in(1, column(4, 4, 0) | column(4, 4, 1)), h: 0, u: 0, d: 0 };
        let v12 = ThreatMask { v: lines_in(1, column(4, 4, 1) | column(4, 4, 2)), h: 0, u: 0, d: 0 };
        let g1 = empty_col_goal(3, 4, (1u128 << 0) | (1u128 << 1), v01);
        let g2 = empty_col_goal(3, 4, (1u128 << 1) | (1u128 << 2), v12);
        let bad = C4Expr::Frame(
            Box::new(g1),
            Box::new(C4Expr::Pair(0, 1)),
            Box::new(g2),
            Box::new(C4Expr::Pair(1, 2)),
        );
        assert!(!typecheck(&bad, &g));
    }

    #[test]
    fn reject_handoff_without_tempo_obligation() {
        // Linear Handoff requires subgoal 1 to spill (tout=true) and subgoal 2 to accept (tin=true).
        // Using TempoKind::ZERO on both subgoals must be rejected.
        let g = Goal::second(2, 4, Polarity::Nu);
        let g0 = empty_col_goal(2, 4, 1u128 << 0, ThreatMask { v: lines_in(1, column(4, 4, 0)), h: 0, u: 0, d: 0 });
        let g1 = empty_col_goal(2, 4, 1u128 << 1, ThreatMask { v: lines_in(1, column(4, 4, 1)), h: 0, u: 0, d: 0 });
        let bad = C4Expr::Handoff(
            Box::new(g0),
            Box::new(C4Expr::ClaimEven(0)),
            Box::new(g1),
            Box::new(C4Expr::ClaimEven(1)),
        );
        assert!(!typecheck(&bad, &g));
    }

    #[test]
    fn reject_duel_missing_opponent_move_branch() {
        let g = empty_col_goal(2, 4, (1u128 << 0) | (1u128 << 1), ThreatMask::all(2, 4));
        let dt = DuelTable {
            cols: vec![0, 1],
            states: vec![DuelState {
                ob: g.opp0,
                pb: g.mine0,
                nx: g.next0,
                tempo: TempoKind::ZERO,
                kappa: Polarity::Nu,
                exit: None,
                handoff: None,
                // Missing all opponent column moves!
                moves: vec![],
            }],
        };
        assert!(!typecheck(&C4Expr::Duel(dt.clone()), &g));
        let ce = check_duel_detailed(&dt, &g);
        assert!(matches!(ce, Err(DuelCounterexample::MissingMove { opp_col: 0, .. })));
    }
}
