//! Parser, translator, and compressor for `slean-connect4/strategies/*.txt` into
//! kernel-verified `C4Lang` `DagTree` proofs.

use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::*;
use c4pl_oracle::compose::{synthesize_plan, PlanConfig};
use c4pl_oracle::duel_solver::{solve_duel, DuelSolveConfig};
use std::collections::{HashMap, HashSet};

#[derive(Clone, Debug)]
pub enum ParsedPlan {
    /// Lowercase digit: normal reply (may still be settled by built-in rules).
    Normal,
    /// `G~`: steady columns.
    Steady,
    /// `G.`: answer on top in all columns.
    AllOnTop,
    /// `C04_/,13!*.`: explicit group list `(cols, dir_bits, must_win, dynamic_wins)`.
    Groups(Vec<(Vec<u32>, u8, bool, bool)>),
}

#[derive(Clone, Debug)]
pub struct StrategyToken {
    pub col: u32,
    pub plan: ParsedPlan,
}

#[derive(Clone, Debug)]
pub struct ParsedStrategy {
    pub open_col: Option<u32>,
    pub tokens: Vec<StrategyToken>,
}

fn parse_digit(b: u8) -> Option<u32> {
    if (b'0'..=b'9').contains(&b) {
        Some((b - b'0') as u32)
    } else if (b'a'..=b'u').contains(&b) {
        Some((b - b'a' + 10) as u32)
    } else {
        None
    }
}

/// Parse a `slean-connect4` strategy text file (matching `Search/Strategy.lean:answersOf`).
pub fn parse_strategy_tokens(text: &str, has_opening: bool) -> Result<ParsedStrategy, String> {
    let bytes = text.as_bytes();
    let mut i = 0usize;
    let skip_ws = |idx: &mut usize| {
        while *idx < bytes.len() && bytes[*idx] <= 32 {
            *idx += 1;
        }
    };
    let open_col = if has_opening {
        skip_ws(&mut i);
        if i >= bytes.len() {
            return Err("empty strategy text".into());
        }
        let d = parse_digit(bytes[i])
            .ok_or_else(|| format!("expected opening digit at byte {}", i))?;
        i += 1;
        Some(d)
    } else {
        None
    };

    let mut tokens = Vec::new();
    while i < bytes.len() {
        skip_ws(&mut i);
        if i >= bytes.len() {
            break;
        }
        let c = bytes[i];
        i += 1;
        if let Some(d) = parse_digit(c) {
            tokens.push(StrategyToken {
                col: d,
                plan: ParsedPlan::Normal,
            });
        } else if (b'A'..=b'Z').contains(&c) {
            let d = (c - b'A') as u32;
            skip_ws(&mut i);
            if i >= bytes.len() {
                return Err("unexpected EOF after capital move".into());
            }
            if bytes[i] == b'~' {
                i += 1;
                tokens.push(StrategyToken {
                    col: d,
                    plan: ParsedPlan::Steady,
                });
            } else if bytes[i] == b'.' {
                i += 1;
                tokens.push(StrategyToken {
                    col: d,
                    plan: ParsedPlan::AllOnTop,
                });
            } else {
                let mut groups = Vec::new();
                let mut cur_cols = Vec::new();
                let mut dir_bits = 0u8;
                let mut must_win = false;
                let mut dyn_wins = false;
                loop {
                    skip_ws(&mut i);
                    if i >= bytes.len() {
                        return Err("unterminated group annotation".into());
                    }
                    let ch = bytes[i];
                    i += 1;
                    if let Some(gc) = parse_digit(ch) {
                        cur_cols.push(gc);
                    } else if ch == b'_' {
                        dir_bits |= 1;
                    } else if ch == b'/' {
                        dir_bits |= 2;
                    } else if ch == b'\\' {
                        dir_bits |= 4;
                    } else if ch == b'!' {
                        must_win = true;
                    } else if ch == b'*' {
                        dyn_wins = true;
                    } else if ch == b',' || ch == b'.' {
                        groups.push((cur_cols, dir_bits, must_win, dyn_wins));
                        cur_cols = Vec::new();
                        dir_bits = 0;
                        must_win = false;
                        dyn_wins = false;
                        if ch == b'.' {
                            break;
                        }
                    } else {
                        return Err(format!("unexpected char '{}' in group at {}", ch as char, i));
                    }
                }
                tokens.push(StrategyToken {
                    col: d,
                    plan: ParsedPlan::Groups(groups),
                });
            }
        } else {
            return Err(format!("unexpected char '{}' at byte {}", c as char, i));
        }
    }

    Ok(ParsedStrategy { open_col, tokens })
}

#[derive(Clone, Debug, Default)]
pub struct StrategyBuildStats {
    pub original_entries: usize,
    pub emitted_entries: usize,
    pub settled_too_late: usize,
    pub settled_safe_pairs: usize,
    pub settled_steady: usize,
    pub settled_pair_switch: usize,
    pub settled_duel_or_compose: usize,
    pub pruned_by_compress: usize,
    pub mirror_hits: usize,
}

/// Exact recursive line cover matching `Search/Basic.lean:cover`, encoding pairs in 10-bit chunks
/// `1024 * q + 32 * cb + ca` (exact match for `LeanC4PL.withPairsInF`!).
fn cover_lines(
    cells: &[(Mask, u32)],
    lines: &[Mask],
    used: u64,
    pairs: &mut Vec<(usize, usize)>,
    budget: &mut usize,
) -> bool {
    if *budget == 0 {
        return false;
    }
    *budget -= 1;
    for &l in lines {
        let covered = pairs
            .iter()
            .any(|&(a, b)| ((cells[a].0 | cells[b].0) & !l) == 0);
        if !covered {
            for a in 0..cells.len() {
                if ((used >> a) & 1) == 0 && (cells[a].0 & l) != 0 {
                    for b in (a + 1)..cells.len() {
                        if ((used >> b) & 1) == 0 && (cells[b].0 & l) != 0 {
                            pairs.push((a, b));
                            if cover_lines(cells, lines, used | (1 << a) | (1 << b), pairs, budget) {
                                return true;
                            }
                            pairs.pop();
                        }
                    }
                }
            }
            return false;
        }
    }
    true
}

fn encode_pairs(cells: &[(Mask, u32)], pairs: &[(usize, usize)]) -> u128 {
    let mut q = 0u128;
    for &(a, b) in pairs.iter().rev() {
        q = q * 1024 + 32 * (cells[b].1 as u128) + (cells[a].1 as u128);
    }
    q
}


#[derive(Clone, Debug, PartialEq, Eq)]
pub(crate) enum SleanSettled {
    No,
    Block(u128),
    Plan(u128),
    Switch(u128),
}

fn slean_lines_of(h: u32, x: Mask) -> Option<Vec<Mask>> {
    let mut ls = Vec::new();
    for d in [1, h + 1, h + 2, h] {
        let mut a = lines_in(d, x);
        while a != 0 {
            let b = a & a.wrapping_neg();
            a ^= b;
            if ls.len() >= 48 {
                return None;
            }
            let two = b | (b << d);
            ls.push(two | (two << (2 * d)));
        }
    }
    Some(ls)
}

fn slean_late_line(h: u32, mine: Mask, low: Mask, mut line: Mask) -> bool {
    let mut below: Mask = 0;
    while line != 0 {
        let b = line & line.wrapping_neg();
        line ^= b;
        let i = log2(b);
        below |= b - (1u128 << (i - i % (h + 1)));
    }
    four(h, mine | ((low & below) << 1))
}

fn slean_harmless(h: u32, mine: Mask, low: Mask, x: Mask) -> bool {
    if !four(h, x) {
        return true;
    }
    if lines_in(1, x) != 0 {
        return false;
    }
    match slean_lines_of(h, x) {
        Some(ls) => ls.into_iter().all(|l| slean_late_line(h, mine, low, l)),
        None => false,
    }
}

fn slean_pair_rest(cells: &[(Mask, u32)], pairs: &[(usize, usize)]) -> Vec<(usize, usize)> {
    let mut out = pairs.to_vec();
    let mut rest: Option<usize> = None;
    for i in 0..cells.len() {
        if !out.iter().any(|&(a, b)| a == i || b == i) {
            match rest {
                None => rest = Some(i),
                Some(j) => {
                    out.push((j, i));
                    rest = None;
                }
            }
        }
    }
    out
}

fn slean_block_all(w: u32, h: u32, mine: Mask, next: Mask) -> Option<u128> {
    let board = rows(h, h, w);
    let theirs = board ^ mine;
    if lines_in(1, theirs) != 0 {
        return None;
    }
    let ls = slean_lines_of(h, theirs)?;
    let mut cells = Vec::new();
    for c in 0..w {
        let a = landing(h, next, c);
        if a != 0 {
            cells.push((a, c));
        }
    }
    let mut pairs = Vec::new();
    let mut budget = 400usize;
    if !cover_lines(&cells, &ls, 0, &mut pairs, &mut budget) {
        return None;
    }
    Some(encode_pairs(&cells, &pairs))
}

fn slean_pair_up(
    h: u32,
    win: bool,
    mine: Mask,
    opp: Mask,
    low: Mask,
    cells: &[(Mask, u32)],
) -> Option<u128> {
    let sure = opp | low;
    if !slean_harmless(h, mine, low, sure) {
        return None;
    }
    let mut all = sure;
    for &(a, _) in cells {
        if !slean_harmless(h, mine, low, sure | a) {
            return None;
        }
        all |= a;
    }
    if lines_in(1, all) != 0 {
        return None;
    }
    let ls: Vec<Mask> = slean_lines_of(h, all)?
        .into_iter()
        .filter(|&l| !slean_late_line(h, mine, low, l))
        .collect();
    let ours = mine | (low << 1);
    if !win || four(h, ours) {
        let mut pairs = Vec::new();
        let mut budget = 400usize;
        if cover_lines(cells, &ls, 0, &mut pairs, &mut budget) {
            return Some(encode_pairs(cells, &slean_pair_rest(cells, &pairs)));
        }
        return None;
    }
    let good: Vec<bool> = cells.iter().map(|&(a, _)| four(h, ours | a)).collect();
    let mut budget = 400usize;
    for i in 0..cells.len() {
        if good[i] {
            for j in (i + 1)..cells.len() {
                if good[j] {
                    let mut pairs = vec![(i, j)];
                    let used = (1u64 << i) | (1u64 << j);
                    if cover_lines(cells, &ls, used, &mut pairs, &mut budget) {
                        return Some(encode_pairs(cells, &slean_pair_rest(cells, &pairs)));
                    }
                }
            }
        }
    }
    None
}

fn slean_settled_plain(w: u32, h: u32, win: bool, mine: Mask, opp: Mask, next: Mask) -> SleanSettled {
    if !win {
        if let Some(q) = slean_block_all(w, h, mine, next) {
            return SleanSettled::Block(q);
        }
    }
    let board = rows(h, h, w);
    let top_row = board ^ rows(h, h.saturating_sub(1), w);
    let start = next & board;
    let w_mine = winning(h, mine);
    let low = on_top(w, h, w_mine, start);
    if (low & top_row) == 0 && (!win || four(h, mine | (low << 1))) && slean_harmless(h, mine, low, opp | low) {
        return SleanSettled::Plan(0);
    }
    // `split`
    let mut must: Vec<(Mask, u32)> = Vec::new();
    let mut may: Vec<(Mask, u32, Mask)> = Vec::new();
    let mut r_low = low;
    for c in 0..w {
        let a = landing(h, next, c);
        if a != 0 {
            let col = column(h, h, c);
            let one = low & col;
            let up = after(next, a) & col;
            let two = on_top(w, h, w_mine, up);
            let odd = (one & top_row) != 0;
            if (two & top_row) != 0 {
                if odd {
                    return SleanSettled::No;
                }
            } else if odd {
                must.push((a, c));
                r_low = r_low ^ one ^ two;
            } else {
                may.push((a, c, one ^ two));
            }
        }
    }
    if must.len() % 2 == 0 {
        if !must.is_empty() {
            if let Some(q) = slean_pair_up(h, win, mine, opp, r_low, &must) {
                return SleanSettled::Plan(q);
            }
        }
        if must.len() <= 2 {
            for i in 0..may.len() {
                for j in (i + 1)..may.len() {
                    let (a, c, x) = may[i];
                    let (b, d, y) = may[j];
                    let mut cells = must.clone();
                    cells.push((a, c));
                    cells.push((b, d));
                    if let Some(q) = slean_pair_up(h, win, mine, opp, r_low ^ x ^ y, &cells) {
                        return SleanSettled::Plan(q);
                    }
                }
            }
        }
    } else {
        for &(a, c, x) in &may {
            let mut cells = must.clone();
            cells.push((a, c));
            if let Some(q) = slean_pair_up(h, win, mine, opp, r_low ^ x, &cells) {
                return SleanSettled::Plan(q);
            }
        }
    }
    SleanSettled::No
}

#[allow(clippy::too_many_arguments)]
fn slean_late_switch_line(
    h: u32,
    mine: Mask,
    low: Mask,
    e1: Mask,
    o1: Mask,
    e2: Mask,
    o2: Mask,
    line: Mask,
) -> bool {
    let mut l = line;
    let mut below: Mask = 0;
    while l != 0 {
        let b = l & l.wrapping_neg();
        l ^= b;
        let i = log2(b);
        below |= b - (1u128 << (i - i % (h + 1)));
    }
    let mut lo = low;
    let mut got = mine;
    if (line & o1) == 0 {
        lo |= e1;
    } else {
        got |= o2;
    }
    if (line & o2) == 0 {
        lo |= e2;
    } else {
        got |= o1;
    }
    four(h, got | ((lo & below) << 1))
}

#[allow(clippy::too_many_arguments)]
fn slean_switch_up(
    h: u32,
    win: bool,
    mine: Mask,
    opp: Mask,
    low: Mask,
    e1: Mask,
    o1: Mask,
    e2: Mask,
    o2: Mask,
    cells: &[(Mask, u32)],
) -> Option<u128> {
    let mut all = opp | low | e1 | e2;
    for &(a, _) in cells {
        all |= a;
    }
    if lines_in(1, all) != 0 {
        return None;
    }
    all |= o1 | o2;
    let mut ls = Vec::new();
    for d in [h + 1, h + 2, h] {
        let mut a = lines_in(d, all);
        while a != 0 {
            let b = a & a.wrapping_neg();
            a ^= b;
            let two = b | (b << d);
            let l = two | (two << (2 * d));
            if (l & o1) != 0 && (l & o2) != 0 {
                continue;
            }
            if slean_late_switch_line(h, mine, low, e1, o1, e2, o2, l) {
                continue;
            }
            let hit_cnt = cells.iter().filter(|&&(ac, _)| (ac & l) != 0).count();
            if ls.len() >= 48 || hit_cnt < 2 {
                return None;
            }
            ls.push(l);
        }
    }
    let mut pairs = Vec::new();
    let mut budget = 400usize;
    if !cover_lines(cells, &ls, 0, &mut pairs, &mut budget) {
        return None;
    }
    if win {
        let ours = mine | (low << 1);
        if !four(h, ours) {
            for (e, o, other) in [(e2, o2, o1), (e1, o1, o2)] {
                let mut x = e;
                while x != 0 {
                    let b = x & x.wrapping_neg();
                    x ^= b;
                    let mask_below = b - 1;
                    if !four(h, ours | other | (o & mask_below) | (e & !mask_below)) {
                        return None;
                    }
                }
            }
        }
    }
    Some(encode_pairs(cells, &slean_pair_rest(cells, &pairs)))
}

fn slean_settled_switch(w: u32, h: u32, win: bool, mine: Mask, opp: Mask, next: Mask) -> SleanSettled {
    let board = rows(h, h, w);
    let top_row = board ^ rows(h, h.saturating_sub(1), w);
    let start = next & board;
    let w_mine = winning(h, mine);
    let low = on_top(w, h, w_mine, start);
    if (low & top_row) == 0 {
        return SleanSettled::No;
    }
    let mut must: Vec<(Mask, u32, Mask, Mask)> = Vec::new();
    let mut may: Vec<(Mask, u32, Mask, Mask)> = Vec::new();
    let mut l_base: Mask = 0;
    for c in 0..w {
        let a = landing(h, next, c);
        if a != 0 {
            let col = column(h, h, c);
            let one = low & col;
            let up = after(next, a) & col;
            let two = on_top(w, h, w_mine, up);
            if (one & top_row) != 0 {
                must.push((a, c, one, two));
            } else {
                l_base |= one;
                if (two & top_row) == 0 {
                    may.push((a, c, one, two));
                }
            }
        }
    }
    if must.len() < 2 || must.len() > 5 {
        return SleanSettled::No;
    }
    for i in 0..must.len() {
        for j in (i + 1)..must.len() {
            let mut cells: Vec<(Mask, u32)> = Vec::new();
            let mut lf = l_base;
            for k in 0..must.len() {
                if k != i && k != j {
                    let (a, c, _, two) = must[k];
                    cells.push((a, c));
                    lf |= two;
                }
            }
            let (_, ci, ei, _) = must[i];
            let (_, cj, ej, _) = must[j];
            let first: u128 = 32 * (cj as u128) + (ci as u128);
            let oi = (ei << 1) & board;
            let oj = (ej << 1) & board;
            if cells.len() % 2 == 0 {
                if let Some(q) = slean_switch_up(h, win, mine, opp, lf, ei, oi, ej, oj, &cells) {
                    return SleanSettled::Switch(1024 * q + first);
                }
            } else {
                for &(a, c, one, two) in &may {
                    let lw = (lf & !one) | two;
                    let mut c2 = cells.clone();
                    c2.push((a, c));
                    if let Some(q) = slean_switch_up(h, win, mine, opp, lw, ei, oi, ej, oj, &c2) {
                        return SleanSettled::Switch(1024 * q + first);
                    }
                }
            }
        }
    }
    SleanSettled::No
}

pub(crate) fn slean_settled_exact(g: &Goal) -> SleanSettled {
    let win = g.kappa == Polarity::Mu;
    match slean_settled_plain(g.w, g.h, win, g.mine0, g.opp0, g.next0) {
        SleanSettled::No => slean_settled_switch(g.w, g.h, win, g.mine0, g.opp0, g.next0),
        r => r,
    }
}

fn decode_pairs_vec(mut q: u128) -> Vec<(u32, u32)> {
    let mut out = Vec::new();
    while q != 0 {
        let ca = (q % 32) as u32;
        let cb = ((q / 32) % 32) as u32;
        out.push((ca, cb));
        q /= 1024;
    }
    out
}

fn build_framed_pairs_and_switch(g: &Goal, groups: &[(bool, u32, u32)]) -> Option<C4Expr> {
    let mut used_f: Mask = 0;
    for &(_, c1, c2) in groups {
        used_f |= (1u128 << c1) | (1u128 << c2);
    }
    let rest_f = g.footprint & !used_f;
    let mut parts: Vec<(Goal, C4Expr)> = Vec::new();
    let mut rem_th = g.threats;
    let mut any_mu = false;

    if rest_f != 0 {
        let rest_probe = Goal {
            footprint: rest_f,
            threats: rem_th,
            kappa: Polarity::Nu,
            ..*g
        };
        let rest_blk = c4pl_oracle::compose::threats_blocked_by_ontop(&rest_probe, rest_f);
        let rest_mu = Goal {
            footprint: rest_f,
            threats: rest_blk,
            kappa: g.kappa,
            ..*g
        };
        let rest_nu = Goal {
            footprint: rest_f,
            threats: rest_blk,
            kappa: Polarity::Nu,
            ..*g
        };
        let tl = C4Expr::StaticThreat(StaticTag::TooLate);
        if g.kappa == Polarity::Mu && typecheck(&tl, &rest_mu) {
            parts.push((rest_mu, tl));
            any_mu = true;
        } else if typecheck(&tl, &rest_nu) {
            parts.push((rest_nu, tl));
        } else {
            return None;
        }
        rem_th = ThreatMask {
            v: rem_th.v & !rest_blk.v,
            h: rem_th.h & !rest_blk.h,
            u: rem_th.u & !rest_blk.u,
            d: rem_th.d & !rest_blk.d,
        };
    }

    for (idx, &(is_sw, c1, c2)) in groups.iter().enumerate() {
        let gf = (1u128 << c1) | (1u128 << c2);
        let is_last = idx + 1 == groups.len();
        let sub_th = if is_last {
            rem_th
        } else if is_sw {
            let probe = Goal {
                footprint: gf,
                threats: rem_th,
                kappa: Polarity::Nu,
                ..*g
            };
            c4pl_oracle::compose::threats_blocked_by_switch(&probe, gf, c1, c2)
        } else {
            let probe = Goal {
                footprint: gf,
                threats: rem_th,
                kappa: Polarity::Nu,
                ..*g
            };
            c4pl_oracle::compose::threats_blocked_by_pair(&probe, gf, c1, c2)
        };
        let sub_e = if is_sw {
            C4Expr::Switch(c1, c2)
        } else {
            C4Expr::Pair(c1, c2)
        };
        let need_mu = g.kappa == Polarity::Mu && !any_mu;
        let g_mu = Goal {
            footprint: gf,
            threats: sub_th,
            kappa: Polarity::Mu,
            ..*g
        };
        let g_nu = Goal {
            footprint: gf,
            threats: sub_th,
            kappa: Polarity::Nu,
            ..*g
        };
        if need_mu && typecheck(&sub_e, &g_mu) {
            parts.push((g_mu, sub_e));
            any_mu = true;
        } else if (!is_last || !need_mu) && typecheck(&sub_e, &g_nu) {
            parts.push((g_nu, sub_e));
        } else {
            return None;
        }
        rem_th = ThreatMask {
            v: rem_th.v & !sub_th.v,
            h: rem_th.h & !sub_th.h,
            u: rem_th.u & !sub_th.u,
            d: rem_th.d & !sub_th.d,
        };
    }

    if g.kappa == Polarity::Mu && !any_mu {
        return None;
    }
    let (mut acc_g, mut acc_e) = parts.remove(0);
    for (pg, pe) in parts {
        let mg = Goal {
            footprint: acc_g.footprint | pg.footprint,
            threats: ThreatMask {
                v: acc_g.threats.v | pg.threats.v,
                h: acc_g.threats.h | pg.threats.h,
                u: acc_g.threats.u | pg.threats.u,
                d: acc_g.threats.d | pg.threats.d,
            },
            kappa: if acc_g.kappa == Polarity::Mu || pg.kappa == Polarity::Mu {
                Polarity::Mu
            } else {
                Polarity::Nu
            },
            ..*g
        };
        acc_e = C4Expr::Frame(Box::new(acc_g), Box::new(acc_e), Box::new(pg), Box::new(pe));
        acc_g = mg;
    }
    if acc_g == *g && typecheck(&acc_e, g) {
        return Some(acc_e);
    }
    let w_e = C4Expr::Weaken(Box::new(acc_g), Box::new(acc_e));
    if typecheck(&w_e, g) {
        return Some(w_e);
    }
    None
}

/// Like `build_framed_pairs_and_switch`, but allows each group `(is_sw, c1, c2)` to absorb extra
/// `rest` columns (up to 4 total cols) via a 1-state `Duel` with `Pair`/`Switch` exit, using exact
/// per-group blocked threat masks (`threats_blocked_by_pair` / `threats_blocked_by_switch`)!
fn build_framed_expanded(g: &Goal, groups: &[(bool, u32, u32, Vec<u32>)]) -> Option<C4Expr> {
    let mut used_f: Mask = 0;
    for (_, _, _, extra) in groups {
        for &c in extra {
            used_f |= 1u128 << c;
        }
    }
    for &( _, c1, c2, _) in groups {
        used_f |= (1u128 << c1) | (1u128 << c2);
    }
    let rest_f = g.footprint & !used_f;
    let mut parts: Vec<(Goal, C4Expr)> = Vec::new();
    let mut rem_th = g.threats;
    let mut any_mu = false;

    if rest_f != 0 {
        let rest_probe = Goal {
            footprint: rest_f,
            threats: rem_th,
            kappa: Polarity::Nu,
            ..*g
        };
        let rest_blk = c4pl_oracle::compose::threats_blocked_by_ontop(&rest_probe, rest_f);
        let rest_mu = Goal {
            footprint: rest_f,
            threats: rest_blk,
            kappa: g.kappa,
            ..*g
        };
        let rest_nu = Goal {
            footprint: rest_f,
            threats: rest_blk,
            kappa: Polarity::Nu,
            ..*g
        };
        let tl = C4Expr::StaticThreat(StaticTag::TooLate);
        if g.kappa == Polarity::Mu && typecheck(&tl, &rest_mu) {
            parts.push((rest_mu, tl));
            any_mu = true;
        } else if typecheck(&tl, &rest_nu) {
            parts.push((rest_nu, tl));
        } else {
            return None;
        }
        rem_th = ThreatMask {
            v: rem_th.v & !rest_blk.v,
            h: rem_th.h & !rest_blk.h,
            u: rem_th.u & !rest_blk.u,
            d: rem_th.d & !rest_blk.d,
        };
    }

    for (idx, (is_sw, c1, c2, extra)) in groups.iter().enumerate() {
        let mut cols = vec![*c1, *c2];
        cols.extend_from_slice(extra);
        if cols.len() > 4 {
            return None;
        }
        let mut gf: Mask = 0;
        for &c in &cols {
            gf |= 1u128 << c;
        }
        let is_last = idx + 1 == groups.len();
        let sub_th = if is_last {
            rem_th
        } else if *is_sw {
            let probe = Goal {
                footprint: gf,
                threats: rem_th,
                kappa: Polarity::Nu,
                ..*g
            };
            c4pl_oracle::compose::threats_blocked_by_switch(&probe, gf, *c1, *c2)
        } else {
            let probe = Goal {
                footprint: gf,
                threats: rem_th,
                kappa: Polarity::Nu,
                ..*g
            };
            c4pl_oracle::compose::threats_blocked_by_pair(&probe, gf, *c1, *c2)
        };
        let make_expr = |kappa: Polarity| -> C4Expr {
            if cols.len() == 2 {
                if *is_sw {
                    C4Expr::Switch(*c1, *c2)
                } else {
                    C4Expr::Pair(*c1, *c2)
                }
            } else {
                let cells = col_cells(g.h, gf, g.w);
                let ex = if *is_sw {
                    DuelExit::Switch(*c1, *c2)
                } else {
                    DuelExit::Pair(*c1, *c2)
                };
                C4Expr::Duel(DuelTable {
                    cols: cols.clone(),
                    states: vec![DuelState {
                        ob: 0,
                        pb: 0,
                        nx: g.next0 & cells,
                        tempo: TempoKind::ZERO,
                        kappa,
                        exit: Some(ex),
                        handoff: None,
                        moves: Vec::new(),
                    }],
                })
            }
        };
        let need_mu = g.kappa == Polarity::Mu && !any_mu;
        let g_mu = Goal {
            footprint: gf,
            threats: sub_th,
            kappa: Polarity::Mu,
            ..*g
        };
        let g_nu = Goal {
            footprint: gf,
            threats: sub_th,
            kappa: Polarity::Nu,
            ..*g
        };
        let e_mu = make_expr(Polarity::Mu);
        let e_nu = make_expr(Polarity::Nu);
        if need_mu && typecheck(&e_mu, &g_mu) {
            parts.push((g_mu, e_mu));
            any_mu = true;
        } else if (!is_last || !need_mu) && typecheck(&e_nu, &g_nu) {
            parts.push((g_nu, e_nu));
        } else {
            return None;
        }
        rem_th = ThreatMask {
            v: rem_th.v & !sub_th.v,
            h: rem_th.h & !sub_th.h,
            u: rem_th.u & !sub_th.u,
            d: rem_th.d & !sub_th.d,
        };
    }

    if g.kappa == Polarity::Mu && !any_mu {
        return None;
    }
    let (mut acc_g, mut acc_e) = parts.remove(0);
    for (pg, pe) in parts {
        let mg = Goal {
            footprint: acc_g.footprint | pg.footprint,
            threats: ThreatMask {
                v: acc_g.threats.v | pg.threats.v,
                h: acc_g.threats.h | pg.threats.h,
                u: acc_g.threats.u | pg.threats.u,
                d: acc_g.threats.d | pg.threats.d,
            },
            kappa: if acc_g.kappa == Polarity::Mu || pg.kappa == Polarity::Mu {
                Polarity::Mu
            } else {
                Polarity::Nu
            },
            ..*g
        };
        acc_e = C4Expr::Frame(Box::new(acc_g), Box::new(acc_e), Box::new(pg), Box::new(pe));
        acc_g = mg;
    }
    if acc_g == *g && typecheck(&acc_e, g) {
        return Some(acc_e);
    }
    let w_e = C4Expr::Weaken(Box::new(acc_g), Box::new(acc_e));
    if typecheck(&w_e, g) {
        return Some(w_e);
    }
    None
}

fn try_framed_with_rest_absorb(g: &Goal, base_grps: &[(bool, u32, u32)]) -> Option<C4Expr> {
    if let Some(e) = build_framed_pairs_and_switch(g, base_grps) {
        return Some(e);
    }
    let mut used_f: Mask = 0;
    for &(_, c1, c2) in base_grps {
        used_f |= (1u128 << c1) | (1u128 << c2);
    }
    let rest_cols: Vec<u32> = (0..g.w)
        .filter(|&c| ((g.footprint & !used_f) >> c) & 1 != 0)
        .collect();
    // Try absorbing 1 rest column into one group
    for gi in 0..base_grps.len() {
        for &rc in &rest_cols {
            let grps: Vec<(bool, u32, u32, Vec<u32>)> = base_grps
                .iter()
                .enumerate()
                .map(|(i, &(sw, a, b))| (sw, a, b, if i == gi { vec![rc] } else { vec![] }))
                .collect();
            if let Some(e) = build_framed_expanded(g, &grps) {
                return Some(e);
            }
        }
    }
    // Try absorbing 2 rest columns into one group
    for gi in 0..base_grps.len() {
        for i in 0..rest_cols.len() {
            for j in (i + 1)..rest_cols.len() {
                let grps: Vec<(bool, u32, u32, Vec<u32>)> = base_grps
                    .iter()
                    .enumerate()
                    .map(|(k, &(sw, a, b))| {
                        (sw, a, b, if k == gi { vec![rest_cols[i], rest_cols[j]] } else { vec![] })
                    })
                    .collect();
                if let Some(e) = build_framed_expanded(g, &grps) {
                    return Some(e);
                }
            }
        }
    }
    None
}

/// Unroll a settled `SleanSettled::Plan(pairs)` by 1..=depth plies via `C4Expr::CaseOpp`
/// whenever cross-region `late` or `ours` prevents a single flat `Frame(Pair, Pair, TooLate)`.
fn unroll_plan_case_opp(
    g: &Goal,
    pairs: &[(u32, u32)],
    depth: u32,
    cfg: PlanConfig,
) -> Option<C4Expr> {
    let grps: Vec<(bool, u32, u32)> = pairs.iter().map(|&(a, b)| (false, a, b)).collect();
    if let Some(e) = build_framed_pairs_and_switch(g, &grps) {
        return Some(e);
    }
    let tl = C4Expr::StaticThreat(StaticTag::TooLate);
    if typecheck(&tl, g) {
        return Some(tl);
    }
    if g.kappa == Polarity::Nu {
        if let Some(q) = slean_block_all(g.w, g.h, g.mine0, g.next0) {
            let sp = C4Expr::StaticThreat(StaticTag::SafePairs(q));
            if typecheck(&sp, g) {
                return Some(sp);
            }
        }
    }
    if depth == 0 {
        let hgrps: Vec<(Vec<u32>, u8, bool, bool)> = pairs
            .iter()
            .map(|&(a, b)| (vec![a, b], 7u8, false, true))
            .collect();
        if let Some(e) = try_hinted_groups(g, &hgrps, cfg.duel_cfg) {
            return Some(e);
        }
        return synthesize_plan(g, cfg);
    }
    let board = rows(g.h, g.h, g.w);
    let wins = winning(g.h, g.mine0) & board;
    let mut branches: Vec<(u32, u32, C4Expr)> = Vec::new();
    for c in 0..g.w {
        let m = landing(g.h, g.next0, c);
        if m == 0 {
            continue;
        }
        let opp1 = g.opp0 | m;
        let nx1 = after(g.next0, m);
        if four(g.h, opp1) {
            return None;
        }
        if (wins & nx1) != 0 {
            continue;
        }
        // Choose reply per `plan`: if `c` is in an active pair `(a, b)`, reply in partner and remove pair;
        // else reply on top in `c`.
        let mut reply_d = c;
        let mut next_pairs = pairs.to_vec();
        if let Some(pos) = pairs.iter().position(|&(a, b)| a == c || b == c) {
            let (a, b) = pairs[pos];
            reply_d = if a == c { b } else { a };
            next_pairs.remove(pos);
        }
        let r = landing(g.h, nx1, reply_d);
        if r == 0 {
            return None;
        }
        let g_sub = Goal {
            mine0: g.mine0 | r,
            opp0: opp1,
            next0: after(nx1, r),
            ..*g
        };
        let e_sub = unroll_plan_case_opp(&g_sub, &next_pairs, depth - 1, cfg)?;
        branches.push((c, reply_d, e_sub));
    }
    let expr = C4Expr::CaseOpp(branches);
    typecheck(&expr, g).then_some(expr)
}

/// Check `slean-connect4`'s exact `settled` (`Search/Basic.lean`) so we walk the strategy text
/// in 100% lockstep with `Search/Strategy.lean:levels`, then translate any settled plan into a
/// verified `C4Expr`!
fn try_builtin_settled(g: &Goal, cfg: PlanConfig) -> Result<Option<(C4Expr, &'static str)>, String> {
    match slean_settled_exact(g) {
        SleanSettled::No => Ok(None),
        SleanSettled::Block(q) => {
            let e = C4Expr::StaticThreat(StaticTag::SafePairs(q));
            if typecheck(&e, g) {
                Ok(Some((e, "safePairs")))
            } else {
                Err(format!("slean settled as block({}) but C4Lang SafePairs failed", q))
            }
        }
        SleanSettled::Plan(0) => {
            let e = C4Expr::StaticThreat(StaticTag::TooLate);
            if typecheck(&e, g) {
                Ok(Some((e, "tooLate")))
            } else {
                Err("slean settled as plan(0) but C4Lang TooLate failed".to_string())
            }
        }
        SleanSettled::Plan(q) => {
            let pairs = decode_pairs_vec(q);
            let grps: Vec<(bool, u32, u32)> = pairs.iter().map(|&(a, b)| (false, a, b)).collect();
            if let Some(e) = try_framed_with_rest_absorb(g, &grps) {
                return Ok(Some((e, "pairSwitch")));
            }
            let orders: Vec<Vec<(u32, u32)>> = if pairs.len() == 2 {
                vec![pairs.clone(), vec![pairs[1], pairs[0]]]
            } else {
                vec![pairs.clone()]
            };
            for ord in &orders {
                for &db in &[0u8, 7u8] {
                    if g.kappa == Polarity::Mu {
                        for wi in 0..ord.len() {
                            let hgrps: Vec<(Vec<u32>, u8, bool, bool)> = ord
                                .iter()
                                .enumerate()
                                .map(|(i, &(a, b))| (vec![a, b], db, i == wi, true))
                                .collect();
                            if let Some(e) = try_hinted_groups(g, &hgrps, cfg.duel_cfg) {
                                return Ok(Some((e, "pairSwitch")));
                            }
                        }
                    } else {
                        let hgrps: Vec<(Vec<u32>, u8, bool, bool)> = ord
                            .iter()
                            .map(|&(a, b)| (vec![a, b], db, false, true))
                            .collect();
                        if let Some(e) = try_hinted_groups(g, &hgrps, cfg.duel_cfg) {
                            return Ok(Some((e, "pairSwitch")));
                        }
                    }
                }
            }
            if let Some(e) = synthesize_plan(g, cfg) {
                return Ok(Some((e, "pairSwitch")));
            }
            if let Some(e) = unroll_plan_case_opp(g, &pairs, 3, cfg) {
                return Ok(Some((e, "pairSwitch")));
            }
            Err(format!("slean settled as plan({:?}) but C4Lang synthesis failed (mine={}, opp={}, next={})", pairs, g.mine0, g.opp0, g.next0))
        }
        SleanSettled::Switch(q) => {
            let pairs = decode_pairs_vec(q);
            let grps: Vec<(bool, u32, u32)> = pairs
                .iter()
                .enumerate()
                .map(|(i, &(a, b))| (i == 0, a, b))
                .collect();
            if let Some(e) = try_framed_with_rest_absorb(g, &grps) {
                return Ok(Some((e, "pairSwitch")));
            }
            for &db in &[0u8, 7u8] {
                if g.kappa == Polarity::Mu {
                    for wi in 0..pairs.len() {
                        let hgrps: Vec<(Vec<u32>, u8, bool, bool)> = pairs
                            .iter()
                            .enumerate()
                            .map(|(i, &(a, b))| (vec![a, b], db, i == wi, true))
                            .collect();
                        if let Some(e) = try_hinted_groups(g, &hgrps, cfg.duel_cfg) {
                            return Ok(Some((e, "pairSwitch")));
                        }
                    }
                } else {
                    let hgrps: Vec<(Vec<u32>, u8, bool, bool)> = pairs
                        .iter()
                        .map(|&(a, b)| (vec![a, b], db, false, true))
                        .collect();
                    if let Some(e) = try_hinted_groups(g, &hgrps, cfg.duel_cfg) {
                        return Ok(Some((e, "pairSwitch")));
                    }
                }
            }
            if let Some(e) = synthesize_plan(g, cfg) {
                return Ok(Some((e, "pairSwitch")));
            }
            Err(format!("slean settled as switch({:?}) but C4Lang synthesis failed", pairs))
        }
    }
}

/// Synthesize a verified `C4Expr` for an explicit `slean-connect4` group annotation
/// `groups = [(cols, dir_bits, must_win, dyn_wins), ...]`.
fn synthesize_from_hint(g: &Goal, plan: &ParsedPlan, cfg: PlanConfig) -> Option<C4Expr> {
    match plan {
        ParsedPlan::AllOnTop => {
            let e = C4Expr::StaticThreat(StaticTag::TooLate);
            if typecheck(&e, g) {
                return Some(e);
            }
            synthesize_plan(g, cfg)
        }
        ParsedPlan::Steady => {
            let mut scfg = cfg;
            scfg.try_steady = true;
            synthesize_plan(g, scfg)
        }
        ParsedPlan::Groups(groups) => {
            if let Some(e) = try_hinted_groups(g, groups, cfg.duel_cfg) {
                return Some(e);
            }
            synthesize_plan(g, cfg)
        }
        ParsedPlan::Normal => synthesize_plan(g, cfg),
    }
}

/// Hint-guided translation of `slean-connect4` `Groups` annotations into `Frame` + `Duel`.
fn try_hinted_groups(
    g: &Goal,
    groups: &[(Vec<u32>, u8, bool, bool)],
    duel_cfg: DuelSolveConfig,
) -> Option<C4Expr> {
    if groups.is_empty() {
        let e = C4Expr::StaticThreat(StaticTag::TooLate);
        return typecheck(&e, g).then_some(e);
    }
    if let Some(e) = try_hinted_groups_inner(g, groups, duel_cfg) {
        return Some(e);
    }
    let mut used_cols: Mask = 0;
    for (cols, _, _, _) in groups {
        for &c in cols {
            used_cols |= 1u128 << c;
        }
    }
    let rest_f = g.footprint & !used_cols;
    let rest_cols: Vec<u32> = (0..g.w).filter(|&c| ((rest_f >> c) & 1) != 0).collect();

    if !rest_cols.is_empty() {
        let target_idxs: Vec<usize> = {
            let mut v: Vec<usize> = groups
                .iter()
                .enumerate()
                .filter(|(_, (cols, _, mw, _))| *mw && cols.len() < 4)
                .map(|(i, _)| i)
                .collect();
            if v.is_empty() {
                v = groups
                    .iter()
                    .enumerate()
                    .filter(|(_, (cols, _, _, _))| cols.len() < 4)
                    .map(|(i, _)| i)
                    .collect();
            }
            v
        };
        for &idx in &target_idxs {
            for &rc in &rest_cols {
                let base_db = groups[idx].1;
                for &db in &[base_db, 7u8, base_db | 1, base_db | 2, base_db | 4, 3, 5, 6] {
                    let mut g2 = groups.to_vec();
                    g2[idx].0.push(rc);
                    g2[idx].1 = db;
                    if let Some(e) = try_hinted_groups_inner(g, &g2, duel_cfg) {
                        return Some(e);
                    }
                }
            }
        }
        for &idx in &target_idxs {
            if groups[idx].0.len() <= 2 && rest_cols.len() >= 2 {
                for i in 0..rest_cols.len() {
                    for j in (i + 1)..rest_cols.len() {
                        let base_db = groups[idx].1;
                        for &db in &[base_db, 7u8] {
                            let mut g2 = groups.to_vec();
                            g2[idx].0.push(rest_cols[i]);
                            g2[idx].0.push(rest_cols[j]);
                            g2[idx].1 = db;
                            if let Some(e) = try_hinted_groups_inner(g, &g2, duel_cfg) {
                                return Some(e);
                            }
                        }
                    }
                }
            }
        }
        for &idx in &target_idxs {
            if groups[idx].0.len() == 3 && rest_cols.len() >= 2 {
                let base_db = groups[idx].1;
                for drop_pos in 0..3 {
                    for i in 0..rest_cols.len() {
                        for j in (i + 1)..rest_cols.len() {
                            for &db in &[base_db, 7u8] {
                                let mut g2 = groups.to_vec();
                                g2[idx].0.remove(drop_pos);
                                g2[idx].0.push(rest_cols[i]);
                                g2[idx].0.push(rest_cols[j]);
                                g2[idx].1 = db;
                                if let Some(e) = try_hinted_groups_inner(g, &g2, duel_cfg) {
                                    return Some(e);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    if groups.len() >= 2 {
        for i in 0..groups.len() {
            for j in (i + 1)..groups.len() {
                if groups[i].0.len() + groups[j].0.len() <= 4 {
                    let base_dirs = groups[i].1 | groups[j].1;
                    for &db in &[base_dirs, 7u8, 0u8] {
                        let mut g2 = Vec::with_capacity(groups.len() - 1);
                        let mut merged_cols = groups[i].0.clone();
                        merged_cols.extend_from_slice(&groups[j].0);
                        let merged_mw = groups[i].2 || groups[j].2;
                        let merged_dyn = groups[i].3 || groups[j].3;
                        for (k, grp) in groups.iter().enumerate() {
                            if k == i {
                                g2.push((merged_cols.clone(), db, merged_mw, merged_dyn));
                            } else if k != j {
                                g2.push(grp.clone());
                            }
                        }
                        if let Some(e) = try_hinted_groups_inner(g, &g2, duel_cfg) {
                            return Some(e);
                        }
                    }
                }
            }
        }
    }
    None
}

fn try_hinted_groups_inner(
    g: &Goal,
    groups: &[(Vec<u32>, u8, bool, bool)],
    duel_cfg: DuelSolveConfig,
) -> Option<C4Expr> {
    if groups.is_empty() {
        let e = C4Expr::StaticThreat(StaticTag::TooLate);
        return typecheck(&e, g).then_some(e);
    }

    let mut remaining_f = g.footprint;
    let mut remaining_g = g.threats;
    let mut parts: Vec<(Goal, C4Expr)> = Vec::new();

    let mut used_cols: Mask = 0;
    let mut gfs: Vec<Mask> = Vec::with_capacity(groups.len());
    for (cols, _, _, _) in groups {
        let mut gf: Mask = 0;
        for &c in cols {
            gf |= 1u128 << c;
        }
        used_cols |= gf;
        gfs.push(gf);
    }
    let rest_f = remaining_f & !used_cols;

    let any_win_group = groups.iter().any(|(_, _, w, _)| *w);
    let mut mu_satisfied = false;

    if rest_f != 0 {
        let rest_probe = Goal {
            footprint: rest_f,
            threats: remaining_g,
            kappa: Polarity::Nu,
            ..*g
        };
        let rest_blocked = c4pl_oracle::compose::threats_blocked_by_ontop(&rest_probe, rest_f);
        let rest_expr = C4Expr::StaticThreat(StaticTag::TooLate);
        let want_rest_mu = g.kappa == Polarity::Mu && !any_win_group;
        let rest_goal_mu = Goal {
            footprint: rest_f,
            threats: rest_blocked,
            kappa: Polarity::Mu,
            ..*g
        };
        let rest_goal_nu = Goal {
            footprint: rest_f,
            threats: rest_blocked,
            kappa: Polarity::Nu,
            ..*g
        };
        if want_rest_mu && typecheck(&rest_expr, &rest_goal_mu) {
            parts.push((rest_goal_mu, rest_expr));
            mu_satisfied = true;
            remaining_f &= !rest_f;
            remaining_g = ThreatMask {
                v: remaining_g.v & !rest_blocked.v,
                h: remaining_g.h & !rest_blocked.h,
                u: remaining_g.u & !rest_blocked.u,
                d: remaining_g.d & !rest_blocked.d,
            };
        } else if typecheck(&rest_expr, &rest_goal_nu) {
            parts.push((rest_goal_nu, rest_expr));
            remaining_f &= !rest_f;
            remaining_g = ThreatMask {
                v: remaining_g.v & !rest_blocked.v,
                h: remaining_g.h & !rest_blocked.h,
                u: remaining_g.u & !rest_blocked.u,
                d: remaining_g.d & !rest_blocked.d,
            };
        } else {
            return None;
        }
    }

    // Pre-assign every line already containing a `mine0` disc in group `k` to group `k`!
    // These lines are trivially blocked at 0 cost by group `k`, so live threat distribution
    // matches `slean-connect4`'s `linesIn d ((opp | low) | free)` cleanly.
    let mut pre_mine_threats: Vec<ThreatMask> = vec![ThreatMask::EMPTY; groups.len()];
    for (idx, &gf) in gfs.iter().enumerate() {
        let mine_g = col_cells(g.h, gf, g.w) & g.mine0;
        let tm = ThreatMask {
            v: remaining_g.v & lines_at(1, mine_g),
            h: remaining_g.h & lines_at(g.h + 1, mine_g),
            u: remaining_g.u & lines_at(g.h + 2, mine_g),
            d: remaining_g.d & lines_at(g.h, mine_g),
        };
        pre_mine_threats[idx] = tm;
        remaining_g = ThreatMask {
            v: remaining_g.v & !tm.v,
            h: remaining_g.h & !tm.h,
            u: remaining_g.u & !tm.u,
            d: remaining_g.d & !tm.d,
        };
    }

    let occ = g.mine0 | g.opp0;
    // Now solve each hinted group in order; last group gets all remaining live threats!
    for (idx, (cols, dir_bits, must_win, _dyn)) in groups.iter().enumerate() {
        let gf = gfs[idx];
        let g_kappa = if *must_win {
            Polarity::Mu
        } else if g.kappa == Polarity::Mu && !any_win_group && !mu_satisfied && idx + 1 == groups.len() {
            Polarity::Mu
        } else {
            Polarity::Nu
        };

        let is_last = idx + 1 == groups.len();
        let live_threats = if is_last {
            remaining_g
        } else {
            let mut later_f: Mask = 0;
            for &lf in &gfs[(idx + 1)..] {
                later_f |= lf;
            }
            let free_g = col_cells(g.h, gf, g.w) & !occ;
            let free_later = col_cells(g.h, later_f, g.w) & !occ;
            let pick_dir = |d: u32, rem: Mask, force_all: bool| -> Mask {
                let touch_free = rem & lines_at(d, free_g);
                if force_all {
                    touch_free
                } else {
                    touch_free & !lines_at(d, free_later)
                }
            };
            ThreatMask {
                v: remaining_g.v & lines_at(1, free_g),
                h: pick_dir(g.h + 1, remaining_g.h, (dir_bits & 1) != 0),
                u: pick_dir(g.h + 2, remaining_g.u, (dir_bits & 2) != 0),
                d: pick_dir(g.h, remaining_g.d, (dir_bits & 4) != 0),
            }
        };

        let g_threats = ThreatMask {
            v: live_threats.v | pre_mine_threats[idx].v,
            h: live_threats.h | pre_mine_threats[idx].h,
            u: live_threats.u | pre_mine_threats[idx].u,
            d: live_threats.d | pre_mine_threats[idx].d,
        };

        let sub_g = Goal {
            footprint: gf,
            threats: g_threats,
            tempo: TempoKind::Linear {
                tin: false,
                tout: false,
            },
            kappa: g_kappa,
            ..*g
        };

        let sub_e = if cols.len() == 2 {
            let p = C4Expr::Pair(cols[0], cols[1]);
            let s = C4Expr::Switch(cols[0], cols[1]);
            if typecheck(&p, &sub_g) {
                Some(p)
            } else if typecheck(&s, &sub_g) {
                Some(s)
            } else {
                solve_duel(&sub_g, duel_cfg).map(C4Expr::Duel)
            }
        } else {
            solve_duel(&sub_g, duel_cfg).map(C4Expr::Duel)
        };
        let Some(sub_e) = sub_e else {
            if std::env::var("C4PL_DEBUG").is_ok() {
                eprintln!(
                    "DEBUG group {} cols={:?} kappa={:?} dir_bits={} failed (live_v={}, live_h={}, live_u={}, live_d={})",
                    idx,
                    cols,
                    g_kappa,
                    dir_bits,
                    live_threats.v.count_ones(),
                    live_threats.h.count_ones(),
                    live_threats.u.count_ones(),
                    live_threats.d.count_ones()
                );
            }
            return None;
        };

        if g_kappa == Polarity::Mu {
            mu_satisfied = true;
        }
        parts.push((sub_g, sub_e));
        remaining_f &= !gf;
        remaining_g = ThreatMask {
            v: remaining_g.v & !live_threats.v,
            h: remaining_g.h & !live_threats.h,
            u: remaining_g.u & !live_threats.u,
            d: remaining_g.d & !live_threats.d,
        };
    }

    if remaining_f != 0 || parts.is_empty() {
        return None;
    }

    // Fold parts with `C4Expr::Frame`
    let (mut acc_g, mut acc_e) = parts.remove(0);
    for (pg, pe) in parts {
        let merged = Goal {
            footprint: acc_g.footprint | pg.footprint,
            threats: ThreatMask {
                v: acc_g.threats.v | pg.threats.v,
                h: acc_g.threats.h | pg.threats.h,
                u: acc_g.threats.u | pg.threats.u,
                d: acc_g.threats.d | pg.threats.d,
            },
            kappa: if acc_g.kappa == Polarity::Mu || pg.kappa == Polarity::Mu {
                Polarity::Mu
            } else {
                Polarity::Nu
            },
            ..*g
        };
        acc_e = C4Expr::Frame(Box::new(acc_g), Box::new(acc_e), Box::new(pg), Box::new(pe));
        acc_g = merged;
    }

    if acc_g == *g && typecheck(&acc_e, g) {
        return Some(acc_e);
    }
    let w_expr = C4Expr::Weaken(Box::new(acc_g), Box::new(acc_e));
    if typecheck(&w_expr, g) {
        return Some(w_expr);
    }
    None
}

/// Build a balanced binary search `DagTree` from `(key, mine, opp, next, replies)` entries.
pub fn build_balanced_dag(entries: &mut [(Mask, Mask, Mask, Mask, Vec<(u32, DagReply)>)]) -> DagTree {
    entries.sort_by_key(|e| e.0);
    fn rec(slice: &[(Mask, Mask, Mask, Mask, Vec<(u32, DagReply)>)]) -> DagTree {
        assert!(!slice.is_empty());
        if slice.len() == 1 {
            let (_, mine, opp, next, ref replies) = slice[0];
            return DagTree::Entry {
                mine,
                opp,
                next,
                replies: replies.clone(),
            };
        }
        let mid = slice.len() / 2;
        let key = slice[mid - 1].0;
        DagTree::Split {
            left: Box::new(rec(&slice[..mid])),
            key,
            right: Box::new(rec(&slice[mid..])),
        }
    }
    rec(entries)
}

/// Translate a `slean-connect4` strategy text file into a fully verified `C4Expr::Dag`.
/// If `compress` is true, also attempts to settle internal nodes early with generalized
/// `C4Lang` rules (`Duel` + `Pair`/`Switch` exits, `Handoff`, `Exchange`, `Frame`) and prunes
/// unreachable entries!
pub fn build_dag_from_strategy(
    w: u32,
    h: u32,
    has_opening: bool,
    kappa: Polarity,
    text: &str,
    compress: bool,
    plan_cfg: PlanConfig,
) -> Result<(Option<u32>, DagTree, StrategyBuildStats), String> {
    let parsed = parse_strategy_tokens(text, has_opening)?;
    let root_goal = match parsed.open_col {
        Some(c) => Goal::first(w, h, c, kappa),
        None => Goal::second(w, h, kappa),
    };

    let board = rows(h, h, w);
    let mut stats = StrategyBuildStats::default();

    // Step 1: BFS-walk the strategy file exactly as `Search/Strategy.lean:levels` does
    // to collect every `(mine, opp, next)` entry and its raw moves `(c -> (d, plan))`.
    #[derive(Clone)]
    struct RawEntry {
        mine: Mask,
        opp: Mask,
        next: Mask,
        moves: Vec<(u32, u32, ParsedPlan, Option<C4Expr>)>,
    }

    let mut raw_entries: Vec<RawEntry> = Vec::new();
    let mut seen: HashSet<Mask> = HashSet::new();
    let mut level: Vec<(Mask, Mask, Mask)> = vec![(root_goal.mine0, root_goal.opp0, root_goal.next0)];
    seen.insert(root_goal.mine0 + root_goal.next0);

    let mut tok_idx = 0usize;
    while !level.is_empty() {
        let mut next_level = Vec::new();
        for (mine, opp, next) in level {
            let wins = winning(h, mine) & board;
            let mut moves = Vec::new();
            for c in 0..w {
                let m = landing(h, next, c);
                let next1 = after(next, m);
                if m == 0 || (wins & next1) != 0 {
                    continue;
                }
                if tok_idx >= parsed.tokens.len() {
                    return Err(format!(
                        "strategy text ended early at entry {} col {} (tok_idx={})",
                        raw_entries.len(),
                        c,
                        tok_idx
                    ));
                }
                let tok = &parsed.tokens[tok_idx];
                tok_idx += 1;
                let d = tok.col;
                let opp1 = opp | m;
                let r = landing(h, next1, d);
                if r == 0 {
                    return Err(format!("illegal reply col {} at entry {}", d, raw_entries.len()));
                }
                let mine2 = mine | r;
                let next2 = after(next1, r);

                let g2 = Goal::full_board(w, h, mine2, opp1, next2, kappa);

                let leaf_expr = match &tok.plan {
                    ParsedPlan::Normal => {
                        // Check if slean's exact `settled` handles it!
                        if let Some((expr, kind)) = try_builtin_settled(&g2, plan_cfg)
                            .map_err(|e| format!("at entry {} col {} -> {}: {}", raw_entries.len(), c, d, e))?
                        {
                            match kind {
                                "tooLate" => stats.settled_too_late += 1,
                                "safePairs" => stats.settled_safe_pairs += 1,
                                "pairSwitch" => stats.settled_pair_switch += 1,
                                _ => {}
                            }
                            Some(expr)
                        } else {
                            None
                        }
                    }
                    _ => {
                        let expr = synthesize_from_hint(&g2, &tok.plan, plan_cfg).ok_or_else(|| {
                            let heights: Vec<u32> = (0..w)
                                .map(|col| {
                                    let bit_c = landing(h, next2, col);
                                    if bit_c == 0 { h } else { log2(bit_c) - col * (h + 1) }
                                })
                                .collect();
                            format!(
                                "failed to synthesize C4Expr for hinted plan {:?} at entry {} col {} -> {} (heights={:?}, mine={}, opp={}, next={})",
                                tok.plan,
                                raw_entries.len(),
                                c,
                                d,
                                heights,
                                mine2,
                                opp1,
                                next2
                            )
                        })?;
                        match tok.plan {
                            ParsedPlan::Steady => stats.settled_steady += 1,
                            ParsedPlan::AllOnTop => stats.settled_too_late += 1,
                            _ => stats.settled_duel_or_compose += 1,
                        }
                        Some(expr)
                    }
                };

                if leaf_expr.is_none() {
                    let k = mine2 + next2;
                    let mk = mirror_mask(h, w, mine2) + mirror_mask(h, w, next2);
                    if !seen.contains(&k) && !seen.contains(&mk) {
                        seen.insert(k);
                        next_level.push((mine2, opp1, next2));
                    }
                }
                moves.push((c, d, tok.plan.clone(), leaf_expr));
            }
            raw_entries.push(RawEntry {
                mine,
                opp,
                next,
                moves,
            });
        }
        level = next_level;
    }

    stats.original_entries = raw_entries.len();

    // Map key -> index in raw_entries
    let mut key_to_idx: HashMap<Mask, usize> = HashMap::new();
    for (idx, e) in raw_entries.iter().enumerate() {
        key_to_idx.insert(e.mine + e.next, idx);
    }

    // Optional compression pass: try settling internal nodes early with generalized C4Lang rules!
    let mut compressed_exprs: HashMap<Mask, C4Expr> = HashMap::new();
    if compress {
        for (idx, e) in raw_entries.iter().enumerate() {
            if idx == 0 {
                continue; // keep root in table
            }
            let g = Goal::full_board(w, h, e.mine, e.opp, e.next, kappa);
            if let Some(expr) = synthesize_plan(&g, plan_cfg) {
                compressed_exprs.insert(e.mine + e.next, expr);
            }
        }
    }

    // Reachability DFS from root (pruning any subtrees subsumed by `compressed_exprs`)
    let mut reachable: HashSet<Mask> = HashSet::new();
    let mut stack = vec![root_goal.mine0 + root_goal.next0];
    reachable.insert(root_goal.mine0 + root_goal.next0);

    let mut final_entries: Vec<(Mask, Mask, Mask, Mask, Vec<(u32, DagReply)>)> = Vec::new();
    let mut visited_build: HashSet<Mask> = HashSet::new();

    while let Some(cur_k) = stack.pop() {
        if !visited_build.insert(cur_k) {
            continue;
        }
        let idx = *key_to_idx
            .get(&cur_k)
            .ok_or_else(|| format!("missing entry for key {}", cur_k))?;
        let re = &raw_entries[idx];
        let mut replies = Vec::new();
        for (c, d, _plan, leaf_opt) in &re.moves {
            if let Some(expr) = leaf_opt {
                replies.push((*c, DagReply::ToExpr(*d, Box::new(expr.clone()))));
                continue;
            }
            let m = landing(h, re.next, *c);
            let next1 = after(re.next, m);
            let r = landing(h, next1, *d);
            let mine2 = re.mine | r;
            let next2 = after(next1, r);
            let k2 = mine2 + next2;
            let mk2 = mirror_mask(h, w, mine2) + mirror_mask(h, w, next2);

            if let Some(ce) = compressed_exprs.get(&k2) {
                stats.pruned_by_compress += 1;
                replies.push((*c, DagReply::ToExpr(*d, Box::new(ce.clone()))));
                continue;
            }
            if let Some(ce_m) = compressed_exprs.get(&mk2) {
                let mir_e = C4Expr::Mirror(Box::new(ce_m.clone()));
                let g2 = Goal::full_board(w, h, mine2, re.opp | m, next2, kappa);
                if typecheck(&mir_e, &g2) {
                    stats.pruned_by_compress += 1;
                    replies.push((*c, DagReply::ToExpr(*d, Box::new(mir_e))));
                    continue;
                }
            }

            if key_to_idx.contains_key(&k2) {
                replies.push((*c, DagReply::ToTable(*d)));
                if reachable.insert(k2) {
                    stack.push(k2);
                }
            } else if key_to_idx.contains_key(&mk2) {
                stats.mirror_hits += 1;
                replies.push((*c, DagReply::ToMirror(*d)));
                if reachable.insert(mk2) {
                    stack.push(mk2);
                }
            } else {
                return Err(format!(
                    "dangling child key={} (mirror={}) from entry {} col {} -> {}",
                    k2, mk2, idx, c, d
                ));
            }
        }
        final_entries.push((cur_k, re.mine, re.opp, re.next, replies));
    }

    stats.emitted_entries = final_entries.len();
    let tree = build_balanced_dag(&mut final_entries);

    // Final self-check in Rust before returning!
    let dag_expr = C4Expr::Dag(tree.clone());
    if !typecheck(&dag_expr, &root_goal) {
        return Err("translated C4Expr::Dag failed Rust c4pl_core::typecheck!".into());
    }

    Ok((parsed.open_col, tree, stats))
}
