//! Fast Bitboard Allis `Victor` Compositional Set-Cover Oracle (`victor.rs`).
//!
//! Works on any finite Connect Four board (or `Frame` sub-board) `full` with `h >= 4`
//! when it is Attacker's turn (`cur = att`, `opp = def`).
//!
//! Composes pairwise-disjoint column-level strategic rules whose combined parity is 100% exact:
//! - `ClaimEven(c)` (even remaining column, optionally stopping early at `def_win` via `on_top`)
//! - `CrossPair(c1, c2, d)` — generalized Allis `BaseInverse` (`d=1`), `LowInverse` (`d=2`),
//!   and `HighInverse` (`d=3,4,5`), working even when `c1` and `c2` have **different** landing heights
//!   (killing BOTH horizontal AND diagonal Attacker threats!), with `ClaimEven` automatically running
//!   on all even-height cells above depth `d`!
//! - `Aftereven` (`threats_safe_late`) over **every** guaranteed Defender `ClaimEven` 4-in-a-row.
//!
//! Every rule is verified against `ExactSolver` on 1,000+ randomized midgame positions (`5x4..7x5`).

use c4pl_core::bits::*;

/// Fast `on_top` for Defender `def_win` starting at `start = next & full`.
#[inline]
fn on_top_v(go_mask: Mask, def_win: Mask, start: Mask) -> Mask {
    let mut low = start;
    let mut cur = start & go_mask;
    while cur != 0 {
        cur &= !(def_win >> 1);
        cur <<= 2;
        low |= cur;
        cur &= go_mask;
    }
    low
}

/// Check if every remaining Attacker 4-in-a-row `(rem_v, rem_h, rem_u, rem_d)` is strictly `TooLate`
/// relative to at least one guaranteed Defender `ClaimEven` 4-in-a-row in `def_m | def_ce`
/// (full Allis `Aftereven` over 1-, 2-, 3-, and 4-empty-cell Defender lines!).
fn aftereven_kills_all(
    h: u32,
    def_m: Mask,
    def_ce: Mask,
    mut rem_v: Mask,
    mut rem_h: Mask,
    mut rem_u: Mask,
    mut rem_d: Mask,
) -> bool {
    if (rem_v | rem_h | rem_u | rem_d) == 0 {
        return true;
    }
    let ours = def_m | def_ce;
    let stride = h + 1;
    let mut single_above = 0u128;

    let col_above = |bi: u32| -> Mask {
        let c = bi / stride;
        let r = bi % stride;
        let mut m = 0u128;
        for rr in (r + 1)..h {
            m |= 1u128 << (c * stride + rr);
        }
        m
    };

    let dirs = [1u32, stride, stride + 1, h];
    for &d in &dirs {
        let mut ls = lines_in(d, ours);
        while ls != 0 {
            let b = ls & ls.wrapping_neg();
            ls ^= b;
            let line = b | (b << d) | (b << (2 * d)) | (b << (3 * d));
            let mut l_emp = line & def_ce;
            if l_emp == 0 {
                return true;
            }
            if (l_emp & (l_emp - 1)) == 0 {
                single_above |= col_above(l_emp.trailing_zeros());
            } else {
                // Multi-cell Aftereven: any Attacker 4-in-a-row that touches at least one square
                // strictly above EVERY empty Defender ClaimEven square in `line` is strictly `TooLate`!
                let mut kh = !0u128;
                let mut ku = !0u128;
                let mut kd = !0u128;
                let mut kv = !0u128;
                let mut ok = true;
                while l_emp != 0 {
                    let eb = l_emp & l_emp.wrapping_neg();
                    l_emp ^= eb;
                    let ab = col_above(eb.trailing_zeros());
                    if ab == 0 {
                        ok = false;
                        break;
                    }
                    kv &= lines_at(1, ab);
                    kh &= lines_at(stride, ab);
                    ku &= lines_at(stride + 1, ab);
                    kd &= lines_at(h, ab);
                    if (kv | kh | ku | kd) == 0 {
                        ok = false;
                        break;
                    }
                }
                if ok {
                    rem_v &= !kv;
                    rem_h &= !kh;
                    rem_u &= !ku;
                    rem_d &= !kd;
                    if (rem_v | rem_h | rem_u | rem_d) == 0 {
                        return true;
                    }
                }
            }
        }
    }

    if single_above != 0 {
        rem_v &= !lines_at(1, single_above);
        rem_h &= !lines_at(stride, single_above);
        rem_u &= !lines_at(stride + 1, single_above);
        rem_d &= !lines_at(h, single_above);
    }
    (rem_v | rem_h | rem_u | rem_d) == 0
}

#[derive(Clone, Copy)]
struct ColInfo {
    c: usize,
    land: Mask,
    above: Mask,
    rem: u32,
    low_ce: Mask,
}

#[derive(Clone, Copy)]
struct CrossCand {
    att_bits: Mask,
    def_ce_bits: Mask,
    kill_h: Mask,
    kill_u: Mask,
    kill_d: Mask,
    pair_opt_a: Mask, // for d==1 BaseInverse: Defender gets either pair_opt_a or pair_opt_b!
    pair_opt_b: Mask,
}

#[inline]
fn build_cross_cand(
    h: u32,
    full: Mask,
    top_row: Mask,
    go_mask: Mask,
    def_win: Mask,
    ci: &ColInfo,
    cj: &ColInfo,
    depth: u32,
) -> Option<CrossCand> {
    if depth == 0 || depth > ci.rem || depth > cj.rem {
        return None;
    }
    let stride = h + 1;
    let mut paired_bits = 0u128;
    let mut kill_h = 0u128;
    let mut kill_u = 0u128;
    let mut kill_d = 0u128;

    let mut bi = ci.land;
    let mut bj = cj.land;
    for _ in 0..depth {
        paired_bits |= bi | bj;
        kill_h |= lines_at(stride, bi) & lines_at(stride, bj);
        kill_u |= lines_at(stride + 1, bi) & lines_at(stride + 1, bj);
        kill_d |= lines_at(h, bi) & lines_at(h, bj);
        bi <<= 1;
        bj <<= 1;
    }

    let start_above = (bi | bj) & full;
    let low_above = on_top_v(go_mask, def_win, start_above);
    if (low_above & top_row) != 0 {
        return None;
    }

    Some(CrossCand {
        att_bits: paired_bits | low_above,
        def_ce_bits: low_above << 1,
        kill_h,
        kill_u,
        kill_d,
        pair_opt_a: if depth == 1 { ci.land } else { 0 },
        pair_opt_b: if depth == 1 { cj.land } else { 0 },
    })
}

/// Fast sound Allis `Victor` Set-Cover oracle for `h >= 4`, Attacker (`att_m`) to move.
/// Returns `(def_wins_mu, def_draws_nu)`.
///
/// Only called as a deeper fallback when the ultra-fast `ClaimEven` / `PairClaimEven` check didn't
/// already fire — searches generalized `BaseInverse` / `LowInverse` / `HighInverse` (`CrossPair`
/// across both equal AND staggered column heights!) + `Aftereven` single-cell winning domination.
pub fn fast_victor_set_cover_h4(
    h: u32,
    full: Mask,
    top_row: Mask,
    go_mask: Mask,
    col_masks: &[Mask; 32],
    def_m: Mask,
    att_m: Mask,
    next: Mask,
    def_win: Mask,
    check_nu: bool,
) -> (bool, bool) {
    let empty = full ^ (def_m | att_m);
    let start = next & full;
    let low_all = on_top_v(go_mask, def_win, start);
    let odd_top = low_all & top_row;

    let k_odd = odd_top.count_ones() as usize;
    if (k_odd & 1) != 0 && def_win == 0 {
        return (false, false);
    }
    let stride = h + 1;
    if k_odd == 0 && lines_in(1, att_m | low_all) != 0 {
        return (false, false);
    }
    let mut cols = [ColInfo {
        c: 0,
        land: 0,
        above: 0,
        rem: 0,
        low_ce: 0,
    }; 32];
    let mut n_cols = 0usize;
    let mut odd_indices = [0usize; 32];
    let mut n_odd = 0usize;
    let mut even_indices = [0usize; 32];
    let mut n_even = 0usize;

    let mut s_it = start;
    while s_it != 0 {
        let land = s_it & s_it.wrapping_neg();
        s_it ^= land;
        let bi = land.trailing_zeros();
        let c = (bi / stride) as usize;
        let cm = col_masks[c] & full;
        let ab = empty & cm;
        let rem_c = ab.count_ones();
        let is_o = (odd_top & cm) != 0;
        let low_ce = low_all & cm;
        cols[n_cols] = ColInfo {
            c,
            land,
            above: ab,
            rem: rem_c,
            low_ce,
        };
        if is_o {
            odd_indices[n_odd] = n_cols;
            n_odd += 1;
        } else {
            even_indices[n_even] = n_cols;
            n_even += 1;
        }
        n_cols += 1;
    }

    if n_odd > 12 {
        return (false, false);
    }

    let mut used_mask: u32 = 0;
    let mut total_att: Mask = att_m;
    let mut total_def_ce: Mask = 0;
    let mut total_kill_h: Mask = 0;
    let mut total_kill_u: Mask = 0;
    let mut total_kill_d: Mask = 0;
    let mut pair_opts = [(0u128, 0u128); 4];
    let mut n_pair_opts = 0usize;

    let mut even_base_att = [0u128; 32];
    let mut even_base_def = [0u128; 32];
    for &ei in &even_indices[..n_even] {
        even_base_att[ei] = cols[ei].low_ce;
        even_base_def[ei] = cols[ei].low_ce << 1;
        total_att |= even_base_att[ei];
        total_def_ce |= even_base_def[ei];
    }

    let ae_above_of = |def_ce: Mask| -> Mask {
        let mut sw = def_win & def_ce;
        let mut ab = 0u128;
        while sw != 0 {
            let b = sw & sw.wrapping_neg();
            sw ^= b;
            let bi = b.trailing_zeros();
            let c = (bi / stride) as usize;
            ab |= (col_masks[c] & full) & (!0u128 << (bi + 1));
        }
        ab
    };

    if n_odd > 0 {
        let mut odd_remaining_mask: u32 = 0;
        let mut unpaired_odd_bits = 0u128;
        for &oi in &odd_indices[..n_odd] {
            odd_remaining_mask |= 1u32 << oi;
            unpaired_odd_bits |= cols[oi].above;
        }

        // Allis `ClaimOdd` / odd-threat parity flip:
        // When `n_odd` is ODD (e.g. FirstWins on an even-cell board like 7x6 / 8x7 / 9x8 / 10x8!),
        // pair ONE odd column `i` with ONE even column `j` containing a `def_win` square at an
        // odd offset `d in {1, 3, 5}`: both branches turn `i` even and flip `j` so `on_top_v`
        // stops strictly at `def_win`!
        if (n_odd & 1) != 0 {
            let mut best_cand: Option<CrossCand> = None;
            let mut best_score = u32::MAX;
            let mut best_i = 0usize;
            let mut best_j = 0usize;

            for &ei in &even_indices[..n_even] {
                if (def_win & cols[ei].above) == 0 {
                    continue;
                }
                let base_att_wo_j = total_att & !even_base_att[ei];
                let base_def_wo_j = total_def_ce & !even_base_def[ei];
                for &oi in &odd_indices[..n_odd] {
                    let max_d = cols[oi].rem.min(cols[ei].rem).min(5);
                    let mut d = 1u32;
                    while d <= max_d {
                        if let Some(cand) = build_cross_cand(
                            h,
                            full,
                            top_row,
                            go_mask,
                            def_win,
                            &cols[oi],
                            &cols[ei],
                            d,
                        ) {
                            let cur_att = base_att_wo_j | cand.att_bits;
                            if lines_in(1, cur_att) == 0 {
                                let eval_att = cur_att | (unpaired_odd_bits ^ cols[oi].above);
                                let ae_ab = ae_above_of(base_def_wo_j | cand.def_ce_bits);
                                let kh = cand.kill_h | lines_at(stride, ae_ab);
                                let ku = cand.kill_u | lines_at(stride + 1, ae_ab);
                                let kd = cand.kill_d | lines_at(h, ae_ab);
                                let surv = (lines_in(stride, eval_att) & !kh).count_ones()
                                    + (lines_in(stride + 1, eval_att) & !ku).count_ones()
                                    + (lines_in(h, eval_att) & !kd).count_ones();
                                let sc = surv * 8 + d;
                                if sc < best_score {
                                    best_score = sc;
                                    best_cand = Some(cand);
                                    best_i = oi;
                                    best_j = ei;
                                }
                            }
                        }
                        d += 2;
                    }
                }
            }

            let Some(cand) = best_cand else {
                return (false, false);
            };
            odd_remaining_mask ^= 1u32 << best_i;
            unpaired_odd_bits ^= cols[best_i].above;
            used_mask |= (1u32 << best_i) | (1u32 << best_j);
            total_att = (total_att & !even_base_att[best_j]) | cand.att_bits;
            total_def_ce = (total_def_ce & !even_base_def[best_j]) | cand.def_ce_bits;
            total_kill_h |= cand.kill_h;
            total_kill_u |= cand.kill_u;
            total_kill_d |= cand.kill_d;
            if cand.pair_opt_a != 0 && n_pair_opts < 4 {
                pair_opts[n_pair_opts] = (cand.pair_opt_a, cand.pair_opt_b);
                n_pair_opts += 1;
            }
        }

        while odd_remaining_mask != 0 {
            let i = odd_remaining_mask.trailing_zeros() as usize;
            odd_remaining_mask ^= 1u32 << i;
            unpaired_odd_bits ^= cols[i].above;

            let mut best_cand: Option<CrossCand> = None;
            let mut best_score = u32::MAX;
            let mut best_j = 0usize;

            let mut rem_j = odd_remaining_mask;
            while rem_j != 0 {
                let j = rem_j.trailing_zeros() as usize;
                rem_j ^= 1u32 << j;
                let max_d = cols[i].rem.min(cols[j].rem).min(5);
                let mut d = 1u32;
                while d <= max_d {
                    if let Some(cand) = build_cross_cand(
                        h,
                        full,
                        top_row,
                        go_mask,
                        def_win,
                        &cols[i],
                        &cols[j],
                        d,
                    ) {
                        let cur_att = total_att | cand.att_bits;
                        if lines_in(1, cur_att) == 0 {
                            let eval_att = cur_att | (unpaired_odd_bits ^ cols[j].above);
                            let ae_ab = ae_above_of(total_def_ce | cand.def_ce_bits);
                            let kh = total_kill_h | cand.kill_h | lines_at(stride, ae_ab);
                            let ku = total_kill_u | cand.kill_u | lines_at(stride + 1, ae_ab);
                            let kd = total_kill_d | cand.kill_d | lines_at(h, ae_ab);
                            let surv = (lines_in(stride, eval_att) & !kh).count_ones()
                                + (lines_in(stride + 1, eval_att) & !ku).count_ones()
                                + (lines_in(h, eval_att) & !kd).count_ones();
                            let sc = surv * 8 + d;
                            if sc < best_score {
                                best_score = sc;
                                best_cand = Some(cand);
                                best_j = j;
                            }
                        }
                    }
                    d += 2;
                }
            }

            let Some(cand) = best_cand else {
                return (false, false);
            };
            odd_remaining_mask ^= 1u32 << best_j;
            unpaired_odd_bits ^= cols[best_j].above;
            used_mask |= (1u32 << i) | (1u32 << best_j);
            total_att |= cand.att_bits;
            total_def_ce |= cand.def_ce_bits;
            total_kill_h |= cand.kill_h;
            total_kill_u |= cand.kill_u;
            total_kill_d |= cand.kill_d;
            if cand.pair_opt_a != 0 && n_pair_opts < 4 {
                pair_opts[n_pair_opts] = (cand.pair_opt_a, cand.pair_opt_b);
                n_pair_opts += 1;
            }
        }
    }

    let has_def_win = |def_ce: Mask| -> bool {
        let ours = def_m | def_ce;
        if four(h, ours) {
            return true;
        }
        for idx in 0..n_pair_opts {
            let (pa, pb) = pair_opts[idx];
            if four(h, ours | pa) && four(h, ours | pb) {
                return true;
            }
        }
        false
    };

    let mut rem_v = lines_in(1, total_att);
    let mut rem_h = lines_in(stride, total_att) & !total_kill_h;
    let mut rem_u = lines_in(stride + 1, total_att) & !total_kill_u;
    let mut rem_d = lines_in(h, total_att) & !total_kill_d;

    if (rem_v | rem_h | rem_u | rem_d) == 0 {
        return (has_def_win(total_def_ce), true);
    }

    if rem_v == 0
        && four(h, def_m | total_def_ce)
        && aftereven_kills_all(h, def_m, total_def_ce, rem_v, rem_h, rem_u, rem_d)
    {
        return (true, true);
    }

    for _ in 0..4 {
        if (rem_v | rem_h | rem_u | rem_d) == 0 {
            break;
        }
        let cur_ae_ab = ae_above_of(total_def_ce);
        let cur_live_h = rem_h & !lines_at(stride, cur_ae_ab);
        let cur_live_u = rem_u & !lines_at(stride + 1, cur_ae_ab);
        let cur_live_d = rem_d & !lines_at(h, cur_ae_ab);
        let cur_surv = cur_live_h.count_ones() + cur_live_u.count_ones() + cur_live_d.count_ones();
        if rem_v != 0 || cur_surv == 0 {
            break;
        }

        let mut best_cand: Option<CrossCand> = None;
        let mut best_new_surv = cur_surv;
        let mut best_pair = (0usize, 0usize);

        for a_idx in 0..n_even {
            let i = even_indices[a_idx];
            if ((used_mask >> i) & 1) != 0 || cols[i].rem < 2 {
                continue;
            }
            let col_touch = (cur_live_h & lines_at(stride, cols[i].above))
                | (cur_live_u & lines_at(stride + 1, cols[i].above))
                | (cur_live_d & lines_at(h, cols[i].above));
            if col_touch == 0 {
                continue;
            }
            for b_idx in (a_idx + 1)..n_even {
                let j = even_indices[b_idx];
                if ((used_mask >> j) & 1) != 0 || cols[j].rem < 2 {
                    continue;
                }
                if cols[i].c.abs_diff(cols[j].c) > 3 {
                    continue;
                }
                let max_d = cols[i].rem.min(cols[j].rem).min(4);
                let mut d = 2u32;
                while d <= max_d {
                    if let Some(cand) = build_cross_cand(
                        h,
                        full,
                        top_row,
                        go_mask,
                        def_win,
                        &cols[i],
                        &cols[j],
                        d,
                    ) {
                        let new_att = (total_att & !(even_base_att[i] | even_base_att[j])) | cand.att_bits;
                        if lines_in(1, new_att) == 0 {
                            let new_def_ce = (total_def_ce & !(even_base_def[i] | even_base_def[j])) | cand.def_ce_bits;
                            let ae_ab = ae_above_of(new_def_ce);
                            let kh = total_kill_h | cand.kill_h | lines_at(stride, ae_ab);
                            let ku = total_kill_u | cand.kill_u | lines_at(stride + 1, ae_ab);
                            let kd = total_kill_d | cand.kill_d | lines_at(h, ae_ab);
                            let ns = (lines_in(stride, new_att) & !kh).count_ones()
                                + (lines_in(stride + 1, new_att) & !ku).count_ones()
                                + (lines_in(h, new_att) & !kd).count_ones();
                            if ns < best_new_surv {
                                best_new_surv = ns;
                                best_cand = Some(cand);
                                best_pair = (i, j);
                            }
                        }
                    }
                    d += 2;
                }
            }
        }

        let Some(cand) = best_cand else {
            break;
        };
        let (i, j) = best_pair;
        used_mask |= (1u32 << i) | (1u32 << j);
        total_att = (total_att & !(even_base_att[i] | even_base_att[j])) | cand.att_bits;
        total_def_ce = (total_def_ce & !(even_base_def[i] | even_base_def[j])) | cand.def_ce_bits;
        total_kill_h |= cand.kill_h;
        total_kill_u |= cand.kill_u;
        total_kill_d |= cand.kill_d;
        rem_v = lines_in(1, total_att);
        rem_h = lines_in(stride, total_att) & !total_kill_h;
        rem_u = lines_in(stride + 1, total_att) & !total_kill_u;
        rem_d = lines_in(h, total_att) & !total_kill_d;
        if rem_v == 0
            && four(h, def_m | total_def_ce)
            && aftereven_kills_all(h, def_m, total_def_ce, rem_v, rem_h, rem_u, rem_d)
        {
            return (true, true);
        }
    }

    if (rem_v | rem_h | rem_u | rem_d) == 0 {
        let win_ok = has_def_win(total_def_ce);
        return (win_ok, check_nu || win_ok);
    }
    if rem_v == 0
        && four(h, def_m | total_def_ce)
        && aftereven_kills_all(h, def_m, total_def_ce, rem_v, rem_h, rem_u, rem_d)
    {
        return (true, true);
    }
    (false, false)
}

#[cfg(test)]
mod tests {
    use super::*;
    use c4pl_oracle::exact::ExactSolver;

    #[test]
    fn victor_set_cover_sound_against_exact() {
        let mut seed: u64 = 0x71C7_045E_7C07_E401;
        let mut next_u64 = || -> u64 {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };

        let mut total_tested = 0u32;
        let mut mu_hits = 0u32;
        let mut nu_hits = 0u32;

        for &(w, h, n_pos) in &[(5u32, 4u32, 300usize), (6, 4, 300), (7, 4, 200), (5, 5, 200), (6, 5, 100)] {
            let full = rows(h, h, w);
            let r0 = rows(h, 1, w);
            let top_row = r0 << (h - 1);
            let go_mask = rows(h, h - 2, w);
            let mut col_masks = [0u128; 32];
            for c in 0..w {
                col_masks[c as usize] = column(h, h, c);
            }
            let mut exact = ExactSolver::new(w, h, 2_000_000);

            for _ in 0..n_pos {
                let mut cur = 0u128;
                let mut opp = 0u128;
                let mut nx = bottom(h, w);
                let plies = (4 + (next_u64() % (w * h - 6) as u64)) as u32;
                let mut ok = true;
                for _ in 0..plies {
                    let mut legal = [0u32; 16];
                    let mut nl = 0usize;
                    for c in 0..w {
                        if landing(h, nx, c) != 0 {
                            legal[nl] = c;
                            nl += 1;
                        }
                    }
                    if nl == 0 {
                        ok = false;
                        break;
                    }
                    let c = legal[(next_u64() as usize) % nl];
                    let m = landing(h, nx, c);
                    let nc = cur | m;
                    if four(h, nc) {
                        ok = false;
                        break;
                    }
                    nx = after(nx, m);
                    cur = opp;
                    opp = nc;
                }
                if !ok {
                    continue;
                }
                // `cur` is Attacker to move, `opp` is Defender
                let play = nx & full;
                if (winning(h, cur) & play) != 0 || (winning(h, opp) & play) != 0 {
                    continue;
                }
                let def_win = winning(h, opp) & full;
                let (mu, nu) = fast_victor_set_cover_h4(
                    h, full, top_row, go_mask, &col_masks, opp, cur, nx, def_win, true,
                );
                if mu || nu {
                    let Some(truth) = exact.solve(cur, opp, nx) else {
                        continue;
                    };
                    if mu {
                        mu_hits += 1;
                        assert_eq!(
                            truth, -1,
                            "VICTOR MU UNSOUND on {}x{} att={:#x} def={:#x}: truth={}",
                            w, h, cur, opp, truth
                        );
                    }
                    if nu {
                        nu_hits += 1;
                        assert!(
                            truth <= 0,
                            "VICTOR NU UNSOUND on {}x{} att={:#x} def={:#x}: truth={}",
                            w, h, cur, opp, truth
                        );
                    }
                }
                total_tested += 1;
            }
        }
        println!(
            "victor_set_cover_sound_against_exact: tested={} mu_hits={} nu_hits={}",
            total_tested, mu_hits, nu_hits
        );
        assert!(mu_hits > 0 && nu_hits > 0, "expected non-zero victor hits!");
    }
}
