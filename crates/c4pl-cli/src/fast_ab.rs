//! PL-Guided Parallel Zero-Window Alpha-Beta (`Lazy SMP`) Finite Connect Four Solver.
//!
//! Combines:
//! - Lock-free 8-byte `AtomicU64` 8-way cache-line-aligned Transposition Table (`ABTT`)
//!   storing 44-bit key tag + exact/lower/upper bound + best move + remaining-depth priority
//!   (64 GB RAM = **8 BILLION** finite board entries!).
//! - Pascal Pons-style bitboard fast path (immediate win, forced-block, non-losing move filter,
//!   TT best-move first + threat-count move ordering).
//! - Sound `C4Lang` `h >= 4` PL leaf oracles (`TooLate` + `PairClaimEven` for both `Mu` and `Nu`)
//!   pruning 10–25 plies early on EVERY ply of zero-window search!
//! - Direct `C4Lang` `DagTree` extraction & Lean 4 proof emission against unchanged `Connect4/Rules.lean`!

use crate::dfpn::fast_c4lang_mu_nu_oracle_h4;
use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::typecheck;
use c4pl_oracle::compose::{synthesize_plan, PlanConfig};
use c4pl_oracle::duel_solver::DuelSolveConfig;
use std::collections::HashSet;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::Arc;
use std::time::Instant;

// Bound flags (2 bits)
const BOUND_EXACT: u64 = 1;
const BOUND_LOWER: u64 = 2; // score >= val (beta cutoff)
const BOUND_UPPER: u64 = 3; // score <= val (alpha fail-low)

// Bit layout of 8-byte `AtomicU64` TT slot:
// - bits  0..43 (44 bits): non-zero tag
// - bits 44..45 ( 2 bits): bound (1=EXACT, 2=LOWER, 3=UPPER)
// - bits 46..47 ( 2 bits): val_enc (0 => -1, 1 => 0, 2 => +1)
// - bits 48..52 ( 5 bits): best_col (0..31, 31 = none)
// - bits 53..60 ( 8 bits): rem_cells (0..255, higher = closer to root = higher priority)
const TAG_BITS: u32 = 44;
const TAG_MASK: u64 = (1u64 << TAG_BITS) - 1;

#[inline]
fn encode_ab_slot(tag: u64, bound: u64, val: i8, best_col: u32, rem: u32) -> u64 {
    let v_enc = (val + 1) as u64; // 0, 1, 2
    let bc = (best_col.min(31)) as u64;
    let r = (rem.min(255)) as u64;
    (tag & TAG_MASK) | (bound << 44) | (v_enc << 46) | (bc << 48) | (r << 53)
}

#[inline]
fn decode_ab_slot(slot: u64) -> (u64, u64, i8, u32, u32) {
    let tag = slot & TAG_MASK;
    let bound = (slot >> 44) & 3;
    let val = ((slot >> 46) & 3) as i8 - 1;
    let best_col = ((slot >> 48) & 31) as u32;
    let rem = ((slot >> 53) & 255) as u32;
    (tag, bound, val, best_col, rem)
}

#[inline]
fn hash_ab_key(k: u128) -> (usize, u64) {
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
    let mut tag = (y ^ (y >> 32)) & TAG_MASK;
    if tag == 0 {
        tag = 1;
    }
    (h1 as usize, tag)
}

/// Lock-free 8-byte `AtomicU64` 8-way cache-line-aligned Alpha-Beta TT.
pub struct ABTT {
    slots: Vec<AtomicU64>,
    bucket_mask: usize,
    entries: AtomicU64,
}

impl ABTT {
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

    pub fn approx_entries(&self) -> u64 {
        self.entries.load(Ordering::Relaxed)
    }

    #[inline]
    pub fn get(&self, key: u128) -> Option<(u64, i8, u32)> {
        let (h1, tag) = hash_ab_key(key);
        let base = h1 & self.bucket_mask;
        for i in 0..8 {
            let v = self.slots[base + i].load(Ordering::Relaxed);
            if v == 0 {
                return None;
            }
            if (v & TAG_MASK) == tag {
                let (_, bound, val, best_col, _) = decode_ab_slot(v);
                return Some((bound, val, best_col));
            }
        }
        None
    }

    #[inline]
    pub fn store(&self, key: u128, bound: u64, val: i8, best_col: u32, rem: u32) {
        let (h1, tag) = hash_ab_key(key);
        let base = h1 & self.bucket_mask;
        let new_slot = encode_ab_slot(tag, bound, val, best_col, rem);

        let mut replace_i = 0usize;
        let mut min_prio = u32::MAX;

        for i in 0..8 {
            let v = self.slots[base + i].load(Ordering::Relaxed);
            if v == 0 {
                if self.slots[base + i]
                    .compare_exchange(0, new_slot, Ordering::Relaxed, Ordering::Relaxed)
                    .is_ok()
                {
                    self.entries.fetch_add(1, Ordering::Relaxed);
                    return;
                }
                let v2 = self.slots[base + i].load(Ordering::Relaxed);
                if (v2 & TAG_MASK) == tag {
                    self.slots[base + i].store(new_slot, Ordering::Relaxed);
                    return;
                }
                continue;
            }
            let (st, sb, _sv, _sbc, srem) = decode_ab_slot(v);
            if st == tag {
                if sb == BOUND_EXACT && bound != BOUND_EXACT {
                    return;
                }
                self.slots[base + i].store(new_slot, Ordering::Relaxed);
                return;
            }
            let prio = (srem << 1) | if sb == BOUND_EXACT { 1 } else { 0 };
            if prio < min_prio {
                min_prio = prio;
                replace_i = i;
            }
        }
        self.slots[base + replace_i].store(new_slot, Ordering::Relaxed);
    }
}

pub struct FastABWorker {
    w: u32,
    h: u32,
    full: Mask,
    top_row: Mask,
    go_mask: Mask,
    odd_rows_mask: Mask,
    even_rows_mask: Mask,
    col_masks: [Mask; 32],
    prefix_masks: [Mask; 33],
    prefix_sentinel_masks: [Mask; 33],
    bridge_masks: [Mask; 33],
    mir_bit: [Mask; 128],
    center_order: [u32; 32],
    scope_hash: u128,
    scope_cells: u32,
    sent_mask: Mask,
    use_pl_oracles: bool,
    use_frame: bool,
    tt: Arc<ABTT>,
    stop: Arc<AtomicBool>,
    tid: u32,
    pub nodes: u64,
    pub max_nodes: u64,
    pub mu_hits: u64,
    pub nu_hits: u64,
    pub frame_hits: u64,
    pub aborted: bool,
}

impl FastABWorker {
    pub fn new(
        w: u32,
        h: u32,
        use_pl_oracles: bool,
        tt: Arc<ABTT>,
        stop: Arc<AtomicBool>,
        tid: u32,
        max_nodes: u64,
    ) -> Self {
        assert!(
            w <= 32 && w * (h + 1) <= 127,
            "FastABWorker requires w <= 32 and w*(h+1) <= 127 (got {}x{} = {} bits)",
            w,
            h,
            w * (h + 1)
        );
        let stride = h + 1;
        let col_all_bits = (1u128 << stride) - 1;
        let mut col_masks = [0u128; 32];
        let mut prefix_masks = [0u128; 33];
        let mut prefix_sentinel_masks = [0u128; 33];
        for c in 0..w {
            col_masks[c as usize] = column(h, h, c);
            prefix_masks[(c + 1) as usize] = prefix_masks[c as usize] | col_masks[c as usize];
            prefix_sentinel_masks[(c + 1) as usize] =
                prefix_sentinel_masks[c as usize] | (col_all_bits << (c * stride));
        }
        let mut bridge_masks = [0u128; 33];
        for s in 1..w {
            let mut bm = 0u128;
            let lo = s.saturating_sub(3);
            for c in lo..s {
                bm |= col_masks[c as usize];
            }
            bridge_masks[s as usize] = bm;
        }
        let mut mir_bit = [0u128; 128];
        for c in 0..w {
            let mc = w - 1 - c;
            for r in 0..stride {
                let bi = (c * stride + r) as usize;
                let mbi = mc * stride + r;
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
        let mut cols_vec: Vec<u32> = (0..w).collect();
        let center2 = w - 1;
        cols_vec.sort_by_key(|&c| ((2 * c).abs_diff(center2), c));
        let mut center_order = [0u32; 32];
        for (i, &c) in cols_vec.iter().enumerate() {
            center_order[i] = c;
        }
        let full_sent = prefix_sentinel_masks[w as usize];
        Self {
            w,
            h,
            full: rows(h, h, w),
            top_row: r0 << h.saturating_sub(1),
            go_mask: rows(h, h.saturating_sub(2), w),
            odd_rows_mask,
            even_rows_mask,
            col_masks,
            prefix_masks,
            prefix_sentinel_masks,
            bridge_masks,
            mir_bit,
            center_order,
            scope_hash: 0,
            scope_cells: w * h,
            sent_mask: full_sent,
            use_pl_oracles,
            use_frame: use_pl_oracles,
            tt,
            stop,
            tid,
            nodes: 0,
            max_nodes,
            mu_hits: 0,
            nu_hits: 0,
            frame_hits: 0,
            aborted: false,
        }
    }

    /// Entry helper computing initial mirrored masks once.
    #[inline]
    pub fn negamax_entry(
        &mut self,
        cur: Mask,
        opp: Mask,
        next: Mask,
        rem: u32,
        alpha: i8,
        beta: i8,
    ) -> i8 {
        let cur_m = mirror_mask(self.h, self.w, cur);
        let opp_m = mirror_mask(self.h, self.w, opp);
        let next_m = mirror_mask(self.h, self.w, next);
        self.negamax(cur, opp, next, cur_m, opp_m, next_m, rem, alpha, beta)
    }

    /// Ultra-fast Negamax with:
    /// - O(1) incremental mirror masks (ZERO `mirror_mask` loops!)
    /// - Exact `rem <= 2` and `rem == 3` cutoffs
    /// - Single `non_losing` forced-move rollout
    /// - TT-best-move tried BEFORE scoring remaining moves (skips `W-1` `winning()` calls on cut-nodes!)
    /// - Unified single-pass `h >= 4` `C4Lang` PL leaf oracles (`TooLate` + `PairClaimEven`)
    #[allow(clippy::too_many_arguments)]
    pub fn negamax(
        &mut self,
        cur: Mask,
        opp: Mask,
        next: Mask,
        cur_m: Mask,
        opp_m: Mask,
        next_m: Mask,
        rem: u32,
        mut alpha: i8,
        mut beta: i8,
    ) -> i8 {
        if self.aborted {
            return 0;
        }
        self.nodes += 1;
        if self.nodes >= self.max_nodes
            || ((self.nodes & 4095) == 0 && self.stop.load(Ordering::Relaxed))
        {
            self.aborted = true;
            return 0;
        }

        if rem == 0 {
            return 0;
        }
        let possible = next & self.full;
        if possible == 0 {
            return 0;
        }

        // 1. Immediate win for `cur`
        let cur_win = winning(self.h, cur) & self.full;
        if (cur_win & possible) != 0 {
            return 1;
        }
        if rem == 1 {
            return 0; // last move wasn't a win -> draw
        }

        // 2. Forced block against `opp` immediate threats
        let opp_win = winning(self.h, opp) & self.full;
        let forced = opp_win & possible;
        if forced != 0 {
            if (forced & (forced - 1)) != 0 {
                return -1; // double immediate threat -> `cur` loses!
            }
            if rem == 2 {
                // `cur` must play `forced`; `opp` wins on the last move iff `(forced << 1)` is in `opp_win`!
                return if ((forced << 1) & opp_win) != 0 { -1 } else { 0 };
            }
            let mb = self.mir_bit[forced.trailing_zeros() as usize];
            return -self.negamax(
                opp,
                cur | forced,
                after(next, forced),
                opp_m,
                cur_m | mb,
                after(next_m, mb),
                rem - 1,
                -beta,
                -alpha,
            );
        }

        // 3. Filter out suicidal moves (directly below an `opp` winning cell)
        let non_losing = possible & !(opp_win >> 1);
        if non_losing == 0 {
            return -1; // every move hands `opp` an immediate win
        }
        if rem == 2 {
            // `forced == 0` and `cur` has at least one non-losing move -> `opp` cannot win on rem==1!
            return 0;
        }
        // Single non-losing survival move: play directly without TT or move scoring!
        if (non_losing & (non_losing - 1)) == 0 {
            let mb = self.mir_bit[non_losing.trailing_zeros() as usize];
            return -self.negamax(
                opp,
                cur | non_losing,
                after(next, non_losing),
                opp_m,
                cur_m | mb,
                after(next_m, mb),
                rem - 1,
                -beta,
                -alpha,
            );
        }

        // 4. Cheap 6-cycle non-winnable cutoffs
        if alpha >= 0 && !four(self.h, self.full ^ opp) {
            return 0; // `cur` cannot possibly form 4-in-a-row -> score <= 0 <= alpha
        }
        if beta <= 0 && !four(self.h, self.full ^ cur) {
            return 0; // `opp` cannot possibly form 4-in-a-row -> score >= 0 >= beta
        }

        // 5. O(1) Transposition Table lookup (incremental mirror on full board; scope-hashed on Frame sub-boards!)
        let orig_alpha = alpha;
        let orig_beta = beta;
        let (key, mirrored, is_sym) = if self.scope_hash == 0 {
            let k1 = cur.wrapping_add(next);
            let k2 = cur_m.wrapping_add(next_m);
            if k2 < k1 {
                (k2, true, false)
            } else {
                (k1, false, k1 == k2)
            }
        } else {
            ((cur.wrapping_add(next)) ^ self.scope_hash, false, false)
        };

        let mut tt_best_col: u32 = 31;
        if let Some((bound, val, bcol)) = self.tt.get(key) {
            if bcol < self.w {
                tt_best_col = if mirrored { self.w - 1 - bcol } else { bcol };
            }
            match bound {
                BOUND_EXACT => return val,
                BOUND_LOWER => {
                    if val >= beta {
                        return val;
                    }
                    if val > alpha {
                        alpha = val;
                    }
                }
                BOUND_UPPER => {
                    if val <= alpha {
                        return val;
                    }
                    if val < beta {
                        beta = val;
                    }
                }
                _ => {}
            }
            if alpha >= beta {
                return alpha;
            }
        }

        // 6. Unified single-pass sound C4Lang PL Leaf Oracles (`opp` = Defender, `cur` = Attacker!)
        if self.use_pl_oracles && self.h >= 4 && rem <= self.scope_cells.saturating_sub(4) {
            // 6.0. Zero Attacker potential 4-in-a-rows anywhere on the board (sound for BOTH odd & even rem!):
            if alpha >= 0 && !four(self.h, self.full ^ opp) {
                self.nu_hits += 1;
                self.tt.store(key, BOUND_UPPER, 0, 31, rem);
                return 0;
            }
            let (mu_hit, nu_hit) = fast_c4lang_mu_nu_oracle_h4(
                self.h,
                self.full,
                self.top_row,
                self.go_mask,
                &self.col_masks,
                opp,
                cur,
                next,
                opp_win,
                alpha >= 0,
            );
            if mu_hit {
                self.mu_hits += 1;
                self.tt.store(key, BOUND_EXACT, -1, 31, rem);
                return -1;
            }
            if alpha >= 0 && nu_hit {
                self.nu_hits += 1;
                self.tt.store(key, BOUND_UPPER, 0, 31, rem);
                return 0;
            }
            // 6a. Deeper Allis `Victor` Set-Cover fallback (generalized BaseInverse/LowInverse/HighInverse
            // CrossPair across staggered column heights + Aftereven) on deeper even-rem subtrees!
            if rem >= 12 && (rem & 1) == 0 {
                let (v_mu, v_nu) = crate::victor::fast_victor_set_cover_h4(
                    self.h,
                    self.full,
                    self.top_row,
                    self.go_mask,
                    &self.col_masks,
                    opp,
                    cur,
                    next,
                    opp_win,
                    alpha >= 0,
                );
                if v_mu {
                    self.mu_hits += 1;
                    self.tt.store(key, BOUND_EXACT, -1, 31, rem);
                    return -1;
                }
                if alpha >= 0 && v_nu {
                    self.nu_hits += 1;
                    self.tt.store(key, BOUND_UPPER, 0, 31, rem);
                    return 0;
                }
            }
        }

        // 6b. Dynamic Compositional `Frame` Splitting (C4Lang `Frame` rule!):
        // - Defender side (`rem` even >= 10): decouple when NO Attacker line crosses cut `s`.
        // - Attacker side (`beta > 0`, `rem >= 10`, odd OR even!): decouple when NO Opponent line
        //   crosses cut `s` and one half `E` has even remaining squares where `cur` holds as Second!
        if self.use_frame && rem >= 10 {
            if (rem & 1) == 0 {
                if let Some(fval) = self.try_frame_split(cur, opp, next, rem, alpha) {
                    if self.aborted {
                        return 0;
                    }
                    self.frame_hits += 1;
                    if fval == -1 {
                        self.tt.store(key, BOUND_EXACT, -1, 31, rem);
                        return -1;
                    }
                    if alpha >= 0 && fval == 0 {
                        self.tt.store(key, BOUND_UPPER, 0, 31, rem);
                        return 0;
                    }
                }
                if self.aborted {
                    return 0;
                }
            }
            if beta > 0 && rem >= 14 && self.try_frame_split_win(cur, opp, next, rem) {
                if self.aborted {
                    return 0;
                }
                self.frame_hits += 1;
                self.tt.store(key, BOUND_EXACT, 1, 31, rem);
                return 1;
            }
            if self.aborted {
                return 0;
            }
        }

        let mut best_val: i8 = -1;
        let mut best_c: u32 = 31;

        // 7. Try `tt_best_col` FIRST before calling `winning()` on any other column!
        let mut tried_tt = 31u32;
        if tt_best_col < self.w {
            let b = non_losing & self.col_masks[tt_best_col as usize];
            if b != 0 {
                tried_tt = tt_best_col;
                best_c = tt_best_col;
                let mb = self.mir_bit[b.trailing_zeros() as usize];
                let sc = -self.negamax(
                    opp,
                    cur | b,
                    after(next, b),
                    opp_m,
                    cur_m | mb,
                    after(next_m, mb),
                    rem - 1,
                    -beta,
                    -alpha,
                );
                if self.aborted {
                    return 0;
                }
                best_val = sc;
                if best_val > alpha {
                    alpha = best_val;
                }
                if alpha >= beta {
                    let store_bound = if best_val == 1 || best_val == -1 {
                        BOUND_EXACT
                    } else if best_val >= orig_beta {
                        BOUND_LOWER
                    } else {
                        BOUND_EXACT
                    };
                    let store_col = if mirrored { self.w - 1 - best_c } else { best_c };
                    self.tt.store(key, store_bound, best_val, store_col, rem);
                    return best_val;
                }
            }
        }

        // 8. Score remaining moves + immediate double-threat / stacked-threat win-in-3 + exact `rem == 3` cutoff!
        let empty = self.full ^ (cur | opp);
        let pref_rows = if cur.count_ones() == opp.count_ones() {
            self.odd_rows_mask
        } else {
            self.even_rows_mask
        };
        let half_w = (self.w + 1) / 2;
        let ply = self.scope_cells.saturating_sub(rem);
        let is_and_node = beta <= 0; // trying to refute ALL children (vs OR-node needing ONE winning child)
        let mut moves = [(0i32, 0u32, 0u128); 32];
        let mut nm = 0usize;
        for idx in 0..self.w as usize {
            let c = self.center_order[idx];
            if c == tried_tt || (is_sym && c >= half_w) {
                continue;
            }
            let b = non_losing & self.col_masks[c as usize];
            if b != 0 {
                let nc = cur | b;
                let live_empty = empty ^ b;
                let nw = winning(self.h, nc) & live_empty;
                let nx_a = after(next, b) & self.full;
                let imm_threats = nw & nx_a;
                if rem >= 3
                    && ((imm_threats & imm_threats.wrapping_sub(1)) != 0
                        || ((imm_threats << 1) & nw) != 0
                        || (nx_a & !(nw >> 1)) == 0)
                {
                    // Sound win-in-3: `forced == 0` and `b` is non-losing, so `opp` has no immediate win on `nx_a`.
                    // `cur` wins if `cur` has >= 2 immediate threats, a vertical stacked threat (`t` & `t<<1`),
                    // OR zugzwang (every legal `opp` reply in `nx_a` is directly below a `cur` winning cell in `nw`)!
                    let store_col = if mirrored { self.w - 1 - c } else { c };
                    self.tt.store(key, BOUND_EXACT, 1, store_col, rem);
                    return 1;
                }
                let total_th = nw.count_ones() as i32;
                let parity_th = (nw & pref_rows).count_ones() as i32;
                // Keep OR-node top plies (`ply <= 2`) deterministic so helper threads stay on winning center moves!
                let jitter = if self.tid == 0 || (!is_and_node && ply <= 2) {
                    0
                } else {
                    (((key as u32) ^ (c.wrapping_mul(2654435761)) ^ (self.tid << 5)) & 1) as i32
                };
                let score = -(total_th + 2 * parity_th) * 2 + jitter;
                moves[nm] = (score, c, b);
                nm += 1;
            }
        }

        // Exact `rem == 3` cutoff: no move creates a double/stacked threat, so `cur` CANNOT win (`score <= 0`)!
        if rem == 3 && alpha >= 0 {
            self.tt.store(key, BOUND_UPPER, 0, 31, rem);
            return 0;
        }

        // Small insertion sort (nm <= 16)
        for i in 1..nm {
            let cur_item = moves[i];
            let mut j = i;
            while j > 0 && moves[j - 1].0 > cur_item.0 {
                moves[j] = moves[j - 1];
                j -= 1;
            }
            moves[j] = cur_item;
        }

        if best_c == 31 && nm > 0 {
            best_c = moves[0].1;
        }

        // AND-node-only cooperative multi-core fan-out (`beta <= 0`, `ply <= 8`):
        // - At AND-nodes (opponent to move, ALL children must be refuted), fan threads across distinct children.
        // - At OR-nodes (prover to move, ONLY ONE child needs to win), keep threads focused on the best move
        //   instead of wasting 15/16 cores proving losing opening moves!
        let rot = if self.tid == 0 || nm <= 1 || !is_and_node || ply > 8 {
            0usize
        } else {
            ((self.tid as usize).wrapping_add((ply as usize).wrapping_mul(3))) % nm
        };

        for step in 0..nm {
            if ply <= 10 && step > 0 {
                if let Some((bound, val, _)) = self.tt.get(key) {
                    if bound == BOUND_EXACT
                        || (bound == BOUND_LOWER && val >= beta)
                        || (bound == BOUND_UPPER && val <= alpha)
                    {
                        return val;
                    }
                }
            }
            let i = (step + rot) % nm;
            let (_, c, b) = moves[i];
            let mb = self.mir_bit[b.trailing_zeros() as usize];
            let sc = -self.negamax(
                opp,
                cur | b,
                after(next, b),
                opp_m,
                cur_m | mb,
                after(next_m, mb),
                rem - 1,
                -beta,
                -alpha,
            );
            if self.aborted {
                return 0;
            }
            if sc > best_val {
                best_val = sc;
                best_c = c;
            }
            if best_val > alpha {
                alpha = best_val;
            }
            if alpha >= beta {
                break;
            }
        }

        let store_bound = if best_val == 1 && best_val >= orig_beta {
            BOUND_EXACT
        } else if best_val == -1 && best_val <= orig_alpha {
            BOUND_EXACT
        } else if best_val <= orig_alpha {
            BOUND_UPPER
        } else if best_val >= orig_beta {
            BOUND_LOWER
        } else {
            BOUND_EXACT
        };
        let store_col = if mirrored { self.w - 1 - best_c } else { best_c };
        self.tt.store(key, store_bound, best_val, store_col, rem);
        best_val
    }

    #[inline]
    #[allow(clippy::too_many_arguments)]
    fn eval_subgame(
        &mut self,
        sub_full: Mask,
        sub_sent: Mask,
        cur: Mask,
        opp: Mask,
        next: Mask,
        sub_rem: u32,
        a: i8,
        b: i8,
    ) -> i8 {
        let saved_full = self.full;
        let saved_top = self.top_row;
        let saved_go = self.go_mask;
        let saved_hash = self.scope_hash;
        let saved_cells = self.scope_cells;
        let saved_sent = self.sent_mask;

        self.full = sub_full;
        self.top_row = saved_top & sub_full;
        self.go_mask = saved_go & sub_full;
        self.scope_hash = sub_full.wrapping_mul(0x9E37_79B9_7F4A_7C15_D6E8_FEB8_6659_FD93) | 1;
        self.scope_cells = sub_full.count_ones();
        self.sent_mask = sub_sent;

        let sc = self.negamax(
            cur & sub_full,
            opp & sub_full,
            next & sub_sent,
            0,
            0,
            0,
            sub_rem,
            a,
            b,
        );

        self.full = saved_full;
        self.top_row = saved_top;
        self.go_mask = saved_go;
        self.scope_hash = saved_hash;
        self.scope_cells = saved_cells;
        self.sent_mask = saved_sent;
        sc
    }

    /// Sound Dynamic `Frame` Decomposition (`C4Lang` `Frame` rule):
    /// Splits `self.full` into left (`0..s`) and right (`s..w`) when:
    /// 1) NO potential 4-in-a-row of Attacker (`cur`) crosses cut `s` (`(cross & bridge_masks[s]) == 0`), AND
    /// 2) Both halves have even empty counts `rem_l >= 2`, `rem_r >= 2` (so Defender maintains turn parity independently on each half!).
    /// Returns `Some(-1)` if Defender (`opp`) wins one half and draws/wins the other;
    /// returns `Some(0)` if `alpha >= 0` and Defender draws both halves.
    fn try_frame_split(
        &mut self,
        cur: Mask,
        opp: Mask,
        next: Mask,
        rem: u32,
        alpha: i8,
    ) -> Option<i8> {
        let empty = self.full ^ (cur | opp);
        let att_pot = self.full ^ opp;
        let cross = lines_in(self.h + 1, att_pot)
            | lines_in(self.h + 2, att_pot)
            | lines_in(self.h, att_pot);

        let mut best_s = 0u32;
        let mut best_max = u32::MAX;
        let mut best_l_full = 0u128;
        let mut best_l_sent = 0u128;
        let mut best_rem_l = 0u32;

        for s in 1..self.w {
            if (cross & self.bridge_masks[s as usize]) != 0 {
                continue;
            }
            let mask_l = self.full & self.prefix_masks[s as usize];
            let mask_r = self.full ^ mask_l;
            if mask_l == 0 || mask_r == 0 {
                continue;
            }
            let rem_l = (empty & mask_l).count_ones();
            let rem_r = rem - rem_l;
            if rem_l < 2 || rem_r < 2 || (rem_l & 1) != 0 {
                continue;
            }
            let m = rem_l.max(rem_r);
            if m < best_max {
                best_max = m;
                best_s = s;
                best_l_full = mask_l;
                best_l_sent = self.sent_mask & self.prefix_sentinel_masks[s as usize];
                best_rem_l = rem_l;
            }
        }
        if best_s == 0 {
            return None;
        }
        let r_full = self.full ^ best_l_full;
        let r_sent = self.sent_mask ^ best_l_sent;
        let rem_r = rem - best_rem_l;

        let ((sm_f, sm_s, sm_rem), (bg_f, bg_s, bg_rem)) = if best_rem_l <= rem_r {
            ((best_l_full, best_l_sent, best_rem_l), (r_full, r_sent, rem_r))
        } else {
            ((r_full, r_sent, rem_r), (best_l_full, best_l_sent, best_rem_l))
        };

        let sc_sm = self.eval_subgame(sm_f, sm_s, cur, opp, next, sm_rem, -1, 1);
        if self.aborted || sc_sm > 0 {
            return None;
        }
        if sc_sm == -1 {
            // Defender already wins smaller half -> only needs Draw (<= 0) on larger half!
            let sc_bg = self.eval_subgame(bg_f, bg_s, cur, opp, next, bg_rem, 0, 1);
            if !self.aborted && sc_bg <= 0 {
                return Some(-1);
            }
            return None;
        }
        // `sc_sm == 0` (Defender draws smaller half)
        if alpha >= 0 {
            let sc_bg = self.eval_subgame(bg_f, bg_s, cur, opp, next, bg_rem, 0, 1);
            if !self.aborted && sc_bg <= 0 {
                return Some(0);
            }
        } else {
            let sc_bg = self.eval_subgame(bg_f, bg_s, cur, opp, next, bg_rem, -1, 0);
            if !self.aborted && sc_bg == -1 {
                return Some(-1);
            }
        }
        None
    }

    /// Sound Attacker-Side `Frame` Decomposition (`beta > 0`, works for BOTH odd and even `rem`!):
    /// If NO potential 4-in-a-row of Opponent (`opp`) crosses cut `s`, and one half `E` has EVEN
    /// remaining squares (`rem_e >= 2`) where `cur` draws/wins as Second (`eval_subgame(E, opp, cur) <= 0`),
    /// AND `cur` wins the other half `W` as First (`eval_subgame(W, cur, opp) == +1`), then `cur` wins!
    fn try_frame_split_win(
        &mut self,
        cur: Mask,
        opp: Mask,
        next: Mask,
        rem: u32,
    ) -> bool {
        let empty = self.full ^ (cur | opp);
        let opp_pot = self.full ^ cur;
        let cross = lines_in(self.h + 1, opp_pot)
            | lines_in(self.h + 2, opp_pot)
            | lines_in(self.h, opp_pot);

        let mut best_s = 0u32;
        let mut best_max = u32::MAX;
        let mut best_l_full = 0u128;
        let mut best_l_sent = 0u128;
        let mut best_rem_l = 0u32;

        for s in 1..self.w {
            if (cross & self.bridge_masks[s as usize]) != 0 {
                continue;
            }
            let mask_l = self.full & self.prefix_masks[s as usize];
            let mask_r = self.full ^ mask_l;
            if mask_l == 0 || mask_r == 0 {
                continue;
            }
            let rem_l = (empty & mask_l).count_ones();
            let rem_r = rem - rem_l;
            if rem_l < 2 || rem_r < 2 {
                continue;
            }
            // At least one side must have EVEN remaining cells to serve as the Second-player parity absorber `E`!
            if (rem_l & 1) != 0 && (rem_r & 1) != 0 {
                continue;
            }
            let m = rem_l.max(rem_r);
            if m < best_max {
                best_max = m;
                best_s = s;
                best_l_full = mask_l;
                best_l_sent = self.sent_mask & self.prefix_sentinel_masks[s as usize];
                best_rem_l = rem_l;
            }
        }
        if best_s == 0 {
            return false;
        }
        let r_full = self.full ^ best_l_full;
        let r_sent = self.sent_mask ^ best_l_sent;
        let rem_r = rem - best_rem_l;

        // Try `(E = L, W = R)` if `rem_l` is even
        if (best_rem_l & 1) == 0 {
            // Can `opp` win `L` moving first? If `<= 0`, `cur` absorbs `L` as Second!
            let sc_e = self.eval_subgame(best_l_full, best_l_sent, opp, cur, next, best_rem_l, 0, 1);
            if self.aborted {
                return false;
            }
            if sc_e <= 0 {
                let sc_w = self.eval_subgame(r_full, r_sent, cur, opp, next, rem_r, 0, 1);
                if !self.aborted && sc_w == 1 {
                    return true;
                }
            }
        }
        // Try `(E = R, W = L)` if `rem_r` is even
        if (rem_r & 1) == 0 && !self.aborted {
            let sc_e = self.eval_subgame(r_full, r_sent, opp, cur, next, rem_r, 0, 1);
            if self.aborted {
                return false;
            }
            if sc_e <= 0 {
                let sc_w = self.eval_subgame(best_l_full, best_l_sent, cur, opp, next, best_rem_l, 0, 1);
                if !self.aborted && sc_w == 1 {
                    return true;
                }
            }
        }
        false
    }
}

/// Run Lazy-SMP Zero-Window Alpha-Beta to test a specific goal:
/// - `mode = "first"`: tests `FirstWins` (`score(root) >= +1`, window `[0, 1]`)
/// - `mode = "second"`: tests `SecondWins` (`score(root) <= -1`, window `[-1, 0]`)
/// - `mode = "exact"`: tests exact 3-way outcome (`[-1, 1]`)
pub fn solve_ab_parallel(
    w: u32,
    h: u32,
    mode: &str,
    use_pl: bool,
    tt_bits: u32,
    threads: u32,
    max_nodes_per_thread: u64,
    verbose: bool,
) -> (Option<i8>, u64, u64, u64, u64, Arc<ABTT>, f64) {
    let n_threads = if threads == 0 {
        std::thread::available_parallelism().map(|n| n.get() as u32).unwrap_or(4)
    } else {
        threads
    };
    let (alpha0, beta0) = match mode {
        "first" => (0i8, 1i8),   // returns 1 iff FirstWins, 0 otherwise
        "second" => (-1i8, 0i8), // returns -1 iff SecondWins, 0 otherwise
        "exact" => (-1i8, 1i8),
        other => {
            eprintln!("Unknown ab mode '{}'; use first|second|exact", other);
            std::process::exit(1);
        }
    };
    let next0 = bottom(h, w);
    let rem0 = w * h;
    let tt = Arc::new(ABTT::new(tt_bits));
    let stop = Arc::new(AtomicBool::new(false));
    let workers_done = Arc::new(AtomicBool::new(false));
    let tot_nodes = Arc::new(AtomicU64::new(0));
    let tot_mu = Arc::new(AtomicU64::new(0));
    let tot_nu = Arc::new(AtomicU64::new(0));
    let tot_frame = Arc::new(AtomicU64::new(0));
    let answer = Arc::new(AtomicU64::new(0)); // 0=none, 1=-1, 2=0, 3=+1
    let t0 = Instant::now();

    std::thread::scope(|sc| {
        if verbose {
            let tt_hb = Arc::clone(&tt);
            let done_hb = Arc::clone(&workers_done);
            sc.spawn(move || {
                let mut secs = 0u64;
                while !done_hb.load(Ordering::Relaxed) {
                    std::thread::sleep(std::time::Duration::from_secs(1));
                    secs += 1;
                    if secs % 15 == 0 && !done_hb.load(Ordering::Relaxed) {
                        let dt = t0.elapsed().as_secs_f64();
                        let used = tt_hb.approx_entries();
                        println!(
                            "  [ab hb {:>5.0}s] {}x{} {}: tt_used={} ({:.2}M slots)",
                            dt,
                            w,
                            h,
                            mode,
                            used,
                            used as f64 / 1e6
                        );
                    }
                }
            });
        }

        std::thread::scope(|wsc| {
            for tid in 0..n_threads {
                let tt_c = Arc::clone(&tt);
                let stop_c = Arc::clone(&stop);
                let tn = Arc::clone(&tot_nodes);
                let tmu = Arc::clone(&tot_mu);
                let tnu = Arc::clone(&tot_nu);
                let tfr = Arc::clone(&tot_frame);
                let ans = Arc::clone(&answer);
                wsc.spawn(move || {
                    let mut worker = FastABWorker::new(
                        w,
                        h,
                        use_pl,
                        tt_c,
                        stop_c.clone(),
                        tid,
                        max_nodes_per_thread,
                    );
                    let v = worker.negamax_entry(0, 0, next0, rem0, alpha0, beta0);
                    if !worker.aborted {
                        let enc = (v + 2) as u64; // 1, 2, 3
                        ans.compare_exchange(0, enc, Ordering::Relaxed, Ordering::Relaxed).ok();
                        stop_c.store(true, Ordering::Relaxed);
                    }
                    tn.fetch_add(worker.nodes, Ordering::Relaxed);
                    tmu.fetch_add(worker.mu_hits, Ordering::Relaxed);
                    tnu.fetch_add(worker.nu_hits, Ordering::Relaxed);
                    tfr.fetch_add(worker.frame_hits, Ordering::Relaxed);
                });
            }
        });
        workers_done.store(true, Ordering::Relaxed);
    });

    let dt = t0.elapsed().as_secs_f64();
    let enc = answer.load(Ordering::Relaxed);
    let res = if enc == 0 { None } else { Some(enc as i8 - 2) };
    (
        res,
        tot_nodes.load(Ordering::Relaxed),
        tot_mu.load(Ordering::Relaxed),
        tot_nu.load(Ordering::Relaxed),
        tot_frame.load(Ordering::Relaxed),
        tt,
        dt,
    )
}

/// Controlled A/B benchmark: Plain Alpha-Beta vs PL-Guided Alpha-Beta (+Frame) on `7x4`, `6x5`, `8x4`, `9x4`, `7x6`!
pub fn run_ab_bench() {
    let threads = std::thread::available_parallelism().map(|n| n.get() as u32).unwrap_or(4);
    println!("=== PL-GUIDED LAZY-SMP ALPHA-BETA BENCHMARK ({} threads, 8B ABTT) ===", threads);
    let cases: &[(u32, u32, &str, u32, u64, &str)] = &[
        (7, 4, "exact", 24, 20_000_000, "7x4  ExactDraw  [slean 507]"),
        (6, 5, "exact", 24, 20_000_000, "6x5  ExactDraw  [slean 314]"),
        (8, 4, "second", 25, 40_000_000, "8x4  SecondWins [slean 348]"),
        (9, 4, "second", 25, 40_000_000, "9x4  SecondWins [slean 1.5k]"),
        (7, 6, "first", 25, 40_000_000, "7x6  FirstWins  [slean 2.6k]"),
    ];
    for &(w, h, mode, tt_bits, budget, label) in cases {
        for &(use_pl, tag) in &[(false, "NoPL"), (true, "+C4PL")] {
            let (res, nodes, mu, nu, fr, tt, dt) =
                solve_ab_parallel(w, h, mode, use_pl, tt_bits, threads, budget, false);
            let st = match (mode, res) {
                ("first", Some(1)) => "FIRST_WINS!",
                ("first", Some(_)) => "NOT_FIRST",
                ("second", Some(-1)) => "SECOND_WINS!",
                ("second", Some(_)) => "NOT_SECOND",
                ("exact", Some(1)) => "EXACT_FIRST",
                ("exact", Some(0)) => "EXACT_DRAW!",
                ("exact", Some(-1)) => "EXACT_SECOND",
                (_, None) => "BUDGET",
                _ => "DONE",
            };
            println!(
                "{:28} [{:5}] | {:12} | nodes={:<10} ({:5.2}M n/s) | tt={:<8} | mu={:<7} nu={:<7} fr={:<6} | {:6.2}s",
                label,
                tag,
                st,
                nodes,
                nodes as f64 / (dt * 1e6 + 1e-9),
                tt.approx_entries(),
                mu,
                nu,
                fr,
                dt
            );
        }
    }
}

/// Extract & typecheck a `C4Lang` `DagTree` proof directly from a solved `ABTT` (with on-demand
/// re-verification via `FastABWorker` if a cache entry was evicted).
pub fn extract_ab_dag(
    w: u32,
    h: u32,
    tt: Arc<ABTT>,
    first_wins: bool,
) -> (Option<u32>, DagTree, usize) {
    let full = rows(h, h, w);
    let next0 = bottom(h, w);
    let rem0 = w * h;
    let stop = Arc::new(AtomicBool::new(false));
    let mut worker = FastABWorker::new(w, h, true, Arc::clone(&tt), stop, 0, 50_000_000);

    let cfg = PlanConfig {
        try_steady: true,
        try_safe_pairs: true,
        try_pair_switch: true,
        try_duel_groups: false,
        try_handoff_exchange: false,
        max_duel_cols: 0,
        duel_cfg: DuelSolveConfig::default(),
    };

    // Helper: pick the MOST COMPACT winning reply `d` for `def` to move at `(def_m, att_m, next)`.
    // Priority:
    //  0) immediate 4-in-a-row win (`four`)
    //  1) `TooLate` static leaf (0 table entries!)
    //  2) `synthesize_plan` leaf (0 table entries!)
    //  3) already in `visited` or mirror already in `visited` (0 new table entries!)
    //  4) `tt_best_col` / fallback verified winning move
    let pick_win_move = |wk: &mut FastABWorker,
                         visited: &HashSet<(Mask, Mask)>,
                         def_m: Mask,
                         att_m: Mask,
                         next: Mask|
     -> (u32, Option<C4Expr>) {
        let play = next & full;
        let dw = winning(h, def_m) & play;
        if dw != 0 {
            return (dw.trailing_zeros() / (h + 1), Some(C4Expr::StaticThreat(StaticTag::TooLate)));
        }
        let aw = winning(h, att_m) & play;
        if aw != 0 {
            let c = aw.trailing_zeros() / (h + 1);
            let m = landing(h, next, c);
            let def2 = def_m | m;
            let nx2 = after(next, m);
            let g2 = Goal {
                w,
                h,
                mine0: def2,
                opp0: att_m,
                next0: nx2,
                footprint: all_cols(w),
                threats: ThreatMask::all(w, h),
                tempo: TempoKind::ZERO,
                kappa: Polarity::Mu,
            };
            if typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &g2) {
                return (c, Some(C4Expr::StaticThreat(StaticTag::TooLate)));
            }
            if let Some(plan) = synthesize_plan(&g2, cfg) {
                if typecheck(&plan, &g2) {
                    return (c, Some(plan));
                }
            }
            return (c, None);
        }
        let k1 = def_m.wrapping_add(next);
        let k2 = mirror_mask(h, w, def_m).wrapping_add(mirror_mask(h, w, next));
        let mirrored = k2 < k1;
        let key = if mirrored { k2 } else { k1 };
        let mut order: Vec<u32> = Vec::with_capacity(w as usize);
        if let Some((_b, _v, bcol)) = wk.tt.get(key) {
            if bcol < w {
                let c = if mirrored { w - 1 - bcol } else { bcol };
                if (next & column(h, h, c)) != 0 {
                    order.push(c);
                }
            }
        }
        for c in 0..w {
            if !order.contains(&c) && (next & column(h, h, c)) != 0 {
                order.push(c);
            }
        }
        // Pass 1: instant `TooLate` / `synthesize_plan` / `visited` reuse (0 new DAG entries!)
        let mut reuse_cand: Option<u32> = None;
        for &c in &order {
            let m = landing(h, next, c);
            let def2 = def_m | m;
            let nx2 = after(next, m);
            let g2 = Goal {
                w,
                h,
                mine0: def2,
                opp0: att_m,
                next0: nx2,
                footprint: all_cols(w),
                threats: ThreatMask::all(w, h),
                tempo: TempoKind::ZERO,
                kappa: Polarity::Mu,
            };
            if typecheck(&C4Expr::StaticThreat(StaticTag::TooLate), &g2) {
                return (c, Some(C4Expr::StaticThreat(StaticTag::TooLate)));
            }
            if let Some(plan) = synthesize_plan(&g2, cfg) {
                if typecheck(&plan, &g2) {
                    return (c, Some(plan));
                }
            }
            if reuse_cand.is_none() {
                let mdef2 = mirror_mask(h, w, def2);
                let matt1 = mirror_mask(h, w, att_m);
                if visited.contains(&(def2, att_m)) || visited.contains(&(mdef2, matt1)) {
                    reuse_cand = Some(c);
                }
            }
        }
        if let Some(c) = reuse_cand {
            return (c, None);
        }
        // Pass 2: verified winning move via TT / negamax
        let rem_cur = (full ^ (def_m | att_m)).count_ones();
        for c in order {
            let m = landing(h, next, c);
            let nx2 = after(next, m);
            let sc = -wk.negamax_entry(att_m, def_m | m, nx2, rem_cur - 1, -1, 0);
            if sc == 1 {
                return (c, None);
            }
        }
        panic!("extract_ab_dag: no winning reply found at def={:#x} att={:#x}", def_m, att_m);
    };

    let mut visited: HashSet<(Mask, Mask)> = HashSet::new();
    let (open_opt, root_m, root_o, root_nx) = if first_wins {
        let (c0, _) = pick_win_move(&mut worker, &visited, 0, 0, next0);
        let b0 = landing(h, next0, c0);
        (Some(c0), b0, 0u128, after(next0, b0))
    } else {
        (None, 0u128, 0u128, next0)
    };

    let mut raw_entries: Vec<(Mask, Mask, Mask, Vec<(u32, DagReply)>)> = Vec::new();
    let mut stack = vec![(root_m, root_o, root_nx)];

    while let Some((def_m, att_m, next)) = stack.pop() {
        if !visited.insert((def_m, att_m)) {
            continue;
        }
        let mut replies = Vec::new();
        let def_wins = winning(h, def_m) & full;
        for c in 0..w {
            let m = landing(h, next, c);
            if m == 0 {
                continue;
            }
            let att1 = att_m | m;
            let nx1 = after(next, m);
            assert!(!four(h, att1), "attacker won in extracted AB proof!");
            if (def_wins & nx1) != 0 {
                continue;
            }
            let (d, direct_expr) = pick_win_move(&mut worker, &visited, def_m, att1, nx1);
            if let Some(expr) = direct_expr {
                replies.push((c, DagReply::ToExpr(d, Box::new(expr))));
                continue;
            }
            let md = landing(h, nx1, d);
            let def2 = def_m | md;
            let nx2 = after(nx1, md);
            // Reuse visited table entry or mirrored entry
            let mdef2 = mirror_mask(h, w, def2);
            let matt1 = mirror_mask(h, w, att1);
            let (cm, co, is_mir) = if (mdef2, matt1) < (def2, att1) {
                (mdef2, matt1, true)
            } else {
                (def2, att1, false)
            };
            if visited.contains(&(def2, att1)) {
                replies.push((c, DagReply::ToTable(d)));
            } else if is_mir && visited.contains(&(cm, co)) {
                replies.push((c, DagReply::ToMirror(d)));
            } else if is_mir {
                let mnx2 = mirror_mask(h, w, nx2);
                replies.push((c, DagReply::ToMirror(d)));
                stack.push((cm, co, mnx2));
            } else {
                replies.push((c, DagReply::ToTable(d)));
                stack.push((def2, att1, nx2));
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
        w,
        h,
        mine0: root_m,
        opp0: root_o,
        next0: root_nx,
        footprint: all_cols(w),
        threats: ThreatMask::all(w, h),
        tempo: TempoKind::ZERO,
        kappa: Polarity::Mu,
    };
    assert!(
        typecheck(&C4Expr::Dag(tree.clone()), &root_goal),
        "extracted AB DagTree failed C4Lang typecheck!"
    );
    let _ = rem0;
    (open_opt, tree, n)
}

/// CLI entrypoint for attacking any finite `W x H` frontier board with PL-Guided Lazy-SMP Alpha-Beta.
pub fn run_ab_frontier(
    w: u32,
    h: u32,
    mode: &str,
    tt_bits: u32,
    threads: u32,
    budget_per_thread: u64,
    out_lean: Option<&str>,
) {
    let tt_mb = ((1usize << tt_bits) * 8) as f64 / (1024.0 * 1024.0);
    println!(
        "=== AB-FRONTIER: {}x{} mode={} | {} cells ({}b/127b) | TT={:.0} MB (2^{}) | threads={} | budget/t={} ===",
        w,
        h,
        mode,
        w * h,
        w * (h + 1),
        tt_mb,
        tt_bits,
        threads,
        budget_per_thread
    );
    let (res, nodes, mu, nu, fr, tt, dt) =
        solve_ab_parallel(w, h, mode, true, tt_bits, threads, budget_per_thread, true);
    let st = match (mode, res) {
        ("first", Some(1)) => "PROVED FirstWins!!",
        ("first", Some(_)) => "DISPROVED FirstWins (Draw/Second)",
        ("second", Some(-1)) => "PROVED SecondWins!!",
        ("second", Some(_)) => "DISPROVED SecondWins (First/Draw)",
        ("exact", Some(1)) => "EXACT FirstWins!!",
        ("exact", Some(0)) => "EXACT Draw!!",
        ("exact", Some(-1)) => "EXACT SecondWins!!",
        _ => "BUDGET",
    };
    println!(
        "RESULT {}x{} {}: {} | nodes={} ({:.2}M n/s) | tt={} | mu={} nu={} fr={} | {:.2}s",
        w,
        h,
        mode,
        st,
        nodes,
        nodes as f64 / (dt * 1e6 + 1e-9),
        tt.approx_entries(),
        mu,
        nu,
        fr,
        dt
    );
    if let Some(path) = out_lean {
        let win_side = match (mode, res) {
            ("first", Some(1)) | ("exact", Some(1)) => Some(true),
            ("second", Some(-1)) | ("exact", Some(-1)) => Some(false),
            _ => None,
        };
        if let Some(first_wins) = win_side {
            println!("Extracting & C4Lang-typechecking Lean 4 DagTree proof...");
            let (open_opt, tree, n_dag) = extract_ab_dag(w, h, tt, first_wins);
            println!("TYPECHECKED C4Lang DagTree: {} entries (open={:?})!", n_dag, open_opt);
            let ns = format!("LeanC4PL.Exports.B{}x{}_{}", w, h, mode);
            let thm = format!("board_{}x{}_{}", w, h, mode);
            let src = c4pl_export::emit_dag_board_proof(
                &ns, &thm, w, h, open_opt, Polarity::Mu, &tree, 32,
            );
            std::fs::write(path, src).expect("failed writing Lean 4 proof");
            println!("Wrote Lean 4 proof -> {}", path);
        }
    }
}

/// Finite-Board PL Gap Miner (`ab-gap-mine w h samples budget_per_pos`):
/// Generates realistic center-biased midgame positions (`rem in [10..20]`) on any board `(w, h)`
/// (including open frontier boards like `10x4`, `14x4`, `10x8`, `12x6`, `7x6`), tests our current
/// `C4Lang + Victor + Two-Sided Frame` PL stack, solves missed positions with `FastABWorker`,
/// and ranks the EXACT missing finite PL abstractions by nodes burned!
pub fn run_ab_gap_mine(w: u32, h: u32, n_samples: usize, per_pos_budget: u64) {
    let t0 = Instant::now();
    let full = rows(h, h, w);
    let tt = Arc::new(ABTT::new(22));
    let stop = Arc::new(AtomicBool::new(false));
    let mut wk = FastABWorker::new(w, h, true, tt, stop, 0, per_pos_budget * (n_samples as u64 + 10));
    let top_row = wk.top_row;
    let go_mask = wk.go_mask;
    let col_masks = wk.col_masks;
    let bridge_masks = wk.bridge_masks;

    let mut seed: u64 = 0xC491_F17E_6A90_0001 ^ ((w as u64) << 16) ^ (h as u64);
    let mut next_u64 = || -> u64 {
        seed ^= seed << 13;
        seed ^= seed >> 7;
        seed ^= seed << 17;
        seed
    };

    let mut tested = 0usize;
    let mut settled_pl_direct = 0usize;
    let mut solved_exact = 0usize;
    let mut budget_out = 0usize;

    let mut def_holds_missed = 0usize;
    let mut def_wins_missed = 0usize;
    let mut att_wins_missed = 0usize;

    let mut miss_odd_rem = 0usize;
    let mut miss_odd_rem_nodes = 0u64;
    let mut miss_even_k_odd_gt8 = 0usize;
    let mut miss_even_surv_v = 0usize;
    let mut miss_even_surv_1 = 0usize;
    let mut miss_even_surv_2 = 0usize;
    let mut miss_even_surv_3p = 0usize;
    let mut miss_even_nodes = 0u64;
    let mut miss_frame_near_1 = 0usize;
    let mut miss_frame_near_1_nodes = 0u64;

    let mut heaviest_nodes = 0u64;
    let mut heaviest_desc = String::new();

    let total_cells = w * h;
    let target_rem_lo = 10u32.min(total_cells.saturating_sub(6));
    let target_rem_hi = 18u32.min(total_cells.saturating_sub(4)).max(target_rem_lo);

    let mut attempts = 0usize;
    while tested < n_samples && attempts < n_samples * 25 {
        attempts += 1;
        let mut cur = 0u128;
        let mut opp = 0u128;
        let mut nx = bottom(h, w);
        let rem_target = target_rem_lo + (next_u64() as u32 % (target_rem_hi - target_rem_lo + 1));
        let plies = total_cells - rem_target;
        let mut ok = true;
        for _ in 0..plies {
            let mut legal = [0u32; 32];
            let mut weights = [0u32; 32];
            let mut nl = 0usize;
            let mut wsum = 0u32;
            for c in 0..w {
                let b = landing(h, nx, c);
                if b != 0 && !four(h, cur | b) {
                    let dist = (2 * c).abs_diff(w - 1);
                    let wt = (w + 2).saturating_sub(dist).max(1);
                    legal[nl] = c;
                    weights[nl] = wt;
                    wsum += wt;
                    nl += 1;
                }
            }
            if nl == 0 {
                ok = false;
                break;
            }
            let mut pick = (next_u64() as u32) % wsum;
            let mut chosen = legal[0];
            for i in 0..nl {
                if pick < weights[i] {
                    chosen = legal[i];
                    break;
                }
                pick -= weights[i];
            }
            let m = landing(h, nx, chosen);
            nx = after(nx, m);
            let nc = cur | m;
            cur = opp;
            opp = nc;
        }
        if !ok {
            continue;
        }
        // Skip trivial immediate win-in-1 for `cur`
        if (winning(h, cur) & nx & full) != 0 {
            continue;
        }
        tested += 1;
        let rem = (full ^ (cur | opp)).count_ones();
        let opp_win = winning(h, opp) & full;

        // 1. Check direct PL leaf oracles (`mu`/`nu`/`victor`)
        let (mu, nu) = fast_c4lang_mu_nu_oracle_h4(h, full, top_row, go_mask, &col_masks, opp, cur, nx, opp_win, true);
        let (vmu, vnu) = if !mu && !nu && (rem & 1) == 0 {
            crate::victor::fast_victor_set_cover_h4(h, full, top_row, go_mask, &col_masks, opp, cur, nx, opp_win, true)
        } else {
            (false, false)
        };
        if mu || nu || vmu || vnu {
            settled_pl_direct += 1;
            continue;
        }

        // 2. Solve with FastABWorker (bounded budget)
        let n_before = wk.nodes;
        wk.max_nodes = n_before + per_pos_budget;
        wk.aborted = false;
        let sc = wk.negamax_entry(cur, opp, nx, rem, -1, 1);
        let cost = wk.nodes - n_before;
        if wk.aborted {
            budget_out += 1;
            continue;
        }
        solved_exact += 1;
        if sc > 0 {
            att_wins_missed += 1;
            continue;
        }

        // Missed Defender-holds (`sc <= 0`)!
        def_holds_missed += 1;
        if sc == -1 {
            def_wins_missed += 1;
        }

        // Check Frame near-miss (how many crossing Attacker lines on best cut?)
        let att_pot = full ^ opp;
        let cross = lines_in(h + 1, att_pot) | lines_in(h + 2, att_pot) | lines_in(h, att_pot);
        let mut min_cross = u32::MAX;
        for s in 1..w as usize {
            let c_cnt = (cross & bridge_masks[s]).count_ones();
            if c_cnt < min_cross {
                min_cross = c_cnt;
            }
        }
        if min_cross == 1 {
            miss_frame_near_1 += 1;
            miss_frame_near_1_nodes += cost;
        }

        if (rem & 1) != 0 {
            miss_odd_rem += 1;
            miss_odd_rem_nodes += cost;
        } else {
            miss_even_nodes += cost;
            // Inspect odd columns & ClaimEven surviving Attacker lines
            let start = nx & full;
            let mut low = start;
            let mut ccur = start & go_mask;
            while ccur != 0 {
                ccur &= !(opp_win >> 1);
                ccur <<= 2;
                low |= ccur;
                ccur &= go_mask;
            }
            let k_odd = (low & top_row).count_ones();
            if k_odd > 8 {
                miss_even_k_odd_gt8 += 1;
            } else {
                let att_ce = cur | low;
                let sv = lines_in(1, att_ce).count_ones();
                let sh = lines_in(h + 1, att_ce).count_ones();
                let su = lines_in(h + 2, att_ce).count_ones();
                let sd = lines_in(h, att_ce).count_ones();
                let tot = sv + sh + su + sd;
                if sv > 0 {
                    miss_even_surv_v += 1;
                } else if tot <= 1 {
                    miss_even_surv_1 += 1;
                } else if tot == 2 {
                    miss_even_surv_2 += 1;
                } else {
                    miss_even_surv_3p += 1;
                }
            }
        }

        if cost > heaviest_nodes {
            heaviest_nodes = cost;
            let mut s = format!(
                "rem={} sc={} cost={} nodes min_frame_cross={}\n",
                rem, sc, cost, min_cross
            );
            for r in (0..h).rev() {
                s.push_str(&format!("  r{}: ", r));
                for c in 0..w {
                    let b = 1u128 << (c * (h + 1) + r);
                    let ch = if (cur & b) != 0 { 'A' } else if (opp & b) != 0 { 'D' } else { '.' };
                    s.push(ch);
                    s.push(' ');
                }
                s.push('\n');
            }
            heaviest_desc = s;
        }
    }

    println!("=== FINITE PL GAP MINER: {}x{} ({} sampled, rem={}..{}, {:.2}s) ===",
        w, h, tested, target_rem_lo, target_rem_hi, t0.elapsed().as_secs_f64());
    println!("  Direct PL leaf hits (mu/nu/victor): {} ({:.1}%)",
        settled_pl_direct, 100.0 * settled_pl_direct as f64 / tested.max(1) as f64);
    println!("  Solved exact: {} | Budget-out: {} | AttackerWins(+1): {} | Missed DefHolds(<=0): {} (DefWins=-1: {})",
        solved_exact, budget_out, att_wins_missed, def_holds_missed, def_wins_missed);
    let dm = def_holds_missed.max(1) as f64;
    println!("  Missed DefHolds breakdown:");
    println!("    ODD_REM (Victor/Frame skipped): {} ({:.1}%) | nodes_burned={}",
        miss_odd_rem, 100.0 * miss_odd_rem as f64 / dm, miss_odd_rem_nodes);
    println!("    EVEN_REM total: {} ({:.1}%) | nodes_burned={} | k_odd>8={} surv_V={} surv_1={} surv_2={} surv_3+={}",
        def_holds_missed - miss_odd_rem, 100.0 * (def_holds_missed - miss_odd_rem) as f64 / dm,
        miss_even_nodes, miss_even_k_odd_gt8, miss_even_surv_v, miss_even_surv_1, miss_even_surv_2, miss_even_surv_3p);
    println!("    FRAME_NEAR_MISS (only 1 crossing line): {} ({:.1}%) | nodes_burned={}",
        miss_frame_near_1, 100.0 * miss_frame_near_1 as f64 / dm, miss_frame_near_1_nodes);
    if !heaviest_desc.is_empty() {
        println!("  Heaviest missed DefHolds witness (A=Attacker to move, D=Defender):\n{}", heaviest_desc);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use c4pl_oracle::exact::ExactSolver;

    #[test]
    fn fast_ab_sound_against_exact() {
        let mut seed: u64 = 0x5EED_F457_AB01_2345;
        let mut next_u64 = || -> u64 {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };

        for &(w, h, n_pos) in &[(5u32, 4u32, 120usize), (6, 4, 120), (7, 4, 60), (8, 4, 40), (5, 5, 60), (6, 5, 40)] {
            let full = rows(h, h, w);
            let mut exact = ExactSolver::new(w, h, 2_000_000);
            let tt_nopl = Arc::new(ABTT::new(18));
            let tt_pl = Arc::new(ABTT::new(18));
            let stop = Arc::new(AtomicBool::new(false));
            let mut wk_nopl = FastABWorker::new(w, h, false, tt_nopl, stop.clone(), 0, 5_000_000);
            let mut wk_pl = FastABWorker::new(w, h, true, tt_pl, stop.clone(), 0, 5_000_000);

            for _ in 0..n_pos {
                let mut cur = 0u128;
                let mut opp = 0u128;
                let mut nx = bottom(h, w);
                let plies = (4 + (next_u64() % (w * h - 8) as u64)) as u32;
                let mut ok = true;
                for _ in 0..plies {
                    let play = nx & full;
                    if play == 0 {
                        ok = false;
                        break;
                    }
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
                let rem = (full ^ (cur | opp)).count_ones();
                let Some(truth) = exact.solve(cur, opp, nx) else {
                    continue;
                };
                let got_nopl = wk_nopl.negamax_entry(cur, opp, nx, rem, -1, 1);
                let got_pl = wk_pl.negamax_entry(cur, opp, nx, rem, -1, 1);
                assert_eq!(
                    got_nopl, truth,
                    "FastAB (NoPL) MISMATCH on {}x{} cur={:#x} opp={:#x} rem={}: got={} truth={}",
                    w, h, cur, opp, rem, got_nopl, truth
                );
                assert_eq!(
                    got_pl, truth,
                    "FastAB (+C4PL) MISMATCH on {}x{} cur={:#x} opp={:#x} rem={}: got={} truth={}",
                    w, h, cur, opp, rem, got_pl, truth
                );
                // Also test zero-window calls [0, 1] and [-1, 0]
                let z_hi = wk_pl.negamax_entry(cur, opp, nx, rem, 0, 1);
                assert_eq!(
                    z_hi >= 1,
                    truth >= 1,
                    "FastAB [0,1] MISMATCH on {}x{} cur={:#x} opp={:#x}: z_hi={} truth={}",
                    w, h, cur, opp, z_hi, truth
                );
                let z_lo = wk_pl.negamax_entry(cur, opp, nx, rem, -1, 0);
                assert_eq!(
                    z_lo <= -1,
                    truth <= -1,
                    "FastAB [-1,0] MISMATCH on {}x{} cur={:#x} opp={:#x}: z_lo={} truth={}",
                    w, h, cur, opp, z_lo, truth
                );
            }
        }
    }
}

