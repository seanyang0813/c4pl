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
    if (low | top) == top && !four(h, att_m | low) {
        return Some(C4Expr::StaticThreat(StaticTag::TooLate));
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

/// Sound `C4Lang` `TooLate` + `PairClaimEven` win oracle (`Mu`) when it is Attacker's turn (`!def_turn`).
#[inline]
fn fast_c4lang_mu_oracle(w: u32, h: u32, full: Mask, def_m: Mask, att_m: Mask, next: Mask) -> bool {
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

        let mut replace_i = 0usize;
        let mut min_score = u64::MAX;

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
                // Raced with another thread: re-read slot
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
            let score = if sp == 0 || sd == 0 {
                u64::MAX - 1
            } else {
                (sp as u64) + (sd as u64)
            };
            if score < min_score {
                min_score = score;
                replace_i = i;
            }
        }
        if min_score < u64::MAX - 1 || new_solved {
            self.slots[base + replace_i].store(new_val, Ordering::Relaxed);
        }
    }
}

pub struct DfpnBigSolver {
    pub w: u32,
    pub h: u32,
    pub win_goal: bool,
    pub use_mirror: bool,
    pub full: Mask,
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
        Self {
            w,
            h,
            win_goal,
            use_mirror,
            full: rows(h, h, w),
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
    fn tt_key(&self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> (u128, Mask, Mask, Mask) {
        let (cm, co, cnx) = if self.use_mirror {
            let (a, b) = canon_pair(self.w, self.h, def_m, att_m);
            if (a, b) == (def_m, att_m) {
                (def_m, att_m, next)
            } else {
                (a, b, mirror_mask(self.w, self.h, next))
            }
        } else {
            (def_m, att_m, next)
        };
        let raw = cm.wrapping_add(cnx);
        let key = if def_turn { raw | (1u128 << 127) } else { raw };
        (key, cm, co, cnx)
    }

    #[inline]
    fn eval_terminal(&self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> Option<(u32, u32)> {
        if four_fast(self.h, att_m) {
            return Some(if def_turn { (INF, 0) } else { (0, INF) });
        }
        if four_fast(self.h, def_m) {
            return Some(if def_turn { (0, INF) } else { (INF, 0) });
        }
        let play = next & self.full;
        if play == 0 {
            let def_ok = !self.win_goal;
            return Some(if def_ok {
                if def_turn { (0, INF) } else { (INF, 0) }
            } else {
                if def_turn { (INF, 0) } else { (0, INF) }
            });
        }
        if def_turn {
            if (winning_fast(self.h, def_m) & play) != 0 {
                return Some((0, INF));
            }
            if (winning_fast(self.h, att_m) & play).count_ones() >= 2 {
                return Some((INF, 0));
            }
            if self.win_goal && !four_fast(self.h, self.full ^ att_m) {
                return Some((INF, 0));
            }
        } else {
            if (winning_fast(self.h, att_m) & play) != 0 {
                return Some((0, INF));
            }
            if (winning_fast(self.h, def_m) & play).count_ones() >= 2 {
                return Some((INF, 0));
            }
            if self.win_goal && !four_fast(self.h, self.full ^ att_m) {
                return Some((INF, 0));
            }
        }
        None
    }

    #[inline]
    fn lookup(&self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> (u32, u32) {
        if let Some(v) = self.eval_terminal(def_m, att_m, next, def_turn) {
            return v;
        }
        let (key, _, _, _) = self.tt_key(def_m, att_m, next, def_turn);
        if let Some(v) = self.tt.get(key) {
            return v;
        }
        (1, 1)
    }

    fn mid(&mut self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup(def_m, att_m, next, def_turn);
        if p0 >= th_phi || d0 >= th_delta {
            return;
        }
        if self.nodes >= self.max_nodes || ((self.nodes & 1023) == 0 && self.stop.load(Ordering::Relaxed)) {
            return;
        }
        self.nodes += 1;

        let (key, cm, co, cnx) = self.tt_key(def_m, att_m, next, def_turn);

        if self.tt.get(key).is_none() {
            if !def_turn {
                if !self.win_goal {
                    if fast_c4lang_nu_oracle(self.w, self.h, self.full, cm, co, cnx) {
                        self.oracle_hits += 1;
                        self.tt.insert(key, INF, 0);
                        return;
                    }
                } else if fast_c4lang_mu_oracle(self.w, self.h, self.full, cm, co, cnx) {
                    self.oracle_hits += 1;
                    self.tt.insert(key, INF, 0);
                    return;
                }
            } else if self.win_goal {
                let att_holds = if self.h <= 3 {
                    fast_col_pairs_nu_h3(self.w, self.h, self.full, co, cm, cnx)
                } else {
                    fast_c4lang_nu_oracle(self.w, self.h, self.full, co, cm, cnx)
                };
                if att_holds {
                    self.refute_hits += 1;
                    self.tt.insert(key, INF, 0);
                    return;
                }
            }
        }

        let play = next & self.full;
        let mut child_bits = [0u128; 32];
        let mut nm = 0usize;

        if def_turn {
            let att_wins = winning_fast(self.h, att_m) & self.full;
            let forced = att_wins & play;
            if forced != 0 {
                child_bits[0] = forced;
                nm = 1;
                self.forced_hits += 1;
            } else {
                let non_suicidal = play & !(att_wins >> 1);
                let cand = if non_suicidal != 0 { non_suicidal } else { play };
                let mut scored = [(0i32, 0u32, 0u128); 32];
                let mut nc = 0usize;
                let center2 = self.w - 1;
                for c in 0..self.w {
                    let b = landing(self.h, next, c);
                    if b != 0 && (b & cand) != 0 {
                        let nd = def_m | b;
                        let score = if self.win_goal {
                            -((winning_fast(self.h, nd) & self.full).count_ones() as i32)
                        } else {
                            let rem_open = if self.h <= 3 {
                                lines_in(self.h + 1, self.full ^ nd).count_ones()
                            } else {
                                lines_in(self.h + 1, self.full ^ nd).count_ones()
                                    + lines_in(self.h + 2, self.full ^ nd).count_ones()
                                    + lines_in(self.h, self.full ^ nd).count_ones()
                            };
                            rem_open as i32
                        };
                        scored[nc] = (score, (2 * c).abs_diff(center2), b);
                        nc += 1;
                    }
                }
                scored[..nc].sort_unstable_by_key(|&(o, d, _)| (o, d));
                for i in 0..nc {
                    child_bits[nm] = scored[i].2;
                    nm += 1;
                }
            }
        } else {
            let def_wins = winning_fast(self.h, def_m) & self.full;
            let forced = def_wins & play;
            if forced != 0 {
                child_bits[0] = forced;
                nm = 1;
                self.forced_hits += 1;
            } else {
                let non_suicidal = play & !(def_wins >> 1);
                let cand = if non_suicidal != 0 { non_suicidal } else { play };
                let mut scored = [(0u32, 0u32, 0u128); 32];
                let mut nc = 0usize;
                let center2 = self.w - 1;
                for c in 0..self.w {
                    let b = landing(self.h, next, c);
                    if b != 0 && (b & cand) != 0 {
                        let s = if self.win_goal {
                            let na = att_m | b;
                            if self.h <= 3 {
                                lines_in(self.h + 1, self.full ^ na).count_ones()
                            } else {
                                lines_in(self.h + 1, self.full ^ na).count_ones()
                                    + lines_in(self.h + 2, self.full ^ na).count_ones()
                                    + lines_in(self.h, self.full ^ na).count_ones()
                            }
                        } else {
                            0
                        };
                        scored[nc] = (s, (2 * c).abs_diff(center2), b);
                        nc += 1;
                    }
                }
                scored[..nc].sort_unstable_by_key(|&(s, d, _)| (s, d));
                for i in 0..nc {
                    child_bits[nm] = scored[i].2;
                    nm += 1;
                }
            }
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
                let bit = child_bits[i];
                let nx = after(next, bit);
                let (cp, cd) = if def_turn {
                    self.lookup(def_m | bit, att_m, nx, false)
                } else {
                    self.lookup(def_m, att_m | bit, nx, true)
                };
                sum_phi = (sum_phi + cp as u64).min(INF as u64);
                if cd < min_delta {
                    min2_delta = min_delta;
                    min_delta = cd;
                } else if cd < min2_delta {
                    min2_delta = cd;
                }
                // Cooperative multi-core diversity: helper threads perturb ties/near-ties only
                // while keeping `best_cd < th_phi` so every recursive call strictly advances!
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
            let c_th_delta = th_phi.min(min2_delta.max(best_cd).saturating_add(1));

            let bit = child_bits[best_i];
            let nx = after(next, bit);
            if def_turn {
                self.mid(def_m | bit, att_m, nx, false, c_th_phi, c_th_delta);
            } else {
                self.mid(def_m, att_m | bit, nx, true, c_th_phi, c_th_delta);
            }
        }
    }

    pub fn solve_from_open(&mut self, open_c: u32) -> (u32, u32) {
        let next0 = bottom(self.h, self.w);
        let b0 = landing(self.h, next0, open_c);
        let nx = after(next0, b0);
        self.mid(b0, 0, nx, false, INF, INF);
        let (phi, delta) = self.lookup(b0, 0, nx, false);
        (delta, phi)
    }

    pub fn solve_pos(&mut self, def_m: Mask, att_m: Mask, next: Mask, def_turn: bool) -> (u32, u32) {
        self.mid(def_m, att_m, next, def_turn, INF, INF);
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
