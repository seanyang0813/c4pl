//! Ultra-fast PL-guided Parallel Depth-First Proof-Number Search (`df-pn`) with:
//! - 8-byte packed `AtomicU64` 8-way cache-line-aligned TT (3× RAM density vs 24B slots, sticky solved entries)
//! - Lock-free cooperative multi-core `df-pn` (shared TT + perturbed tie-breaking)
//! - Specialized `h <= 3` horizontal-only bitops (`4×` fewer bit operations)
//! - Sound `C4Lang` `TooLate` + `SafePairs` + `PairClaimEven` + `ColPairs` leaf oracles

use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::typecheck;
use c4pl_oracle::compose::{synthesize_plan, PlanConfig};
use c4pl_oracle::duel_solver::DuelSolveConfig;
use std::collections::HashSet;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::Arc;
use std::time::Instant;

const INF: u32 = 1_000_000_000;
const Q_INF: u32 = 16_383; // 14-bit max (0x3FFF)

/// Monotone CEILING 14-bit quantization: exact for `0..=8191`, <0.2% ceiling log-mantissa up to `5.3e8`,
/// `16383` = `INF`. Guarantee: `unpack14(pack14(v)) >= v` for all `v <= 535_822_336` (zero df-pn stalls!).
#[inline]
fn pack14(v: u32) -> u64 {
    if v >= INF {
        return Q_INF as u64;
    }
    if v < 8192 {
        return v as u64;
    }
    let hb = 31 - v.leading_zeros();
    let shift = hb - 9;
    let exp = shift - 4;
    if exp >= 16 {
        return (Q_INF - 1) as u64;
    }
    let step = 1u32 << shift;
    let ceil_v = v.saturating_add(step - 1);
    let hb2 = 31 - ceil_v.leading_zeros();
    let shift2 = hb2 - 9;
    let exp2 = shift2 - 4;
    if exp2 >= 16 {
        return (Q_INF - 1) as u64;
    }
    let mant = (ceil_v >> shift2) & 0x1FF;
    let code = 8192 + (exp2 << 9) + mant;
    code.min(Q_INF - 1) as u64
}

#[inline]
fn unpack14(q: u64) -> u32 {
    let q = q as u32;
    if q >= Q_INF {
        return INF;
    }
    if q < 8192 {
        return q;
    }
    let off = q - 8192;
    let exp = off >> 9;
    let mant = off & 0x1FF;
    (512 + mant) << (exp + 4)
}

#[inline]
fn mirror_mask(w: u32, h: u32, x: Mask) -> Mask {
    let col_bits = (1u128 << (h + 1)) - 1;
    let mut r = 0u128;
    for c in 0..w {
        let slice = (x >> (c * (h + 1))) & col_bits;
        r |= slice << ((w - 1 - c) * (h + 1));
    }
    r
}

#[inline]
fn canon_pair(w: u32, h: u32, a: Mask, b: Mask) -> (Mask, Mask) {
    let ma = mirror_mask(w, h, a);
    let mb = mirror_mask(w, h, b);
    if (ma, mb) < (a, b) { (ma, mb) } else { (a, b) }
}

#[inline]
fn four_fast(h: u32, x: Mask) -> bool {
    if h <= 3 {
        lines_in(h + 1, x) != 0
    } else {
        four(h, x)
    }
}

#[inline]
fn winning_fast(h: u32, x: Mask) -> Mask {
    if h <= 3 {
        completes(h + 1, x)
    } else {
        winning(h, x)
    }
}

/// Zero-allocation sound `C4Lang` `TooLate` + `SafePairs` fast leaf synthesizer for `Nu`
/// when it is Attacker's turn (`!def_turn`).
fn fast_c4lang_nu_plan(w: u32, h: u32, full: Mask, def_m: Mask, att_m: Mask, next: Mask) -> Option<C4Expr> {
    let theirs_all = full ^ def_m;
    let start = next & full;
    let top = rows(h, h.saturating_sub(1), w);
    if h <= 3 {
        let mut rem_h = lines_in(h + 1, theirs_all);
        if rem_h == 0 {
            return Some(C4Expr::StaticThreat(StaticTag::SafePairs(0)));
        }
        let low = on_top(w, h, completes(h + 1, def_m), start);
        if (low | top) == top && lines_in(h + 1, att_m | low) == 0 {
            return Some(C4Expr::StaticThreat(StaticTag::TooLate));
        }
        let mut lands = [(0u32, 0u128); 32];
        let mut n_act = 0usize;
        for c in 0..w {
            let m = landing(h, start, c);
            if m != 0 {
                lands[n_act] = (c, m);
                n_act += 1;
            }
        }
        let mut used = 0u64;
        let mut pairs: u128 = 0;
        let mut n_pairs = 0u32;
        let dh = h + 1;
        while rem_h != 0 {
            if n_pairs >= 12 {
                return None;
            }
            let mut best_i = 0usize;
            let mut best_j = 0usize;
            let mut best_gain = 0u32;
            for i in 0..n_act {
                if ((used >> i) & 1) != 0 {
                    continue;
                }
                let ha = rem_h & lines_at(dh, lands[i].1);
                if ha == 0 {
                    continue;
                }
                for j in (i + 1)..n_act {
                    if ((used >> j) & 1) != 0 {
                        continue;
                    }
                    let gain = (ha & lines_at(dh, lands[j].1)).count_ones();
                    if gain > best_gain {
                        best_gain = gain;
                        best_i = i;
                        best_j = j;
                    }
                }
            }
            if best_gain == 0 {
                return None;
            }
            used |= (1u64 << best_i) | (1u64 << best_j);
            let ca = lands[best_i].0 as u128;
            let cb = lands[best_j].0 as u128;
            pairs = pairs * 1024 + (ca + 32 * cb);
            n_pairs += 1;
            rem_h &= !(lines_at(dh, lands[best_i].1) & lines_at(dh, lands[best_j].1));
        }
        return Some(C4Expr::StaticThreat(StaticTag::SafePairs(pairs)));
    }

    if !four(h, theirs_all) {
        return Some(C4Expr::StaticThreat(StaticTag::SafePairs(0)));
    }
    let low = on_top(w, h, winning(h, def_m), start);
    if (low | top) == top {
        let theirs = att_m | low;
        if !four(h, theirs)
            || (lines_in(1, theirs) == 0
                && four(h, def_m | (low << 1))
                && threats_safe_late_fast(
                    h,
                    def_m,
                    low,
                    lines_in(h + 1, theirs),
                    lines_in(h + 2, theirs),
                    lines_in(h, theirs),
                ))
        {
            return Some(C4Expr::StaticThreat(StaticTag::TooLate));
        }
    }
    if lines_in(1, theirs_all) != 0 {
        return None;
    }
    let mut rem_h = lines_in(h + 1, theirs_all);
    let mut rem_u = lines_in(h + 2, theirs_all);
    let mut rem_d = lines_in(h, theirs_all);
    if (rem_h | rem_u | rem_d) == 0 {
        return Some(C4Expr::StaticThreat(StaticTag::SafePairs(0)));
    }
    // Fast gate: skip O(W^2) pair search in wide-open early positions
    if rem_h.count_ones() + rem_u.count_ones() + rem_d.count_ones() > 24 {
        return None;
    }
    let mut lands = [(0u32, 0u128); 32];
    let mut n_act = 0usize;
    for c in 0..w {
        let m = landing(h, start, c);
        if m != 0 {
            lands[n_act] = (c, m);
            n_act += 1;
        }
    }
    let mut used = 0u64;
    let mut pairs: u128 = 0;
    let mut n_pairs = 0u32;
    while (rem_h | rem_u | rem_d) != 0 {
        if n_pairs >= 12 {
            return None;
        }
        let mut best_i = 0usize;
        let mut best_j = 0usize;
        let mut best_gain = 0u32;
        for i in 0..n_act {
            if ((used >> i) & 1) != 0 {
                continue;
            }
            let ha = rem_h & lines_at(h + 1, lands[i].1);
            let ua = rem_u & lines_at(h + 2, lands[i].1);
            let da = rem_d & lines_at(h, lands[i].1);
            if (ha | ua | da) == 0 {
                continue;
            }
            for j in (i + 1)..n_act {
                if ((used >> j) & 1) != 0 {
                    continue;
                }
                let kh = ha & lines_at(h + 1, lands[j].1);
                let ku = ua & lines_at(h + 2, lands[j].1);
                let kd = da & lines_at(h, lands[j].1);
                let gain = kh.count_ones() + ku.count_ones() + kd.count_ones();
                if gain > best_gain {
                    best_gain = gain;
                    best_i = i;
                    best_j = j;
                }
            }
        }
        if best_gain == 0 {
            return None;
        }
        used |= (1u64 << best_i) | (1u64 << best_j);
        let ca = lands[best_i].0 as u128;
        let cb = lands[best_j].0 as u128;
        pairs = pairs * 1024 + (ca + 32 * cb);
        n_pairs += 1;
        rem_h &= !(lines_at(h + 1, lands[best_i].1) & lines_at(h + 1, lands[best_j].1));
        rem_u &= !(lines_at(h + 2, lands[best_i].1) & lines_at(h + 2, lands[best_j].1));
        rem_d &= !(lines_at(h, lands[best_i].1) & lines_at(h, lands[best_j].1));
    }
    Some(C4Expr::StaticThreat(StaticTag::SafePairs(pairs)))
}

#[inline]
fn on_top_fast(go: Mask, h: u32, win_mask: Mask, nx: Mask) -> Mask {
    let go_stop = go ^ (go & (win_mask >> 1));
    lowers(go_stop, h.saturating_sub(1) / 2, nx)
}

#[inline]
fn late_fast(h: u32, mine: Mask, low: Mask, d: u32, i: u32) -> bool {
    let u = under(h, i) | under(h, i + d) | under(h, i + 2 * d) | under(h, i + 3 * d);
    four(h, mine | ((low & u) << 1))
}

#[inline]
fn all_lines_late(h: u32, mine: Mask, low: Mask, d: u32, mut mask: Mask) -> bool {
    while mask != 0 {
        let i = mask.trailing_zeros();
        if !late_fast(h, mine, low, d, i) {
            return false;
        }
        mask &= mask - 1;
    }
    true
}

#[inline]
fn threats_safe_late_fast(h: u32, mine: Mask, low: Mask, rem_h: Mask, rem_u: Mask, rem_d: Mask) -> bool {
    all_lines_late(h, mine, low, h + 1, rem_h)
        && all_lines_late(h, mine, low, h + 2, rem_u)
        && all_lines_late(h, mine, low, h, rem_d)
}

/// Strip lines blocked by greedily pairing `k` (even, `2 <= k <= 12`) odd-column landing cells.
/// Sound because Defender replies `m_b` to `m_a` and vice versa, so Attacker can never hold both.
#[inline]
fn strip_odd_pairs_h4(
    h: u32,
    odd_lands: &[Mask; 16],
    k: usize,
    rem_h: &mut Mask,
    rem_u: &mut Mask,
    rem_d: &mut Mask,
) {
    if k == 2 {
        let m0 = odd_lands[0];
        let m1 = odd_lands[1];
        *rem_h &= !(lines_at(h + 1, m0) & lines_at(h + 1, m1));
        *rem_u &= !(lines_at(h + 2, m0) & lines_at(h + 2, m1));
        *rem_d &= !(lines_at(h, m0) & lines_at(h, m1));
        return;
    }
    let mut used = 0u32;
    for _ in 0..(k / 2) {
        if (*rem_h | *rem_u | *rem_d) == 0 {
            return;
        }
        let mut best_i = 0usize;
        let mut best_j = 0usize;
        let mut best_gain = 0u32;
        let mut first_free = usize::MAX;
        let mut second_free = usize::MAX;
        for i in 0..k {
            if ((used >> i) & 1) != 0 {
                continue;
            }
            if first_free == usize::MAX {
                first_free = i;
            } else if second_free == usize::MAX {
                second_free = i;
            }
            let ha = *rem_h & lines_at(h + 1, odd_lands[i]);
            let ua = *rem_u & lines_at(h + 2, odd_lands[i]);
            let da = *rem_d & lines_at(h, odd_lands[i]);
            if (ha | ua | da) == 0 {
                continue;
            }
            for j in (i + 1)..k {
                if ((used >> j) & 1) != 0 {
                    continue;
                }
                let gain = (ha & lines_at(h + 1, odd_lands[j])).count_ones()
                    + (ua & lines_at(h + 2, odd_lands[j])).count_ones()
                    + (da & lines_at(h, odd_lands[j])).count_ones();
                if gain > best_gain {
                    best_gain = gain;
                    best_i = i;
                    best_j = j;
                }
            }
        }
        if best_gain == 0 {
            if second_free == usize::MAX {
                return;
            }
            used |= (1u32 << first_free) | (1u32 << second_free);
        } else {
            used |= (1u32 << best_i) | (1u32 << best_j);
            let ma = odd_lands[best_i];
            let mb = odd_lands[best_j];
            *rem_h &= !(lines_at(h + 1, ma) & lines_at(h + 1, mb));
            *rem_u &= !(lines_at(h + 2, ma) & lines_at(h + 2, mb));
            *rem_d &= !(lines_at(h, ma) & lines_at(h, mb));
        }
    }
}

/// Fast sound `Nu` (draw / refutation) oracle for ANY height `h >= 4` on Attacker's turn (`!def_turn`).
#[inline]
#[allow(dead_code)]
pub(crate) fn fast_c4lang_nu_oracle_h4(
    w: u32,
    h: u32,
    full: Mask,
    top_row: Mask,
    go_mask: Mask,
    col_masks: &[Mask; 32],
    def_m: Mask,
    att_m: Mask,
    next: Mask,
    def_win: Mask,
) -> bool {
    let theirs_all = full ^ def_m;
    if !four(h, theirs_all) {
        return true;
    }
    let start = next & full;
    let low = on_top_fast(go_mask, h, def_win, start);
    let odd_top = low & top_row;
    if odd_top == 0 {
        let theirs = att_m | low;
        if !four(h, theirs) {
            return true;
        }
        if lines_in(1, theirs) == 0 && four(h, def_m | (low << 1)) {
            if threats_safe_late_fast(
                h,
                def_m,
                low,
                lines_in(h + 1, theirs),
                lines_in(h + 2, theirs),
                lines_in(h, theirs),
            ) {
                return true;
            }
        }
    } else {
        let k = odd_top.count_ones() as usize;
        if (k & 1) == 0 && k <= 12 {
            let mut odd_lands = [0u128; 16];
            let mut pcells = 0u128;
            let mut idx = 0usize;
            let mut m = odd_top;
            let stride = h + 1;
            while m != 0 {
                let bit_i = m.trailing_zeros();
                let c = (bit_i / stride) as usize;
                let land = start & col_masks[c];
                odd_lands[idx] = land;
                pcells |= land;
                idx += 1;
                m &= m - 1;
            }
            let start2 = after(start, pcells) & full;
            let low2 = on_top_fast(go_mask, h, def_win, start2);
            if (low2 & top_row) == 0 {
                let theirs2 = att_m | low2 | pcells;
                if lines_in(1, theirs2) == 0 {
                    if !four(h, theirs2) {
                        return true;
                    }
                    let mut rem_h = lines_in(h + 1, theirs2);
                    let mut rem_u = lines_in(h + 2, theirs2);
                    let mut rem_d = lines_in(h, theirs2);
                    strip_odd_pairs_h4(h, &odd_lands, k, &mut rem_h, &mut rem_u, &mut rem_d);
                    if (rem_h | rem_u | rem_d) == 0 {
                        return true;
                    }
                    if four(h, def_m | (low2 << 1))
                        && threats_safe_late_fast(h, def_m, low2, rem_h, rem_u, rem_d)
                    {
                        return true;
                    }
                }
            }
        }
    }
    if lines_in(1, theirs_all) == 0 {
        let rem_h = lines_in(h + 1, theirs_all);
        let rem_u = lines_in(h + 2, theirs_all);
        let rem_d = lines_in(h, theirs_all);
        if rem_h.count_ones() + rem_u.count_ones() + rem_d.count_ones() <= 16 {
            return fast_c4lang_nu_plan(w, h, full, def_m, att_m, next).is_some();
        }
    }
    false
}

#[inline]
fn fast_c4lang_nu_oracle(w: u32, h: u32, full: Mask, def_m: Mask, att_m: Mask, next: Mask) -> bool {
    fast_c4lang_nu_plan(w, h, full, def_m, att_m, next).is_some()
}

/// Sound multi-row `ColPairs` + `ClaimEven` + `SafePairs` draw oracle for `h <= 3`.
fn fast_col_pairs_nu_h3(w: u32, h: u32, full: Mask, our_m: Mask, opp_m: Mask, next: Mask) -> bool {
    if fast_c4lang_nu_oracle(w, h, full, our_m, opp_m, next) {
        return true;
    }
    let empty_all = full ^ (our_m | opp_m);
    if (empty_all.count_ones() & 1) != 0 {
        return false;
    }
    let dh = h + 1;
    let mut rem_h = lines_in(dh, full ^ our_m);
    let mut cols_h = [0u32; 32];
    let mut cols_above = [0u128; 32];
    let mut n_act = 0usize;
    for c in 0..w {
        let ab = empty_all & column(h, h, c);
        if ab != 0 {
            let rem_c = ab.count_ones();
            cols_h[n_act] = h - rem_c;
            cols_above[n_act] = ab;
            n_act += 1;
        }
    }
    let mut used = 0u64;
    while rem_h != 0 {
        let mut best_kind = 0u8;
        let mut best_i = 0usize;
        let mut best_j = 0usize;
        let mut best_gain = 0u32;
        let mut best_kill = 0u128;

        for i in 0..n_act {
            if ((used >> i) & 1) != 0 {
                continue;
            }
            let ha = rem_h & lines_at(dh, cols_above[i]);
            if ha == 0 {
                continue;
            }
            for j in (i + 1)..n_act {
                if ((used >> j) & 1) != 0 || cols_h[j] != cols_h[i] {
                    continue;
                }
                let kill = ha & lines_at(dh, cols_above[j]);
                let gain = kill.count_ones();
                if gain > best_gain {
                    best_kind = 2;
                    best_gain = gain;
                    best_i = i;
                    best_j = j;
                    best_kill = kill;
                }
            }
            if ((h - cols_h[i]) & 1) == 0 {
                let top_bit = pow2(log2(cols_above[i]));
                let kill = rem_h & lines_at(dh, top_bit);
                let gain = kill.count_ones();
                if gain > 0 && gain >= best_gain {
                    best_kind = 1;
                    best_gain = gain;
                    best_i = i;
                    best_kill = kill;
                }
            }
        }
        if best_gain == 0 {
            return false;
        }
        if best_kind == 1 {
            used |= 1u64 << best_i;
        } else {
            used |= (1u64 << best_i) | (1u64 << best_j);
        }
        rem_h &= !best_kill;
    }
    true
}

/// Fast sound `C4Lang` `TooLate` + `PairClaimEven` win oracle (`Mu`) for ANY height `h >= 4`
/// when it is Attacker's turn (`!def_turn`).
#[inline]
pub(crate) fn fast_c4lang_mu_oracle_h4(
    h: u32,
    full: Mask,
    top_row: Mask,
    go_mask: Mask,
    col_masks: &[Mask; 32],
    def_m: Mask,
    att_m: Mask,
    next: Mask,
    def_win: Mask,
) -> bool {
    let start = next & full;
    let low = on_top_fast(go_mask, h, def_win, start);
    let odd_top = low & top_row;
    if odd_top == 0 {
        let ours = def_m | (low << 1);
        if four(h, ours) {
            let theirs = att_m | low;
            if !four(h, theirs) {
                return true;
            }
            if lines_in(1, theirs) == 0
                && threats_safe_late_fast(
                    h,
                    def_m,
                    low,
                    lines_in(h + 1, theirs),
                    lines_in(h + 2, theirs),
                    lines_in(h, theirs),
                )
            {
                return true;
            }
        }
        return false;
    }
    let k = odd_top.count_ones() as usize;
    if (k & 1) != 0 || k > 12 {
        return false;
    }
    let mut odd_lands = [0u128; 16];
    let mut pcells = 0u128;
    let mut idx = 0usize;
    let mut m = odd_top;
    let stride = h + 1;
    while m != 0 {
        let bit_i = m.trailing_zeros();
        let c = (bit_i / stride) as usize;
        let land = start & col_masks[c];
        odd_lands[idx] = land;
        pcells |= land;
        idx += 1;
        m &= m - 1;
    }
    let start2 = after(start, pcells) & full;
    let low2 = on_top_fast(go_mask, h, def_win, start2);
    if (low2 & top_row) != 0 {
        return false;
    }
    let ours2 = def_m | (low2 << 1);
    let win_ok = four(h, ours2)
        || (k == 2 && four(h, ours2 | odd_lands[0]) && four(h, ours2 | odd_lands[1]));
    if !win_ok {
        return false;
    }
    let theirs2 = att_m | low2 | pcells;
    if lines_in(1, theirs2) != 0 {
        return false;
    }
    if !four(h, theirs2) {
        return true;
    }
    let mut rem_h = lines_in(h + 1, theirs2);
    let mut rem_u = lines_in(h + 2, theirs2);
    let mut rem_d = lines_in(h, theirs2);
    strip_odd_pairs_h4(h, &odd_lands, k, &mut rem_h, &mut rem_u, &mut rem_d);
    if (rem_h | rem_u | rem_d) == 0 {
        return true;
    }
    threats_safe_late_fast(h, def_m, low2, rem_h, rem_u, rem_d)
}

/// Unified single-pass `h >= 4` `C4Lang` PL leaf oracle returning `(def_wins_mu, def_draws_nu)`
/// using ONE `on_top_fast` pass instead of two. If `check_nu == false`, skips draw-only checks.
#[inline]
pub(crate) fn fast_c4lang_mu_nu_oracle_h4(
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
    if check_nu && !four(h, full ^ def_m) {
        // Attacker literally cannot make 4-in-a-row anywhere -> at least draw!
        // Still check if Defender already wins via `ClaimEven`? Only if Defender has >= 2 pieces.
        if def_m.count_ones() < 2 {
            return (false, true);
        }
        let start = next & full;
        let low = on_top_fast(go_mask, h, def_win, start);
        if (low & top_row) == 0 && four(h, def_m | (low << 1)) {
            return (true, true);
        }
        return (false, true);
    }
    let start = next & full;
    let low = on_top_fast(go_mask, h, def_win, start);
    let odd_top = low & top_row;
    if odd_top == 0 {
        let ours = def_m | (low << 1);
        let ours_win = four(h, ours);
        if !ours_win && !check_nu {
            return (false, false);
        }
        let theirs = att_m | low;
        if !four(h, theirs) {
            return (ours_win, true);
        }
        if ours_win
            && lines_in(1, theirs) == 0
            && threats_safe_late_fast(
                h,
                def_m,
                low,
                lines_in(h + 1, theirs),
                lines_in(h + 2, theirs),
                lines_in(h, theirs),
            )
        {
            return (true, true);
        }
        return fast_equal_col_pair_oracle_h4(
            h, full, top_row, go_mask, col_masks, def_m, att_m, next, def_win, check_nu,
        );
    }
    let k = odd_top.count_ones() as usize;
    if (k & 1) != 0 {
        return (false, false);
    }
    if k > 12 {
        return fast_equal_col_pair_oracle_h4(
            h, full, top_row, go_mask, col_masks, def_m, att_m, next, def_win, check_nu,
        );
    }
    let mut odd_lands = [0u128; 16];
    let mut pcells = 0u128;
    let mut idx = 0usize;
    let mut m = odd_top;
    let stride = h + 1;
    while m != 0 {
        let bit_i = m.trailing_zeros();
        let c = (bit_i / stride) as usize;
        let land = start & col_masks[c];
        odd_lands[idx] = land;
        pcells |= land;
        idx += 1;
        m &= m - 1;
    }
    let start2 = after(start, pcells) & full;
    let low2 = on_top_fast(go_mask, h, def_win, start2);
    if (low2 & top_row) != 0 {
        return (false, false);
    }
    let ours2 = def_m | (low2 << 1);
    let ours2_base = four(h, ours2);
    let win_ok = ours2_base
        || (k == 2 && four(h, ours2 | odd_lands[0]) && four(h, ours2 | odd_lands[1]));
    if !win_ok && !check_nu {
        return (false, false);
    }
    let theirs2 = att_m | low2 | pcells;
    if lines_in(1, theirs2) != 0 {
        return (false, false);
    }
    if !four(h, theirs2) {
        return (win_ok, true);
    }
    let mut rem_h = lines_in(h + 1, theirs2);
    let mut rem_u = lines_in(h + 2, theirs2);
    let mut rem_d = lines_in(h, theirs2);
    strip_odd_pairs_h4(h, &odd_lands, k, &mut rem_h, &mut rem_u, &mut rem_d);
    if (rem_h | rem_u | rem_d) == 0 {
        return (win_ok, true);
    }
    if win_ok && threats_safe_late_fast(h, def_m, low2, rem_h, rem_u, rem_d) {
        return (true, true);
    }
    fast_equal_col_pair_oracle_h4(h, full, top_row, go_mask, col_masks, def_m, att_m, next, def_win, check_nu)
}

/// Sound `EqualColPair + ClaimEven` PL leaf oracle for ANY height `h >= 4` on Attacker's turn (`!def_turn`).
///
/// Strategy:
/// - Pair disjoint columns `(a, b)` with IDENTICAL remaining height (`rem_a == rem_b`):
///   whenever Attacker plays `a`, Defender plays `b` at the exact same row (and vice versa).
///   This blocks EVERY horizontal 4-in-a-row touching both `above_a` and `above_b` across ALL rows `r >= height[a]`.
/// - All remaining non-full columns (each having EVEN remaining height or stopping early in `on_top`)
///   play `ClaimEven` (`low_ce << 1` guaranteed to Defender, `low_ce` upper bound for Attacker).
/// - All unpaired odd columns MUST be paired with an equal-height odd partner.
/// - Even columns can optionally be moved from `ClaimEven` into an `EqualColPair` to kill horizontal Attacker threats.
#[inline]
fn fast_equal_col_pair_oracle_h4(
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
    let low_all = on_top_fast(go_mask, h, def_win, start);
    let odd_top = low_all & top_row;

    // Collect all non-full columns with their remaining empty masks & counts
    let mut act_cols = [0usize; 32];
    let mut act_above = [0u128; 32];
    let mut act_rem = [0u32; 32];
    let mut act_odd = [false; 32];
    let mut n_act = 0usize;
    let mut n_odd = 0usize;
    let stride = h + 1;

    let mut s_iter = start;
    while s_iter != 0 {
        let bi = s_iter.trailing_zeros();
        let c = (bi / stride) as usize;
        let ab = empty & col_masks[c];
        let is_o = (odd_top & col_masks[c]) != 0;
        act_cols[n_act] = c;
        act_above[n_act] = ab;
        act_rem[n_act] = ab.count_ones();
        act_odd[n_act] = is_o;
        if is_o {
            n_odd += 1;
        }
        n_act += 1;
        s_iter &= s_iter - 1;
    }

    if (n_odd & 1) != 0 {
        return (false, false);
    }

    // Quick parity check: every odd remaining height must have an even count of columns with that exact height
    if n_odd > 0 {
        let mut odd_parity_by_rem = 0u32;
        for i in 0..n_act {
            if act_odd[i] {
                odd_parity_by_rem ^= 1u32 << (act_rem[i].min(31));
            }
        }
        if odd_parity_by_rem != 0 {
            return (false, false);
        }
    }

    // Build initial `paired` bitmask (all odd cols paired) and `low_ce` (all even cols in ClaimEven)
    let mut paired = 0u32;
    let mut pair_mask_cells = 0u128;
    let mut ce_cols_mask = 0u128;
    for i in 0..n_act {
        if act_odd[i] {
            paired |= 1u32 << i;
            pair_mask_cells |= act_above[i];
        } else {
            ce_cols_mask |= col_masks[act_cols[i]];
        }
    }

    let mut low_ce = low_all & ce_cols_mask;
    let mut theirs = att_m | low_ce | pair_mask_cells;
    if lines_in(1, theirs) != 0 {
        return (false, false);
    }

    let mut rem_h = lines_in(h + 1, theirs);
    let mut rem_u = lines_in(h + 2, theirs);
    let mut rem_d = lines_in(h, theirs);

    // Pair all mandatory odd columns greedily among equal-height odd columns to maximize killed `rem_h`
    if n_odd > 0 {
        let mut odd_matched = 0u32;
        for _ in 0..(n_odd / 2) {
            let mut best_i = usize::MAX;
            let mut best_j = usize::MAX;
            let mut best_gain = 0u32;
            let mut fallback_i = usize::MAX;
            let mut fallback_j = usize::MAX;
            for i in 0..n_act {
                if !act_odd[i] || ((odd_matched >> i) & 1) != 0 {
                    continue;
                }
                let ha = rem_h & lines_at(h + 1, act_above[i]);
                for j in (i + 1)..n_act {
                    if !act_odd[j] || ((odd_matched >> j) & 1) != 0 || act_rem[j] != act_rem[i] {
                        continue;
                    }
                    if fallback_i == usize::MAX {
                        fallback_i = i;
                        fallback_j = j;
                    }
                    let gain = (ha & lines_at(h + 1, act_above[j])).count_ones();
                    if gain > best_gain {
                        best_gain = gain;
                        best_i = i;
                        best_j = j;
                    }
                }
            }
            let (pi, pj) = if best_i != usize::MAX {
                (best_i, best_j)
            } else if fallback_i != usize::MAX {
                (fallback_i, fallback_j)
            } else {
                return (false, false);
            };
            odd_matched |= (1u32 << pi) | (1u32 << pj);
            rem_h &= !(lines_at(h + 1, act_above[pi]) & lines_at(h + 1, act_above[pj]));
        }
    }

    // Check if already solved with just odd EqualColPairs + even ClaimEven
    let mut ours_win = four(h, def_m | (low_ce << 1));
    if (rem_h | rem_u | rem_d) == 0 {
        if ours_win || check_nu {
            return (ours_win, true);
        }
    } else if ours_win && threats_safe_late_fast(h, def_m, low_ce, rem_h, rem_u, rem_d) {
        return (true, true);
    }

    // Now greedily promote equal-height EVEN columns from ClaimEven into EqualColPairs
    // to eliminate remaining horizontal threats `rem_h`!
    // (Skip if diagonals already exist and we can't beat them with `late`.)
    let mut killed_h_pairs = 0u128;
    // Track lines killed by odd pairs above so recomputed `rem_h` preserves them
    killed_h_pairs |= lines_in(h + 1, theirs) ^ rem_h;

    while rem_h != 0 {
        let mut best_i = usize::MAX;
        let mut best_j = usize::MAX;
        let mut best_gain = 0u32;
        let mut best_next_theirs = 0u128;
        let mut best_next_low_ce = 0u128;
        let mut best_next_killed = 0u128;

        for i in 0..n_act {
            if ((paired >> i) & 1) != 0 {
                continue;
            }
            let hi_lines = rem_h & lines_at(h + 1, act_above[i]);
            if hi_lines == 0 {
                continue;
            }
            for j in (i + 1)..n_act {
                if ((paired >> j) & 1) != 0 || act_rem[j] != act_rem[i] {
                    continue;
                }
                let kill = hi_lines & lines_at(h + 1, act_above[j]);
                let gain = kill.count_ones();
                if gain <= best_gain {
                    continue;
                }
                let ab_ij = act_above[i] | act_above[j];
                let next_low_ce = low_ce & !(col_masks[act_cols[i]] | col_masks[act_cols[j]]);
                if !check_nu && !four(h, def_m | (next_low_ce << 1)) {
                    continue;
                }
                let next_theirs = theirs | ab_ij;
                if lines_in(1, next_theirs) != 0 {
                    continue;
                }
                // Check that adding `ab_ij` didn't introduce fatal un-late diagonals
                let nu_diag = lines_in(h + 2, next_theirs);
                let nd_diag = lines_in(h, next_theirs);
                if (nu_diag | nd_diag) != 0 {
                    let next_win = four(h, def_m | (next_low_ce << 1));
                    if !next_win
                        || !all_lines_late(h, def_m, next_low_ce, h + 2, nu_diag)
                        || !all_lines_late(h, def_m, next_low_ce, h, nd_diag)
                    {
                        continue;
                    }
                }
                let next_killed = killed_h_pairs | (lines_at(h + 1, act_above[i]) & lines_at(h + 1, act_above[j]));
                best_gain = gain;
                best_i = i;
                best_j = j;
                best_next_theirs = next_theirs;
                best_next_low_ce = next_low_ce;
                best_next_killed = next_killed;
            }
        }
        if best_i == usize::MAX {
            break;
        }
        paired |= (1u32 << best_i) | (1u32 << best_j);
        low_ce = best_next_low_ce;
        theirs = best_next_theirs;
        killed_h_pairs = best_next_killed;
        rem_h = lines_in(h + 1, theirs) & !killed_h_pairs;
        rem_u = lines_in(h + 2, theirs);
        rem_d = lines_in(h, theirs);
        ours_win = four(h, def_m | (low_ce << 1));
        if (rem_h | rem_u | rem_d) == 0 {
            return (ours_win, true);
        }
        if ours_win && threats_safe_late_fast(h, def_m, low_ce, rem_h, rem_u, rem_d) {
            return (true, true);
        }
    }

    (false, false)
}

/// Sound `C4Lang` `TooLate` + `PairClaimEven` win oracle (`Mu`) when it is Attacker's turn (`!def_turn`).
#[inline]
fn fast_c4lang_mu_oracle(w: u32, h: u32, full: Mask, def_m: Mask, att_m: Mask, next: Mask) -> bool {
    if h >= 4 {
        let top_row = rows(h, 1, w) << (h - 1);
        let go_mask = rows(h, h.saturating_sub(2), w);
        let mut col_masks = [0u128; 32];
        for c in 0..w {
            col_masks[c as usize] = column(h, h, c);
        }
        return fast_c4lang_mu_oracle_h4(
            h,
            full,
            top_row,
            go_mask,
            &col_masks,
            def_m,
            att_m,
            next,
            winning(h, def_m),
        );
    }
    let start = next & full;
    let top = rows(h, h.saturating_sub(1), w);
    let low = on_top(w, h, winning_fast(h, def_m), start);
    if (low | top) == top {
        let ours = def_m | (low << 1);
        if four_fast(h, ours) && !four_fast(h, att_m | low) {
            return true;
        }
    }
    if h != 3 {
        return false;
    }
    let empty_all = full ^ (def_m | att_m);
    if (empty_all.count_ones() & 1) != 0 {
        return false;
    }
    let mut even_tops: Mask = 0;
    let mut odd_h = [0u32; 32];
    let mut odd_above = [0u128; 32];
    let mut n_odd = 0usize;
    for c in 0..w {
        let ab = empty_all & column(3, 3, c);
        if ab == 0 {
            continue;
        }
        let rem_c = ab.count_ones();
        if rem_c == 2 {
            even_tops |= pow2(bit(3, c, 2));
        } else {
            odd_h[n_odd] = 3 - rem_c;
            odd_above[n_odd] = ab;
            n_odd += 1;
        }
    }
    if !four_fast(3, def_m | even_tops) {
        return false;
    }
    let dh = 4u32;
    let mut rem_h = lines_in(dh, full ^ (def_m | even_tops));
    if rem_h == 0 {
        return true;
    }
    let mut used = 0u64;
    while rem_h != 0 {
        let mut best_i = 0usize;
        let mut best_j = 0usize;
        let mut best_gain = 0u32;
        let mut best_kill = 0u128;
        for i in 0..n_odd {
            if ((used >> i) & 1) != 0 {
                continue;
            }
            let ha = rem_h & lines_at(dh, odd_above[i]);
            if ha == 0 {
                continue;
            }
            for j in (i + 1)..n_odd {
                if ((used >> j) & 1) != 0 || odd_h[j] != odd_h[i] {
                    continue;
                }
                let kill = ha & lines_at(dh, odd_above[j]);
                let gain = kill.count_ones();
                if gain > best_gain {
                    best_gain = gain;
                    best_i = i;
                    best_j = j;
                    best_kill = kill;
                }
            }
        }
        if best_gain == 0 {
            return false;
        }
        used |= (1u64 << best_i) | (1u64 << best_j);
        rem_h &= !best_kill;
    }
    true
}

/// Two independent 64-bit SplitMix hashes from a `u128` board key:
/// - `h1`: bucket index
/// - `tag36`: 36-bit non-zero signature tag (effective key ~60 bits!)
#[inline]
fn hash_key_128(k: u128) -> (usize, u64) {
    let lo = k as u64;
    let hi = (k >> 64) as u64;
    let mut x = lo ^ hi.wrapping_mul(0x9E37_79B9_7F4A_7C15);
    x ^= x >> 30;
    x = x.wrapping_mul(0xBF58_476D_1CE4_E5B9);
    x ^= x >> 27;
    x = x.wrapping_mul(0x94D0_49BB_1331_11EB);
    let h1 = x ^ (x >> 31);

    let mut y = hi.wrapping_add(0x517C_C1B7_2722_0A95) ^ lo.wrapping_mul(0xD6E8_FEB8_6659_FD93);
    y ^= y >> 32;
    y = y.wrapping_mul(0x9E37_79B1_85EB_CA87);
    y ^= y >> 29;
    y = y.wrapping_mul(0xC2B2_AE3D_27D4_EB4F);
    let mut tag = (y ^ (y >> 32)) & 0x000F_FFFF_FFFFu64; // 36 bits
    if tag == 0 {
        tag = 1;
    }
    (h1 as usize, tag)
}

const TAG_MASK: u64 = 0x000F_FFFF_FFFFu64; // 36 bits

#[inline]
fn encode_slot(tag: u64, phi: u32, delta: u32) -> u64 {
    tag | (pack14(phi) << 36) | (pack14(delta) << 50)
}

#[inline]
fn decode_slot(val: u64) -> (u64, u32, u32) {
    let tag = val & TAG_MASK;
    let phi = unpack14((val >> 36) & 0x3FFF);
    let delta = unpack14((val >> 50) & 0x3FFF);
    (tag, phi, delta)
}

/// Lock-free 8-byte `AtomicU64` 8-way cache-line-aligned Transposition Table.
/// Each bucket is `8 × 8 = 64 bytes` (exact CPU cache line!).
/// 8M slots = `64 MB` RAM (`3×` denser than 24B slots); 16M slots = `128 MB`.
pub struct PackedTT {
    slots: Vec<AtomicU64>,
    bucket_mask: usize,
    entries: AtomicU64,
}

impl PackedTT {
    pub fn new(pow2_slots: u32) -> Self {
        let len = 1usize << pow2_slots;
        let mut slots = Vec::with_capacity(len);
        slots.resize_with(len, || AtomicU64::new(0));
        Self {
            slots,
            bucket_mask: (len - 1) & !7usize,
            entries: AtomicU64::new(0),
        }
    }

    #[allow(dead_code)]
    pub fn bytes(&self) -> usize {
        self.slots.len() * 8
    }

    pub fn approx_entries(&self) -> u64 {
        self.entries.load(Ordering::Relaxed)
    }

    #[inline]
    pub fn get(&self, key: u128) -> Option<(u32, u32)> {
        let (h1, tag) = hash_key_128(key);
        let base = h1 & self.bucket_mask;
        for i in 0..8 {
            let v = self.slots[base + i].load(Ordering::Relaxed);
            if v == 0 {
                return None;
            }
            if (v & TAG_MASK) == tag {
                let (_, phi, delta) = decode_slot(v);
                return Some((phi, delta));
            }
        }
        None
    }

    #[inline]
    pub fn insert(&self, key: u128, phi: u32, delta: u32) {
        let (h1, tag) = hash_key_128(key);
        let base = h1 & self.bucket_mask;
        let new_val = encode_slot(tag, phi, delta);
        let new_solved = phi == 0 || delta == 0;

        let mut replace_i = 4usize;
        let mut min_score = u64::MAX;
        let mut replace_unsolved_i = 4usize;
        let mut min_unsolved_score = u64::MAX;

        for i in 0..8 {
            let v = self.slots[base + i].load(Ordering::Relaxed);
            if v == 0 {
                if self.slots[base + i]
                    .compare_exchange(0, new_val, Ordering::Relaxed, Ordering::Relaxed)
                    .is_ok()
                {
                    self.entries.fetch_add(1, Ordering::Relaxed);
                    return;
                }
                let v2 = self.slots[base + i].load(Ordering::Relaxed);
                let (st2, sp2, sd2) = decode_slot(v2);
                if st2 == tag {
                    if !((sp2 == 0 || sd2 == 0) && !new_solved) {
                        self.slots[base + i].store(new_val, Ordering::Relaxed);
                    }
                    return;
                }
                continue;
            }
            let (st, sp, sd) = decode_slot(v);
            if st == tag {
                if (sp == 0 || sd == 0) && !new_solved {
                    return;
                }
                self.slots[base + i].store(new_val, Ordering::Relaxed);
                return;
            }
            let is_solved = sp == 0 || sd == 0;
            let score = if is_solved {
                u64::MAX - 1
            } else {
                (sp as u64) + (sd as u64)
            };
            if score < min_score {
                min_score = score;
                replace_i = i;
            }
            // 4+4 bucket split: keep slots 0..4 sticky for solved entries, and always keep
            // slots 4..8 available for active high-work df-pn internal nodes (prevents 95%-TT stalls!).
            if i >= 4 {
                let s2 = if is_solved { u64::MAX - 2 } else { score };
                if s2 < min_unsolved_score {
                    min_unsolved_score = s2;
                    replace_unsolved_i = i;
                }
            }
        }
        if new_solved {
            self.slots[base + replace_i].store(new_val, Ordering::Relaxed);
        } else if min_score < u64::MAX - 1 {
            self.slots[base + replace_i].store(new_val, Ordering::Relaxed);
        } else {
            self.slots[base + replace_unsolved_i].store(new_val, Ordering::Relaxed);
        }
    }
}

/// Sound bounded Threat-Space Search (`tss_can_win`):
/// Proves forced winning threat sequences (2..=14 plies) for `mine` to move with ZERO opponent
/// branching (at every ply, `mine` creates an immediate playable 4-in-a-row threat so `opp` is
/// 100% forced to block, until `mine` reaches an immediate win or double threat!).
#[inline]
fn tss_can_win(
    h: u32,
    full: Mask,
    mine: Mask,
    opp: Mask,
    next: Mask,
    depth: u32,
    budget: &mut u32,
) -> bool {
    let play = next & full;
    if play == 0 {
        return false;
    }
    let mine_w = winning_fast(h, mine) & full;
    if (mine_w & play) != 0 {
        return true;
    }
    if *budget == 0 {
        return false;
    }
    *budget -= 1;

    let opp_w = winning_fast(h, opp) & full;
    let opp_imm = opp_w & play;
    if opp_imm != 0 {
        if (opp_imm & (opp_imm - 1)) != 0 {
            return false; // opponent has double threat
        }
        let b = opp_imm;
        if (b & (opp_w >> 1)) != 0 {
            return false; // blocking hands opp an immediate win directly above
        }
        let nm = mine | b;
        let nx1 = after(next, b);
        let play1 = nx1 & full;
        let nw = winning_fast(h, nm) & full;
        let forced = nw & play1;
        if forced == 0 {
            return false;
        }
        if (forced & (forced - 1)) != 0 {
            return true; // double threat!
        }
        if four_fast(h, opp | forced) {
            return false;
        }
        if depth == 0 {
            return false;
        }
        return tss_can_win(h, full, nm, opp | forced, after(nx1, forced), depth - 1, budget);
    }

    let mut cand = play & !(opp_w >> 1);
    while cand != 0 {
        let b = cand & cand.wrapping_neg();
        cand ^= b;
        let nm = mine | b;
        let nx1 = after(next, b);
        let play1 = nx1 & full;
        let nw = winning_fast(h, nm) & full;
        let forced = nw & play1;
        if forced == 0 {
            continue;
        }
        if (forced & (forced - 1)) != 0 {
            return true; // double threat!
        }
        if four_fast(h, opp | forced) {
            continue;
        }
        // Check stacked vertical threat immediately (f << 1 wins on next turn!)
        let nx2 = after(nx1, forced);
        if (nw & nx2 & full) != 0 {
            return true;
        }
        if depth > 0 && tss_can_win(h, full, nm, opp | forced, nx2, depth - 1, budget) {
            return true;
        }
    }
    false
}

/// Multi-Column `Aftereven` (`TooLate` above guaranteed `ClaimEven` Defender 4-in-a-rows):
/// For any 4-in-a-row `L ⊆ cd_safe` whose empty squares `E(L) = L \ def_cur` are all guaranteed
/// Defender squares (under `ClaimEven` / unshifted `BaseInverse` / `Aftereven`), any Attacker
/// horizontal or diagonal 4-in-a-row touching at least one square strictly above EVERY `p ∈ E(L)`
/// can never be completed before Defender completes `L` and wins the game.
#[inline]
fn aftereven_killed_lines_masked(
    h: u32,
    col_masks: &[Mask; 32],
    def_cur: Mask,
    cd_safe: Mask,
    target: [Mask; 3],
) -> [Mask; 3] {
    if (target[0] | target[1] | target[2]) == 0 {
        return [0; 3];
    }
    let mut killed = [0u128; 3];
    let stride = h + 1;
    let dirs = [stride, stride + 1, h];
    for &d in &dirs {
        let mut l = lines_in(d, cd_safe);
        while l != 0 {
            let bi = l.trailing_zeros();
            l &= l - 1;
            let c0 = (bi / stride) as usize;
            let mut k = target;
            let mut n_emp = 0u32;
            for step in 0..4u32 {
                let sq_i = bi + step * d;
                let sq = 1u128 << sq_i;
                if (def_cur & sq) == 0 {
                    n_emp += 1;
                    let ab = col_masks[c0 + step as usize] & !(sq | (sq - 1));
                    if ab == 0 {
                        k = [0; 3];
                        break;
                    }
                    k[0] &= lines_at(stride, ab);
                    k[1] &= lines_at(stride + 1, ab);
                    k[2] &= lines_at(h, ab);
                    if (k[0] | k[1] | k[2]) == 0 {
                        break;
                    }
                }
            }
            if n_emp > 0 {
                killed[0] |= k[0];
                killed[1] |= k[1];
                killed[2] |= k[2];
                // Gravity monotonicity: for all 3 non-vertical directions starting in column `c0`,
                // any higher row `r2 > r1` in `c0` has strictly fewer `above` cells and a superset of
                // empty columns, so its killed set is always a subset of `r1`'s — skip all higher rows!
                l &= !col_masks[c0];
            }
        }
    }
    killed
}

#[inline]
fn aftereven_killed_lines(h: u32, col_masks: &[Mask; 32], def_cur: Mask, cd_safe: Mask) -> [Mask; 3] {
    aftereven_killed_lines_masked(h, col_masks, def_cur, cd_safe, [!0u128; 3])
}

pub struct DfpnBigSolver {
    pub w: u32,
    pub h: u32,
    pub win_goal: bool,
    pub use_mirror: bool,
    pub use_or_tss: bool,
    pub rg_frame_mode: u8,
    pub rg_max_f1: usize,
    pub use_rg_chain: bool,
    pub use_split_frame: bool,
    pub full: Mask,
    pub top_row: Mask,
    pub go_mask: Mask,
    pub odd_rows_mask: Mask,
    pub even_rows_mask: Mask,
    pub col_masks: [Mask; 32],
    pub prefix_masks: [Mask; 32],
    pub bridge_masks: [Mask; 32],
    pub mir_bit: [Mask; 128],
    pub tt: Arc<PackedTT>,
    pub stop: Arc<AtomicBool>,
    pub tid: u32,
    pub nodes: u64,
    pub oracle_hits: u64,
    pub refute_hits: u64,
    pub forced_hits: u64,
    pub max_nodes: u64,
}

impl DfpnBigSolver {
    pub fn new_with_shared(
        w: u32,
        h: u32,
        win_goal: bool,
        use_mirror: bool,
        tt: Arc<PackedTT>,
        stop: Arc<AtomicBool>,
        tid: u32,
        max_nodes: u64,
    ) -> Self {
        assert!(
            w <= 32 && w * (h + 1) <= 127,
            "DfpnBigSolver requires w <= 32 and w*(h+1) <= 127 (got {}x{} = {} bits)",
            w,
            h,
            w * (h + 1)
        );
        let mut col_masks = [0u128; 32];
        for c in 0..w {
            col_masks[c as usize] = column(h, h, c);
        }
        let mut prefix_masks = [0u128; 32];
        let mut bridge_masks = [0u128; 32];
        for s in 1..w as usize {
            let mut pm = 0u128;
            for c in 0..s {
                pm |= col_masks[c];
            }
            prefix_masks[s] = pm;
            bridge_masks[s] = if s >= 3 {
                col_masks[s - 3] | col_masks[s - 2] | col_masks[s - 1]
            } else if s == 2 {
                col_masks[0] | col_masks[1]
            } else {
                col_masks[0]
            };
        }
        let mut mir_bit = [0u128; 128];
        let stride = h + 1;
        for c in 0..w {
            let mc = w - 1 - c;
            for r in 0..=h {
                let bi = (c * stride + r) as usize;
                let mbi = (mc * stride + r) as usize;
                if bi < 128 && mbi < 128 {
                    mir_bit[bi] = 1u128 << mbi;
                }
            }
        }
        let r0 = rows(h, 1, w);
        let mut odd_rows_mask = 0u128;
        let mut even_rows_mask = 0u128;
        for r in 0..h {
            if (r & 1) == 0 {
                odd_rows_mask |= r0 << r;
            } else {
                even_rows_mask |= r0 << r;
            }
        }
        Self {
            w,
            h,
            win_goal,
            use_mirror,
            use_or_tss: true,
            rg_frame_mode: std::env::var("C4PL_RG_FRAME")
                .ok()
                .and_then(|v| v.parse::<u8>().ok())
                .unwrap_or(2),
            rg_max_f1: std::env::var("C4PL_RG_F1")
                .ok()
                .and_then(|v| v.parse::<usize>().ok())
                .map(|v| v.clamp(2, 6))
                .unwrap_or(4),
            use_rg_chain: std::env::var("C4PL_RG_CHAIN")
                .ok()
                .map(|v| v != "0")
                .unwrap_or(false),
            use_split_frame: std::env::var("C4PL_SPLIT_FRAME")
                .ok()
                .map(|v| v != "0")
                .unwrap_or(false),
            full: rows(h, h, w),
            top_row: r0 << h.saturating_sub(1),
            go_mask: rows(h, h.saturating_sub(2), w),
            odd_rows_mask,
            even_rows_mask,
            col_masks,
            prefix_masks,
            bridge_masks,
            mir_bit,
            tt,
            stop,
            tid,
            nodes: 0,
            oracle_hits: 0,
            refute_hits: 0,
            forced_hits: 0,
            max_nodes,
        }
    }

    pub fn new_with_opts(w: u32, h: u32, win_goal: bool, use_mirror: bool, tt_bits: u32, max_nodes: u64) -> Self {
        Self::new_with_shared(
            w,
            h,
            win_goal,
            use_mirror,
            Arc::new(PackedTT::new(tt_bits)),
            Arc::new(AtomicBool::new(false)),
            0,
            max_nodes,
        )
    }

    #[allow(dead_code)]
    pub fn new(w: u32, h: u32, win_goal: bool, max_nodes: u64) -> Self {
        Self::new_with_opts(w, h, win_goal, true, 23, max_nodes) // 8M slots = 64 MB
    }

    #[inline]
    fn fast_tt_key(
        &self,
        def_m: Mask,
        next: Mask,
        def_m_mir: Mask,
        next_mir: Mask,
        def_turn: bool,
    ) -> u128 {
        let k1 = def_m.wrapping_add(next);
        let raw = if self.use_mirror {
            let k2 = def_m_mir.wrapping_add(next_mir);
            k1.min(k2)
        } else {
            k1
        };
        if def_turn { raw | (1u128 << 127) } else { raw }
    }

    #[inline]
    fn tt_key(&self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> u128 {
        let k1 = def_m.wrapping_add(next);
        let raw = if self.use_mirror {
            let _ = att_m;
            let k2 = mirror_mask(self.w, self.h, def_m).wrapping_add(mirror_mask(self.w, self.h, next));
            k1.min(k2)
        } else {
            k1
        };
        if def_turn { raw | (1u128 << 127) } else { raw }
    }

    #[inline]
    fn eval_terminal(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        rem: u32,
    ) -> Option<(u32, u32)> {
        if four_fast(self.h, att_m) {
            return Some(if def_turn { (INF, 0) } else { (0, INF) });
        }
        if four_fast(self.h, def_m) {
            return Some(if def_turn { (0, INF) } else { (INF, 0) });
        }
        let play = next & self.full;
        if play == 0 || rem == 0 {
            let def_ok = !self.win_goal;
            return Some(if def_ok {
                if def_turn { (0, INF) } else { (INF, 0) }
            } else {
                if def_turn { (INF, 0) } else { (0, INF) }
            });
        }
        if def_turn {
            let def_w = winning_fast(self.h, def_m) & self.full;
            if (def_w & play) != 0 {
                return Some((0, INF));
            }
            let att_w = winning_fast(self.h, att_m) & self.full;
            if (att_w & play).count_ones() >= 2 {
                return Some((INF, 0));
            }
            if rem == 1 {
                return Some(if self.win_goal { (INF, 0) } else { (0, INF) });
            }
            if rem == 2 {
                let forced = att_w & play;
                let cand = if forced != 0 { forced } else { play };
                let safe = cand & !(att_w >> 1);
                if safe == 0 {
                    return Some((INF, 0)); // opp wins on last move
                }
                return Some(if self.win_goal { (INF, 0) } else { (0, INF) });
            }
            if self.win_goal && !four_fast(self.h, self.full ^ att_m) {
                return Some((INF, 0));
            }
            if !self.win_goal && !four_fast(self.h, self.full ^ def_m) {
                return Some((0, INF));
            }
        } else {
            let att_w = winning_fast(self.h, att_m) & self.full;
            if (att_w & play) != 0 {
                return Some((0, INF));
            }
            let def_w = winning_fast(self.h, def_m) & self.full;
            if (def_w & play).count_ones() >= 2 {
                return Some((INF, 0));
            }
            if rem == 1 {
                return Some(if self.win_goal { (0, INF) } else { (INF, 0) });
            }
            if rem == 2 {
                let forced = def_w & play;
                let cand = if forced != 0 { forced } else { play };
                let safe = cand & !(def_w >> 1);
                if safe == 0 {
                    return Some((INF, 0)); // def wins on last move
                }
                return Some(if self.win_goal { (0, INF) } else { (INF, 0) });
            }
            if self.win_goal && !four_fast(self.h, self.full ^ att_m) {
                return Some((0, INF));
            }
            if !self.win_goal && !four_fast(self.h, self.full ^ def_m) {
                return Some((INF, 0));
            }
        }
        None
    }

    #[inline]
    fn lookup(&self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> (u32, u32) {
        let rem = (self.full ^ (def_m | att_m)).count_ones();
        if let Some(v) = self.eval_terminal(def_m, att_m, next, def_turn, rem) {
            return v;
        }
        let key = self.tt_key(def_m, att_m, next, def_turn);
        if let Some(v) = self.tt.get(key) {
            return v;
        }
        (1, 1)
    }

    #[inline]
    fn fast_sub_leaf_h4(
        &self,
        sub_full: Mask,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        rem_sub: u32,
        check_nu: bool,
    ) -> (bool, bool) {
        let dm = def_m & sub_full;
        let am = att_m & sub_full;
        let nx = next & sub_full;
        let top = self.top_row & sub_full;
        let go = self.go_mask & sub_full;
        let dw = winning_fast(self.h, dm) & sub_full;
        let (mu, nu) = fast_c4lang_mu_nu_oracle_h4(
            self.h, sub_full, top, go, &self.col_masks, dm, am, nx, dw, true,
        );
        if mu || (check_nu && nu) {
            return (mu, nu);
        }
        if rem_sub >= 6 && ((rem_sub & 1) == 0 || dw != 0) {
            let (v_mu, v_nu) = crate::victor::fast_victor_set_cover_h4(
                self.h, sub_full, top, go, &self.col_masks, dm, am, nx, dw, true,
            );
            if v_mu || v_nu {
                return (v_mu, v_nu);
            }
        }
        if !four(self.h, sub_full ^ dm) {
            return (false, true);
        }
        (false, false)
    }

    /// O(1) Compositional `Frame(Leaf_L, Leaf_R)` oracle (`rem >= 8`, even OR odd!, `att_m` to move):
    /// Splits at any zero-crossing cut `s` and checks if Defender (`def_m`) settles `L` and `R`
    /// independently via `TooLate` / `EqualColPair` / `Victor`:
    /// - Both even: `(mu_l && (mu_r || nu_r)) || (mu_r && (mu_l || nu_l))` -> `Mu`; `nu_l && nu_r` -> `Nu`.
    /// - One even (`E`), one odd (`O`): `(mu_e || nu_e) && mu_o` -> `Mu` (`def` wins strictly before `O` fills!).
    /// - Both odd: `mu_l && mu_r` -> `Mu`.
    #[inline]
    fn fast_frame_leaf_h4(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        rem: u32,
        check_nu: bool,
    ) -> (bool, bool) {
        if def_m.count_ones() < self.h {
            return (false, false);
        }
        let empty = self.full ^ (def_m | att_m);
        let att_pot = self.full ^ def_m;
        let cross = lines_in(self.h + 1, att_pot)
            | lines_in(self.h + 2, att_pot)
            | lines_in(self.h, att_pot);
        for s in 1..self.w as usize {
            if (cross & self.bridge_masks[s]) != 0 {
                continue;
            }
            let l_full = self.prefix_masks[s];
            let r_full = self.full ^ l_full;
            let rem_l = (empty & l_full).count_ones();
            let rem_r = rem - rem_l;
            if rem_l < 2 || rem_r < 2 {
                continue;
            }
            let l_even = (rem_l & 1) == 0;
            let r_even = (rem_r & 1) == 0;
            let (mu_l, nu_l) = self.fast_sub_leaf_h4(l_full, def_m, att_m, next, rem_l, l_even);
            if !mu_l && !(l_even && nu_l) {
                continue;
            }
            let (mu_r, nu_r) = self.fast_sub_leaf_h4(r_full, def_m, att_m, next, rem_r, r_even);
            if (mu_l && (mu_r || (r_even && nu_r))) || (mu_r && (mu_l || (l_even && nu_l))) {
                return (true, true);
            }
            if check_nu && l_even && r_even && nu_l && nu_r {
                return (false, true);
            }
        }
        (false, false)
    }

    /// O(1) Two-Sided Compositional `Frame(TSS_W, Leaf_E)` win oracle (`mine` to move, odd OR even `rem >= 8`!):
    /// If `opp` has no potential crossing line across cut `s`, `mine` holds even-rem half `E` as Second
    /// via leaf oracle, AND `mine` wins half `W` as First via `tss_can_win` -> `mine` GUARANTEES A WIN!
    #[inline]
    fn fast_frame_tss_win_h4(
        &self,
        mine: Mask,
        opp: Mask,
        next: Mask,
        rem: u32,
    ) -> bool {
        if mine.count_ones() < self.h {
            return false;
        }
        let empty = self.full ^ (mine | opp);
        let opp_pot = self.full ^ mine;
        let cross = lines_in(self.h + 1, opp_pot)
            | lines_in(self.h + 2, opp_pot)
            | lines_in(self.h, opp_pot);
        for s in 1..self.w as usize {
            if (cross & self.bridge_masks[s]) != 0 {
                continue;
            }
            let l_full = self.prefix_masks[s];
            let r_full = self.full ^ l_full;
            let rem_l = (empty & l_full).count_ones();
            let rem_r = rem - rem_l;
            if rem_l < 2 || rem_r < 2 {
                continue;
            }
            if (rem_l & 1) == 0 {
                let (mu_l, nu_l) = self.fast_sub_leaf_h4(l_full, mine, opp, next, rem_l, true);
                if mu_l || nu_l {
                    let mut b = 24u32;
                    if tss_can_win(self.h, r_full, mine & r_full, opp & r_full, next & r_full, 8, &mut b) {
                        return true;
                    }
                }
            }
            if (rem_r & 1) == 0 {
                let (mu_r, nu_r) = self.fast_sub_leaf_h4(r_full, mine, opp, next, rem_r, true);
                if mu_r || nu_r {
                    let mut b = 24u32;
                    if tss_can_win(self.h, l_full, mine & l_full, opp & l_full, next & l_full, 8, &mut b) {
                        return true;
                    }
                }
            }
        }
        false
    }

    /// Zero-allocation Rely-Guarantee Finite `Frame(Duel(F₁ | Q₂), Static(F₂))` oracle (`H >= 4`, `W >= 5`).
    /// Works WITHOUT a zero-crossing brick wall! Freezes `F₂` (`n_odd(F₂)` even) under
    /// `ClaimEven + Aftereven + BaseInverse(F₂)` with worst-case opponent footprint `Q₂` and
    /// killed cross-column trigger pairs `killed_f2`, then runs a stack-cached local `Duel`
    /// strictly inside active columns `F₁` (`|F₁| <= max_f1`, `def_turn = false` or `true`).
    fn fast_rg_frame_h4(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        win_goal: bool,
        max_f1_cfg: usize,
        max_duel_nodes: u32,
        max_cands: usize,
    ) -> bool {
        if self.w < 5 || self.h < 4 || max_duel_nodes == 0 {
            return false;
        }
        let h = self.h;
        let w = self.w;
        let empty = self.full ^ (def_m | att_m);
        let def_w_now = winning_fast(h, def_m) & self.full;
        let att_w_now = winning_fast(h, att_m) & self.full;

        // 1. Profile every column under `ClaimEven + Aftereven` baseline.
        let mut active_mask = 0u32;
        let mut odd_mask = 0u32;
        let mut must_f1 = 0u32;
        let mut att_all = att_m;

        for c in 0..w {
            let cm = self.col_masks[c as usize];
            let ec = empty & cm;
            if ec == 0 {
                continue;
            }
            active_mask |= 1u32 << c;
            let b0 = next & cm;
            // Check Aftereven stop using `def_w_now` (already-placed stones only!)
            let mut stopped = false;
            if (def_w_now & ec) != 0 {
                let mut q_sq = b0;
                let mut p_sq = b0 << 1;
                let mut qa = 0u128;
                while (p_sq & cm) != 0 {
                    qa |= q_sq;
                    if (p_sq & def_w_now) != 0 {
                        att_all |= qa;
                        stopped = true;
                        break;
                    }
                    q_sq <<= 2;
                    p_sq <<= 2;
                }
            }
            if stopped {
                continue;
            }
            let rc = ec.count_ones();
            if (rc & 1) == 0 {
                let qc = if (b0 & self.odd_rows_mask) != 0 {
                    ec & self.odd_rows_mask
                } else {
                    ec & self.even_rows_mask
                };
                att_all |= qc;
            } else {
                odd_mask |= 1u32 << c;
                let ec2 = ec ^ b0;
                let qc = if ec2 == 0 {
                    0
                } else if ((b0 << 1) & self.odd_rows_mask) != 0 {
                    ec2 & self.odd_rows_mask
                } else {
                    ec2 & self.even_rows_mask
                };
                att_all |= b0 | qc;
            }
        }

        let n_active = active_mask.count_ones() as usize;
        if n_active <= 2 {
            return false;
        }
        let max_f1 = max_f1_cfg.min(n_active - 1);
        if max_f1 == 0 {
            return false;
        }

        // Columns with vertical 4-in-a-row under `ClaimEven` MUST be in `F₁`!
        let v_hit = lines_in(1, att_all);
        if v_hit != 0 {
            for c in 0..w {
                if (v_hit & self.col_masks[c as usize]) != 0 {
                    if ((active_mask >> c) & 1) == 0 {
                        return false;
                    }
                    must_f1 |= 1u32 << c;
                }
            }
        }
        if must_f1.count_ones() as usize > max_f1 {
            return false;
        }

        // Compute dirty lines across non-`must_f1` columns to find the hot active core `F₁`.
        let mut must_cells = 0u128;
        for c in 0..w {
            if ((must_f1 >> c) & 1) != 0 {
                must_cells |= self.col_masks[c as usize];
            }
        }
        let att_nv = att_all & !must_cells;
        let d_steps = [h + 1, h + 2, h];
        let stride = h + 1;
        let mut dirty_spans = [0u32; 32];
        let mut n_spans = 0usize;
        let mut col_dirty = [0u32; 32];
        for &ds in &d_steps {
            let mut m = lines_in(ds, att_nv);
            while m != 0 {
                let bi = m.trailing_zeros();
                m &= m - 1;
                let c0 = bi / stride;
                if c0 + 3 < w {
                    let sp = 0b1111u32 << c0;
                    if !dirty_spans[..n_spans].contains(&sp) && n_spans < dirty_spans.len() {
                        dirty_spans[n_spans] = sp;
                        n_spans += 1;
                    }
                    for dc in 0..4 {
                        col_dirty[(c0 + dc) as usize] += 1;
                    }
                }
            }
        }

        let mut col_score = [0u32; 32];
        let center2 = w - 1;
        for c in 0..w as usize {
            if ((active_mask >> c) & 1) == 0 {
                continue;
            }
            let cm = self.col_masks[c];
            let mut sc = col_dirty[c] * 100;
            if ((odd_mask >> c) & 1) != 0 {
                sc += 45;
            }
            sc += (def_w_now & cm).count_ones() * 40;
            sc += (att_w_now & cm).count_ones() * 35;
            if def_turn {
                sc += (def_m & cm).count_ones() * 12;
            }
            let dist = (2 * c as i32 - center2 as i32).unsigned_abs();
            sc += (2 * w).saturating_sub(dist);
            col_score[c] = sc;
        }

        // Generate up to 2 unique candidate `f1_mask`s with `n_odd(F₂)` even.
        let mut cands = [0u32; 4];
        let mut n_cands = 0usize;
        let push_cand = |mask: u32, cands: &mut [u32; 4], n_cands: &mut usize| {
            let m = mask & active_mask;
            let sz = m.count_ones() as usize;
            if sz == 0 || sz > max_f1 || (m & must_f1) != must_f1 {
                return;
            }
            if ((odd_mask & !m).count_ones() & 1) != 0 {
                return;
            }
            if !cands[..*n_cands].contains(&m) && *n_cands < cands.len() {
                cands[*n_cands] = m;
                *n_cands += 1;
            }
        };
        let push_fixed = |base: u32, cands: &mut [u32; 4], n_cands: &mut usize| {
            let f2_odd = odd_mask & !base;
            if (f2_odd.count_ones() & 1) == 0 {
                push_cand(base, cands, n_cands);
                return;
            }
            if (base.count_ones() as usize) < max_f1 {
                let mut bc = None;
                let mut bsc = 0u32;
                for c in 0..w as usize {
                    if ((f2_odd >> c) & 1) != 0 && col_score[c] >= bsc {
                        bsc = col_score[c];
                        bc = Some(c);
                    }
                }
                if let Some(c) = bc {
                    push_cand(base | (1u32 << c), cands, n_cands);
                }
            }
            let rem_o = base & odd_mask & !must_f1;
            if rem_o != 0 {
                let mut wc = None;
                let mut wsc = u32::MAX;
                for c in 0..w as usize {
                    if ((rem_o >> c) & 1) != 0 && col_score[c] < wsc {
                        wsc = col_score[c];
                        wc = Some(c);
                    }
                }
                if let Some(c) = wc {
                    push_cand(base & !(1u32 << c), cands, n_cands);
                }
            }
        };

        // Cand 1: Greedy hitting set of dirty spans, expanded to max_f1.
        let mut f1_a = must_f1;
        while (f1_a.count_ones() as usize) < max_f1 {
            let mut bc = None;
            let mut bh = 0u32;
            let mut bsc = 0u32;
            for c in 0..w as usize {
                if ((active_mask >> c) & 1) == 0 || ((f1_a >> c) & 1) != 0 {
                    continue;
                }
                let bit_c = 1u32 << c;
                let mut hits = 0u32;
                for si in 0..n_spans {
                    if (dirty_spans[si] & f1_a) == 0 && (dirty_spans[si] & bit_c) != 0 {
                        hits += 1;
                    }
                }
                if hits > bh || (hits == bh && col_score[c] > bsc) {
                    bh = hits;
                    bsc = col_score[c];
                    bc = Some(c);
                }
            }
            if let Some(c) = bc {
                f1_a |= 1u32 << c;
            } else {
                break;
            }
        }
        push_fixed(f1_a, &mut cands, &mut n_cands);

        // Cand 2: Best contiguous window of `max_f1` columns!
        let win_len = (max_f1 as u32).min(w - 1);
        let mut best_wm = 0u32;
        let mut best_wsc = 0u32;
        for start in 0..=(w - win_len) {
            let mut wm = 0u32;
            let mut sc = 0u32;
            for c in start..(start + win_len) {
                if ((active_mask >> c) & 1) != 0 {
                    wm |= 1u32 << c;
                    sc += col_score[c as usize];
                }
            }
            if (wm & must_f1) == must_f1 && wm != 0 && sc > best_wsc {
                best_wsc = sc;
                best_wm = wm;
            }
        }
        if best_wm != 0 {
            push_fixed(best_wm, &mut cands, &mut n_cands);
        }

        // Try up to `max_cands` candidate F₁ partitions!
        let all_cols_mask = (1u32 << w) - 1;
        for ci in 0..n_cands.min(max_cands) {
            let f1_mask = cands[ci];
            let f2_mask = all_cols_mask ^ f1_mask;
            let Some(z2) = self.build_static_zone(def_m, att_m, next, empty, def_w_now, f2_mask) else {
                continue;
            };
            if self.run_local_duel(def_m, att_m, next, def_turn, win_goal, f1_mask, &z2, max_duel_nodes) {
                return true;
            }
        }
        if self.use_split_frame && max_cands >= 2 && w >= 5 && n_active >= 5 {
            if self.fast_split_frame_from_scan(
                def_m,
                att_m,
                next,
                def_turn,
                win_goal,
                max_duel_nodes.min(12),
                empty,
                active_mask,
                odd_mask,
                must_f1,
                &dirty_spans[..n_spans],
                &col_score,
                def_w_now,
                att_w_now,
            ) {
                return true;
            }
        }
        if self.use_rg_chain && w >= 6 && n_active >= 5 && (def_m | att_m).count_ones() >= 10 {
            return self.fast_rg_chain_from_scan(
                def_m,
                att_m,
                next,
                def_turn,
                win_goal,
                max_duel_nodes.min(12),
                empty,
                active_mask,
                odd_mask,
                must_f1,
                &dirty_spans[..n_spans],
                &col_score,
                def_w_now,
                att_w_now,
            );
        }
        false
    }

    fn build_static_zone(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        empty: Mask,
        def_w_now: Mask,
        zone_mask: u32,
    ) -> Option<(Mask, Mask, Mask, bool, [Mask; 3])> {
        let w = self.w;
        let h = self.h;
        // Exact BaseInverse pair-cover helper on finite bitboards returning `Some(killed_lines)`.
        let pair_finite_odds = |odds: &[Mask], dirty: [Mask; 3]| -> Option<[Mask; 3]> {
            let n = odds.len();
            if (n & 1) != 0 {
                return None;
            }
            let is_dirty = (dirty[0] | dirty[1] | dirty[2]) != 0;
            if n == 0 {
                return if is_dirty { None } else { Some([0; 3]) };
            }
            let pair_k = |a: Mask, b: Mask| -> [Mask; 3] {
                [
                    lines_at(h + 1, a) & lines_at(h + 1, b),
                    lines_at(h + 2, a) & lines_at(h + 2, b),
                    lines_at(h, a) & lines_at(h, b),
                ]
            };
            if !is_dirty {
                let mut kl = [0u128; 3];
                let mut i = 0;
                while i + 1 < n {
                    let k = pair_k(odds[i], odds[i + 1]);
                    kl[0] |= k[0];
                    kl[1] |= k[1];
                    kl[2] |= k[2];
                    i += 2;
                }
                return Some(kl);
            }
            if n == 2 {
                let k = pair_k(odds[0], odds[1]);
                if ((dirty[0] & !k[0]) | (dirty[1] & !k[1]) | (dirty[2] & !k[2])) != 0 {
                    return None;
                }
                return Some(k);
            }
            // Greedy + backtracking cover for n >= 4 (up to 12 odd cols -> tiny!)
            #[derive(Clone, Copy)]
            struct FK { ia: u8, ib: u8, k: [Mask; 3], hk: [Mask; 3] }
            let mut u = [FK { ia: 0, ib: 0, k: [0; 3], hk: [0; 3] }; 66];
            let mut nu = 0usize;
            let mut cov = [0u128; 3];
            for ia in 0..n {
                for ib in (ia + 1)..n {
                    let k = pair_k(odds[ia], odds[ib]);
                    let hk = [k[0] & dirty[0], k[1] & dirty[1], k[2] & dirty[2]];
                    if (hk[0] | hk[1] | hk[2]) != 0 {
                        cov[0] |= hk[0]; cov[1] |= hk[1]; cov[2] |= hk[2];
                        u[nu] = FK { ia: ia as u8, ib: ib as u8, k, hk };
                        nu += 1;
                    }
                }
            }
            if ((dirty[0] & !cov[0]) | (dirty[1] & !cov[1]) | (dirty[2] & !cov[2])) != 0 {
                return None;
            }
            fn dfs_f(u: &[FK], used: u32, rem: [Mask; 3], kl: &mut [Mask; 3], used_out: &mut u32) -> bool {
                let (sl, tb) = if rem[0] != 0 {
                    (0usize, 1u128 << rem[0].trailing_zeros())
                } else if rem[1] != 0 {
                    (1, 1u128 << rem[1].trailing_zeros())
                } else if rem[2] != 0 {
                    (2, 1u128 << rem[2].trailing_zeros())
                } else {
                    *used_out = used;
                    return true;
                };
                for p in u {
                    let b = (1u32 << p.ia) | (1u32 << p.ib);
                    if (used & b) != 0 || (p.hk[sl] & tb) == 0 {
                        continue;
                    }
                    let nr = [rem[0] & !p.hk[0], rem[1] & !p.hk[1], rem[2] & !p.hk[2]];
                    let old = *kl;
                    kl[0] |= p.k[0]; kl[1] |= p.k[1]; kl[2] |= p.k[2];
                    if dfs_f(u, used | b, nr, kl, used_out) {
                        return true;
                    }
                    *kl = old;
                }
                false
            }
            let mut kl = [0u128; 3];
            let mut used_out = 0u32;
            if !dfs_f(&u[..nu], 0, dirty, &mut kl, &mut used_out) {
                return None;
            }
            let mut prev: Option<usize> = None;
            for i in 0..n {
                if ((used_out >> i) & 1) == 0 {
                    if let Some(a) = prev.take() {
                        let k = pair_k(odds[a], odds[i]);
                        kl[0] |= k[0]; kl[1] |= k[1]; kl[2] |= k[2];
                    } else {
                        prev = Some(i);
                    }
                }
            }
            Some(kl)
        };

        let mut f2_cells = 0u128;
        for c in 0..w {
            if ((zone_mask >> c) & 1) != 0 {
                f2_cells |= self.col_masks[c as usize];
            }
        }
        let mut att_f2 = att_m & f2_cells;
        let mut def_f2_end = def_m & f2_cells;
        let mut has_stop_f2 = false;
        let mut f2_odds = [0u128; 16];
        let mut f2_shiftable = [0u8; 16];
        let mut n_f2_odd = 0usize;
        let mut f2_evens = [0u128; 16];
        let mut n_f2_even = 0usize;
        let mut f2_evens4 = [0u128; 16];
        let mut n_f2_even4 = 0usize;

        for c in 0..w {
            if ((zone_mask >> c) & 1) == 0 {
                continue;
            }
                let cm = self.col_masks[c as usize];
                let ec = empty & cm;
                if ec == 0 {
                    continue;
                }
                let b0 = next & cm;
                let mut stopped = false;
                if (def_w_now & ec) != 0 {
                    let mut q_sq = b0;
                    let mut p_sq = b0 << 1;
                    let mut qa = 0u128;
                    let mut pa = 0u128;
                    while (p_sq & cm) != 0 {
                        qa |= q_sq;
                        pa |= p_sq;
                        if (p_sq & def_w_now) != 0 {
                            att_f2 |= qa;
                            def_f2_end |= pa;
                            has_stop_f2 = true;
                            stopped = true;
                            break;
                        }
                        q_sq <<= 2;
                        p_sq <<= 2;
                    }
                }
                if stopped {
                    continue;
                }
                let rc = ec.count_ones();
                if (rc & 1) == 0 {
                    if n_f2_even < 16 {
                        f2_evens[n_f2_even] = b0;
                        n_f2_even += 1;
                    }
                    if rc >= 4 && n_f2_even4 < 16 {
                        f2_evens4[n_f2_even4] = b0;
                        n_f2_even4 += 1;
                    }
                    let (qc, pc) = if (b0 & self.odd_rows_mask) != 0 {
                        (ec & self.odd_rows_mask, ec & self.even_rows_mask)
                    } else {
                        (ec & self.even_rows_mask, ec & self.odd_rows_mask)
                    };
                    att_f2 |= qc;
                    def_f2_end |= pc;
                } else {
                    f2_odds[n_f2_odd] = b0;
                    let ec2 = ec ^ b0;
                    let mut post_stop = false;
                    if ec2 != 0 && (def_w_now & ec2) != 0 {
                        let mut q_sq = b0 << 1;
                        let mut p_sq = b0 << 2;
                        let mut qa = 0u128;
                        let mut pa = 0u128;
                        while (p_sq & cm) != 0 {
                            qa |= q_sq;
                            pa |= p_sq;
                            if (p_sq & def_w_now) != 0 {
                                att_f2 |= b0 | qa;
                                def_f2_end |= pa;
                                has_stop_f2 = true;
                                post_stop = true;
                                break;
                            }
                            q_sq <<= 2;
                            p_sq <<= 2;
                        }
                    }
                    f2_shiftable[n_f2_odd] = if post_stop || ((b0 << 2) & cm) == 0 {
                        0
                    } else if ((b0 << 4) & cm) != 0 {
                        2
                    } else {
                        1
                    };
                    n_f2_odd += 1;
                    if !post_stop {
                        let (qc, pc) = if ec2 == 0 {
                            (0, 0)
                        } else if ((b0 << 1) & self.odd_rows_mask) != 0 {
                            (ec2 & self.odd_rows_mask, ec2 & self.even_rows_mask)
                        } else {
                            (ec2 & self.even_rows_mask, ec2 & self.odd_rows_mask)
                        };
                        att_f2 |= b0 | qc;
                        def_f2_end |= pc;
                    }
                }
            }
            if (n_f2_odd & 1) != 0 {
                return None;
            }
            let mut vert_skip_f2 = 0u128;
            let cd_f2_full = def_m | def_f2_end;
            let ae_f2 = if four_fast(h, cd_f2_full) {
                aftereven_killed_lines(h, &self.col_masks, def_m, cd_f2_full)
            } else {
                [0; 3]
            };
            let mut killed_f2_opt = if lines_in(1, att_f2) == 0 {
                let dirty_f2 = [
                    lines_in(h + 1, att_f2) & !ae_f2[0],
                    lines_in(h + 2, att_f2) & !ae_f2[1],
                    lines_in(h, att_f2) & !ae_f2[2],
                ];
                pair_finite_odds(&f2_odds[..n_f2_odd], dirty_f2).map(|kf| {
                    [kf[0] | ae_f2[0], kf[1] | ae_f2[1], kf[2] | ae_f2[2]]
                })
            } else {
                None
            };
            if killed_f2_opt.is_none() && (n_f2_odd == 2 || n_f2_odd == 4) {
                // Failure-path-only `ShiftBaseInverse` / `HighInverse` fallback inside `Static(F₂)`!
                let mut sh_idx = [0usize; 4];
                let mut n_sh = 0usize;
                for i in 0..n_f2_odd {
                    if f2_shiftable[i] > 0 && n_sh < 4 {
                        sh_idx[n_sh] = i;
                        n_sh += 1;
                    }
                }
                if n_sh > 0 {
                    let mut masks = [0u8; 10];
                    let mut nm = 0usize;
                    for a in 0..n_sh {
                        for b in (a + 1)..n_sh {
                            if nm < masks.len() {
                                masks[nm] = (1u8 << a) | (1u8 << b);
                                nm += 1;
                            }
                        }
                    }
                    for a in 0..n_sh {
                        if nm < masks.len() {
                            masks[nm] = 1u8 << a;
                            nm += 1;
                        }
                    }
                    for mi in 0..nm {
                        let sm = masks[mi];
                        let mut af = att_f2;
                        let mut df = def_f2_end;
                        let mut vs = 0u128;
                        let mut trig = [0u128; 4];
                        let mut mid = [0u128; 4];
                        let mut sh = [false; 4];
                        for i in 0..n_f2_odd {
                            trig[i] = f2_odds[i];
                        }
                        for a in 0..n_sh {
                            if ((sm >> a) & 1) == 0 {
                                continue;
                            }
                            let oi = sh_idx[a];
                            let b0 = f2_odds[oi];
                            let b1 = b0 << 1;
                            let b2 = b0 << 2;
                            af |= b2;
                            df &= !b2;
                            vs |= b1 | b2;
                            trig[oi] = b2;
                            mid[oi] = b1;
                            sh[oi] = true;
                        }
                        if lines_in(1, af & !vs) != 0 {
                            continue;
                        }
                        let cd_s = def_m | df;
                        let ae_s = if four_fast(h, cd_s) {
                            aftereven_killed_lines(h, &self.col_masks, def_m, cd_s)
                        } else {
                            [0; 3]
                        };
                        let d_f2 = [
                            lines_in(h + 1, af) & !ae_s[0],
                            lines_in(h + 2, af) & !ae_s[1],
                            lines_in(h, af) & !ae_s[2],
                        ];
                        let pk = |ia: usize, ib: usize| -> [Mask; 3] {
                            let mut k = [
                                lines_at(h + 1, trig[ia]) & lines_at(h + 1, trig[ib]),
                                lines_at(h + 2, trig[ia]) & lines_at(h + 2, trig[ib]),
                                lines_at(h, trig[ia]) & lines_at(h, trig[ib]),
                            ];
                            if sh[ia] && sh[ib] {
                                k[0] |= lines_at(h + 1, mid[ia]) & lines_at(h + 1, mid[ib]);
                                k[1] |= lines_at(h + 2, mid[ia]) & lines_at(h + 2, mid[ib]);
                                k[2] |= lines_at(h, mid[ia]) & lines_at(h, mid[ib]);
                            }
                            k
                        };
                        if n_f2_odd == 2 {
                            let k = pk(0, 1);
                            if ((d_f2[0] & !k[0]) | (d_f2[1] & !k[1]) | (d_f2[2] & !k[2])) == 0 {
                                att_f2 = af;
                                def_f2_end = df;
                                vert_skip_f2 = vs;
                                killed_f2_opt = Some([k[0] | ae_s[0], k[1] | ae_s[1], k[2] | ae_s[2]]);
                                break;
                            }
                        } else {
                            for &(p0, p1, q0, q1) in &[(0usize, 1usize, 2usize, 3usize), (0, 2, 1, 3), (0, 3, 1, 2)] {
                                let ka = pk(p0, p1);
                                let kb = pk(q0, q1);
                                let k = [ka[0] | kb[0], ka[1] | kb[1], ka[2] | kb[2]];
                                if ((d_f2[0] & !k[0]) | (d_f2[1] & !k[1]) | (d_f2[2] & !k[2])) == 0 {
                                    att_f2 = af;
                                    def_f2_end = df;
                                    vert_skip_f2 = vs;
                                    killed_f2_opt = Some([k[0] | ae_s[0], k[1] | ae_s[1], k[2] | ae_s[2]]);
                                    break;
                                }
                            }
                            if killed_f2_opt.is_some() {
                                break;
                            }
                        }
                    }
                }
            } else if killed_f2_opt.is_none() && n_f2_odd >= 6 {
                // Failure-path-only `HighInverse` (`shift = 1` pair) for `n_f2_odd >= 6` (e.g. 10x5 `F₂` = 6 odd cols!)
                let dirty_sh6 = [
                    lines_in(h + 1, att_f2) & !ae_f2[0],
                    lines_in(h + 2, att_f2) & !ae_f2[1],
                    lines_in(h, att_f2) & !ae_f2[2],
                ];
                'hi6_f2: for ia in 0..n_f2_odd {
                    if f2_shiftable[ia] == 0 {
                        continue;
                    }
                    let a0 = f2_odds[ia];
                    let a1 = a0 << 1;
                    let a2 = a0 << 2;
                    for ib in (ia + 1)..n_f2_odd {
                        if f2_shiftable[ib] == 0 {
                            continue;
                        }
                        let b0 = f2_odds[ib];
                        let b1 = b0 << 1;
                        let k1 = [
                            lines_at(h + 1, a1) & lines_at(h + 1, b1),
                            lines_at(h + 2, a1) & lines_at(h + 2, b1),
                            lines_at(h, a1) & lines_at(h, b1),
                        ];
                        if ((k1[0] & dirty_sh6[0]) | (k1[1] & dirty_sh6[1]) | (k1[2] & dirty_sh6[2])) == 0 {
                            continue;
                        }
                        let b2 = b0 << 2;
                        let af = att_f2 | a2 | b2;
                        let vs = a1 | a2 | b1 | b2;
                        if lines_in(1, af & !vs) != 0 {
                            continue;
                        }
                        let df = def_f2_end & !(a2 | b2);
                        let cd_s = def_m | df;
                        let ae_s = if four_fast(h, cd_s) {
                            aftereven_killed_lines(h, &self.col_masks, def_m, cd_s)
                        } else {
                            [0; 3]
                        };
                        let kc = [
                            k1[0] | (lines_at(h + 1, a2) & lines_at(h + 1, b2)) | ae_s[0],
                            k1[1] | (lines_at(h + 2, a2) & lines_at(h + 2, b2)) | ae_s[1],
                            k1[2] | (lines_at(h, a2) & lines_at(h, b2)) | ae_s[2],
                        ];
                        let d_rem = [
                            lines_in(h + 1, af) & !kc[0],
                            lines_in(h + 2, af) & !kc[1],
                            lines_in(h, af) & !kc[2],
                        ];
                        let mut rem_odds = [0u128; 16];
                        let mut rn = 0usize;
                        for j in 0..n_f2_odd {
                            if j != ia && j != ib {
                                rem_odds[rn] = f2_odds[j];
                                rn += 1;
                            }
                        }
                        if let Some(ko) = pair_finite_odds(&rem_odds[..rn], d_rem) {
                            att_f2 = af;
                            def_f2_end = df;
                            vert_skip_f2 = vs;
                            killed_f2_opt = Some([ko[0] | kc[0], ko[1] | kc[1], ko[2] | kc[2]]);
                            break 'hi6_f2;
                        }
                    }
                }
            }
            if killed_f2_opt.is_none() && n_f2_odd >= 2 {
                // Failure-path-only `DoubleHighInverse` (`shift = 2` pair on `rem >= 5` odd cols):
                // `Vertical(0,1) + Vertical(2,3) + BaseInverse(4)` kills `{a1,b1}`, `{a3,b3}`, AND `{a4,b4}`!
                let mut sh2_idx = [0usize; 16];
                let mut n_sh2 = 0usize;
                for i in 0..n_f2_odd {
                    if f2_shiftable[i] >= 2 {
                        sh2_idx[n_sh2] = i;
                        n_sh2 += 1;
                    }
                }
                if n_sh2 >= 2 {
                    let dirty_sh2 = [
                        lines_in(h + 1, att_f2) & !ae_f2[0],
                        lines_in(h + 2, att_f2) & !ae_f2[1],
                        lines_in(h, att_f2) & !ae_f2[2],
                    ];
                    'dhi_f2: for p in 0..n_sh2 {
                        let ia = sh2_idx[p];
                        let a0 = f2_odds[ia];
                        let a1 = a0 << 1;
                        let a2 = a0 << 2;
                        let a3 = a0 << 3;
                        let a4 = a0 << 4;
                        for q in (p + 1)..n_sh2 {
                            let ib = sh2_idx[q];
                            let b0 = f2_odds[ib];
                            let b1 = b0 << 1;
                            let b3 = b0 << 3;
                            let k13 = [
                                (lines_at(h + 1, a1) & lines_at(h + 1, b1))
                                    | (lines_at(h + 1, a3) & lines_at(h + 1, b3)),
                                (lines_at(h + 2, a1) & lines_at(h + 2, b1))
                                    | (lines_at(h + 2, a3) & lines_at(h + 2, b3)),
                                (lines_at(h, a1) & lines_at(h, b1))
                                    | (lines_at(h, a3) & lines_at(h, b3)),
                            ];
                            if ((k13[0] & dirty_sh2[0]) | (k13[1] & dirty_sh2[1]) | (k13[2] & dirty_sh2[2])) == 0 {
                                continue;
                            }
                            let b2 = b0 << 2;
                            let b4 = b0 << 4;
                            let af = att_f2 | a2 | a4 | b2 | b4;
                            let vs = a1 | a2 | a3 | a4 | b1 | b2 | b3 | b4;
                            if lines_in(1, af & !vs) != 0 {
                                continue;
                            }
                            let df = def_f2_end & !(a2 | a4 | b2 | b4);
                            let cd_s = def_m | df;
                            let ae_s = if four_fast(h, cd_s) {
                                aftereven_killed_lines(h, &self.col_masks, def_m, cd_s)
                            } else {
                                [0; 3]
                            };
                            let kc = [
                                k13[0] | (lines_at(h + 1, a4) & lines_at(h + 1, b4)) | ae_s[0],
                                k13[1] | (lines_at(h + 2, a4) & lines_at(h + 2, b4)) | ae_s[1],
                                k13[2] | (lines_at(h, a4) & lines_at(h, b4)) | ae_s[2],
                            ];
                            let d_rem = [
                                lines_in(h + 1, af) & !kc[0],
                                lines_in(h + 2, af) & !kc[1],
                                lines_in(h, af) & !kc[2],
                            ];
                            let mut rem_odds = [0u128; 16];
                            let mut rn = 0usize;
                            for j in 0..n_f2_odd {
                                if j != ia && j != ib {
                                    rem_odds[rn] = f2_odds[j];
                                    rn += 1;
                                }
                            }
                            if let Some(ko) = pair_finite_odds(&rem_odds[..rn], d_rem) {
                                att_f2 = af;
                                def_f2_end = df;
                                vert_skip_f2 = vs;
                                killed_f2_opt = Some([ko[0] | kc[0], ko[1] | kc[1], ko[2] | kc[2]]);
                                break 'dhi_f2;
                            }
                        }
                    }
                }
            }
            if killed_f2_opt.is_none() && n_f2_even >= 2 && lines_in(1, att_f2) == 0 {
                // Failure-path-only `EvenPairInverse` (`Cross2x2`) on two even-remaining columns in `Static(F₂)`!
                let dirty_ev = [
                    lines_in(h + 1, att_f2) & !ae_f2[0],
                    lines_in(h + 2, att_f2) & !ae_f2[1],
                    lines_in(h, att_f2) & !ae_f2[2],
                ];
                'ev_f2: for ia in 0..n_f2_even {
                    let a0 = f2_evens[ia];
                    let a1 = a0 << 1;
                    for ib in (ia + 1)..n_f2_even {
                        let b0 = f2_evens[ib];
                        let k0 = [
                            lines_at(h + 1, a0) & lines_at(h + 1, b0),
                            lines_at(h + 2, a0) & lines_at(h + 2, b0),
                            lines_at(h, a0) & lines_at(h, b0),
                        ];
                        if ((k0[0] & dirty_ev[0]) | (k0[1] & dirty_ev[1]) | (k0[2] & dirty_ev[2])) == 0 {
                            continue;
                        }
                        let b1 = b0 << 1;
                        let af = att_f2 | a1 | b1;
                        if lines_in(1, af) != 0 {
                            continue;
                        }
                        let df = def_f2_end & !(a1 | b1);
                        let cd_e = def_m | df;
                        let ae_e = if four_fast(h, cd_e) {
                            aftereven_killed_lines(h, &self.col_masks, def_m, cd_e)
                        } else {
                            [0; 3]
                        };
                        let kc = [
                            k0[0] | (lines_at(h + 1, a1) & lines_at(h + 1, b1)) | ae_e[0],
                            k0[1] | (lines_at(h + 2, a1) & lines_at(h + 2, b1)) | ae_e[1],
                            k0[2] | (lines_at(h, a1) & lines_at(h, b1)) | ae_e[2],
                        ];
                        let d_rem = [
                            lines_in(h + 1, af) & !kc[0],
                            lines_in(h + 2, af) & !kc[1],
                            lines_in(h, af) & !kc[2],
                        ];
                        if let Some(ko) = pair_finite_odds(&f2_odds[..n_f2_odd], d_rem) {
                            att_f2 = af;
                            def_f2_end = df;
                            killed_f2_opt = Some([ko[0] | kc[0], ko[1] | kc[1], ko[2] | kc[2]]);
                            break 'ev_f2;
                        }
                        if n_f2_even >= 4 {
                            for ic in (ia + 1)..n_f2_even {
                                if ic == ib {
                                    continue;
                                }
                                let c0 = f2_evens[ic];
                                let c1 = c0 << 1;
                                for id in (ic + 1)..n_f2_even {
                                    if id == ib {
                                        continue;
                                    }
                                    let d0 = f2_evens[id];
                                    let k20 = [
                                        lines_at(h + 1, c0) & lines_at(h + 1, d0),
                                        lines_at(h + 2, c0) & lines_at(h + 2, d0),
                                        lines_at(h, c0) & lines_at(h, d0),
                                    ];
                                    if ((k20[0] & d_rem[0]) | (k20[1] & d_rem[1]) | (k20[2] & d_rem[2])) == 0 {
                                        continue;
                                    }
                                    let d1 = d0 << 1;
                                    let af2 = af | c1 | d1;
                                    if lines_in(1, af2) != 0 {
                                        continue;
                                    }
                                    let df2 = df & !(c1 | d1);
                                    let cd_e2 = def_m | df2;
                                    let ae_e2 = if four_fast(h, cd_e2) {
                                        aftereven_killed_lines(h, &self.col_masks, def_m, cd_e2)
                                    } else {
                                        [0; 3]
                                    };
                                    let kc2 = [
                                        k0[0] | (lines_at(h + 1, a1) & lines_at(h + 1, b1))
                                            | k20[0] | (lines_at(h + 1, c1) & lines_at(h + 1, d1))
                                            | ae_e2[0],
                                        k0[1] | (lines_at(h + 2, a1) & lines_at(h + 2, b1))
                                            | k20[1] | (lines_at(h + 2, c1) & lines_at(h + 2, d1))
                                            | ae_e2[1],
                                        k0[2] | (lines_at(h, a1) & lines_at(h, b1))
                                            | k20[2] | (lines_at(h, c1) & lines_at(h, d1))
                                            | ae_e2[2],
                                    ];
                                    let d_rem2 = [
                                        lines_in(h + 1, af2) & !kc2[0],
                                        lines_in(h + 2, af2) & !kc2[1],
                                        lines_in(h, af2) & !kc2[2],
                                    ];
                                    if let Some(ko) = pair_finite_odds(&f2_odds[..n_f2_odd], d_rem2) {
                                        att_f2 = af2;
                                        def_f2_end = df2;
                                        killed_f2_opt = Some([ko[0] | kc2[0], ko[1] | kc2[1], ko[2] | kc2[2]]);
                                        break 'ev_f2;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if killed_f2_opt.is_none() && n_f2_even4 >= 2 && lines_in(1, att_f2) == 0 {
                // Failure-path-only `EvenHighInverse` (`BaseInverse(a0,b0) + HighInverse(a1..a3, b1..b3)`)
                // on two `rem >= 4` even columns in `Static(F₂)`: kills `{a0,b0}`, `{a2,b2}`, AND `{a3,b3}`!
                let dirty_eh = [
                    lines_in(h + 1, att_f2) & !ae_f2[0],
                    lines_in(h + 2, att_f2) & !ae_f2[1],
                    lines_in(h, att_f2) & !ae_f2[2],
                ];
                'eh_f2: for ia in 0..n_f2_even4 {
                    let a0 = f2_evens4[ia];
                    let a1 = a0 << 1;
                    let a2 = a0 << 2;
                    let a3 = a0 << 3;
                    for ib in (ia + 1)..n_f2_even4 {
                        let b0 = f2_evens4[ib];
                        let b2 = b0 << 2;
                        let k02 = [
                            (lines_at(h + 1, a0) & lines_at(h + 1, b0)) | (lines_at(h + 1, a2) & lines_at(h + 1, b2)),
                            (lines_at(h + 2, a0) & lines_at(h + 2, b0)) | (lines_at(h + 2, a2) & lines_at(h + 2, b2)),
                            (lines_at(h, a0) & lines_at(h, b0)) | (lines_at(h, a2) & lines_at(h, b2)),
                        ];
                        if ((k02[0] & dirty_eh[0]) | (k02[1] & dirty_eh[1]) | (k02[2] & dirty_eh[2])) == 0 {
                            continue;
                        }
                        let b1 = b0 << 1;
                        let b3 = b0 << 3;
                        let af = att_f2 | a1 | a3 | b1 | b3;
                        let vs = a2 | a3 | b2 | b3;
                        if lines_in(1, af & !vs) != 0 {
                            continue;
                        }
                        let df = def_f2_end & !(a1 | a3 | b1 | b3);
                        let cd_e = def_m | df;
                        let ae_e = if four_fast(h, cd_e) {
                            aftereven_killed_lines(h, &self.col_masks, def_m, cd_e)
                        } else {
                            [0; 3]
                        };
                        let kc = [
                            k02[0] | (lines_at(h + 1, a3) & lines_at(h + 1, b3)) | ae_e[0],
                            k02[1] | (lines_at(h + 2, a3) & lines_at(h + 2, b3)) | ae_e[1],
                            k02[2] | (lines_at(h, a3) & lines_at(h, b3)) | ae_e[2],
                        ];
                        let d_rem = [
                            lines_in(h + 1, af) & !kc[0],
                            lines_in(h + 2, af) & !kc[1],
                            lines_in(h, af) & !kc[2],
                        ];
                        if let Some(ko) = pair_finite_odds(&f2_odds[..n_f2_odd], d_rem) {
                            att_f2 = af;
                            def_f2_end = df;
                            vert_skip_f2 = vs;
                            killed_f2_opt = Some([ko[0] | kc[0], ko[1] | kc[1], ko[2] | kc[2]]);
                            break 'eh_f2;
                        }
                    }
                }
            }
            let Some(killed_f2) = killed_f2_opt else {
                return None;
            };
            Some((att_f2, def_f2_end, vert_skip_f2, has_stop_f2, killed_f2))
    }

    fn run_local_duel(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        win_goal: bool,
        f1_mask: u32,
        z2: &(Mask, Mask, Mask, bool, [Mask; 3]),
        max_duel_nodes: u32,
    ) -> bool {
        let w = self.w;
        let &(att_f2, def_f2_end, vert_skip_f2, has_stop_f2, killed_f2) = z2;
        let mut f1_cells = 0u128;
        let mut f1_cols = [0u32; 8];
        let mut n_f1 = 0usize;
        for c in 0..w {
            if ((f1_mask >> c) & 1) != 0 {
                f1_cells |= self.col_masks[c as usize];
                f1_cols[n_f1] = c;
                n_f1 += 1;
            }
        }

            // Stack-allocated tiny L1 memo table (64 entries, 0 heap allocs!) for local `Duel(F₁ | Q₂)`.
            struct LocalDuel<'a> {
                solver: &'a DfpnBigSolver,
                f1_cells: Mask,
                f1_cols: [u32; 8],
                n_f1: usize,
                win_goal: bool,
                att_f2: Mask,
                def_f2_end: Mask,
                vert_skip_f2: Mask,
                has_stop_f2: bool,
                killed_f2: [Mask; 3],
                nodes_left: u32,
                aborted: bool,
                memo_k: [u128; 64],
                memo_v: [u8; 64], // 0 = empty, 1 = false, 2 = true
            }

            impl<'a> LocalDuel<'a> {
                #[inline]
                fn is_safe(&self, att_cur: Mask) -> bool {
                    let h = self.solver.h;
                    let ca = (att_cur & self.f1_cells) | self.att_f2;
                    if lines_in(1, ca & !self.vert_skip_f2) != 0 {
                        return false;
                    }
                    ((lines_in(h + 1, ca) & !self.killed_f2[0])
                        | (lines_in(h + 2, ca) & !self.killed_f2[1])
                        | (lines_in(h, ca) & !self.killed_f2[2]))
                        == 0
                }

                fn try_static_f1(&self, def_cur: Mask, att_cur: Mask, nx: Mask) -> bool {
                    let mut stopped_odd = [0u32; 8];
                    let mut n_stopped_odd = 0usize;
                    let mut parity_odd = false;
                    if self.try_static_f1_pass(
                        def_cur, att_cur, nx, u32::MAX, &mut stopped_odd, &mut n_stopped_odd, &mut parity_odd,
                    ) {
                        return true;
                    }
                    if parity_odd && n_stopped_odd > 0 {
                        let mut dummy = [0u32; 8];
                        let mut dn = 0usize;
                        let mut dp = false;
                        for i in 0..n_stopped_odd {
                            if self.try_static_f1_pass(
                                def_cur, att_cur, nx, stopped_odd[i], &mut dummy, &mut dn, &mut dp,
                            ) {
                                return true;
                            }
                        }
                    }
                    false
                }

                fn try_static_f1_pass(
                    &self,
                    def_cur: Mask,
                    att_cur: Mask,
                    nx: Mask,
                    skip_odd_stop: u32,
                    stopped_odd: &mut [u32; 8],
                    n_stopped_odd: &mut usize,
                    parity_odd: &mut bool,
                ) -> bool {
                    let h = self.solver.h;
                    let empty_f1 = self.f1_cells ^ ((def_cur | att_cur) & self.f1_cells);
                    let dw_now = winning_fast(h, def_cur) & self.solver.full;
                    let mut ca = (att_cur & self.f1_cells) | self.att_f2;
                    let mut cd = (def_cur & self.f1_cells) | self.def_f2_end;
                    let mut has_stop_f1 = false;
                    let mut odds = [0u128; 8];
                    let mut odds_shiftable = [0u8; 8];
                    let mut n_odd = 0usize;
                    let mut evens = [0u128; 8];
                    let mut even_cols = [0usize; 8];
                    let mut n_even = 0usize;
                    let mut evens4 = [0u128; 8];
                    let mut n_even4 = 0usize;

                    for i in 0..self.n_f1 {
                        let c = self.f1_cols[i];
                        let cm = self.solver.col_masks[c as usize];
                        let ec = empty_f1 & cm;
                        if ec == 0 {
                            continue;
                        }
                        let rc = ec.count_ones();
                        let b0 = nx & cm;
                        let mut stopped = false;
                        if (dw_now & ec) != 0 && ((rc & 1) == 0 || c != skip_odd_stop) {
                            let mut q_sq = b0;
                            let mut p_sq = b0 << 1;
                            let mut qa = 0u128;
                            let mut pa = 0u128;
                            while (p_sq & cm) != 0 {
                                qa |= q_sq;
                                pa |= p_sq;
                                if (p_sq & dw_now) != 0 {
                                    if skip_odd_stop == u32::MAX && (rc & 1) != 0 && *n_stopped_odd < 8 {
                                        stopped_odd[*n_stopped_odd] = c;
                                        *n_stopped_odd += 1;
                                    }
                                    ca |= qa;
                                    cd |= pa;
                                    has_stop_f1 = true;
                                    stopped = true;
                                    break;
                                }
                                q_sq <<= 2;
                                p_sq <<= 2;
                            }
                        }
                        if stopped {
                            continue;
                        }
                        if (rc & 1) == 0 {
                            if n_even < 8 {
                                evens[n_even] = b0;
                                even_cols[n_even] = c as usize;
                                n_even += 1;
                            }
                            if rc >= 4 && n_even4 < 8 {
                                evens4[n_even4] = b0;
                                n_even4 += 1;
                            }
                            let (qc, pc) = if (b0 & self.solver.odd_rows_mask) != 0 {
                                (ec & self.solver.odd_rows_mask, ec & self.solver.even_rows_mask)
                            } else {
                                (ec & self.solver.even_rows_mask, ec & self.solver.odd_rows_mask)
                            };
                            ca |= qc;
                            cd |= pc;
                        } else {
                            odds[n_odd] = b0;
                            let ec2 = ec ^ b0;
                            let mut post_stop = false;
                            if ec2 != 0 && (dw_now & ec2) != 0 {
                                let mut q_sq = b0 << 1;
                                let mut p_sq = b0 << 2;
                                let mut qa = 0u128;
                                let mut pa = 0u128;
                                while (p_sq & cm) != 0 {
                                    qa |= q_sq;
                                    pa |= p_sq;
                                    if (p_sq & dw_now) != 0 {
                                        ca |= b0 | qa;
                                        cd |= pa;
                                        has_stop_f1 = true;
                                        post_stop = true;
                                        break;
                                    }
                                    q_sq <<= 2;
                                    p_sq <<= 2;
                                }
                            }
                            odds_shiftable[n_odd] = if post_stop || ((b0 << 2) & cm) == 0 {
                                0
                            } else if ((b0 << 4) & cm) != 0 {
                                2
                            } else {
                                1
                            };
                            n_odd += 1;
                            if !post_stop {
                                let (qc, pc) = if ec2 == 0 {
                                    (0, 0)
                                } else if ((b0 << 1) & self.solver.odd_rows_mask) != 0 {
                                    (ec2 & self.solver.odd_rows_mask, ec2 & self.solver.even_rows_mask)
                                } else {
                                    (ec2 & self.solver.even_rows_mask, ec2 & self.solver.odd_rows_mask)
                                };
                                ca |= b0 | qc;
                                cd |= pc;
                            }
                        }
                    }

                    if (n_odd & 1) != 0 {
                        // Allis `OddThreatPair` (`BaseInverse(o0, e0) + ClaimOdd stop` on an even col `e`):
                        // When `n_odd ∈ {1, 3}` and an unstopped even col `e ∈ F₁` has a `dw_now` square
                        // strictly above `e0` at an odd-flipped row (`e0 << 2, e0 << 4, ...`), pairing `e0`
                        // with any odd col `o0` flips `e` to odd (guaranteed Defender win at `p_stop`!)
                        // and `o` to even, restoring even parity and automatically satisfying `win_goal`!
                        if (n_odd == 1 || n_odd == 3) && dw_now != 0 && n_even > 0 {
                            for ie in 0..n_even {
                                let e0 = evens[ie];
                                let cm = self.solver.col_masks[even_cols[ie]];
                                let ec = empty_f1 & cm;
                                if (dw_now & (ec ^ e0)) == 0 {
                                    continue;
                                }
                                let mut q_sq = e0 << 1;
                                let mut p_sq = e0 << 2;
                                let mut qa = e0;
                                let mut pa = 0u128;
                                let mut found_stop = false;
                                while (p_sq & cm) != 0 {
                                    qa |= q_sq;
                                    pa |= p_sq;
                                    if (p_sq & dw_now) != 0 {
                                        found_stop = true;
                                        break;
                                    }
                                    q_sq <<= 2;
                                    p_sq <<= 2;
                                }
                                if !found_stop {
                                    continue;
                                }
                                let ca_ot = (ca & !ec) | qa;
                                if lines_in(1, ca_ot & !self.vert_skip_f2) != 0 {
                                    continue;
                                }
                                let cd_ot = (cd & !ec) | pa;
                                let mut rem_base = [
                                    lines_in(h + 1, ca_ot) & !self.killed_f2[0],
                                    lines_in(h + 2, ca_ot) & !self.killed_f2[1],
                                    lines_in(h, ca_ot) & !self.killed_f2[2],
                                ];
                                if (rem_base[0] | rem_base[1] | rem_base[2]) != 0 && four_fast(h, cd_ot) {
                                    let ae = aftereven_killed_lines_masked(
                                        h,
                                        &self.solver.col_masks,
                                        def_cur,
                                        cd_ot,
                                        rem_base,
                                    );
                                    rem_base[0] &= !ae[0];
                                    rem_base[1] &= !ae[1];
                                    rem_base[2] &= !ae[2];
                                }
                                if n_odd == 1 {
                                    let o0 = odds[0];
                                    let k0 = lines_at(h + 1, o0) & lines_at(h + 1, e0);
                                    let k1 = lines_at(h + 2, o0) & lines_at(h + 2, e0);
                                    let k2 = lines_at(h, o0) & lines_at(h, e0);
                                    if ((rem_base[0] & !k0) | (rem_base[1] & !k1) | (rem_base[2] & !k2)) == 0 {
                                        return true;
                                    }
                                } else {
                                    // `n_odd == 3`: try pairing `e0` with each of the 3 odd cols,
                                    // and pair the remaining 2 odd cols with each other!
                                    for io in 0..3 {
                                        let o0 = odds[io];
                                        let oa = odds[(io + 1) % 3];
                                        let ob = odds[(io + 2) % 3];
                                        let k0 = (lines_at(h + 1, o0) & lines_at(h + 1, e0))
                                            | (lines_at(h + 1, oa) & lines_at(h + 1, ob));
                                        let k1 = (lines_at(h + 2, o0) & lines_at(h + 2, e0))
                                            | (lines_at(h + 2, oa) & lines_at(h + 2, ob));
                                        let k2 = (lines_at(h, o0) & lines_at(h, e0))
                                            | (lines_at(h, oa) & lines_at(h, ob));
                                        if ((rem_base[0] & !k0) | (rem_base[1] & !k1) | (rem_base[2] & !k2)) == 0 {
                                            return true;
                                        }
                                    }
                                }
                            }
                        }
                        *parity_odd = true;
                        return false;
                    }
                    if lines_in(1, ca & !self.vert_skip_f2) == 0 {
                        let base_win = !self.win_goal
                            || self.has_stop_f2
                            || has_stop_f1
                            || four_fast(h, cd);
                        let win_ok_2 = base_win
                            || (n_odd == 2
                                && four_fast(h, cd | odds[0])
                                && four_fast(h, cd | odds[1]));
                        if win_ok_2 || n_odd == 4 {
                            let mut rem = [
                                lines_in(h + 1, ca) & !self.killed_f2[0],
                                lines_in(h + 2, ca) & !self.killed_f2[1],
                                lines_in(h, ca) & !self.killed_f2[2],
                            ];
                            if win_ok_2 && (rem[0] | rem[1] | rem[2]) == 0 {
                                return true;
                            }
                            if (rem[0] | rem[1] | rem[2]) != 0 && four_fast(h, cd) {
                                let ae = aftereven_killed_lines_masked(h, &self.solver.col_masks, def_cur, cd, rem);
                                rem[0] &= !ae[0];
                                rem[1] &= !ae[1];
                                rem[2] &= !ae[2];
                                if win_ok_2 && (rem[0] | rem[1] | rem[2]) == 0 {
                                    return true;
                                }
                            }
                            if n_odd == 2 && win_ok_2 {
                                let a = odds[0];
                                let b = odds[1];
                                let k0 = lines_at(h + 1, a) & lines_at(h + 1, b);
                                let k1 = lines_at(h + 2, a) & lines_at(h + 2, b);
                                let k2 = lines_at(h, a) & lines_at(h, b);
                                if ((rem[0] & !k0) | (rem[1] & !k1) | (rem[2] & !k2)) == 0 {
                                    return true;
                                }
                            } else if n_odd == 4 {
                                for &(p0, p1, q0, q1) in &[(0usize, 1usize, 2usize, 3usize), (0, 2, 1, 3), (0, 3, 1, 2)] {
                                    let k0 = (lines_at(h + 1, odds[p0]) & lines_at(h + 1, odds[p1]))
                                        | (lines_at(h + 1, odds[q0]) & lines_at(h + 1, odds[q1]));
                                    let k1 = (lines_at(h + 2, odds[p0]) & lines_at(h + 2, odds[p1]))
                                        | (lines_at(h + 2, odds[q0]) & lines_at(h + 2, odds[q1]));
                                    let k2 = (lines_at(h, odds[p0]) & lines_at(h, odds[p1]))
                                        | (lines_at(h, odds[q0]) & lines_at(h, odds[q1]));
                                    if ((rem[0] & !k0) | (rem[1] & !k1) | (rem[2] & !k2)) == 0 {
                                        if base_win
                                            || (four_fast(h, cd | odds[p0] | odds[q0])
                                                && four_fast(h, cd | odds[p0] | odds[q1])
                                                && four_fast(h, cd | odds[p1] | odds[q0])
                                                && four_fast(h, cd | odds[p1] | odds[q1]))
                                        {
                                            return true;
                                        }
                                    }
                                }
                            }
                        }
                    }

                    // Failure-path-only `ShiftBaseInverse` / `HighInverse` fallback inside `StaticF1` (`n_odd ∈ {2, 4}`)!
                    if n_odd == 2 || n_odd == 4 {
                        let mut sh_idx = [0usize; 4];
                        let mut n_sh = 0usize;
                        for i in 0..n_odd {
                            if odds_shiftable[i] > 0 && n_sh < 4 {
                                sh_idx[n_sh] = i;
                                n_sh += 1;
                            }
                        }
                        if n_sh > 0 {
                            let mut masks = [0u8; 10];
                            let mut nm = 0usize;
                            for a in 0..n_sh {
                                for b in (a + 1)..n_sh {
                                    if nm < masks.len() {
                                        masks[nm] = (1u8 << a) | (1u8 << b);
                                        nm += 1;
                                    }
                                }
                            }
                            for a in 0..n_sh {
                                if nm < masks.len() {
                                    masks[nm] = 1u8 << a;
                                    nm += 1;
                                }
                            }
                            for mi in 0..nm {
                                let sm = masks[mi];
                                let mut ca2 = ca;
                                let mut cd2 = cd;
                                let mut v_skip = self.vert_skip_f2;
                                let mut trig = [0u128; 4];
                                let mut mid = [0u128; 4];
                                let mut sh = [false; 4];
                                for i in 0..n_odd {
                                    trig[i] = odds[i];
                                }
                                for a in 0..n_sh {
                                    if ((sm >> a) & 1) == 0 {
                                        continue;
                                    }
                                    let oi = sh_idx[a];
                                    let b0 = odds[oi];
                                    let b1 = b0 << 1;
                                    let b2 = b0 << 2;
                                    ca2 |= b2;
                                    cd2 &= !b2;
                                    v_skip |= b1 | b2;
                                    trig[oi] = b2;
                                    mid[oi] = b1;
                                    sh[oi] = true;
                                }
                                if lines_in(1, ca2 & !v_skip) != 0 {
                                    continue;
                                }
                                let cd2_four = four_fast(h, cd2);
                                let bw = !self.win_goal
                                    || self.has_stop_f2
                                    || has_stop_f1
                                    || cd2_four;
                                if !bw && n_odd == 2 {
                                    let ba = cd2 | (if sh[0] { mid[0] } else { 0 }) | trig[1];
                                    let bb = cd2 | (if sh[1] { mid[1] } else { 0 }) | trig[0];
                                    if !(four_fast(h, ba) && four_fast(h, bb)) {
                                        continue;
                                    }
                                }
                                let mut rem = [
                                    lines_in(h + 1, ca2) & !self.killed_f2[0],
                                    lines_in(h + 2, ca2) & !self.killed_f2[1],
                                    lines_in(h, ca2) & !self.killed_f2[2],
                                ];
                                if (rem[0] | rem[1] | rem[2]) != 0 && cd2_four {
                                    let ae = aftereven_killed_lines(h, &self.solver.col_masks, def_cur, cd2);
                                    rem[0] &= !ae[0];
                                    rem[1] &= !ae[1];
                                    rem[2] &= !ae[2];
                                }
                                let pk = |ia: usize, ib: usize| -> [Mask; 3] {
                                    let mut k = [
                                        lines_at(h + 1, trig[ia]) & lines_at(h + 1, trig[ib]),
                                        lines_at(h + 2, trig[ia]) & lines_at(h + 2, trig[ib]),
                                        lines_at(h, trig[ia]) & lines_at(h, trig[ib]),
                                    ];
                                    if sh[ia] && sh[ib] {
                                        k[0] |= lines_at(h + 1, mid[ia]) & lines_at(h + 1, mid[ib]);
                                        k[1] |= lines_at(h + 2, mid[ia]) & lines_at(h + 2, mid[ib]);
                                        k[2] |= lines_at(h, mid[ia]) & lines_at(h, mid[ib]);
                                    }
                                    k
                                };
                                if n_odd == 2 {
                                    let k = pk(0, 1);
                                    if ((rem[0] & !k[0]) | (rem[1] & !k[1]) | (rem[2] & !k[2])) == 0 {
                                        return true;
                                    }
                                } else {
                                    for &(p0, p1, q0, q1) in &[(0usize, 1usize, 2usize, 3usize), (0, 2, 1, 3), (0, 3, 1, 2)] {
                                        let ka = pk(p0, p1);
                                        let kb = pk(q0, q1);
                                        if ((rem[0] & !(ka[0] | kb[0]))
                                            | (rem[1] & !(ka[1] | kb[1]))
                                            | (rem[2] & !(ka[2] | kb[2])))
                                            == 0
                                        {
                                            if bw {
                                                return true;
                                            }
                                            let pa = (if sh[p0] { mid[p0] } else { 0 }) | trig[p1];
                                            let pb = (if sh[p1] { mid[p1] } else { 0 }) | trig[p0];
                                            let qa = (if sh[q0] { mid[q0] } else { 0 }) | trig[q1];
                                            let qb = (if sh[q1] { mid[q1] } else { 0 }) | trig[q0];
                                            if four_fast(h, cd2 | pa | qa)
                                                && four_fast(h, cd2 | pa | qb)
                                                && four_fast(h, cd2 | pb | qa)
                                                && four_fast(h, cd2 | pb | qb)
                                            {
                                                return true;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    // Failure-path-only `DoubleHighInverse` (`shift = 2` pair on `rem >= 5` odd cols) inside `StaticF1`!
                    if n_odd == 2 || n_odd == 4 {
                        let mut sh2_idx = [0usize; 4];
                        let mut n_sh2 = 0usize;
                        for i in 0..n_odd {
                            if odds_shiftable[i] >= 2 {
                                sh2_idx[n_sh2] = i;
                                n_sh2 += 1;
                            }
                        }
                        if n_sh2 >= 2 {
                            let dirty_sh2 = [
                                lines_in(h + 1, ca) & !self.killed_f2[0],
                                lines_in(h + 2, ca) & !self.killed_f2[1],
                                lines_in(h, ca) & !self.killed_f2[2],
                            ];
                            for p in 0..n_sh2 {
                                let ia = sh2_idx[p];
                                let a0 = odds[ia];
                                let a1 = a0 << 1;
                                let a2 = a0 << 2;
                                let a3 = a0 << 3;
                                let a4 = a0 << 4;
                                for q in (p + 1)..n_sh2 {
                                    let ib = sh2_idx[q];
                                    let b0 = odds[ib];
                                    let b1 = b0 << 1;
                                    let b3 = b0 << 3;
                                    let k13 = [
                                        (lines_at(h + 1, a1) & lines_at(h + 1, b1))
                                            | (lines_at(h + 1, a3) & lines_at(h + 1, b3)),
                                        (lines_at(h + 2, a1) & lines_at(h + 2, b1))
                                            | (lines_at(h + 2, a3) & lines_at(h + 2, b3)),
                                        (lines_at(h, a1) & lines_at(h, b1))
                                            | (lines_at(h, a3) & lines_at(h, b3)),
                                    ];
                                    if ((k13[0] & dirty_sh2[0]) | (k13[1] & dirty_sh2[1]) | (k13[2] & dirty_sh2[2])) == 0 {
                                        continue;
                                    }
                                    let b2 = b0 << 2;
                                    let b4 = b0 << 4;
                                    let ca2 = ca | a2 | a4 | b2 | b4;
                                    let vs = self.vert_skip_f2 | a1 | a2 | a3 | a4 | b1 | b2 | b3 | b4;
                                    if lines_in(1, ca2 & !vs) != 0 {
                                        continue;
                                    }
                                    let cd2 = cd & !(a2 | a4 | b2 | b4);
                                    let cd2_four = four_fast(h, cd2);
                                    let win_ok = !self.win_goal
                                        || self.has_stop_f2
                                        || has_stop_f1
                                        || cd2_four
                                        || (four_fast(h, cd2 | a1 | a3 | b1 | b3 | b4)
                                            && four_fast(h, cd2 | a1 | a3 | b1 | b2 | b4)
                                            && four_fast(h, cd2 | a1 | a3 | b0 | b2 | b4)
                                            && four_fast(h, cd2 | b1 | b3 | a1 | a3 | a4)
                                            && four_fast(h, cd2 | b1 | b3 | a1 | a2 | a4)
                                            && four_fast(h, cd2 | b1 | b3 | a0 | a2 | a4));
                                    if !win_ok {
                                        continue;
                                    }
                                    let ae_s = if cd2_four {
                                        aftereven_killed_lines(h, &self.solver.col_masks, def_cur, cd2)
                                    } else {
                                        [0; 3]
                                    };
                                    let mut kc = [
                                        self.killed_f2[0] | k13[0] | (lines_at(h + 1, a4) & lines_at(h + 1, b4)) | ae_s[0],
                                        self.killed_f2[1] | k13[1] | (lines_at(h + 2, a4) & lines_at(h + 2, b4)) | ae_s[1],
                                        self.killed_f2[2] | k13[2] | (lines_at(h, a4) & lines_at(h, b4)) | ae_s[2],
                                    ];
                                    if n_odd == 4 {
                                        let mut ro = [0u128; 2];
                                        let mut rn = 0usize;
                                        for j in 0..4 {
                                            if j != ia && j != ib {
                                                ro[rn] = odds[j];
                                                rn += 1;
                                            }
                                        }
                                        kc[0] |= lines_at(h + 1, ro[0]) & lines_at(h + 1, ro[1]);
                                        kc[1] |= lines_at(h + 2, ro[0]) & lines_at(h + 2, ro[1]);
                                        kc[2] |= lines_at(h, ro[0]) & lines_at(h, ro[1]);
                                    }
                                    let rem = [
                                        lines_in(h + 1, ca2) & !kc[0],
                                        lines_in(h + 2, ca2) & !kc[1],
                                        lines_in(h, ca2) & !kc[2],
                                    ];
                                    if (rem[0] | rem[1] | rem[2]) == 0 {
                                        return true;
                                    }
                                }
                            }
                        }
                    }
                    // Failure-path-only `EvenPairInverse` (`Cross2x2`) on two even-remaining columns inside `StaticF1`!
                    if n_even >= 2 && lines_in(1, ca & !self.vert_skip_f2) == 0 {
                        let dirty_ev = [
                            lines_in(h + 1, ca) & !self.killed_f2[0],
                            lines_in(h + 2, ca) & !self.killed_f2[1],
                            lines_in(h, ca) & !self.killed_f2[2],
                        ];
                        for ia in 0..n_even {
                            let a0 = evens[ia];
                            let a1 = a0 << 1;
                            for ib in (ia + 1)..n_even {
                                let b0 = evens[ib];
                                let k0 = [
                                    lines_at(h + 1, a0) & lines_at(h + 1, b0),
                                    lines_at(h + 2, a0) & lines_at(h + 2, b0),
                                    lines_at(h, a0) & lines_at(h, b0),
                                ];
                                if ((k0[0] & dirty_ev[0]) | (k0[1] & dirty_ev[1]) | (k0[2] & dirty_ev[2])) == 0 {
                                    continue;
                                }
                                let b1 = b0 << 1;
                                let ca2 = ca | a1 | b1;
                                if lines_in(1, ca2 & !self.vert_skip_f2) != 0 {
                                    continue;
                                }
                                let cd2 = cd & !(a1 | b1);
                                let cd2_four = four_fast(h, cd2);
                                let win_ok = !self.win_goal
                                    || self.has_stop_f2
                                    || has_stop_f1
                                    || cd2_four
                                    || (four_fast(h, cd2 | a0 | a1)
                                        && four_fast(h, cd2 | a0 | b1)
                                        && four_fast(h, cd2 | b0 | a1)
                                        && four_fast(h, cd2 | b0 | b1));
                                if !win_ok {
                                    continue;
                                }
                                let ae_e = if cd2_four {
                                    aftereven_killed_lines(h, &self.solver.col_masks, def_cur, cd2)
                                } else {
                                    [0; 3]
                                };
                                let kc = [
                                    self.killed_f2[0] | k0[0] | (lines_at(h + 1, a1) & lines_at(h + 1, b1)) | ae_e[0],
                                    self.killed_f2[1] | k0[1] | (lines_at(h + 2, a1) & lines_at(h + 2, b1)) | ae_e[1],
                                    self.killed_f2[2] | k0[2] | (lines_at(h, a1) & lines_at(h, b1)) | ae_e[2],
                                ];
                                let rem = [
                                    lines_in(h + 1, ca2) & !kc[0],
                                    lines_in(h + 2, ca2) & !kc[1],
                                    lines_in(h, ca2) & !kc[2],
                                ];
                                if (rem[0] | rem[1] | rem[2]) == 0 {
                                    return true;
                                }
                                if n_odd == 2 {
                                    let ko0 = lines_at(h + 1, odds[0]) & lines_at(h + 1, odds[1]);
                                    let ko1 = lines_at(h + 2, odds[0]) & lines_at(h + 2, odds[1]);
                                    let ko2 = lines_at(h, odds[0]) & lines_at(h, odds[1]);
                                    if ((rem[0] & !ko0) | (rem[1] & !ko1) | (rem[2] & !ko2)) == 0 {
                                        return true;
                                    }
                                }
                            }
                        }
                    }
                    // Failure-path-only `EvenHighInverse` (`2x4`) on two `rem >= 4` even columns inside `StaticF1`!
                    if n_even4 >= 2 && lines_in(1, ca & !self.vert_skip_f2) == 0 {
                        let dirty_eh = [
                            lines_in(h + 1, ca) & !self.killed_f2[0],
                            lines_in(h + 2, ca) & !self.killed_f2[1],
                            lines_in(h, ca) & !self.killed_f2[2],
                        ];
                        for ia in 0..n_even4 {
                            let a0 = evens4[ia];
                            let a1 = a0 << 1;
                            let a2 = a0 << 2;
                            let a3 = a0 << 3;
                            for ib in (ia + 1)..n_even4 {
                                let b0 = evens4[ib];
                                let b2 = b0 << 2;
                                let k02 = [
                                    (lines_at(h + 1, a0) & lines_at(h + 1, b0))
                                        | (lines_at(h + 1, a2) & lines_at(h + 1, b2)),
                                    (lines_at(h + 2, a0) & lines_at(h + 2, b0))
                                        | (lines_at(h + 2, a2) & lines_at(h + 2, b2)),
                                    (lines_at(h, a0) & lines_at(h, b0))
                                        | (lines_at(h, a2) & lines_at(h, b2)),
                                ];
                                if ((k02[0] & dirty_eh[0]) | (k02[1] & dirty_eh[1]) | (k02[2] & dirty_eh[2])) == 0 {
                                    continue;
                                }
                                let b1 = b0 << 1;
                                let b3 = b0 << 3;
                                let ca2 = ca | a1 | a3 | b1 | b3;
                                let vs = self.vert_skip_f2 | a2 | a3 | b2 | b3;
                                if lines_in(1, ca2 & !vs) != 0 {
                                    continue;
                                }
                                let cd2 = cd & !(a1 | a3 | b1 | b3);
                                let cd2_four = four_fast(h, cd2);
                                let win_ok = !self.win_goal
                                    || self.has_stop_f2
                                    || has_stop_f1
                                    || cd2_four
                                    || (four_fast(h, cd2 | b0 | a2 | b2 | b3)
                                        && four_fast(h, cd2 | b0 | a2 | a3 | b2)
                                        && four_fast(h, cd2 | b0 | a2 | b1 | b3)
                                        && four_fast(h, cd2 | b0 | a1 | a3 | b2)
                                        && four_fast(h, cd2 | a0 | b2 | a2 | a3)
                                        && four_fast(h, cd2 | a0 | b2 | b3 | a2)
                                        && four_fast(h, cd2 | a0 | b2 | a1 | a3)
                                        && four_fast(h, cd2 | a0 | b1 | b3 | a2));
                                if !win_ok {
                                    continue;
                                }
                                let ae_e = if cd2_four {
                                    aftereven_killed_lines(h, &self.solver.col_masks, def_cur, cd2)
                                } else {
                                    [0; 3]
                                };
                                let kc = [
                                    self.killed_f2[0] | k02[0] | (lines_at(h + 1, a3) & lines_at(h + 1, b3)) | ae_e[0],
                                    self.killed_f2[1] | k02[1] | (lines_at(h + 2, a3) & lines_at(h + 2, b3)) | ae_e[1],
                                    self.killed_f2[2] | k02[2] | (lines_at(h, a3) & lines_at(h, b3)) | ae_e[2],
                                ];
                                let rem = [
                                    lines_in(h + 1, ca2) & !kc[0],
                                    lines_in(h + 2, ca2) & !kc[1],
                                    lines_in(h, ca2) & !kc[2],
                                ];
                                if (rem[0] | rem[1] | rem[2]) == 0 {
                                    return true;
                                }
                                if n_odd == 2 {
                                    let ko0 = lines_at(h + 1, odds[0]) & lines_at(h + 1, odds[1]);
                                    let ko1 = lines_at(h + 2, odds[0]) & lines_at(h + 2, odds[1]);
                                    let ko2 = lines_at(h, odds[0]) & lines_at(h, odds[1]);
                                    if ((rem[0] & !ko0) | (rem[1] & !ko1) | (rem[2] & !ko2)) == 0 {
                                        return true;
                                    }
                                }
                            }
                        }
                    }
                    false
                }

                fn solve_and(&mut self, def_cur: Mask, att_cur: Mask, nx: Mask) -> bool {
                    if self.aborted {
                        return false;
                    }
                    let h = self.solver.h;
                    let key = def_cur.wrapping_add(nx);
                    let slot = (((key as u64) ^ ((key >> 64) as u64)).wrapping_mul(0x9E37_79B9_7F4A_7C15) >> 58) as usize;
                    if self.memo_v[slot] != 0 && self.memo_k[slot] == key {
                        return self.memo_v[slot] == 2;
                    }
                    if self.nodes_left == 0 {
                        self.aborted = true;
                        return false;
                    }
                    self.nodes_left -= 1;

                    if four_fast(h, def_cur) {
                        self.memo_k[slot] = key; self.memo_v[slot] = 2;
                        return true;
                    }
                    let play_f1 = nx & self.f1_cells;
                    if play_f1 == 0 {
                        let ok = !self.win_goal
                            || self.has_stop_f2
                            || four_fast(h, (def_cur & self.f1_cells) | self.def_f2_end);
                        self.memo_k[slot] = key; self.memo_v[slot] = if ok { 2 } else { 1 };
                        return ok;
                    }
                    if self.try_static_f1(def_cur, att_cur, nx) {
                        self.memo_k[slot] = key; self.memo_v[slot] = 2;
                        return true;
                    }
                    let att_w = winning_fast(h, att_cur) & self.solver.full;
                    if (att_w & play_f1) != 0 {
                        self.memo_k[slot] = key; self.memo_v[slot] = 1;
                        return false;
                    }

                    // Fail-fast pre-pass: if ANY opponent move in `F₁` breaks `is_safe` with `Q₂`, reject immediately!
                    let mut pre = play_f1;
                    while pre != 0 {
                        let b = pre & pre.wrapping_neg();
                        pre ^= b;
                        if !self.is_safe(att_cur | b) {
                            self.memo_k[slot] = key; self.memo_v[slot] = 1;
                            return false;
                        }
                    }

                    // Branch on every legal opponent move inside `F₁`!
                    let mut m_it = play_f1;
                    while m_it != 0 {
                        let b = m_it & m_it.wrapping_neg();
                        m_it ^= b;
                        if !self.solve_or(def_cur, att_cur | b, after(nx, b), b) {
                            if !self.aborted {
                                self.memo_k[slot] = key; self.memo_v[slot] = 1;
                            }
                            return false;
                        }
                    }
                    self.memo_k[slot] = key; self.memo_v[slot] = 2;
                    true
                }

                fn solve_or(&mut self, def_cur: Mask, att_cur: Mask, nx: Mask, opp_b: Mask) -> bool {
                    if self.aborted {
                        return false;
                    }
                    let h = self.solver.h;
                    let play_f1 = nx & self.f1_cells;
                    if play_f1 == 0 {
                        return false; // Cannot spill into F₂!
                    }
                    let def_w = winning_fast(h, def_cur) & self.solver.full;
                    if (def_w & play_f1) != 0 {
                        return true;
                    }
                    let att_w = winning_fast(h, att_cur) & self.solver.full;
                    let att_th = att_w & play_f1;
                    if att_th != 0 {
                        if (att_th & (att_th - 1)) != 0 {
                            return false; // Double threat!
                        }
                        if (att_th & (att_w >> 1)) != 0 {
                            return false; // Suicidal forced block
                        }
                        return self.solve_and(def_cur | att_th, att_cur, after(nx, att_th));
                    }

                    let safe_play = play_f1 & !(att_w >> 1);
                    if safe_play == 0 {
                        return false;
                    }
                    // Try direct answer-on-top first (`opp_b << 1`) to preserve parity!
                    let above = (opp_b << 1) & safe_play;
                    if above != 0 {
                        if self.solve_and(def_cur | above, att_cur, after(nx, above)) {
                            return true;
                        }
                        if self.aborted {
                            return false;
                        }
                    }
                    let mut rest = safe_play ^ above;
                    while rest != 0 {
                        let d = rest & rest.wrapping_neg();
                        rest ^= d;
                        if self.solve_and(def_cur | d, att_cur, after(nx, d)) {
                            return true;
                        }
                        if self.aborted {
                            return false;
                        }
                    }
                    false
                }
            }

            let mut duel = LocalDuel {
                solver: self,
                f1_cells,
                f1_cols,
                n_f1,
                win_goal,
                att_f2,
                def_f2_end,
                vert_skip_f2,
                has_stop_f2,
                killed_f2,
                nodes_left: max_duel_nodes,
                aborted: false,
                memo_k: [0; 64],
                memo_v: [0; 64],
            };
            if !duel.is_safe(att_m) {
                return false;
            }
            if def_turn {
                duel.solve_or(def_m, att_m, next, 0)
            } else {
                duel.solve_and(def_m, att_m, next)
            }
    }

    /// 3-Column Barrier Horizontal Zone Decomposition (`SplitFrame`):
    /// `Duel(F_L | Q_M) ‖ Static(F_M, |F_M| ≥ 3) ‖ Duel(F_R | Q_M)`.
    ///
    /// Because `|F_M| ≥ 3`, no 4-in-a-row can touch both `F_L` and `F_R`, so the two wings
    /// solve completely independently in `O(|S_L| + |S_R|)` with zero cross-wing pessimism!
    #[allow(clippy::too_many_arguments)]
    fn fast_split_frame_from_scan(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        win_goal: bool,
        max_duel_nodes: u32,
        empty: Mask,
        active_mask: u32,
        odd_mask: u32,
        must_f1: u32,
        dirty_spans: &[u32],
        col_score: &[u32; 32],
        def_w_now: Mask,
        att_w_now: Mask,
    ) -> bool {
        let w = self.w;
        let h = self.h;
        if w < 5 || max_duel_nodes == 0 {
            return false;
        }
        let play = next & self.full;
        let mut forced_col: Option<u32> = None;
        if def_turn {
            let att_th = att_w_now & play;
            if att_th != 0 {
                if (att_th & (att_th - 1)) != 0 || (att_th & (att_w_now >> 1)) != 0 {
                    return false;
                }
                forced_col = Some(att_th.trailing_zeros() / (h + 1));
            }
        }

        // Exact crossing-line bitmask: set bits are leftmost starting cells `(c0, r0)` of any
        // potential Attacker 4-in-a-row (`full ^ def_m`). Because `def_m` stones are permanent,
        // `(cross & gap_mask) == 0` guarantees ZERO future Attacker 4-in-a-row can touch both `F_L` and `F_R`!
        let att_pot = self.full ^ def_m;
        let cross = lines_in(h + 1, att_pot) | lines_in(h + 2, att_pot) | lines_in(h, att_pot);

        #[derive(Clone, Copy)]
        struct SplitCand {
            f_l_mask: u32,
            f_m_mask: u32,
            act_l: u32,
            act_r: u32,
            left_or: bool,
            right_or: bool,
            score: u32,
        }
        let mut best: Option<SplitCand> = None;
        let all_cols = (1u32 << w) - 1;

        for m in 1..w {
            let f_l_mask = (1u32 << m) - 1;
            let act_l = active_mask & f_l_mask;
            let nl = act_l.count_ones();
            if nl == 0 || nl > 4 {
                continue;
            }
            let max_b = w - 1 - m;
            for b in 0..=max_b {
                let f_m_mask = if b == 0 { 0u32 } else { ((1u32 << b) - 1) << m };
                if b == 0 {
                    if (cross & self.bridge_masks[m as usize]) != 0 {
                        continue;
                    }
                } else if b == 1 {
                    let gm = self.col_masks[(m - 1) as usize]
                        | if m >= 2 { self.col_masks[(m - 2) as usize] } else { 0 };
                    if (cross & gm) != 0 {
                        continue;
                    }
                } else if b == 2 {
                    if (cross & self.col_masks[(m - 1) as usize]) != 0 {
                        continue;
                    }
                } else {
                    // For `b >= 3`, geometric separation always holds; require a mostly-closed wall
                    // (`<= 1` active col in `F_M`) so we never burn duel nodes on open contested centers!
                    if (active_mask & f_m_mask).count_ones() > 1 {
                        continue;
                    }
                }
                if (f_m_mask & must_f1) != 0 {
                    continue;
                }
                if ((odd_mask & f_m_mask).count_ones() & 1) != 0 {
                    continue;
                }
                let f_r_mask = all_cols ^ f_l_mask ^ f_m_mask;
                let act_r = active_mask & f_r_mask;
                let nr = act_r.count_ones();
                if nr == 0 || nr > 4 {
                    continue;
                }
                let odd_l = (odd_mask & f_l_mask).count_ones() & 1;
                let odd_r = (odd_mask & f_r_mask).count_ones() & 1;
                let (left_or, right_or) = if !def_turn {
                    if odd_l != 0 || odd_r != 0 {
                        continue;
                    }
                    (false, false)
                } else {
                    if (odd_l ^ odd_r) != 1 {
                        continue;
                    }
                    (odd_l == 1, odd_r == 1)
                };
                if let Some(fc) = forced_col {
                    let ok_fc = (left_or && ((act_l >> fc) & 1) != 0)
                        || (right_or && ((act_r >> fc) & 1) != 0);
                    if !ok_fc {
                        continue;
                    }
                }
                let mut sc = 50 * nl.max(nr) + 25 * (active_mask & f_m_mask).count_ones();
                for c in m..(m + b) {
                    sc += col_score[c as usize];
                }
                if b > 0 {
                    for &sp in dirty_spans {
                        if (sp & !f_m_mask) == 0 {
                            sc += 1000;
                        }
                    }
                }
                let cand = SplitCand {
                    f_l_mask,
                    f_m_mask,
                    act_l,
                    act_r,
                    left_or,
                    right_or,
                    score: sc,
                };
                if best.map_or(true, |b0| sc < b0.score) {
                    best = Some(cand);
                }
            }
        }

        let Some(cnd) = best else {
            return false;
        };
        let zm = if cnd.f_m_mask == 0 {
            (0u128, 0u128, 0u128, false, [0u128; 3])
        } else {
            let Some(z) = self.build_static_zone(def_m, att_m, next, empty, def_w_now, cnd.f_m_mask) else {
                return false;
            };
            z
        };
        let mut f_l_cells = 0u128;
        let mut f_m_cells = 0u128;
        let mut f_r_cells = 0u128;
        let mut act_l_cells = 0u128;
        let mut act_r_cells = 0u128;
        for c in 0..w {
            let cm = self.col_masks[c as usize];
            if ((cnd.f_l_mask >> c) & 1) != 0 {
                f_l_cells |= cm;
                if ((cnd.act_l >> c) & 1) != 0 {
                    act_l_cells |= cm;
                }
            } else if ((cnd.f_m_mask >> c) & 1) != 0 {
                f_m_cells |= cm;
            } else {
                f_r_cells |= cm;
                if ((cnd.act_r >> c) & 1) != 0 {
                    act_r_cells |= cm;
                }
            }
        }
        let full_l_cells = f_l_cells ^ act_l_cells;
        let full_r_cells = f_r_cells ^ act_r_cells;
        let zm_l = (
            zm.0 | (att_m & full_l_cells),
            zm.1 | (def_m & full_l_cells),
            zm.2,
            zm.3,
            zm.4,
        );
        let zm_r = (
            zm.0 | (att_m & full_r_cells),
            zm.1 | (def_m & full_r_cells),
            zm.2,
            zm.3,
            zm.4,
        );
        let def_l = def_m & (f_l_cells | f_m_cells);
        let att_l = att_m & (f_l_cells | f_m_cells);
        let def_r = def_m & (f_r_cells | f_m_cells);
        let att_r = att_m & (f_r_cells | f_m_cells);

        let m_wins = cnd.f_m_mask != 0 && (zm.3 || four_fast(h, (def_m & f_m_cells) | zm.1));
        if !win_goal || m_wins {
            if self.run_local_duel(def_l, att_l, next, cnd.left_or, false, cnd.act_l, &zm_l, max_duel_nodes)
                && self.run_local_duel(def_r, att_r, next, cnd.right_or, false, cnd.act_r, &zm_r, max_duel_nodes)
            {
                return true;
            }
        } else {
            let lw = (def_w_now & f_l_cells).count_ones();
            let rw = (def_w_now & f_r_cells).count_ones();
            let l_first = lw > rw || (lw == rw && (def_m & f_l_cells).count_ones() >= (def_m & f_r_cells).count_ones());
            let (w1, w2) = if l_first {
                ((def_l, att_l, cnd.left_or, cnd.act_l, &zm_l), (def_r, att_r, cnd.right_or, cnd.act_r, &zm_r))
            } else {
                ((def_r, att_r, cnd.right_or, cnd.act_r, &zm_r), (def_l, att_l, cnd.left_or, cnd.act_l, &zm_l))
            };
            if self.run_local_duel(w1.0, w1.1, next, w1.2, true, w1.3, w1.4, max_duel_nodes) {
                if self.run_local_duel(w2.0, w2.1, next, w2.2, false, w2.3, w2.4, max_duel_nodes) {
                    return true;
                }
            } else if self.run_local_duel(w1.0, w1.1, next, w1.2, false, w1.3, w1.4, max_duel_nodes)
                && self.run_local_duel(w2.0, w2.1, next, w2.2, true, w2.3, w2.4, max_duel_nodes)
            {
                return true;
            }
        }
        false
    }

    #[cfg(test)]
    #[allow(clippy::too_many_arguments)]
    fn fast_split_frame_h4(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        win_goal: bool,
        max_duel_nodes: u32,
    ) -> bool {
        if self.w < 5 || self.h < 4 || max_duel_nodes == 0 {
            return false;
        }
        let h = self.h;
        let w = self.w;
        let empty = self.full ^ (def_m | att_m);
        let def_w_now = winning_fast(h, def_m) & self.full;
        let att_w_now = winning_fast(h, att_m) & self.full;
        let mut active_mask = 0u32;
        let mut odd_mask = 0u32;
        let mut must_f1 = 0u32;
        let mut att_all = att_m;
        for c in 0..w {
            let cm = self.col_masks[c as usize];
            let ec = empty & cm;
            if ec == 0 {
                continue;
            }
            active_mask |= 1u32 << c;
            let b0 = next & cm;
            let mut stopped = false;
            if (def_w_now & ec) != 0 {
                let mut q_sq = b0;
                let mut p_sq = b0 << 1;
                let mut qa = 0u128;
                while (p_sq & cm) != 0 {
                    qa |= q_sq;
                    if (p_sq & def_w_now) != 0 {
                        att_all |= qa;
                        stopped = true;
                        break;
                    }
                    q_sq <<= 2;
                    p_sq <<= 2;
                }
            }
            if stopped {
                continue;
            }
            let rc = ec.count_ones();
            if (rc & 1) == 0 {
                let qc = if (b0 & self.odd_rows_mask) != 0 {
                    ec & self.odd_rows_mask
                } else {
                    ec & self.even_rows_mask
                };
                att_all |= qc;
            } else {
                odd_mask |= 1u32 << c;
                let ec2 = ec ^ b0;
                let qc = if ec2 == 0 {
                    0
                } else if ((b0 << 1) & self.odd_rows_mask) != 0 {
                    ec2 & self.odd_rows_mask
                } else {
                    ec2 & self.even_rows_mask
                };
                att_all |= b0 | qc;
            }
        }
        let v_hit = lines_in(1, att_all);
        if v_hit != 0 {
            for c in 0..w {
                if (v_hit & self.col_masks[c as usize]) != 0 {
                    if ((active_mask >> c) & 1) == 0 {
                        return false;
                    }
                    must_f1 |= 1u32 << c;
                }
            }
        }
        let mut must_cells = 0u128;
        for c in 0..w {
            if ((must_f1 >> c) & 1) != 0 {
                must_cells |= self.col_masks[c as usize];
            }
        }
        let att_nv = att_all & !must_cells;
        let stride = h + 1;
        let mut dirty_spans = [0u32; 32];
        let mut n_spans = 0usize;
        let mut col_dirty = [0u32; 32];
        for &ds in &[h + 1, h + 2, h] {
            let mut m = lines_in(ds, att_nv);
            while m != 0 {
                let bi = m.trailing_zeros();
                m &= m - 1;
                let c0 = bi / stride;
                if c0 + 3 < w {
                    let sp = 0b1111u32 << c0;
                    if !dirty_spans[..n_spans].contains(&sp) && n_spans < dirty_spans.len() {
                        dirty_spans[n_spans] = sp;
                        n_spans += 1;
                    }
                    for dc in 0..4 {
                        col_dirty[(c0 + dc) as usize] += 1;
                    }
                }
            }
        }
        let mut col_score = [0u32; 32];
        let center2 = w - 1;
        for c in 0..w as usize {
            if ((active_mask >> c) & 1) == 0 {
                continue;
            }
            let cm = self.col_masks[c];
            let mut sc = col_dirty[c] * 100;
            if ((odd_mask >> c) & 1) != 0 {
                sc += 45;
            }
            sc += (def_w_now & cm).count_ones() * 40;
            sc += (att_w_now & cm).count_ones() * 35;
            if def_turn {
                sc += (def_m & cm).count_ones() * 12;
            }
            let dist = (2 * c as i32 - center2 as i32).unsigned_abs();
            sc += (2 * w).saturating_sub(dist);
            col_score[c] = sc;
        }
        self.fast_split_frame_from_scan(
            def_m,
            att_m,
            next,
            def_turn,
            win_goal,
            max_duel_nodes,
            empty,
            active_mask,
            odd_mask,
            must_f1,
            &dirty_spans[..n_spans],
            &col_score,
            def_w_now,
            att_w_now,
        )
    }

    /// Two-Pocket Rely-Guarantee Chain: `Static(C) ⊗ Duel(A | Q_C) ⊗ Duel(B | Q_C ∪ Q_A)`.
    ///
    /// Standalone entrypoint (used by unit tests); production search calls `fast_rg_chain_from_scan`
    /// directly from `fast_rg_frame_h4` to reuse the board scan with zero duplicate work.
    #[cfg(test)]
    #[allow(clippy::too_many_arguments)]
    fn fast_rg_chain_h4(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        win_goal: bool,
        max_duel_nodes: u32,
    ) -> bool {
        let w = self.w;
        let h = self.h;
        if h < 4 || w < 6 {
            return false;
        }
        let play = next & self.full;
        let def_w_now = winning_fast(h, def_m) & self.full;
        let att_w_now = winning_fast(h, att_m) & self.full;
        if def_turn {
            if (def_w_now & play) != 0 {
                return true;
            }
        } else if (att_w_now & play) != 0 {
            return false;
        }
        let empty = self.full ^ (def_m | att_m);
        let mut active_mask = 0u32;
        let mut odd_mask = 0u32;
        let mut must_active = 0u32;
        let mut att_all = att_m;
        for c in 0..w {
            let cm = self.col_masks[c as usize];
            let ec = empty & cm;
            if ec == 0 {
                continue;
            }
            active_mask |= 1u32 << c;
            let b0 = next & cm;
            let mut stopped = false;
            if (def_w_now & ec) != 0 {
                let mut q_sq = b0;
                let mut p_sq = b0 << 1;
                let mut qa = 0u128;
                while (p_sq & cm) != 0 {
                    qa |= q_sq;
                    if (p_sq & def_w_now) != 0 {
                        att_all |= qa;
                        stopped = true;
                        break;
                    }
                    q_sq <<= 2;
                    p_sq <<= 2;
                }
            }
            if stopped {
                continue;
            }
            let rc = ec.count_ones();
            if (rc & 1) == 0 {
                let qc = if (b0 & self.odd_rows_mask) != 0 {
                    ec & self.odd_rows_mask
                } else {
                    ec & self.even_rows_mask
                };
                att_all |= qc;
            } else {
                odd_mask |= 1u32 << c;
                let ec2 = ec ^ b0;
                let qc = if ec2 == 0 {
                    0
                } else if ((b0 << 1) & self.odd_rows_mask) != 0 {
                    ec2 & self.odd_rows_mask
                } else {
                    ec2 & self.even_rows_mask
                };
                att_all |= b0 | qc;
            }
        }
        if active_mask.count_ones() < 4 {
            return false;
        }
        let v_hit = lines_in(1, att_all);
        if v_hit != 0 {
            for c in 0..w {
                if (v_hit & self.col_masks[c as usize]) != 0 {
                    if ((active_mask >> c) & 1) == 0 {
                        return false;
                    }
                    must_active |= 1u32 << c;
                }
            }
        }
        let mut must_cells = 0u128;
        for c in 0..w {
            if ((must_active >> c) & 1) != 0 {
                must_cells |= self.col_masks[c as usize];
            }
        }
        let att_nv = att_all & !must_cells;
        let d_steps = [h + 1, h + 2, h];
        let stride = h + 1;
        let mut dirty_spans = [0u32; 32];
        let mut n_spans = 0usize;
        let mut col_dirty = [0u32; 32];
        for &ds in &d_steps {
            let mut m = lines_in(ds, att_nv);
            while m != 0 {
                let bi = m.trailing_zeros();
                m &= m - 1;
                let c0 = bi / stride;
                if c0 + 3 < w {
                    let sp = 0b1111u32 << c0;
                    if !dirty_spans[..n_spans].contains(&sp) && n_spans < dirty_spans.len() {
                        dirty_spans[n_spans] = sp;
                        n_spans += 1;
                    }
                    for dc in 0..4 {
                        col_dirty[(c0 + dc) as usize] += 1;
                    }
                }
            }
        }
        let mut col_score = [0u32; 32];
        let center2 = w - 1;
        for c in 0..w as usize {
            if ((active_mask >> c) & 1) == 0 {
                continue;
            }
            let cm = self.col_masks[c];
            let mut sc = col_dirty[c] * 100;
            if ((odd_mask >> c) & 1) != 0 {
                sc += 45;
            }
            sc += (def_w_now & cm).count_ones() * 40;
            sc += (att_w_now & cm).count_ones() * 35;
            if def_turn {
                sc += (def_m & cm).count_ones() * 12;
            }
            let dist = (2 * c as i32 - center2 as i32).unsigned_abs();
            sc += (2 * w).saturating_sub(dist);
            col_score[c] = sc;
        }
        self.fast_rg_chain_from_scan(
            def_m,
            att_m,
            next,
            def_turn,
            win_goal,
            max_duel_nodes,
            empty,
            active_mask,
            odd_mask,
            must_active,
            &dirty_spans[..n_spans],
            &col_score,
            def_w_now,
            att_w_now,
        )
    }

    #[allow(clippy::too_many_arguments)]
    fn fast_rg_chain_from_scan(
        &self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
        win_goal: bool,
        max_duel_nodes: u32,
        empty: Mask,
        active_mask: u32,
        odd_mask: u32,
        mut must_active: u32,
        dirty_spans: &[u32],
        col_score: &[u32; 32],
        def_w_now: Mask,
        att_w_now: Mask,
    ) -> bool {
        let w = self.w;
        let h = self.h;
        let n_active = active_mask.count_ones() as usize;
        let n_spans = dirty_spans.len();
        let play = next & self.full;
        let mut forced_col_a: Option<u32> = None;
        if def_turn {
            let att_th = att_w_now & play;
            if att_th != 0 {
                if (att_th & (att_th - 1)) != 0 || (att_th & (att_w_now >> 1)) != 0 {
                    return false;
                }
                let fc = att_th.trailing_zeros() / (h + 1);
                forced_col_a = Some(fc);
                must_active |= 1u32 << fc;
            }
        }
        if must_active.count_ones() > 6 {
            return false;
        }

        // Select up to 6 active hot columns `h_mask` (with `n_odd(C)` even) for `A ∪ B`.
        let target_h = n_active.min(6);
        let mut h_mask = must_active;
        while (h_mask.count_ones() as usize) < target_h {
            let mut bc = None;
            let mut bh = 0u32;
            let mut bsc = 0u32;
            for c in 0..w as usize {
                if ((active_mask >> c) & 1) == 0 || ((h_mask >> c) & 1) != 0 {
                    continue;
                }
                let bit_c = 1u32 << c;
                let mut hits = 0u32;
                for si in 0..n_spans {
                    if (dirty_spans[si] & h_mask) == 0 && (dirty_spans[si] & bit_c) != 0 {
                        hits += 1;
                    }
                }
                if hits > bh || (hits == bh && col_score[c] > bsc) {
                    bh = hits;
                    bsc = col_score[c];
                    bc = Some(c);
                }
            }
            if let Some(c) = bc {
                h_mask |= 1u32 << c;
            } else {
                break;
            }
        }
        // Repair `n_odd(C)` parity to be EVEN.
        if ((odd_mask & !h_mask).count_ones() & 1) != 0 {
            let c_odd = odd_mask & !h_mask;
            let mut fixed = false;
            if (h_mask.count_ones() as usize) < 6 && c_odd != 0 {
                let mut bc = None;
                let mut bsc = 0u32;
                for c in 0..w as usize {
                    if ((c_odd >> c) & 1) != 0 && col_score[c] >= bsc {
                        bsc = col_score[c];
                        bc = Some(c);
                    }
                }
                if let Some(c) = bc {
                    h_mask |= 1u32 << c;
                    fixed = true;
                }
            }
            if !fixed {
                let rem_o = h_mask & odd_mask & !must_active;
                if rem_o != 0 {
                    let mut wc = None;
                    let mut wsc = u32::MAX;
                    for c in 0..w as usize {
                        if ((rem_o >> c) & 1) != 0 && col_score[c] < wsc {
                            wsc = col_score[c];
                            wc = Some(c);
                        }
                    }
                    if let Some(c) = wc {
                        h_mask &= !(1u32 << c);
                    }
                }
            }
        }
        if ((odd_mask & !h_mask).count_ones() & 1) != 0 {
            return false;
        }
        let mut hc = [0u32; 6];
        let mut nh = 0usize;
        for c in 0..w {
            if ((h_mask >> c) & 1) != 0 && nh < 6 {
                hc[nh] = c;
                nh += 1;
            }
        }
        if nh < 4 {
            return false;
        }

        // Split `hc[0..nh]` into geometrically separated left/right pockets `(A, B)` with `1 <= |A|, |B| <= 3`.
        let mut best_ab: Option<(u32, u32, i32)> = None;
        for cut in 1..nh {
            let la = cut;
            let lb = nh - cut;
            if la > 3 || lb > 3 {
                continue;
            }
            let mut l_mask = 0u32;
            let mut r_mask = 0u32;
            let mut l_sc = 0u32;
            let mut r_sc = 0u32;
            for i in 0..cut {
                l_mask |= 1u32 << hc[i];
                l_sc += col_score[hc[i] as usize];
            }
            for i in cut..nh {
                r_mask |= 1u32 << hc[i];
                r_sc += col_score[hc[i] as usize];
            }
            let gap = (hc[cut] - hc[cut - 1]) as i32; // Bigger gap => fewer cross-seam lines!
            let pairs = [(l_mask, r_mask, l_sc, r_sc), (r_mask, l_mask, r_sc, l_sc)];
            for &(am, bm, asc, _bsc) in &pairs {
                if let Some(fc) = forced_col_a {
                    if ((am >> fc) & 1) == 0 {
                        continue;
                    }
                }
                let odd_a = (odd_mask & am).count_ones();
                let odd_b = (odd_mask & bm).count_ones();
                let mut rank = gap * 100;
                if !def_turn {
                    if (odd_a & 1) == 0 && (odd_b & 1) == 0 {
                        rank += 500;
                    } else {
                        continue; // At AND-node, odd pocket cannot finish without spilling unless early win
                    }
                } else {
                    if (odd_b & 1) == 0 {
                        rank += 400;
                        if (odd_a & 1) == 1 {
                            rank += 200;
                        }
                    }
                }
                if asc >= _bsc {
                    rank += 10;
                }
                if best_ab.map_or(true, |(_, _, br)| rank > br) {
                    best_ab = Some((am, bm, rank));
                }
            }
        }
        let Some((a_mask, b_mask, _)) = best_ab else {
            return false;
        };

        // Build `Static(C)` for `C = full \ (A ∪ B)`.
        let mut a_cells = 0u128;
        let mut b_cells = 0u128;
        for c in 0..w {
            if ((a_mask >> c) & 1) != 0 {
                a_cells |= self.col_masks[c as usize];
            } else if ((b_mask >> c) & 1) != 0 {
                b_cells |= self.col_masks[c as usize];
            }
        }
        // Width-invariant depth gate: skip shallow pockets that tiny local duels can't close.
        if (empty & a_cells).count_ones() > 10 || (empty & b_cells).count_ones() > 10 {
            return false;
        }
        let c_cells = self.full ^ (a_cells | b_cells);
        let mut att_c = att_m & c_cells;
        let mut def_c_end = def_m & c_cells;
        let mut has_stop_c = false;
        let mut c_odds = [0u128; 16];
        let mut c_shiftable = [false; 16];
        let mut n_c_odd = 0usize;

        for c in 0..w {
            if ((h_mask >> c) & 1) != 0 {
                continue;
            }
            let cm = self.col_masks[c as usize];
            let ec = empty & cm;
            if ec == 0 {
                continue;
            }
            let b0 = next & cm;
            let mut stopped = false;
            if (def_w_now & ec) != 0 {
                let mut q_sq = b0;
                let mut p_sq = b0 << 1;
                let mut qa = 0u128;
                let mut pa = 0u128;
                while (p_sq & cm) != 0 {
                    qa |= q_sq;
                    pa |= p_sq;
                    if (p_sq & def_w_now) != 0 {
                        att_c |= qa;
                        def_c_end |= pa;
                        has_stop_c = true;
                        stopped = true;
                        break;
                    }
                    q_sq <<= 2;
                    p_sq <<= 2;
                }
            }
            if stopped {
                continue;
            }
            let rc = ec.count_ones();
            if (rc & 1) == 0 {
                let (qc, pc) = if (b0 & self.odd_rows_mask) != 0 {
                    (ec & self.odd_rows_mask, ec & self.even_rows_mask)
                } else {
                    (ec & self.even_rows_mask, ec & self.odd_rows_mask)
                };
                att_c |= qc;
                def_c_end |= pc;
            } else {
                c_odds[n_c_odd] = b0;
                let ec2 = ec ^ b0;
                let mut post_stop = false;
                if ec2 != 0 && (def_w_now & ec2) != 0 {
                    let mut q_sq = b0 << 1;
                    let mut p_sq = b0 << 2;
                    let mut qa = 0u128;
                    let mut pa = 0u128;
                    while (p_sq & cm) != 0 {
                        qa |= q_sq;
                        pa |= p_sq;
                        if (p_sq & def_w_now) != 0 {
                            att_c |= b0 | qa;
                            def_c_end |= pa;
                            has_stop_c = true;
                            post_stop = true;
                            break;
                        }
                        q_sq <<= 2;
                        p_sq <<= 2;
                    }
                }
                c_shiftable[n_c_odd] = !post_stop && ((b0 << 2) & cm) != 0;
                n_c_odd += 1;
                if !post_stop {
                    let (qc, pc) = if ec2 == 0 {
                        (0, 0)
                    } else if ((b0 << 1) & self.odd_rows_mask) != 0 {
                        (ec2 & self.odd_rows_mask, ec2 & self.even_rows_mask)
                    } else {
                        (ec2 & self.even_rows_mask, ec2 & self.odd_rows_mask)
                    };
                    att_c |= b0 | qc;
                    def_c_end |= pc;
                }
            }
        }
        if (n_c_odd & 1) != 0 {
            return false;
        }

        let pair_c_odds = |odds: &[Mask], dirty: [Mask; 3]| -> Option<[Mask; 3]> {
            let n = odds.len();
            let is_dirty = (dirty[0] | dirty[1] | dirty[2]) != 0;
            if n == 0 {
                return if is_dirty { None } else { Some([0; 3]) };
            }
            let pk = |a: Mask, b: Mask| -> [Mask; 3] {
                [
                    lines_at(h + 1, a) & lines_at(h + 1, b),
                    lines_at(h + 2, a) & lines_at(h + 2, b),
                    lines_at(h, a) & lines_at(h, b),
                ]
            };
            if !is_dirty {
                let mut kl = [0u128; 3];
                let mut i = 0;
                while i + 1 < n {
                    let k = pk(odds[i], odds[i + 1]);
                    kl[0] |= k[0]; kl[1] |= k[1]; kl[2] |= k[2];
                    i += 2;
                }
                return Some(kl);
            }
            if n == 2 {
                let k = pk(odds[0], odds[1]);
                return if ((dirty[0] & !k[0]) | (dirty[1] & !k[1]) | (dirty[2] & !k[2])) == 0 {
                    Some(k)
                } else {
                    None
                };
            }
            if n == 4 {
                for &(p0, p1, q0, q1) in &[(0usize, 1usize, 2usize, 3usize), (0, 2, 1, 3), (0, 3, 1, 2)] {
                    let ka = pk(odds[p0], odds[p1]);
                    let kb = pk(odds[q0], odds[q1]);
                    let k = [ka[0] | kb[0], ka[1] | kb[1], ka[2] | kb[2]];
                    if ((dirty[0] & !k[0]) | (dirty[1] & !k[1]) | (dirty[2] & !k[2])) == 0 {
                        return Some(k);
                    }
                }
                return None;
            }
            None
        };

        let killed_c = if lines_in(1, att_c) == 0 {
            let dirty_c = [lines_in(h + 1, att_c), lines_in(h + 2, att_c), lines_in(h, att_c)];
            pair_c_odds(&c_odds[..n_c_odd], dirty_c)
        } else {
            None
        };
        let killed_c = if let Some(kc) = killed_c {
            kc
        } else if n_c_odd == 2 || n_c_odd == 4 {
            let mut sh_idx = [0usize; 4];
            let mut n_sh = 0usize;
            for i in 0..n_c_odd {
                if c_shiftable[i] && n_sh < 4 {
                    sh_idx[n_sh] = i;
                    n_sh += 1;
                }
            }
            let mut found: Option<[Mask; 3]> = None;
            if n_sh > 0 {
                let mut masks = [0u8; 10];
                let mut nm = 0usize;
                for a in 0..n_sh {
                    for b in (a + 1)..n_sh {
                        if nm < masks.len() {
                            masks[nm] = (1u8 << a) | (1u8 << b);
                            nm += 1;
                        }
                    }
                }
                for a in 0..n_sh {
                    if nm < masks.len() {
                        masks[nm] = 1u8 << a;
                        nm += 1;
                    }
                }
                for mi in 0..nm {
                    let sm = masks[mi];
                    let mut af = att_c;
                    let mut df = def_c_end;
                    let mut vs = 0u128;
                    let mut trig = [0u128; 4];
                    let mut mid = [0u128; 4];
                    let mut sh = [false; 4];
                    for i in 0..n_c_odd {
                        trig[i] = c_odds[i];
                    }
                    for a in 0..n_sh {
                        if ((sm >> a) & 1) == 0 {
                            continue;
                        }
                        let oi = sh_idx[a];
                        let b0 = c_odds[oi];
                        let b1 = b0 << 1;
                        let b2 = b0 << 2;
                        af |= b2;
                        df &= !b2;
                        vs |= b1 | b2;
                        trig[oi] = b2;
                        mid[oi] = b1;
                        sh[oi] = true;
                    }
                    if lines_in(1, af & !vs) != 0 {
                        continue;
                    }
                    let d_c = [lines_in(h + 1, af), lines_in(h + 2, af), lines_in(h, af)];
                    let pk = |ia: usize, ib: usize| -> [Mask; 3] {
                        let mut k = [
                            lines_at(h + 1, trig[ia]) & lines_at(h + 1, trig[ib]),
                            lines_at(h + 2, trig[ia]) & lines_at(h + 2, trig[ib]),
                            lines_at(h, trig[ia]) & lines_at(h, trig[ib]),
                        ];
                        if sh[ia] && sh[ib] {
                            k[0] |= lines_at(h + 1, mid[ia]) & lines_at(h + 1, mid[ib]);
                            k[1] |= lines_at(h + 2, mid[ia]) & lines_at(h + 2, mid[ib]);
                            k[2] |= lines_at(h, mid[ia]) & lines_at(h, mid[ib]);
                        }
                        k
                    };
                    if n_c_odd == 2 {
                        let k = pk(0, 1);
                        if ((d_c[0] & !k[0]) | (d_c[1] & !k[1]) | (d_c[2] & !k[2])) == 0 {
                            att_c = af;
                            def_c_end = df;
                            found = Some(k);
                            break;
                        }
                    } else {
                        for &(p0, p1, q0, q1) in &[(0usize, 1usize, 2usize, 3usize), (0, 2, 1, 3), (0, 3, 1, 2)] {
                            let ka = pk(p0, p1);
                            let kb = pk(q0, q1);
                            let k = [ka[0] | kb[0], ka[1] | kb[1], ka[2] | kb[2]];
                            if ((d_c[0] & !k[0]) | (d_c[1] & !k[1]) | (d_c[2] & !k[2])) == 0 {
                                att_c = af;
                                def_c_end = df;
                                found = Some(k);
                                break;
                            }
                        }
                        if found.is_some() {
                            break;
                        }
                    }
                }
            }
            let Some(kc) = found else {
                return false;
            };
            kc
        } else {
            return false;
        };

        // Stack-allocated Rely-Guarantee pocket duel returning exact attacker footprint `q_foot ⊆ p_cells`.
        struct ChainDuel<'a> {
            solver: &'a DfpnBigSolver,
            p_cells: Mask,
            p_cols: [u32; 4],
            n_p: usize,
            win_goal: bool,
            att_env: Mask,
            def_c_end: Mask,
            has_stop_c: bool,
            ignore_lines: [Mask; 3],
            nodes_left: u32,
            aborted: bool,
            memo_k: [u128; 64],
            memo_v: [u8; 64],
            memo_q: [Mask; 64],
        }

        impl<'a> ChainDuel<'a> {
            #[inline]
            fn is_safe(&self, att_cur: Mask) -> bool {
                let h = self.solver.h;
                let p_att = att_cur & self.p_cells;
                if lines_in(1, p_att) != 0 {
                    return false;
                }
                let ca = p_att | self.att_env;
                ((lines_in(h + 1, ca) & !self.ignore_lines[0])
                    | (lines_in(h + 2, ca) & !self.ignore_lines[1])
                    | (lines_in(h, ca) & !self.ignore_lines[2]))
                    == 0
            }

            fn try_static_p(&self, def_cur: Mask, att_cur: Mask, nx: Mask) -> Option<Mask> {
                let h = self.solver.h;
                let empty_p = self.p_cells ^ ((def_cur | att_cur) & self.p_cells);
                let dw_now = winning_fast(h, def_cur) & self.solver.full;
                let mut p_att = att_cur & self.p_cells;
                let mut cd = (def_cur & self.p_cells) | self.def_c_end;
                let mut has_stop_p = false;
                let mut odds = [0u128; 4];
                let mut odds_shiftable = [false; 4];
                let mut n_odd = 0usize;

                for i in 0..self.n_p {
                    let c = self.p_cols[i];
                    let cm = self.solver.col_masks[c as usize];
                    let ec = empty_p & cm;
                    if ec == 0 {
                        continue;
                    }
                    let b0 = nx & cm;
                    let mut stopped = false;
                    if (dw_now & ec) != 0 {
                        let mut q_sq = b0;
                        let mut p_sq = b0 << 1;
                        let mut qa = 0u128;
                        let mut pa = 0u128;
                        while (p_sq & cm) != 0 {
                            qa |= q_sq;
                            pa |= p_sq;
                            if (p_sq & dw_now) != 0 {
                                p_att |= qa;
                                cd |= pa;
                                has_stop_p = true;
                                stopped = true;
                                break;
                            }
                            q_sq <<= 2;
                            p_sq <<= 2;
                        }
                    }
                    if stopped {
                        continue;
                    }
                    let rc = ec.count_ones();
                    if (rc & 1) == 0 {
                        let (qc, pc) = if (b0 & self.solver.odd_rows_mask) != 0 {
                            (ec & self.solver.odd_rows_mask, ec & self.solver.even_rows_mask)
                        } else {
                            (ec & self.solver.even_rows_mask, ec & self.solver.odd_rows_mask)
                        };
                        p_att |= qc;
                        cd |= pc;
                    } else {
                        odds[n_odd] = b0;
                        let ec2 = ec ^ b0;
                        let mut post_stop = false;
                        if ec2 != 0 && (dw_now & ec2) != 0 {
                            let mut q_sq = b0 << 1;
                            let mut p_sq = b0 << 2;
                            let mut qa = 0u128;
                            let mut pa = 0u128;
                            while (p_sq & cm) != 0 {
                                qa |= q_sq;
                                pa |= p_sq;
                                if (p_sq & dw_now) != 0 {
                                    p_att |= b0 | qa;
                                    cd |= pa;
                                    has_stop_p = true;
                                    post_stop = true;
                                    break;
                                }
                                q_sq <<= 2;
                                p_sq <<= 2;
                            }
                        }
                        odds_shiftable[n_odd] = !post_stop && ((b0 << 2) & cm) != 0;
                        n_odd += 1;
                        if !post_stop {
                            let (qc, pc) = if ec2 == 0 {
                                (0, 0)
                            } else if ((b0 << 1) & self.solver.odd_rows_mask) != 0 {
                                (ec2 & self.solver.odd_rows_mask, ec2 & self.solver.even_rows_mask)
                            } else {
                                (ec2 & self.solver.even_rows_mask, ec2 & self.solver.odd_rows_mask)
                            };
                            p_att |= b0 | qc;
                            cd |= pc;
                        }
                    }
                }

                if (n_odd & 1) != 0 {
                    return None;
                }
                let ca = p_att | self.att_env;
                if lines_in(1, p_att) == 0 {
                    let base_win = !self.win_goal || self.has_stop_c || has_stop_p || four_fast(h, cd);
                    let win_ok = base_win
                        || (n_odd == 2
                            && four_fast(h, cd | odds[0])
                            && four_fast(h, cd | odds[1]));
                    if win_ok {
                        let rem = [
                            lines_in(h + 1, ca) & !self.ignore_lines[0],
                            lines_in(h + 2, ca) & !self.ignore_lines[1],
                            lines_in(h, ca) & !self.ignore_lines[2],
                        ];
                        if (rem[0] | rem[1] | rem[2]) == 0 {
                            return Some(p_att);
                        }
                        if n_odd == 2 {
                            let a = odds[0];
                            let b = odds[1];
                            let k0 = lines_at(h + 1, a) & lines_at(h + 1, b);
                            let k1 = lines_at(h + 2, a) & lines_at(h + 2, b);
                            let k2 = lines_at(h, a) & lines_at(h, b);
                            if ((rem[0] & !k0) | (rem[1] & !k1) | (rem[2] & !k2)) == 0 {
                                return Some(p_att);
                            }
                        }
                    }
                }
                // Failure-path-only `ShiftBaseInverse` for `n_odd == 2` (`|P| <= 3` => `n_odd <= 2`)!
                if n_odd == 2 && (odds_shiftable[0] || odds_shiftable[1]) {
                    let masks = [0b11u8, 0b01, 0b10];
                    for &sm in &masks {
                        if ((sm & 1) != 0 && !odds_shiftable[0]) || ((sm & 2) != 0 && !odds_shiftable[1]) {
                            continue;
                        }
                        let mut pa2 = p_att;
                        let mut cd2 = cd;
                        let mut vs = 0u128;
                        let mut trig = [odds[0], odds[1]];
                        let mut mid = [0u128; 2];
                        let mut sh = [false; 2];
                        for oi in 0..2 {
                            if ((sm >> oi) & 1) != 0 {
                                let b0 = odds[oi];
                                let b1 = b0 << 1;
                                let b2 = b0 << 2;
                                pa2 |= b2;
                                cd2 &= !b2;
                                vs |= b1 | b2;
                                trig[oi] = b2;
                                mid[oi] = b1;
                                sh[oi] = true;
                            }
                        }
                        if lines_in(1, pa2 & !vs) != 0 {
                            continue;
                        }
                        if self.win_goal {
                            let bw = self.has_stop_c || has_stop_p || four_fast(h, cd2);
                            if !bw {
                                let ba = cd2 | (if sh[0] { mid[0] } else { 0 }) | trig[1];
                                let bb = cd2 | (if sh[1] { mid[1] } else { 0 }) | trig[0];
                                if !(four_fast(h, ba) && four_fast(h, bb)) {
                                    continue;
                                }
                            }
                        }
                        let ca2 = pa2 | self.att_env;
                        let rem = [
                            lines_in(h + 1, ca2) & !self.ignore_lines[0],
                            lines_in(h + 2, ca2) & !self.ignore_lines[1],
                            lines_in(h, ca2) & !self.ignore_lines[2],
                        ];
                        let mut k = [
                            lines_at(h + 1, trig[0]) & lines_at(h + 1, trig[1]),
                            lines_at(h + 2, trig[0]) & lines_at(h + 2, trig[1]),
                            lines_at(h, trig[0]) & lines_at(h, trig[1]),
                        ];
                        if sh[0] && sh[1] {
                            k[0] |= lines_at(h + 1, mid[0]) & lines_at(h + 1, mid[1]);
                            k[1] |= lines_at(h + 2, mid[0]) & lines_at(h + 2, mid[1]);
                            k[2] |= lines_at(h, mid[0]) & lines_at(h, mid[1]);
                        }
                        if ((rem[0] & !k[0]) | (rem[1] & !k[1]) | (rem[2] & !k[2])) == 0 {
                            return Some(pa2);
                        }
                    }
                }
                None
            }

            fn solve_and(&mut self, def_cur: Mask, att_cur: Mask, nx: Mask) -> Option<Mask> {
                if self.aborted {
                    return None;
                }
                let h = self.solver.h;
                let key = def_cur.wrapping_add(nx);
                let slot = (((key as u64) ^ ((key >> 64) as u64)).wrapping_mul(0x9E37_79B9_7F4A_7C15) >> 58) as usize;
                if self.memo_v[slot] != 0 && self.memo_k[slot] == key {
                    return if self.memo_v[slot] == 2 {
                        Some(self.memo_q[slot])
                    } else {
                        None
                    };
                }
                if self.nodes_left == 0 {
                    self.aborted = true;
                    return None;
                }
                self.nodes_left -= 1;

                let cur_p = att_cur & self.p_cells;
                if four_fast(h, def_cur) {
                    self.memo_k[slot] = key; self.memo_v[slot] = 2; self.memo_q[slot] = cur_p;
                    return Some(cur_p);
                }
                let play_p = nx & self.p_cells;
                if play_p == 0 {
                    let ok = !self.win_goal
                        || self.has_stop_c
                        || four_fast(h, (def_cur & self.p_cells) | self.def_c_end);
                    self.memo_k[slot] = key;
                    self.memo_v[slot] = if ok { 2 } else { 1 };
                    self.memo_q[slot] = cur_p;
                    return if ok { Some(cur_p) } else { None };
                }
                if let Some(q_st) = self.try_static_p(def_cur, att_cur, nx) {
                    self.memo_k[slot] = key; self.memo_v[slot] = 2; self.memo_q[slot] = q_st;
                    return Some(q_st);
                }
                let att_w = winning_fast(h, att_cur) & self.solver.full;
                if (att_w & play_p) != 0 {
                    self.memo_k[slot] = key; self.memo_v[slot] = 1;
                    return None;
                }
                let mut pre = play_p;
                while pre != 0 {
                    let b = pre & pre.wrapping_neg();
                    pre ^= b;
                    if !self.is_safe(att_cur | b) {
                        self.memo_k[slot] = key; self.memo_v[slot] = 1;
                        return None;
                    }
                }
                let mut q_union = cur_p;
                let mut m_it = play_p;
                while m_it != 0 {
                    let b = m_it & m_it.wrapping_neg();
                    m_it ^= b;
                    let Some(qb) = self.solve_or(def_cur, att_cur | b, after(nx, b), b) else {
                        if !self.aborted {
                            self.memo_k[slot] = key; self.memo_v[slot] = 1;
                        }
                        return None;
                    };
                    q_union |= b | qb;
                }
                self.memo_k[slot] = key; self.memo_v[slot] = 2; self.memo_q[slot] = q_union;
                Some(q_union)
            }

            fn solve_or(&mut self, def_cur: Mask, att_cur: Mask, nx: Mask, opp_b: Mask) -> Option<Mask> {
                if self.aborted {
                    return None;
                }
                let h = self.solver.h;
                let play_p = nx & self.p_cells;
                if play_p == 0 {
                    return None;
                }
                let def_w = winning_fast(h, def_cur) & self.solver.full;
                if (def_w & play_p) != 0 {
                    return Some(att_cur & self.p_cells);
                }
                let att_w = winning_fast(h, att_cur) & self.solver.full;
                let att_th = att_w & play_p;
                if att_th != 0 {
                    if (att_th & (att_th - 1)) != 0 || (att_th & (att_w >> 1)) != 0 {
                        return None;
                    }
                    return self.solve_and(def_cur | att_th, att_cur, after(nx, att_th));
                }
                let safe_play = play_p & !(att_w >> 1);
                if safe_play == 0 {
                    return None;
                }
                let above = (opp_b << 1) & safe_play;
                if above != 0 {
                    if let Some(q) = self.solve_and(def_cur | above, att_cur, after(nx, above)) {
                        return Some(q);
                    }
                    if self.aborted {
                        return None;
                    }
                }
                let mut rest = safe_play ^ above;
                while rest != 0 {
                    let d = rest & rest.wrapping_neg();
                    rest ^= d;
                    if let Some(q) = self.solve_and(def_cur | d, att_cur, after(nx, d)) {
                        return Some(q);
                    }
                    if self.aborted {
                        return None;
                    }
                }
                None
            }
        }

        let run_pocket = |p_mask: u32,
                          p_cells: Mask,
                          att_env: Mask,
                          ignore_lines: [Mask; 3],
                          p_def_turn: bool,
                          p_win_goal: bool|
         -> Option<Mask> {
            let mut p_cols = [0u32; 4];
            let mut n_p = 0usize;
            for c in 0..w {
                if ((p_mask >> c) & 1) != 0 && n_p < 4 {
                    p_cols[n_p] = c;
                    n_p += 1;
                }
            }
            let mut duel = ChainDuel {
                solver: self,
                p_cells,
                p_cols,
                n_p,
                win_goal: p_win_goal,
                att_env,
                def_c_end,
                has_stop_c,
                ignore_lines,
                nodes_left: max_duel_nodes,
                aborted: false,
                memo_k: [0; 64],
                memo_v: [0; 64],
                memo_q: [0; 64],
            };
            if !duel.is_safe(att_m) {
                return None;
            }
            if p_def_turn {
                duel.solve_or(def_m, att_m, next, 0)
            } else {
                duel.solve_and(def_m, att_m, next)
            }
        };

        let check_b = |q_a: Mask, b_win_goal: bool| -> bool {
            let env_b = att_c | q_a;
            let ign_b = [
                lines_in(h + 1, env_b) | killed_c[0],
                lines_in(h + 2, env_b) | killed_c[1],
                lines_in(h, env_b) | killed_c[2],
            ];
            run_pocket(b_mask, b_cells, env_b, ign_b, false, b_win_goal).is_some()
        };

        if !win_goal || has_stop_c {
            if let Some(q_a) = run_pocket(a_mask, a_cells, att_c, killed_c, def_turn, false) {
                return check_b(q_a, false);
            }
            return false;
        }
        // `win_goal == true && !has_stop_c`: either `(A = Mu, B = Nu)` OR `(A = Nu, B = Mu)`!
        if let Some(q_a) = run_pocket(a_mask, a_cells, att_c, killed_c, def_turn, true) {
            if check_b(q_a, false) {
                return true;
            }
        }
        if (def_w_now & b_cells) != 0 {
            if let Some(q_a) = run_pocket(a_mask, a_cells, att_c, killed_c, def_turn, false) {
                if check_b(q_a, true) {
                    return true;
                }
            }
        }
        false
    }

    #[allow(clippy::too_many_arguments)]
    fn mid(
        &mut self,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_m_mir: Mask,
        att_m_mir: Mask,
        next_mir: Mask,
        def_turn: bool,
        rem: u32,
        th_phi: u32,
        th_delta: u32,
    ) {
        let key = self.fast_tt_key(def_m, next, def_m_mir, next_mir, def_turn);
        let tt_hit = self.tt.get(key);
        if let Some((p0, d0)) = tt_hit {
            if p0 >= th_phi || d0 >= th_delta {
                return;
            }
        } else if let Some((p0, d0)) = self.eval_terminal(def_m, att_m, next, def_turn, rem) {
            self.tt.insert(key, p0, d0);
            return;
        }
        if self.nodes >= self.max_nodes || ((self.nodes & 1023) == 0 && self.stop.load(Ordering::Relaxed)) {
            return;
        }
        self.nodes += 1;

        let def_wins_all = winning_fast(self.h, def_m) & self.full;
        let att_wins_all = winning_fast(self.h, att_m) & self.full;
        let play = next & self.full;
        let first_visit = tt_hit.is_none();

        if first_visit {
            if def_turn {
                // When proving `win_goal`, check if `att` already holds via PL oracles (`EqualColPair` + `Victor` + `Frame`)
                if self.win_goal {
                    let att_holds = if self.h <= 3 {
                        fast_col_pairs_nu_h3(self.w, self.h, self.full, att_m, def_m, next)
                    } else {
                        let (mu_hit, nu_hit) = fast_c4lang_mu_nu_oracle_h4(
                            self.h,
                            self.full,
                            self.top_row,
                            self.go_mask,
                            &self.col_masks,
                            att_m,
                            def_m,
                            next,
                            att_wins_all,
                            true,
                        );
                        if mu_hit || nu_hit {
                            true
                        } else if rem >= 6 && ((rem & 1) == 0 || att_wins_all != 0) {
                            let (v_mu, v_nu) = crate::victor::fast_victor_set_cover_h4(
                                self.h,
                                self.full,
                                self.top_row,
                                self.go_mask,
                                &self.col_masks,
                                att_m,
                                def_m,
                                next,
                                att_wins_all,
                                true,
                            );
                            if v_mu || v_nu {
                                true
                            } else if rem >= 8 {
                                let (f_mu, f_nu) = self.fast_frame_leaf_h4(att_m, def_m, next, rem, true);
                                f_mu || f_nu
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    };
                    if att_holds {
                        self.refute_hits += 1;
                        self.tt.insert(key, INF, 0);
                        return;
                    }
                    if self.use_or_tss
                        && self.h >= 4
                        && rem >= 8
                        && def_m.count_ones() >= 3
                        && self.fast_frame_tss_win_h4(def_m, att_m, next, rem)
                    {
                        self.oracle_hits += 1;
                        self.tt.insert(key, 0, INF);
                        return;
                    }
                    if self.rg_frame_mode >= 1
                        && self.h >= 4
                        && self.w >= 5
                        && rem >= 8
                    {
                        let stones = (def_m | att_m).count_ones();
                        let min_s = if self.rg_frame_mode >= 3 { 10 } else { 8 };
                        if stones >= min_s {
                            let def_b = if self.rg_frame_mode >= 3 { 16 } else { 24 };
                            if self.fast_rg_frame_h4(def_m, att_m, next, true, true, self.rg_max_f1, def_b, 2) {
                                self.oracle_hits += 1;
                                self.tt.insert(key, 0, INF);
                                return;
                            }
                            if self.rg_frame_mode >= 2 {
                                let ref_b = if self.rg_frame_mode >= 3 { 12 } else { 16 };
                                if self.fast_rg_frame_h4(att_m, def_m, next, false, false, 3, ref_b, 1) {
                                    self.refute_hits += 1;
                                    self.tt.insert(key, INF, 0);
                                    return;
                                }
                            }
                        }
                    }
                } else if self.rg_frame_mode >= 1
                    && self.h >= 4
                    && self.w >= 5
                    && rem >= 8
                {
                    let stones = (def_m | att_m).count_ones();
                    let min_s = if self.rg_frame_mode >= 3 { 10 } else { 8 };
                    if stones >= min_s {
                        let def_b = if self.rg_frame_mode >= 3 { 16 } else { 24 };
                        if self.fast_rg_frame_h4(def_m, att_m, next, true, false, self.rg_max_f1, def_b, 2) {
                            self.oracle_hits += 1;
                            self.tt.insert(key, 0, INF);
                            return;
                        }
                        if self.rg_frame_mode >= 2 {
                            let ref_b = if self.rg_frame_mode >= 3 { 12 } else { 16 };
                            if self.fast_rg_frame_h4(att_m, def_m, next, false, true, 3, ref_b, 1) {
                                self.refute_hits += 1;
                                self.tt.insert(key, INF, 0);
                                return;
                            }
                        }
                    }
                }
            } else {
                // Can `def` settle this subtree via PL oracles (`TooLate` + `EqualColPair` + `Victor` + `Frame`)?
                let rg_min_s = if self.rg_frame_mode >= 3 { 10 } else { 8 };
                let rg_def_b = if self.rg_frame_mode >= 3 { 16 } else { 24 };
                let ok = if self.h <= 3 {
                    if self.win_goal {
                        fast_c4lang_mu_oracle(self.w, self.h, self.full, def_m, att_m, next)
                    } else {
                        fast_c4lang_nu_oracle(self.w, self.h, self.full, def_m, att_m, next)
                    }
                } else {
                    let (mu_hit, nu_hit) = fast_c4lang_mu_nu_oracle_h4(
                        self.h,
                        self.full,
                        self.top_row,
                        self.go_mask,
                        &self.col_masks,
                        def_m,
                        att_m,
                        next,
                        def_wins_all,
                        !self.win_goal,
                    );
                    if mu_hit || (!self.win_goal && nu_hit) {
                        true
                    } else if rem >= 6 && ((rem & 1) == 0 || def_wins_all != 0) {
                        let (v_mu, v_nu) = crate::victor::fast_victor_set_cover_h4(
                            self.h,
                            self.full,
                            self.top_row,
                            self.go_mask,
                            &self.col_masks,
                            def_m,
                            att_m,
                            next,
                            def_wins_all,
                            !self.win_goal,
                        );
                        if v_mu || (!self.win_goal && v_nu) {
                            true
                        } else if rem >= 8 {
                            let (f_mu, f_nu) = self.fast_frame_leaf_h4(def_m, att_m, next, rem, !self.win_goal);
                            if f_mu || (!self.win_goal && f_nu) {
                                true
                            } else if self.rg_frame_mode >= 1 && self.w >= 5 && (def_m | att_m).count_ones() >= rg_min_s {
                                self.fast_rg_frame_h4(def_m, att_m, next, false, self.win_goal, self.rg_max_f1, rg_def_b, 2)
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else if self.rg_frame_mode >= 1 && self.w >= 5 && rem >= 8 && (def_m | att_m).count_ones() >= rg_min_s {
                        self.fast_rg_frame_h4(def_m, att_m, next, false, self.win_goal, self.rg_max_f1, rg_def_b, 2)
                    } else {
                        false
                    }
                };
                if ok {
                    self.oracle_hits += 1;
                    self.tt.insert(key, INF, 0);
                    return;
                }
                if self.h >= 4 && rem >= 8 && att_m.count_ones() >= 3
                    && self.fast_frame_tss_win_h4(att_m, def_m, next, rem)
                {
                    self.refute_hits += 1;
                    self.tt.insert(key, 0, INF);
                    return;
                }
                if self.rg_frame_mode >= 2
                    && self.h >= 4
                    && self.w >= 5
                    && rem >= 8
                    && (def_m | att_m).count_ones() >= rg_min_s
                {
                    let ref_b = if self.rg_frame_mode >= 3 { 12 } else { 16 };
                    if self.fast_rg_frame_h4(att_m, def_m, next, true, !self.win_goal, 3, ref_b, 1) {
                        self.refute_hits += 1;
                        self.tt.insert(key, 0, INF);
                        return;
                    }
                }
            }
        }

        let mut child_bits = [0u128; 32];
        let mut nm = 0usize;

        if def_turn {
            let forced = att_wins_all & play;
            if forced != 0 {
                // Single forced block: check merged Threat-Space continuation on first_visit!
                if first_visit && rem >= 4 && def_m.count_ones() >= 3 && (forced & (att_wins_all >> 1)) == 0 {
                    let nd = def_m | forced;
                    let nx1 = after(next, forced);
                    let nw = winning_fast(self.h, nd) & self.full;
                    let f_th = nw & nx1 & self.full;
                    if f_th != 0 {
                        if (f_th & (f_th - 1)) != 0 {
                            self.oracle_hits += 1;
                            self.tt.insert(key, 0, INF);
                            return;
                        }
                        if !four_fast(self.h, att_m | f_th) {
                            let nx2 = after(nx1, f_th);
                            let mut tss_b = 32u32;
                            if (nw & nx2 & self.full) != 0
                                || tss_can_win(self.h, self.full, nd, att_m | f_th, nx2, 10, &mut tss_b)
                            {
                                self.oracle_hits += 1;
                                self.tt.insert(key, 0, INF);
                                return;
                            }
                        }
                    }
                }
                child_bits[0] = forced;
                nm = 1;
                self.forced_hits += 1;
            } else {
                let non_suicidal = play & !(att_wins_all >> 1);
                if non_suicidal == 0 {
                    self.tt.insert(key, INF, 0);
                    return;
                }
                let cand = non_suicidal;
                let center2 = self.w - 1;
                let stride = self.h + 1;
                if first_visit {
                    let can_tss = rem >= 4 && def_m.count_ones() >= 3 && non_suicidal != 0;
                    let pref_rows = if def_m.count_ones() == att_m.count_ones() {
                        self.odd_rows_mask
                    } else {
                        self.even_rows_mask
                    };
                    let mut scored = [(0i32, 0u32, 0u128); 32];
                    let mut nc = 0usize;
                    let mut m_it = cand;
                    let mut tss_b = 36u32;
                    while m_it != 0 {
                        let b = m_it & m_it.wrapping_neg();
                        m_it ^= b;
                        let c = b.trailing_zeros() / stride;
                        let nd = def_m | b;
                        let nw = winning_fast(self.h, nd) & self.full;
                        let nx1 = after(next, b);
                        let play1 = nx1 & self.full;
                        let f_th = nw & play1;
                        let imm_th = f_th.count_ones() as i32;
                        if can_tss && imm_th > 0 {
                            if imm_th >= 2 {
                                self.oracle_hits += 1;
                                self.tt.insert(key, 0, INF);
                                return;
                            }
                            if !four_fast(self.h, att_m | f_th) {
                                let nx2 = after(nx1, f_th);
                                if (nw & nx2 & self.full) != 0
                                    || (tss_b > 0
                                        && tss_can_win(self.h, self.full, nd, att_m | f_th, nx2, 10, &mut tss_b))
                                {
                                    self.oracle_hits += 1;
                                    self.tt.insert(key, 0, INF);
                                    return;
                                }
                            }
                        } else if self.h >= 4 && imm_th == 0 && play1 != 0 {
                            let low1 = on_top_fast(self.go_mask, self.h, nw, play1);
                            if (low1 & self.top_row) == 0 {
                                let theirs = att_m | low1;
                                let win1 = four(self.h, nd | (low1 << 1));
                                let ok1 = if !four(self.h, theirs) {
                                    !self.win_goal || win1
                                } else {
                                    win1
                                        && lines_in(1, theirs) == 0
                                        && threats_safe_late_fast(
                                            self.h,
                                            nd,
                                            low1,
                                            lines_in(self.h + 1, theirs),
                                            lines_in(self.h + 2, theirs),
                                            lines_in(self.h, theirs),
                                        )
                                };
                                if ok1 {
                                    self.oracle_hits += 1;
                                    self.tt.insert(key, 0, INF);
                                    return;
                                }
                            }
                        }
                        let score = if self.win_goal {
                            let total_th = nw.count_ones() as i32;
                            let parity_th = (nw & pref_rows).count_ones() as i32;
                            let imm_bonus = if imm_th >= 2 { 100 } else if imm_th == 1 { 20 } else { 0 };
                            -(total_th + 2 * parity_th + imm_bonus)
                        } else {
                            -(nw.count_ones() as i32 + 4 * imm_th)
                        };
                        scored[nc] = (score, (2 * c).abs_diff(center2), b);
                        nc += 1;
                    }
                    scored[..nc].sort_unstable_by_key(|&(o, d, _)| (o, d));
                    for i in 0..nc {
                        child_bits[nm] = scored[i].2;
                        nm += 1;
                    }
                } else {
                    let mut scored = [(0u32, 0u128); 32];
                    let mut nc = 0usize;
                    let mut m_it = cand;
                    while m_it != 0 {
                        let b = m_it & m_it.wrapping_neg();
                        m_it ^= b;
                        let c = b.trailing_zeros() / stride;
                        scored[nc] = ((2 * c).abs_diff(center2), b);
                        nc += 1;
                    }
                    scored[..nc].sort_unstable_by_key(|&(d, _)| d);
                    for i in 0..nc {
                        child_bits[nm] = scored[i].1;
                        nm += 1;
                    }
                }
            }
        } else {
            let forced = def_wins_all & play;
            if forced != 0 {
                if first_visit && rem >= 4 && att_m.count_ones() >= 3 && (forced & (def_wins_all >> 1)) == 0 {
                    let na = att_m | forced;
                    let nx1 = after(next, forced);
                    let nw = winning_fast(self.h, na) & self.full;
                    let f_th = nw & nx1 & self.full;
                    if f_th != 0 {
                        if (f_th & (f_th - 1)) != 0 {
                            self.refute_hits += 1;
                            self.tt.insert(key, 0, INF);
                            return;
                        }
                        if !four_fast(self.h, def_m | f_th) {
                            let nx2 = after(nx1, f_th);
                            let mut tss_b = 32u32;
                            if (nw & nx2 & self.full) != 0
                                || tss_can_win(self.h, self.full, na, def_m | f_th, nx2, 10, &mut tss_b)
                            {
                                self.refute_hits += 1;
                                self.tt.insert(key, 0, INF);
                                return;
                            }
                        }
                    }
                }
                child_bits[0] = forced;
                nm = 1;
                self.forced_hits += 1;
            } else {
                let non_suicidal = play & !(def_wins_all >> 1);
                if non_suicidal == 0 {
                    self.tt.insert(key, INF, 0);
                    return;
                }
                let cand = non_suicidal;
                let center2 = self.w - 1;
                let stride = self.h + 1;
                if first_visit {
                    let can_tss = rem >= 4 && att_m.count_ones() >= 3 && non_suicidal != 0;
                    let mut scored = [(0i32, 0u32, 0u128); 32];
                    let mut nc = 0usize;
                    let mut m_it = cand;
                    let mut tss_b = 36u32;
                    while m_it != 0 {
                        let b = m_it & m_it.wrapping_neg();
                        m_it ^= b;
                        let c = b.trailing_zeros() / stride;
                        let na = att_m | b;
                        let nw = winning_fast(self.h, na) & self.full;
                        let nx1 = after(next, b);
                        let play1 = nx1 & self.full;
                        let f_th = nw & play1;
                        let imm_th = f_th.count_ones() as i32;
                        if can_tss && imm_th > 0 {
                            if imm_th >= 2 {
                                self.refute_hits += 1;
                                self.tt.insert(key, 0, INF);
                                return;
                            }
                            if !four_fast(self.h, def_m | f_th) {
                                let nx2 = after(nx1, f_th);
                                if (nw & nx2 & self.full) != 0
                                    || (tss_b > 0
                                        && tss_can_win(self.h, self.full, na, def_m | f_th, nx2, 10, &mut tss_b))
                                {
                                    self.refute_hits += 1;
                                    self.tt.insert(key, 0, INF);
                                    return;
                                }
                            }
                        } else if self.h >= 4 && self.win_goal && imm_th == 0 && play1 != 0 {
                            let low1 = on_top_fast(self.go_mask, self.h, nw, play1);
                            if (low1 & self.top_row) == 0 {
                                let theirs = def_m | low1;
                                let holds = !four(self.h, theirs)
                                    || (lines_in(1, theirs) == 0
                                        && four(self.h, na | (low1 << 1))
                                        && threats_safe_late_fast(
                                            self.h,
                                            na,
                                            low1,
                                            lines_in(self.h + 1, theirs),
                                            lines_in(self.h + 2, theirs),
                                            lines_in(self.h, theirs),
                                        ));
                                if holds {
                                    self.refute_hits += 1;
                                    self.tt.insert(key, 0, INF);
                                    return;
                                }
                            }
                        }
                        let s = -(nw.count_ones() as i32 + 4 * imm_th);
                        scored[nc] = (s, (2 * c).abs_diff(center2), b);
                        nc += 1;
                    }
                    scored[..nc].sort_unstable_by_key(|&(s, d, _)| (s, d));
                    for i in 0..nc {
                        child_bits[nm] = scored[i].2;
                        nm += 1;
                    }
                } else {
                    let mut scored = [(0u32, 0u128); 32];
                    let mut nc = 0usize;
                    let mut m_it = cand;
                    while m_it != 0 {
                        let b = m_it & m_it.wrapping_neg();
                        m_it ^= b;
                        let c = b.trailing_zeros() / stride;
                        scored[nc] = ((2 * c).abs_diff(center2), b);
                        nc += 1;
                    }
                    scored[..nc].sort_unstable_by_key(|&(d, _)| d);
                    for i in 0..nc {
                        child_bits[nm] = scored[i].1;
                        nm += 1;
                    }
                }
            }
        }

        // Precompute child next masks, O(1) mirrored masks, and TT keys ONCE (zero per-child eval_terminal!).
        let mut child_mbits = [0u128; 32];
        let mut child_nx = [0u128; 32];
        let mut child_nx_m = [0u128; 32];
        let mut child_keys = [0u128; 32];
        let crem = rem - 1;
        for i in 0..nm {
            let bit = child_bits[i];
            let mbit = self.mir_bit[bit.trailing_zeros() as usize];
            let nx = after(next, bit);
            let nx_m = after(next_mir, mbit);
            child_mbits[i] = mbit;
            child_nx[i] = nx;
            child_nx_m[i] = nx_m;
            let (cdm, cdm_m, cdt) = if def_turn {
                (def_m | bit, def_m_mir | mbit, false)
            } else {
                (def_m, def_m_mir, true)
            };
            child_keys[i] = self.fast_tt_key(cdm, nx, cdm_m, nx_m, cdt);
        }

        loop {
            if self.nodes >= self.max_nodes || ((self.nodes & 1023) == 0 && self.stop.load(Ordering::Relaxed)) {
                return;
            }
            let mut min_delta = INF;
            let mut min2_delta = INF;
            let mut sum_phi: u64 = 0;
            let mut best_i = 0usize;
            let mut best_phi = 0u32;
            let mut best_cd = INF;
            let mut best_rank = u64::MAX;

            for i in 0..nm {
                let (cp, cd) = self.tt.get(child_keys[i]).unwrap_or((1, 1));
                sum_phi = (sum_phi + cp as u64).min(INF as u64);
                if cd < min_delta {
                    min2_delta = min_delta;
                    min_delta = cd;
                } else if cd < min2_delta {
                    min2_delta = cd;
                }
                let rank = if self.tid == 0 || cd == 0 || cd >= th_phi {
                    ((cd as u64) << 4) | (i as u64 & 15)
                } else {
                    let jitter = (((key as u64) ^ (i as u64).wrapping_mul(0x9E37_79B9) ^ ((self.tid as u64) << 11) ^ (self.nodes >> 6)) & 3)
                        * ((self.tid as u64).min(2));
                    let cand_cd = (cd as u64).saturating_add(jitter).min((th_phi - 1) as u64);
                    (cand_cd << 4) | ((i as u64 + self.tid as u64) & 15)
                };
                if rank < best_rank {
                    best_rank = rank;
                    best_i = i;
                    best_phi = cp;
                    best_cd = cd;
                }
            }

            let cur_phi = min_delta;
            let cur_delta = sum_phi as u32;
            self.tt.insert(key, cur_phi, cur_delta);

            if cur_phi >= th_phi || cur_delta >= th_delta {
                return;
            }

            let c_th_phi = (th_delta as u64 + best_phi as u64 - sum_phi).min(INF as u64) as u32;
            let base_cd = min2_delta.max(best_cd);
            static EPS_SHIFT: std::sync::OnceLock<u32> = std::sync::OnceLock::new();
            let eps_shift = *EPS_SHIFT.get_or_init(|| {
                std::env::var("C4PL_DFPN_EPS_SHIFT")
                    .ok()
                    .and_then(|s| s.parse().ok())
                    .unwrap_or(3)
            });
            let bump = if eps_shift >= 31 { 1 } else { (base_cd >> eps_shift).max(1) };
            let c_th_delta = th_phi.min(base_cd.saturating_add(bump));

            let bit = child_bits[best_i];
            let mbit = child_mbits[best_i];
            let nx = child_nx[best_i];
            let nx_m = child_nx_m[best_i];
            if def_turn {
                self.mid(
                    def_m | bit,
                    att_m,
                    nx,
                    def_m_mir | mbit,
                    att_m_mir,
                    nx_m,
                    false,
                    crem,
                    c_th_phi,
                    c_th_delta,
                );
            } else {
                self.mid(
                    def_m,
                    att_m | bit,
                    nx,
                    def_m_mir,
                    att_m_mir | mbit,
                    nx_m,
                    true,
                    crem,
                    c_th_phi,
                    c_th_delta,
                );
            }
        }
    }

    pub fn solve_from_open(&mut self, open_c: u32) -> (u32, u32) {
        let next0 = bottom(self.h, self.w);
        let b0 = landing(self.h, next0, open_c);
        let nx = after(next0, b0);
        let mb0 = self.mir_bit[b0.trailing_zeros() as usize];
        let nx_m = after(next0, mb0);
        let rem = self.w * self.h - 1;
        self.mid(b0, 0, nx, mb0, 0, nx_m, false, rem, INF, INF);
        let (phi, delta) = self.lookup(b0, 0, nx, false);
        (delta, phi)
    }

    pub fn solve_pos(&mut self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> (u32, u32) {
        let dm_m = mirror_mask(self.w, self.h, def_m);
        let am_m = mirror_mask(self.w, self.h, att_m);
        let nx_m = mirror_mask(self.w, self.h, next);
        let rem = (self.full ^ (def_m | att_m)).count_ones();
        self.mid(def_m, att_m, next, dm_m, am_m, nx_m, def_turn, rem, INF, INF);
        let (phi, delta) = self.lookup(def_m, att_m, next, def_turn);
        if def_turn { (phi, delta) } else { (delta, phi) }
    }

    /// Cooperative multi-core `df-pn` sharing ONE 8-byte `AtomicU64` `PackedTT` across `n_threads`!
    pub fn solve_pos_parallel(
        w: u32,
        h: u32,
        win_goal: bool,
        use_mirror: bool,
        tt_bits: u32,
        n_threads: u32,
        max_nodes_per_thread: u64,
        def_m: Mask,
        att_m: Mask,
        next: Mask,
        def_turn: bool,
    ) -> ((u32, u32), u64, u64, u64, Arc<PackedTT>) {
        let tt = Arc::new(PackedTT::new(tt_bits));
        let stop = Arc::new(AtomicBool::new(false));
        let tot_nodes = AtomicU64::new(0);
        let tot_or = AtomicU64::new(0);
        let tot_ref = AtomicU64::new(0);

        std::thread::scope(|sc| {
            for tid in 0..n_threads {
                let tt_c = Arc::clone(&tt);
                let stop_c = Arc::clone(&stop);
                let tn = &tot_nodes;
                let to = &tot_or;
                let tr = &tot_ref;
                sc.spawn(move || {
                    let mut s = DfpnBigSolver::new_with_shared(
                        w,
                        h,
                        win_goal,
                        use_mirror,
                        tt_c,
                        stop_c.clone(),
                        tid,
                        max_nodes_per_thread,
                    );
                    let (pn, dn) = s.solve_pos(def_m, att_m, next, def_turn);
                    if pn == 0 || dn == 0 {
                        stop_c.store(true, Ordering::Relaxed);
                    }
                    tn.fetch_add(s.nodes, Ordering::Relaxed);
                    to.fetch_add(s.oracle_hits, Ordering::Relaxed);
                    tr.fetch_add(s.refute_hits, Ordering::Relaxed);
                });
            }
        });

        let checker = DfpnBigSolver::new_with_shared(
            w,
            h,
            win_goal,
            use_mirror,
            Arc::clone(&tt),
            stop,
            0,
            0,
        );
        let (phi, delta) = checker.lookup(def_m, att_m, next, def_turn);
        let res = if def_turn { (phi, delta) } else { (delta, phi) };
        (
            res,
            tot_nodes.load(Ordering::Relaxed),
            tot_or.load(Ordering::Relaxed),
            tot_ref.load(Ordering::Relaxed),
            tt,
        )
    }

    fn try_leaf_plan(&self, def2: Mask, att1: Mask, nx2: Mask, kappa: Polarity, cfg: PlanConfig) -> Option<C4Expr> {
        let g2 = Goal {
            w: self.w,
            h: self.h,
            mine0: def2,
            opp0: att1,
            next0: nx2,
            footprint: all_cols(self.w),
            threats: ThreatMask::all(self.w, self.h),
            tempo: TempoKind::ZERO,
            kappa,
        };
        if !self.win_goal {
            if let Some(e) = fast_c4lang_nu_plan(self.w, self.h, self.full, def2, att1, nx2) {
                if typecheck(&e, &g2) {
                    return Some(e);
                }
            }
            if self.use_mirror {
                let (cm, co) = canon_pair(self.w, self.h, def2, att1);
                if (cm, co) != (def2, att1) {
                    let mnx2 = mirror_mask(self.w, self.h, nx2);
                    if let Some(e_m) = fast_c4lang_nu_plan(self.w, self.h, self.full, cm, co, mnx2) {
                        let wrapped = C4Expr::Mirror(Box::new(e_m));
                        if typecheck(&wrapped, &g2) {
                            return Some(wrapped);
                        }
                    }
                }
            }
        } else if fast_c4lang_mu_oracle(self.w, self.h, self.full, def2, att1, nx2) {
            let e = C4Expr::StaticThreat(StaticTag::TooLate);
            if typecheck(&e, &g2) {
                return Some(e);
            }
        }
        if let Some(plan) = synthesize_plan(&g2, cfg) {
            if typecheck(&plan, &g2) {
                return Some(plan);
            }
        }
        None
    }

    /// Extract and self-verify a `C4Lang` `DagTree` from a solved TT (`pn == 0`).
    pub fn extract_dag(&self, open_c: Option<u32>) -> (DagTree, usize) {
        let next0 = bottom(self.h, self.w);
        let (root_m, root_o, root_nx) = match open_c {
            Some(c0) => {
                let b0 = landing(self.h, next0, c0);
                (b0, 0u128, after(next0, b0))
            }
            None => (0u128, 0u128, next0),
        };
        let cfg = PlanConfig {
            try_steady: true,
            try_safe_pairs: true,
            try_pair_switch: true,
            try_duel_groups: false,
            try_handoff_exchange: false,
            max_duel_cols: 0,
            duel_cfg: DuelSolveConfig::default(),
        };
        let kappa = if self.win_goal { Polarity::Mu } else { Polarity::Nu };
        let mut raw_entries: Vec<(Mask, Mask, Mask, Vec<(u32, DagReply)>)> = Vec::new();
        let mut visited: HashSet<(Mask, Mask)> = HashSet::new();
        let mut stack = vec![(root_m, root_o, root_nx)];

        while let Some((def_m, att_m, next)) = stack.pop() {
            if !visited.insert((def_m, att_m)) {
                continue;
            }
            let mut replies = Vec::new();
            let def_wins = winning_fast(self.h, def_m) & self.full;
            for c in 0..self.w {
                let m = landing(self.h, next, c);
                if m == 0 {
                    continue;
                }
                let att1 = att_m | m;
                let nx1 = after(next, m);
                assert!(!four_fast(self.h, att1), "attacker won in extracted proof!");
                if (def_wins & nx1) != 0 {
                    continue;
                }
                if !self.win_goal && (nx1 & self.full) == 0 {
                    continue;
                }

                let mut proven_ds: Vec<(u32, Mask, Mask)> = Vec::new();
                for d in 0..self.w {
                    let md = landing(self.h, nx1, d);
                    if md == 0 {
                        continue;
                    }
                    let def2 = def_m | md;
                    let nx2 = after(nx1, md);
                    if !self.win_goal && (nx2 & self.full) == 0 {
                        proven_ds.push((d, def2, nx2));
                        continue;
                    }
                    let (_cp, cd) = self.lookup(def2, att1, nx2, false);
                    if cd == 0 {
                        proven_ds.push((d, def2, nx2));
                    }
                }
                if proven_ds.is_empty() {
                    for d in 0..self.w {
                        let md = landing(self.h, nx1, d);
                        if md == 0 {
                            continue;
                        }
                        let def2 = def_m | md;
                        let nx2 = after(nx1, md);
                        if self.try_leaf_plan(def2, att1, nx2, kappa, cfg).is_some() {
                            proven_ds.push((d, def2, nx2));
                            break;
                        }
                    }
                }
                if proven_ds.is_empty() {
                    // OR-node was proved directly by fast_frame_tss_win_h4 (without caching a child) or evicted from TT.
                    // Materialize a concrete winning defender reply with use_or_tss = false into the shared TT.
                    'mat: for &b_limit in &[2_000u64, 50_000, 1_000_000, 10_000_000] {
                        for d in 0..self.w {
                            let md = landing(self.h, nx1, d);
                            if md == 0 {
                                continue;
                            }
                            let def2 = def_m | md;
                            let nx2 = after(nx1, md);
                            let mut sub = DfpnBigSolver::new_with_shared(
                                self.w,
                                self.h,
                                self.win_goal,
                                self.use_mirror,
                                Arc::clone(&self.tt),
                                Arc::new(AtomicBool::new(false)),
                                0,
                                b_limit,
                            );
                            sub.use_or_tss = false;
                            let mdef2 = mirror_mask(self.w, self.h, def2);
                            let matt1 = mirror_mask(self.w, self.h, att1);
                            let mnx2 = mirror_mask(self.w, self.h, nx2);
                            let rem2 = (self.full ^ (def2 | att1)).count_ones();
                            sub.mid(def2, att1, nx2, mdef2, matt1, mnx2, false, rem2, INF, INF);
                            let (_cp, cd) = sub.lookup(def2, att1, nx2, false);
                            if cd == 0 {
                                proven_ds.push((d, def2, nx2));
                                break 'mat;
                            }
                        }
                    }
                }
                assert!(
                    !proven_ds.is_empty(),
                    "no proven reply in TT during DAG extraction (def={:#x}, att={:#x}, c={})",
                    def_m,
                    att_m,
                    c
                );

                let mut chosen: Option<(DagReply, Option<(Mask, Mask, Mask)>)> = None;
                for &(d, def2, nx2) in &proven_ds {
                    if !self.win_goal && (nx2 & self.full) == 0 {
                        chosen = Some((
                            DagReply::ToExpr(d, Box::new(C4Expr::StaticThreat(StaticTag::SafePairs(0)))),
                            None,
                        ));
                        break;
                    }
                    if let Some(plan) = self.try_leaf_plan(def2, att1, nx2, kappa, cfg) {
                        chosen = Some((DagReply::ToExpr(d, Box::new(plan)), None));
                        break;
                    }
                }
                if chosen.is_none() {
                    for &(d, def2, _nx2) in &proven_ds {
                        if visited.contains(&(def2, att1)) {
                            chosen = Some((DagReply::ToTable(d), None));
                            break;
                        }
                        if self.use_mirror {
                            let (cm, co) = canon_pair(self.w, self.h, def2, att1);
                            if (cm, co) != (def2, att1) && visited.contains(&(cm, co)) {
                                chosen = Some((DagReply::ToMirror(d), None));
                                break;
                            }
                        }
                    }
                }
                if chosen.is_none() {
                    let (d, def2, nx2) = proven_ds[0];
                    if self.use_mirror {
                        let (cm, co) = canon_pair(self.w, self.h, def2, att1);
                        if (cm, co) != (def2, att1) {
                            let mnx2 = mirror_mask(self.w, self.h, nx2);
                            chosen = Some((DagReply::ToMirror(d), Some((cm, co, mnx2))));
                        } else {
                            chosen = Some((DagReply::ToTable(d), Some((def2, att1, nx2))));
                        }
                    } else {
                        chosen = Some((DagReply::ToTable(d), Some((def2, att1, nx2))));
                    }
                }

                let (rep, next_node) = chosen.unwrap();
                replies.push((c, rep));
                if let Some(nxt) = next_node {
                    stack.push(nxt);
                }
            }
            raw_entries.push((def_m, att_m, next, replies));
        }

        raw_entries.sort_by_key(|&(m, _o, nx, _)| m.wrapping_add(nx));
        fn build_bst(slice: &[(Mask, Mask, Mask, Vec<(u32, DagReply)>)]) -> DagTree {
            if slice.len() == 1 {
                let (m, o, nx, ref reps) = slice[0];
                return DagTree::Entry { mine: m, opp: o, next: nx, replies: reps.clone() };
            }
            let mid = slice.len() / 2;
            let key = slice[mid - 1].0.wrapping_add(slice[mid - 1].2);
            DagTree::Split {
                left: Box::new(build_bst(&slice[..mid])),
                key,
                right: Box::new(build_bst(&slice[mid..])),
            }
        }
        let n = raw_entries.len();
        let tree = build_bst(&raw_entries);

        let root_goal = Goal {
            w: self.w,
            h: self.h,
            mine0: root_m,
            opp0: root_o,
            next0: root_nx,
            footprint: all_cols(self.w),
            threats: ThreatMask::all(self.w, self.h),
            tempo: TempoKind::ZERO,
            kappa,
        };
        assert!(
            typecheck(&C4Expr::Dag(tree.clone()), &root_goal),
            "extracted DagTree failed C4Lang typecheck!"
        );
        (tree, n)
    }

    pub fn extract_dag_from_open(&self, open_c: u32) -> (DagTree, usize) {
        self.extract_dag(Some(open_c))
    }
}

fn make_window_pos(m: u32, h: u32, spare_empty: u32) -> (u32, Mask, Mask, Mask) {
    let w = m + 3;
    let att_m = column(h, h, m);
    let mut def_m = column(h, h, m + 1);
    let mut next = bottom(h, w);
    let clear_m = column(h, h + 1, m);
    let clear_m1 = column(h, h + 1, m + 1);
    let clear_m2 = column(h, h + 1, m + 2);
    next = (next & !(clear_m | clear_m1 | clear_m2))
        | pow2(bit(h, m, h))
        | pow2(bit(h, m + 1, h));
    let filled = h - spare_empty;
    for r in 0..filled {
        def_m |= pow2(bit(h, m + 2, r));
    }
    next |= pow2(bit(h, m + 2, filled));
    (w, def_m, att_m, next)
}

/// Apples-to-apples benchmark of 8-byte `AtomicU64` `PackedTT` (1 core vs 4 cooperative cores)
/// against our previous 24-byte `FlatTT` baseline (`18.31s`, `192 MB` on `h=2 m=11 open=5`)!
pub fn run_bench_tt() {
    println!("=== A/B BENCHMARK: 8B AtomicU64 PackedTT (64 MB) vs old 24B FlatTT (192 MB, 18.31s) ===");
    let (w, def_m, att_m, next) = make_window_pos(11, 2, 1);
    let b5 = landing(2, next, 5);
    let def1 = def_m | b5;
    let nx1 = after(next, b5);

    // 1. Single-core 8B PackedTT (64 MB vs old 192 MB = 3x less RAM!)
    {
        let t0 = Instant::now();
        for v in [0u32,1,2,8191,8192,8193,10000,10001,65535,100000,1000000,INF] { let q = pack14(v); let u = unpack14(q); assert!(u >= v && (!(v < 8192 || v >= INF) || u == v), "pack14 bug v={} q={} u={}", v, q, u); }
        let mut s = DfpnBigSolver::new_with_opts(w, 2, true, false, 24, 20_000_000);
        let (pn, dn) = s.solve_pos(def1, att_m, nx1, false);
        let dt = t0.elapsed().as_secs_f64();
        let st = if pn == 0 { "DEF_WINS!!" } else if dn == 0 { "ATT_DRAWS" } else { "BUDGET" };
        println!(
            "[1-core 8B PackedTT 64MB]  h=2 m=11 open=5: {:10} | pn={} dn={} or={} ref={} nodes={:<8} tt_used={:<8} ({:.2}s, {:.0}k n/s)",
            st, pn, dn, s.oracle_hits, s.refute_hits,
            s.nodes,
            s.tt.approx_entries(),
            dt,
            s.nodes as f64 / (dt * 1000.0 + 1e-9)
        );
    }

    // 2. 4-core cooperative 8B PackedTT (shared 64 MB TT!)
    {
        let t0 = Instant::now();
        let ((pn, dn), nodes, win_or, ref_h, tt) = DfpnBigSolver::solve_pos_parallel(
            w, 2, true, false, 24, 4, 10_000_000, def1, att_m, nx1, false,
        );
        let dt = t0.elapsed().as_secs_f64();
        let st = if pn == 0 { "DEF_WINS!!" } else if dn == 0 { "ATT_DRAWS" } else { "BUDGET" };
        println!(
            "[4-core 8B PackedTT 64MB]  h=2 m=11 open=5: {:10} | nodes={:<8} tt_used={:<8} or={} ref={} ({:.2}s, {:.0}k n/s)",
            st,
            nodes,
            tt.approx_entries(),
            win_or,
            ref_h,
            dt,
            nodes as f64 / (dt * 1000.0 + 1e-9)
        );
    }

    // 3. 4-core cooperative on h=3 m=7 spare=0 (sanity check)
    {
        let (w7, d7, a7, n7) = make_window_pos(7, 3, 0);
        let t0 = Instant::now();
        let ((pn, dn), nodes, win_or, ref_h, tt) = DfpnBigSolver::solve_pos_parallel(
            w7, 3, true, false, 22, 4, 2_000_000, d7, a7, n7, true,
        );
        let dt = t0.elapsed().as_secs_f64();
        let st = if pn == 0 { "DEF_WINS!!" } else if dn == 0 { "ATT_DRAWS" } else { "BUDGET" };
        println!(
            "[4-core 8B PackedTT 32MB]  h=3 m= 7 spare=0: {:10} | nodes={:<8} tt_used={:<8} or={} ref={} ({:.2}s, {:.0}k n/s)",
            st,
            nodes,
            tt.approx_entries(),
            win_or,
            ref_h,
            dt,
            nodes as f64 / (dt * 1000.0 + 1e-9)
        );
    }

    // 4. 4-core cooperative on 9x4 (SecondWins, 36 cells, h=4!)
    {
        let t0 = Instant::now();
        let ((pn, dn), nodes, win_or, ref_h, tt) = DfpnBigSolver::solve_pos_parallel(
            9, 4, true, true, 23, 4, 5_000_000, 0, 0, bottom(4, 9), false,
        );
        let dt = t0.elapsed().as_secs_f64();
        let st = if pn == 0 { "SEC_WINS!!" } else if dn == 0 { "FIRST_OK" } else { "BUDGET" };
        println!(
            "[4-core 8B PackedTT 64MB]  9x4 SecondWins:  {:10} | pn={} dn={} nodes={:<8} tt={} or={} ref={} ({:.2}s, {:.0}k n/s)",
            st,
            pn,
            dn,
            nodes,
            tt.approx_entries(),
            win_or,
            ref_h,
            dt,
            nodes as f64 / (dt * 1000.0 + 1e-9)
        );
    }
}

pub fn run_window_probe() {
    run_bench_tt();
}

pub fn run_probe_big() {
    for &(w, c0, budget, label) in &[
        (12u32, 5u32, 2_000_000u64, "12x3 open=5 [baseline check]"),
        (14, 5, 5_000_000, "14x3 open=5 [UNPROVED IN SLEAN!]"),
        (16, 5, 5_000_000, "16x3 open=5 [UNPROVED IN SLEAN!]"),
    ] {
        let t0 = Instant::now();
        let mut s = DfpnBigSolver::new_with_opts(w, 3, false, true, 23, budget);
        let (pn, dn) = s.solve_from_open(c0);
        let status = if pn == 0 {
            "PROVED_DRAW!!"
        } else if dn == 0 {
            "OPEN_LOSES"
        } else {
            "BUDGET"
        };
        let extra = if pn == 0 {
            let (_tree, n_dag) = s.extract_dag_from_open(c0);
            format!(" | TYPECHECKED_DAG={} entries!", n_dag)
        } else {
            String::new()
        };
        println!(
            "{}: {} | pn={} dn={} nodes={} oracle_hits={} forced={} tt={} ({:.2}s){}",
            label,
            status,
            pn,
            dn,
            s.nodes,
            s.oracle_hits,
            s.forced_hits,
            s.tt.approx_entries(),
            t0.elapsed().as_secs_f64(),
            extra
        );
    }
}

/// Clean scoped runner for `finite-frontier` that stops the heartbeat immediately when workers finish.
pub fn run_finite_frontier_clean(
    w: u32,
    h: u32,
    mode: &str,
    tt_bits: u32,
    threads: u32,
    budget_per_thread: u64,
    out_lean: Option<&str>,
) {
    let n_threads = if threads == 0 {
        std::thread::available_parallelism().map(|n| n.get() as u32).unwrap_or(4)
    } else {
        threads
    };
    let parse_seq = |rest: &str| -> Vec<u32> {
        rest.split(':')
            .map(|tok| {
                tok.parse::<u32>().unwrap_or_else(|_| {
                    eprintln!("Invalid column '{}' in '{}'", tok, mode);
                    std::process::exit(1);
                })
            })
            .collect()
    };
    let (win_goal, def_turn, seq_moves, is_second_open, goal_label): (
        bool,
        bool,
        Vec<u32>,
        bool,
        String,
    ) = if let Some(rest) = mode.strip_prefix("first@") {
        let seq = parse_seq(rest);
        let dt = (seq.len() & 1) == 0;
        (true, dt, seq, false, format!("FirstWins (seq {})", rest))
    } else if let Some(rest) = mode.strip_prefix("draw1@") {
        let seq = parse_seq(rest);
        let dt = (seq.len() & 1) == 0;
        (false, dt, seq, false, format!("FirstDraws (seq {})", rest))
    } else if let Some(rest) = mode.strip_prefix("second@") {
        let seq = parse_seq(rest);
        let dt = (seq.len() & 1) == 1;
        (true, dt, seq, true, format!("SecondWins (seq {})", rest))
    } else if let Some(rest) = mode.strip_prefix("draw2@") {
        let seq = parse_seq(rest);
        let dt = (seq.len() & 1) == 1;
        (false, dt, seq, true, format!("SecondDraws (seq {})", rest))
    } else {
        match mode {
            "first" => (true, true, Vec::new(), false, "FirstWins".to_string()),
            "second" => (true, false, Vec::new(), true, "SecondWins".to_string()),
            "draw1" => (false, true, Vec::new(), false, "FirstDraws (not SecondWins)".to_string()),
            "draw2" => (false, false, Vec::new(), true, "SecondDraws (not FirstWins)".to_string()),
            other => {
                eprintln!("Unknown finite-frontier mode '{}'; use first|first@<c0>[:<c1>...]|second|second@<c0>[:<c1>...]|draw1|draw2", other);
                std::process::exit(1);
            }
        }
    };
    let mut root_def = 0u128;
    let mut root_att = 0u128;
    let mut root_nx = bottom(h, w);
    for (i, &col) in seq_moves.iter().enumerate() {
        let b = landing(h, root_nx, col);
        assert!(b != 0, "Illegal move col {} at ply {} in '{}'", col, i, mode);
        let is_def_move = if is_second_open { (i & 1) == 1 } else { (i & 1) == 0 };
        if is_def_move {
            root_def |= b;
        } else {
            root_att |= b;
        }
        root_nx = after(root_nx, b);
    }
    let tt_mb = ((1usize << tt_bits) * 8) as f64 / (1024.0 * 1024.0);
    println!(
        "=== FINITE FRONTIER: {}x{} {} | {} cells ({}b/127b) | TT={:.0} MB (2^{}) | threads={} | budget/t={} ===",
        w,
        h,
        goal_label,
        w * h,
        w * (h + 1),
        tt_mb,
        tt_bits,
        n_threads,
        budget_per_thread
    );

    let tt = Arc::new(PackedTT::new(tt_bits));
    let stop = Arc::new(AtomicBool::new(false));
    let workers_done = Arc::new(AtomicBool::new(false));
    let tot_nodes = Arc::new(AtomicU64::new(0));
    let tot_or = Arc::new(AtomicU64::new(0));
    let tot_ref = Arc::new(AtomicU64::new(0));
    let t0 = Instant::now();

    std::thread::scope(|sc| {
        let tt_hb = Arc::clone(&tt);
        let done_hb = Arc::clone(&workers_done);
        let stop_hb = Arc::clone(&stop);
        sc.spawn(move || {
            let chk = DfpnBigSolver::new_with_shared(w, h, win_goal, true, tt_hb, stop_hb, 0, 0);
            let mut secs = 0u64;
            while !done_hb.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_secs(1));
                secs += 1;
                if secs % 15 == 0 && !done_hb.load(Ordering::Relaxed) {
                    let dt = t0.elapsed().as_secs_f64();
                    let (phi, delta) = chk.lookup(root_def, root_att, root_nx, def_turn);
                    let (pn, dn) = if def_turn { (phi, delta) } else { (delta, phi) };
                    let tt_used = chk.tt.approx_entries();
                    println!(
                        "  [hb {:>5.0}s] {}x{} {}: pn={} dn={} tt_used={} ({:.2}M)",
                        dt,
                        w,
                        h,
                        mode,
                        pn,
                        dn,
                        tt_used,
                        tt_used as f64 / 1e6
                    );
                }
            }
        });

        std::thread::scope(|wsc| {
            for tid in 0..n_threads {
                let tt_c = Arc::clone(&tt);
                let stop_c = Arc::clone(&stop);
                let tn = Arc::clone(&tot_nodes);
                let to = Arc::clone(&tot_or);
                let tr = Arc::clone(&tot_ref);
                wsc.spawn(move || {
                    let mut s = DfpnBigSolver::new_with_shared(
                        w,
                        h,
                        win_goal,
                        true,
                        tt_c,
                        stop_c.clone(),
                        tid,
                        budget_per_thread,
                    );
                    let (pn, dn) = s.solve_pos(root_def, root_att, root_nx, def_turn);
                    if pn == 0 || dn == 0 {
                        stop_c.store(true, Ordering::Relaxed);
                    }
                    tn.fetch_add(s.nodes, Ordering::Relaxed);
                    to.fetch_add(s.oracle_hits, Ordering::Relaxed);
                    tr.fetch_add(s.refute_hits, Ordering::Relaxed);
                });
            }
        });
        workers_done.store(true, Ordering::Relaxed);
    });

    let dt = t0.elapsed().as_secs_f64();
    let chk = DfpnBigSolver::new_with_shared(w, h, win_goal, true, Arc::clone(&tt), stop, 0, 0);
    let (phi, delta) = chk.lookup(root_def, root_att, root_nx, def_turn);
    let (pn, dn) = if def_turn { (phi, delta) } else { (delta, phi) };
    let nodes = tot_nodes.load(Ordering::Relaxed);
    let or_h = tot_or.load(Ordering::Relaxed);
    let ref_h = tot_ref.load(Ordering::Relaxed);
    let st = if pn == 0 {
        "PROVED!!"
    } else if dn == 0 {
        "DISPROVED!!"
    } else {
        "BUDGET"
    };
    println!(
        "RESULT {}x{} {}: {} | pn={} dn={} | nodes={} ({:.2}M n/s) | tt={} | or={} ref={} | {:.2}s",
        w,
        h,
        goal_label,
        st,
        pn,
        dn,
        nodes,
        nodes as f64 / (dt * 1e6 + 1e-9),
        tt.approx_entries(),
        or_h,
        ref_h,
        dt
    );

    // Print per-column root child (pn, dn) summary for diagnostics & branch-splitting.
    {
        let mut parts = Vec::new();
        for c in 0..w {
            let b = landing(h, root_nx, c);
            if b == 0 {
                continue;
            }
            let (nd, na) = if def_turn { (root_def | b, root_att) } else { (root_def, root_att | b) };
            let (cphi, cdel) = chk.lookup(nd, na, after(root_nx, b), !def_turn);
            let (cpn, cdn) = if !def_turn { (cphi, cdel) } else { (cdel, cphi) };
            parts.push(format!("c{}:({}/{})", c, cpn, cdn));
        }
        println!("  CHILDREN: {}", parts.join(" "));
    }

    if pn == 0 {
        let fixed_open = (seq_moves.len() == 1 && !is_second_open).then(|| seq_moves[0]);
        let next0 = bottom(h, w);
        let open_opt = if fixed_open.is_some() {
            fixed_open
        } else if seq_moves.is_empty() && def_turn {
            let mut found = None;
            for c in 0..w {
                let b = landing(h, next0, c);
                let (_cp, cd) = chk.lookup(b, 0, after(next0, b), false);
                if cd == 0 {
                    found = Some(c);
                    break;
                }
            }
            found
        } else {
            None
        };
        if let Some(path) = out_lean {
            if seq_moves.len() <= 1 && (!def_turn || open_opt.is_some()) {
                println!("Extracting & typechecking C4Lang DagTree (open={:?})...", open_opt);
                let (tree, n_dag) = chk.extract_dag(open_opt);
                println!("TYPECHECKED C4Lang DagTree: {} entries!", n_dag);
                let kappa = if win_goal { Polarity::Mu } else { Polarity::Nu };
                if let Some(spec) = path.strip_prefix("sharded:") {
                    let parts: Vec<&str> = spec.split(':').collect();
                    let out_dir = parts.first().copied().unwrap_or("lean/LeanC4PL/Exports");
                    let stem = parts.get(1).copied().unwrap_or("BoardCert");
                    let thm_name = parts.get(2).copied().unwrap_or("board_cert");
                    let split_depth: usize = parts.get(3).and_then(|s| s.parse().ok()).unwrap_or(5);
                    let files = c4pl_export::emit_dag_board_proof_parts(
                        "LeanC4PL.Exports",
                        stem,
                        thm_name,
                        w,
                        h,
                        open_opt,
                        kappa,
                        &tree,
                        split_depth,
                        16,
                    );
                    let sub_dir = std::path::Path::new(out_dir).join(stem);
                    std::fs::create_dir_all(&sub_dir).expect("failed creating shard dir");
                    for (rel, content) in &files {
                        let p = std::path::Path::new(out_dir).join(rel);
                        if let Some(par) = p.parent() {
                            std::fs::create_dir_all(par).ok();
                        }
                        std::fs::write(&p, content).expect("failed writing shard file");
                    }
                    println!("Wrote {} sharded Lean 4 files ({} entries, split_depth={}) -> {}/{}/", files.len(), n_dag, split_depth, out_dir, stem);
                } else {
                    let mode_id = mode.replace('@', "_");
                    let ns = format!("LeanC4PL.Exports.B{}x{}_{}", w, h, mode_id);
                    let thm = format!("board_{}x{}_{}", w, h, mode_id);
                    let src = c4pl_export::emit_dag_board_proof(
                        &ns, &thm, w, h, open_opt, kappa, &tree, 32,
                    );
                    std::fs::write(path, src).expect("failed writing exported Lean proof");
                    println!("Wrote Lean 4 proof to {}", path);
                }
            }
        }
    }
}

/// Apples-to-apples local benchmark of upgraded `h >= 4` `DfpnBigSolver`.
pub fn run_finite_bench() {
    let threads = std::thread::available_parallelism().map(|n| n.get() as u32).unwrap_or(4);
    println!("=== UPGRADED FINITE h>=4 DFPN BENCHMARK ({} threads, 8B PackedTT) ===", threads);
    let cases: &[(u32, u32, bool, bool, u32, u64, &str)] = &[
        (7, 6, true, true, 22, 2_000_000, "7x6 FirstWins   [slean 2.6k]"),
        (8, 4, true, false, 22, 2_000_000, "8x4 SecondWins  [slean 348]"),
        (9, 4, true, false, 23, 5_000_000, "9x4 SecondWins  [old: 61s BUDGET!]"),
        (10, 4, true, false, 23, 5_000_000, "10x4 SecondWins [slean 5.9k]"),
        (8, 6, true, false, 23, 5_000_000, "8x6 SecondWins  [slean 11k]"),
        (14, 4, true, false, 24, 5_000_000, "14x4 SecondWins [OPEN BEYOND SLEAN!]"),
    ];
    for &(w, h, win_goal, def_turn, tt_bits, budget, label) in cases {
        let t0 = Instant::now();
        let next0 = bottom(h, w);
        let ((pn, dn), nodes, win_or, ref_h, tt) = DfpnBigSolver::solve_pos_parallel(
            w, h, win_goal, true, tt_bits, threads, budget, 0, 0, next0, def_turn,
        );
        let dt = t0.elapsed().as_secs_f64();
        let st = if pn == 0 {
            "PROVED!!"
        } else if dn == 0 {
            "DISPROVED"
        } else {
            "BUDGET"
        };
        println!(
            "{:36} | {:9} | pn={:<6} dn={:<6} | nodes={:<9} | tt={:<8} | or={:<6} ref={:<6} | {:6.2}s ({:.2}M n/s)",
            label,
            st,
            pn,
            dn,
            nodes,
            tt.approx_entries(),
            win_or,
            ref_h,
            dt,
            nodes as f64 / (dt * 1e6 + 1e-9)
        );
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use c4pl_oracle::exact::ExactSolver;

    /// Randomized soundness verification: cross-check `fast_c4lang_mu_oracle_h4` and
    /// `fast_c4lang_nu_oracle_h4` against `ExactSolver` on 5x4, 6x4, and 5x5 boards
    /// to guarantee ZERO false positives!
    #[test]
    fn dfpn_h4_oracles_sound_against_exact() {
        let mut rng: u64 = 0x1234_5678_9ABC_DEF0;
        let mut next_u64 = || {
            rng ^= rng << 13;
            rng ^= rng >> 7;
            rng ^= rng << 17;
            rng
        };

        let mut mu_hits = 0usize;
        let mut nu_hits = 0usize;

        for &(w, h, trials) in &[(5u32, 4u32, 400usize), (6, 4, 300), (5, 5, 200)] {
            let full = rows(h, h, w);
            let top_row = rows(h, 1, w) << (h - 1);
            let go_mask = rows(h, h - 2, w);
            let mut col_masks = [0u128; 32];
            for c in 0..w {
                col_masks[c as usize] = column(h, h, c);
            }

            for _ in 0..trials {
                let mut p0 = 0u128;
                let mut p1 = 0u128;
                let mut nx = bottom(h, w);
                let plies = (next_u64() as u32) % (w * h - 4) + 3;
                let mut turn = 0u32;
                let mut ended = false;
                for _ in 0..plies {
                    let play = nx & full;
                    if play == 0 {
                        ended = true;
                        break;
                    }
                    let mut legal = [0u128; 16];
                    let mut n = 0usize;
                    for c in 0..w {
                        let b = nx & col_masks[c as usize];
                        if b != 0 {
                            legal[n] = b;
                            n += 1;
                        }
                    }
                    let mv = legal[(next_u64() as usize) % n];
                    if turn == 0 {
                        p0 |= mv;
                        if four(h, p0) {
                            ended = true;
                            break;
                        }
                    } else {
                        p1 |= mv;
                        if four(h, p1) {
                            ended = true;
                            break;
                        }
                    }
                    nx = after(nx, mv);
                    turn ^= 1;
                }
                if ended || (nx & full) == 0 {
                    continue;
                }
                // Current player to move is Attacker (`att_m`), previous mover is Defender (`def_m`)
                let (att_m, def_m) = if turn == 0 { (p0, p1) } else { (p1, p0) };
                let play = nx & full;
                // Oracles are only called after `eval_terminal` ruled out immediate wins / double threats
                if (winning(h, att_m) & play) != 0 || (winning(h, def_m) & play).count_ones() >= 2 {
                    continue;
                }
                let def_win = winning(h, def_m) & full;
                let mu1 = fast_c4lang_mu_oracle_h4(
                    h, full, top_row, go_mask, &col_masks, def_m, att_m, nx, def_win,
                );
                let nu1 = fast_c4lang_nu_oracle_h4(
                    w, h, full, top_row, go_mask, &col_masks, def_m, att_m, nx, def_win,
                );
                let (mu2, nu2) = fast_c4lang_mu_nu_oracle_h4(
                    h, full, top_row, go_mask, &col_masks, def_m, att_m, nx, def_win, true,
                );
                let mu = mu1 || mu2;
                let nu = nu1 || nu2;
                if mu || nu {
                    let mut exact = ExactSolver::new(w, h, 2_000_000);
                    if let Some(val) = exact.solve(att_m, def_m, nx) {
                        // `val` is from Attacker's perspective: +1 = Attacker wins, 0 = draw, -1 = Defender wins
                        if mu {
                            mu_hits += 1;
                            assert_eq!(
                                val, -1,
                                "UNSOUND Mu oracle on {}x{}! def={:#x} att={:#x} nx={:#x} exact_att_val={} (mu1={} mu2={})",
                                w, h, def_m, att_m, nx, val, mu1, mu2
                            );
                        }
                        if nu {
                            nu_hits += 1;
                            assert!(
                                val <= 0,
                                "UNSOUND Nu oracle on {}x{}! def={:#x} att={:#x} nx={:#x} exact_att_val={} (nu1={} nu2={})",
                                w, h, def_m, att_m, nx, val, nu1, nu2
                            );
                        }
                    }
                }
            }
        }
        assert!(mu_hits > 0 && nu_hits > 0, "expected oracle hits in randomized test: mu={} nu={}", mu_hits, nu_hits);
    }

    #[test]
    fn tss_and_dfpn_sound_against_exact() {
        let mut seed: u64 = 0x755D_F9A1_0000_BEEFu64;
        let mut next_u64 = || -> u64 {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };

        let mut tss_hits = 0u32;
        let mut dfpn_checked = 0u32;

        for &(w, h, n_pos) in &[(5u32, 4u32, 120usize), (6, 4, 120), (7, 4, 80), (5, 5, 80)] {
            let full = rows(h, h, w);
            let mut col_masks = [0u128; 32];
            for c in 0..w {
                col_masks[c as usize] = column(h, h, c);
            }
            let mut exact = ExactSolver::new(w, h, 2_000_000);
            for _ in 0..n_pos {
                let mut cur = 0u128;
                let mut opp = 0u128;
                let mut nx = bottom(h, w);
                let plies = (4 + (next_u64() % (w * h - 8) as u64)) as u32;
                let mut ok = true;
                for _ in 0..plies {
                    let mut legal = [0u128; 16];
                    let mut nl = 0usize;
                    for c in 0..w {
                        let b = nx & col_masks[c as usize];
                        if b != 0 && !four(h, cur | b) {
                            legal[nl] = b;
                            nl += 1;
                        }
                    }
                    if nl == 0 {
                        ok = false;
                        break;
                    }
                    let mv = legal[(next_u64() as usize) % nl];
                    nx = after(nx, mv);
                    let nc = cur | mv;
                    cur = opp;
                    opp = nc;
                }
                if !ok || (nx & full) == 0 {
                    continue;
                }
                let Some(truth) = exact.solve(cur, opp, nx) else {
                    continue;
                };
                // 1. Verify `tss_can_win` never produces a false positive!
                let mut bgt = 64u32;
                if tss_can_win(h, full, cur, opp, nx, 12, &mut bgt) {
                    tss_hits += 1;
                    assert_eq!(
                        truth, 1,
                        "UNSOUND tss_can_win on {}x{} cur={:#x} opp={:#x} truth={}",
                        w, h, cur, opp, truth
                    );
                }
                // 2. Verify DfpnBigSolver (`win_goal=true` & `win_goal=false`) agrees with ExactSolver!
                let mut s_win = DfpnBigSolver::new_with_opts(w, h, true, true, 16, 200_000);
                let (pn_w, dn_w) = s_win.solve_pos(cur, opp, nx, true);
                if pn_w == 0 {
                    assert_eq!(truth, 1, "UNSOUND DfpnBigSolver win prove on {}x{} truth={}", w, h, truth);
                    dfpn_checked += 1;
                } else if dn_w == 0 {
                    assert!(truth <= 0, "UNSOUND DfpnBigSolver win disprove on {}x{} truth={}", w, h, truth);
                    dfpn_checked += 1;
                }
            }
        }
        assert!(tss_hits > 0 && dfpn_checked > 50, "expected tss_hits={} dfpn_checked={}", tss_hits, dfpn_checked);
    }

    #[test]
    fn rg_frame_sound_against_exact() {
        let mut seed: u64 = 0xFA3E_0001_CAFE_5555u64;
        let mut next_u64 = || -> u64 {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };

        let mut and_mu_hits = 0u32;
        let mut and_nu_hits = 0u32;
        let mut or_mu_hits = 0u32;
        let mut or_nu_hits = 0u32;

        for &(w, h, n_pos) in &[(5u32, 4u32, 350usize), (6, 4, 350), (7, 4, 250), (5, 5, 250), (6, 5, 180)] {
            let full = rows(h, h, w);
            let mut col_masks = [0u128; 32];
            for c in 0..w {
                col_masks[c as usize] = column(h, h, c);
            }
            let solver = DfpnBigSolver::new_with_opts(w, h, true, true, 12, 1000);
            let mut exact = ExactSolver::new(w, h, 3_000_000);
            for _ in 0..n_pos {
                let mut cur = 0u128;
                let mut opp = 0u128;
                let mut nx = bottom(h, w);
                let plies = (4 + (next_u64() % (w * h - 7) as u64)) as u32;
                let mut ok = true;
                for _ in 0..plies {
                    let mut legal = [0u128; 16];
                    let mut nl = 0usize;
                    for c in 0..w {
                        let b = nx & col_masks[c as usize];
                        if b != 0 && !four(h, cur | b) {
                            legal[nl] = b;
                            nl += 1;
                        }
                    }
                    if nl == 0 {
                        ok = false;
                        break;
                    }
                    let mv = legal[(next_u64() as usize) % nl];
                    nx = after(nx, mv);
                    let nc = cur | mv;
                    cur = opp;
                    opp = nc;
                }
                if !ok || (nx & full) == 0 {
                    continue;
                }
                let Some(truth) = exact.solve(cur, opp, nx) else {
                    continue;
                };
                // Case 1: AND-node (`def = opp`, `att = cur` to move; `truth` is `att`'s value!)
                if solver.fast_rg_frame_h4(opp, cur, nx, false, true, 3, 32, 2) {
                    and_mu_hits += 1;
                    assert_eq!(
                        truth, -1,
                        "UNSOUND RG-Frame AND Mu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, opp, cur, nx, truth
                    );
                }
                if solver.fast_rg_frame_h4(opp, cur, nx, false, false, 3, 32, 2) {
                    and_nu_hits += 1;
                    assert!(
                        truth <= 0,
                        "UNSOUND RG-Frame AND Nu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, opp, cur, nx, truth
                    );
                }
                // Case 2: OR-node (`def = cur` to move, `att = opp`; `truth` is `def`'s value!)
                if solver.fast_rg_frame_h4(cur, opp, nx, true, true, 3, 32, 2) {
                    or_mu_hits += 1;
                    assert_eq!(
                        truth, 1,
                        "UNSOUND RG-Frame OR Mu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, cur, opp, nx, truth
                    );
                }
                if solver.fast_rg_frame_h4(cur, opp, nx, true, false, 3, 32, 2) {
                    or_nu_hits += 1;
                    assert!(
                        truth >= 0,
                        "UNSOUND RG-Frame OR Nu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, cur, opp, nx, truth
                    );
                }
            }
        }
        eprintln!(
            "RG-Frame exact soundness OK: and_mu={} and_nu={} or_mu={} or_nu={}",
            and_mu_hits, and_nu_hits, or_mu_hits, or_nu_hits
        );
        assert!(and_mu_hits > 10 && and_nu_hits > 20 && or_mu_hits > 20 && or_nu_hits > 20);
    }

    #[test]
    fn rg_chain_sound_against_exact() {
        let mut seed: u64 = 0xC4A1_0002_BEEF_9999u64;
        let mut next_u64 = || -> u64 {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };

        let mut and_mu_hits = 0u32;
        let mut and_nu_hits = 0u32;
        let mut or_mu_hits = 0u32;
        let mut or_nu_hits = 0u32;
        let mut new_over_frame = 0u32;

        for &(w, h, n_pos) in &[(6u32, 4u32, 350usize), (7, 4, 300), (8, 4, 220), (6, 5, 220), (7, 5, 160)] {
            let full = rows(h, h, w);
            let mut col_masks = [0u128; 32];
            for c in 0..w {
                col_masks[c as usize] = column(h, h, c);
            }
            let solver = DfpnBigSolver::new_with_opts(w, h, true, true, 12, 1000);
            let mut exact = ExactSolver::new(w, h, 3_000_000);
            for _ in 0..n_pos {
                let mut cur = 0u128;
                let mut opp = 0u128;
                let mut nx = bottom(h, w);
                let plies = (6 + (next_u64() % (w * h - 10) as u64)) as u32;
                let mut ok = true;
                for _ in 0..plies {
                    let mut legal = [0u128; 16];
                    let mut nl = 0usize;
                    for c in 0..w {
                        let b = nx & col_masks[c as usize];
                        if b != 0 && !four(h, cur | b) {
                            legal[nl] = b;
                            nl += 1;
                        }
                    }
                    if nl == 0 {
                        ok = false;
                        break;
                    }
                    let mv = legal[(next_u64() as usize) % nl];
                    nx = after(nx, mv);
                    let nc = cur | mv;
                    cur = opp;
                    opp = nc;
                }
                if !ok || (nx & full) == 0 {
                    continue;
                }
                let Some(truth) = exact.solve(cur, opp, nx) else {
                    continue;
                };
                // Case 1: AND-node (`def = opp`, `att = cur` to move)
                if solver.fast_rg_chain_h4(opp, cur, nx, false, true, 24) {
                    and_mu_hits += 1;
                    if !solver.fast_rg_frame_h4(opp, cur, nx, false, true, 3, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert_eq!(
                        truth, -1,
                        "UNSOUND RG-Chain AND Mu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, opp, cur, nx, truth
                    );
                }
                if solver.fast_rg_chain_h4(opp, cur, nx, false, false, 24) {
                    and_nu_hits += 1;
                    if !solver.fast_rg_frame_h4(opp, cur, nx, false, false, 3, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert!(
                        truth <= 0,
                        "UNSOUND RG-Chain AND Nu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, opp, cur, nx, truth
                    );
                }
                // Case 2: OR-node (`def = cur` to move, `att = opp`)
                if solver.fast_rg_chain_h4(cur, opp, nx, true, true, 24) {
                    or_mu_hits += 1;
                    if !solver.fast_rg_frame_h4(cur, opp, nx, true, true, 3, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert_eq!(
                        truth, 1,
                        "UNSOUND RG-Chain OR Mu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, cur, opp, nx, truth
                    );
                }
                if solver.fast_rg_chain_h4(cur, opp, nx, true, false, 24) {
                    or_nu_hits += 1;
                    if !solver.fast_rg_frame_h4(cur, opp, nx, true, false, 3, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert!(
                        truth >= 0,
                        "UNSOUND RG-Chain OR Nu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, cur, opp, nx, truth
                    );
                }
            }
        }
        eprintln!(
            "RG-Chain exact soundness OK: and_mu={} and_nu={} or_mu={} or_nu={} (new_over_frame={})",
            and_mu_hits, and_nu_hits, or_mu_hits, or_nu_hits, new_over_frame
        );
        assert!(and_mu_hits > 10 && and_nu_hits > 20 && or_mu_hits > 20 && or_nu_hits > 20 && new_over_frame > 10);
    }

    #[test]
    fn split_frame_sound_against_exact() {
        let mut seed = 0x5A17_F8A3_91C4_2E7Bu64;
        let mut next_u64 = || -> u64 {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };

        let mut and_mu_hits = 0usize;
        let mut and_nu_hits = 0usize;
        let mut or_mu_hits = 0usize;
        let mut or_nu_hits = 0usize;
        let mut new_over_frame = 0usize;

        for &(w, h, n_pos) in &[(6u32, 5u32, 3000usize), (7, 4, 4000), (8, 4, 4000), (9, 4, 4000), (10, 4, 3000), (7, 5, 3000), (8, 5, 3000), (9, 5, 2000)] {
            let mut solver = DfpnBigSolver::new_with_opts(w, h, true, false, 12, 10_000);
            solver.use_split_frame = false; // keep baseline `fast_rg_frame_h4` pure for `new_over_frame` check
            solver.use_rg_chain = false;
            let mut exact = ExactSolver::new(w, h, 8_000_000);
            let full = rows(h, h, w);
            let col_masks: Vec<Mask> = (0..w).map(|c| column(h, h, c)).collect();

            for _ in 0..n_pos {
                let mut cur = 0u128;
                let mut opp = 0u128;
                let mut nx = bottom(h, w);
                let min_p = (w * h).saturating_sub(22).max(6);
                let max_p = (w * h).saturating_sub(6).max(min_p + 1);
                let plies = min_p + (next_u64() % (max_p - min_p) as u64) as u32;
                let mut ok = true;
                for _ in 0..plies {
                    let mut legal = [0u128; 16];
                    let mut nl = 0usize;
                    for c in 0..w {
                        let b = nx & col_masks[c as usize];
                        if b != 0 && !four(h, cur | b) {
                            legal[nl] = b;
                            nl += 1;
                        }
                    }
                    if nl == 0 {
                        ok = false;
                        break;
                    }
                    let mv = legal[(next_u64() as usize) % nl];
                    nx = after(nx, mv);
                    let nc = cur | mv;
                    cur = opp;
                    opp = nc;
                }
                if !ok || (nx & full) == 0 {
                    continue;
                }
                let h_and_mu = solver.fast_split_frame_h4(opp, cur, nx, false, true, 16);
                let h_and_nu = solver.fast_split_frame_h4(opp, cur, nx, false, false, 16);
                let h_or_mu = solver.fast_split_frame_h4(cur, opp, nx, true, true, 16);
                let h_or_nu = solver.fast_split_frame_h4(cur, opp, nx, true, false, 16);
                if !(h_and_mu || h_and_nu || h_or_mu || h_or_nu) {
                    continue;
                }
                let Some(truth) = exact.solve(cur, opp, nx) else {
                    continue;
                };
                if h_and_mu {
                    and_mu_hits += 1;
                    if !solver.fast_rg_frame_h4(opp, cur, nx, false, true, 4, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert_eq!(
                        truth, -1,
                        "UNSOUND SplitFrame AND Mu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, opp, cur, nx, truth
                    );
                }
                if h_and_nu {
                    and_nu_hits += 1;
                    if !solver.fast_rg_frame_h4(opp, cur, nx, false, false, 4, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert!(
                        truth <= 0,
                        "UNSOUND SplitFrame AND Nu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, opp, cur, nx, truth
                    );
                }
                if h_or_mu {
                    or_mu_hits += 1;
                    if !solver.fast_rg_frame_h4(cur, opp, nx, true, true, 4, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert_eq!(
                        truth, 1,
                        "UNSOUND SplitFrame OR Mu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, cur, opp, nx, truth
                    );
                }
                if h_or_nu {
                    or_nu_hits += 1;
                    if !solver.fast_rg_frame_h4(cur, opp, nx, true, false, 4, 24, 2) {
                        new_over_frame += 1;
                    }
                    assert!(
                        truth >= 0,
                        "UNSOUND SplitFrame OR Nu on {}x{} def={:#x} att={:#x} nx={:#x} truth={}",
                        w, h, cur, opp, nx, truth
                    );
                }
            }
        }
        eprintln!(
            "SplitFrame exact soundness OK: and_mu={} and_nu={} or_mu={} or_nu={} (new_over_frame={})",
            and_mu_hits, and_nu_hits, or_mu_hits, or_nu_hits, new_over_frame
        );
        assert!(and_mu_hits > 10 && and_nu_hits > 20 && or_mu_hits > 20 && or_nu_hits > 20 && new_over_frame > 20);
    }
}
