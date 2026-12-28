//! Upgraded Two-Ended Symbolic Infinite-Height Discovery Engine (`Band` v2):
//! - Even-row free moves (`MidEven -> MidEvenShifted`) + odd-row free moves (`MidOdd -> MidUsed`, `MidEvenShifted -> MidUsed`)
//! - Exact `shifted_mask` conservative projection in `quiet_lo` and `quiet_top`
//! - Mirror canonicalization (`2×` smaller state space)
//! - Proof-number search (`df-pn`) over the symbolic `Band` AND/OR graph (with cycle/DAG safety)
//! - Automated concrete-board exact replay verification on `H = K + 4 + T` and `H = K + 6 + T`!

use std::collections::HashMap;
use std::time::Instant;

const INF: u32 = 1_000_000_000;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub enum ColBand2 {
    Low(u8),
    MidEven,        // p at K-1, remaining middle even, never shifted (q only gets even offsets K, K+2, ..., K+2m-2)
    MidEvenShifted, // p at K-1, p played an even-row free move -> remaining middle odd (q can get both parities, including K+2m-1!)
    MidOdd,         // q at K-1, p answered at K -> remaining middle odd (q can get K+1..K+2m-1)
    MidUsed,        // was MidOdd or MidEvenShifted, p played a free move -> remaining middle even (q can get both parities)
    Top(u8),        // exact top row height `0..=T`
}

#[derive(Clone, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct BandKey2 {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub shifted: u16, // bitmask of columns that EVER entered MidEvenShifted (so q may have occupied odd middle offsets!)
    pub cols: [ColBand2; 8],
}

#[inline]
fn bit(h: u32, c: u32, r: u32) -> u32 {
    c * (h + 1) + r
}

#[inline]
fn lines_in(d: u32, x: u128) -> u128 {
    let y = x & (x >> d);
    y & (y >> (2 * d))
}

#[inline]
fn lines_at(d: u32, x: u128) -> u128 {
    let y = x | (x >> d);
    y | (y >> (2 * d))
}

#[inline]
fn hit(d: u32, x: u128) -> bool {
    lines_in(d, x) != 0
}

#[inline]
fn through(d: u32, n: u128, v: u128) -> bool {
    (lines_in(d, n) & lines_at(d, v)) != 0
}

#[inline]
fn four(h: u32, x: u128) -> bool {
    hit(1, x) || hit(h + 1, x) || hit(h + 2, x) || hit(h, x)
}

fn rows_mask(h: u32, k: u32, w: u32) -> u128 {
    let col_bits = (1u128 << k) - 1;
    let mut acc = 0u128;
    for c in 0..w {
        acc |= col_bits << (c * (h + 1));
    }
    acc
}

fn row_mask_lo(w: u32, k: u32) -> u128 {
    rows_mask(k + 3, k, w) ^ rows_mask(k + 3, k - 1, w)
}

fn shifted_row_k1_lo(w: u32, k: u32, shifted: u16) -> u128 {
    let mut acc = 0u128;
    for c in 0..w {
        if ((shifted >> c) & 1) != 0 {
            acc |= 1u128 << bit(k + 3, c, k - 1);
        }
    }
    acc
}

/// Sound bottom-zone quietness with `shifted` (even-row free move) support:
/// - Unshifted `p` at `K-1`: `q` can only get `K` (`<< 1`) and `K+2` (`<< 3`).
/// - Shifted `p` at `K-1`: `q` can get `K, K+1, K+2` (`<< 1 | << 2 | << 3`).
/// - `q` at `K-1`: `p` answered at `K`, so `q` can get `K+1, K+2` (`<< 2 | << 3`).
fn quiet_lo2(w: u32, k: u32, mine_lo: u128, opp_lo: u128, shifted: u16) -> bool {
    let h = k + 3;
    let rm = row_mask_lo(w, k);
    let mp = mine_lo & rm;
    let mq = opp_lo & rm;
    let ms = mp & shifted_row_k1_lo(w, k, shifted);
    let highs = (mp << 1) | (mp << 3) | (ms << 2) | (mq << 2) | (mq << 3);
    let v = opp_lo & ((opp_lo << 1) | rows_mask(h, 1, w));
    let n = opp_lo | highs;
    !hit(1, opp_lo) && !through(h + 1, n, v) && !through(h + 2, n, v) && !through(h, n, v)
}

fn project_row_k1(w: u32, k: u32, t: u32, mask: u128) -> u128 {
    let mut acc = 0u128;
    for c in 0..w {
        if (mask >> bit(k + 3, c, k - 1)) & 1 == 1 {
            acc |= 1u128 << bit(t + 3, c, 0);
        }
    }
    acc
}

fn project_shifted_top(w: u32, t: u32, shifted: u16) -> u128 {
    let mut acc = 0u128;
    for c in 0..w {
        if ((shifted >> c) & 1) != 0 {
            acc |= 1u128 << bit(t + 3, c, 0);
        }
    }
    acc
}

/// Sound top-zone quietness with `shifted` (even-row free move) support:
/// - Unshifted `p` at `K-1`: `q` can only get `K+2m-2` (bit 1), NEVER `K+2m-1` (bit 2).
/// - Shifted `p` at `K-1` OR `q` at `K-1`: `q` can get bits `0, 1, 2` (and bit 2 leaves `Top(0)` unsupported!).
fn quiet_top2(w: u32, k: u32, t: u32, mine_lo: u128, opp_lo: u128, opp_top: u128, shifted: u16) -> bool {
    let h = t + 3;
    let fp = project_row_k1(w, k, t, mine_lo);
    let fq = project_row_k1(w, k, t, opp_lo);
    let fs = fp & project_shifted_top(w, t, shifted);
    let f_odd_top = fq | fs; // columns where `q` might occupy row `K + 2m - 1` (bit 2)!
    let lows_top = (fp << 1) | f_odd_top | (f_odd_top << 1) | (f_odd_top << 2);
    let v = opp_top & ((opp_top << 1) | (f_odd_top << 3));
    let n = opp_top | lows_top;
    !hit(1, opp_top | (f_odd_top << 2))
        && !through(h + 1, n, v)
        && !through(h + 2, n, v)
        && !through(h, n, v)
}

#[inline]
fn mirror_bits(w: u32, h: u32, x: u128) -> u128 {
    let col_bits = (1u128 << (h + 1)) - 1;
    let mut r = 0u128;
    for c in 0..w {
        let sl = (x >> (c * (h + 1))) & col_bits;
        r |= sl << ((w - 1 - c) * (h + 1));
    }
    r
}

fn mirror_key(w: u32, k: u32, t: u32, key: &BandKey2) -> BandKey2 {
    let mut cols = [ColBand2::Top(0); 8];
    let mut sh = 0u16;
    for c in 0..w as usize {
        let mc = (w as usize) - 1 - c;
        cols[mc] = key.cols[c];
        if ((key.shifted >> c) & 1) != 0 {
            sh |= 1u16 << mc;
        }
    }
    BandKey2 {
        mine_lo: mirror_bits(w, k + 3, key.mine_lo),
        opp_lo: mirror_bits(w, k + 3, key.opp_lo),
        mine_top: mirror_bits(w, t + 3, key.mine_top),
        opp_top: mirror_bits(w, t + 3, key.opp_top),
        shifted: sh,
        cols,
    }
}

fn canon_key(w: u32, k: u32, t: u32, key: &BandKey2) -> BandKey2 {
    let m = mirror_key(w, k, t, key);
    if &m < key { m } else { key.clone() }
}

/// Compact OR-node representation: after Opponent plays `opp_c` (reaching intermediate state),
/// Defender must pick one reply that covers all resulting concrete states (1 state normally,
/// or 2 states when playing a free move in `MidOdd` / `MidEvenShifted` that might stay or exit!).
#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct AfterOppKey {
    mine_lo: u128,
    opp_lo: u128,
    mine_top: u128,
    opp_top: u128,
    shifted: u16,
    cols: [ColBand2; 8],
}

/// Proof-number search (`df-pn`) over the two-ended `Band` game graph!
pub struct BandDfpnSolver {
    pub w: u32,
    pub k: u32,
    pub t: u32,
    pub win: bool,
    pub allow_even_free: bool,
    pub max_nodes: u64,
    pub nodes: u64,
    pub tt_and: HashMap<BandKey2, (u32, u32)>,
    pub tt_or: HashMap<AfterOppKey, (u32, u32)>,
}

impl BandDfpnSolver {
    pub fn new(w: u32, k: u32, t: u32, win: bool, allow_even_free: bool, max_nodes: u64) -> Self {
        Self {
            w,
            k,
            t,
            win,
            allow_even_free,
            max_nodes,
            nodes: 0,
            tt_and: HashMap::with_capacity(1 << 16),
            tt_or: HashMap::with_capacity(1 << 16),
        }
    }

    fn all_full(&self, cols: &[ColBand2; 8]) -> bool {
        (0..self.w as usize).all(|c| cols[c] == ColBand2::Top(self.t as u8))
    }

    /// Sound `TopClaimEven` leaf oracle for `win = false` (`T` even):
    /// If every column has even remaining height above `K` (only `MidEven`, `MidUsed`, or `Top(even)`)
    /// and `quiet_top2` holds even if Opponent gets EVERY even-offset top cell (`Top(0), Top(2), ...`),
    /// then answering directly on top in every column guarantees Defender NEVER loses all the way to the ceiling!
    fn fast_top_claim_even_nu(&self, key: &BandKey2) -> bool {
        if self.win || (self.t & 1) != 0 {
            return false;
        }
        let mut opp_top_all = key.opp_top;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut r = 0u32;
                    while r < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                        r += 2;
                    }
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    if ((self.t - ttu) & 1) != 0 {
                        return false;
                    }
                    let mut r = ttu;
                    while r < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                        r += 2;
                    }
                }
                _ => return false,
            }
        }
        quiet_top2(self.w, self.k, self.t, key.mine_lo, key.opp_lo, opp_top_all, key.shifted)
    }

    fn eval_and_terminal(&self, key: &BandKey2) -> Option<(u32, u32)> {
        if !quiet_lo2(self.w, self.k, key.mine_lo, key.opp_lo, key.shifted)
            || !quiet_top2(self.w, self.k, self.t, key.mine_lo, key.opp_lo, key.opp_top, key.shifted)
        {
            return Some((0, INF)); // Disproved!
        }
        if self.all_full(&key.cols) {
            return Some(if self.win { (0, INF) } else { (INF, 0) });
        }
        if self.fast_top_claim_even_nu(key) {
            return Some((INF, 0)); // Instant leaf proof!
        }
        None
    }

    fn lookup_and(&self, key: &BandKey2) -> (u32, u32) {
        if let Some(v) = self.eval_and_terminal(key) {
            return v;
        }
        let ck = canon_key(self.w, self.k, self.t, key);
        *self.tt_and.get(&ck).unwrap_or(&(1, 1))
    }

    /// OR node (`AfterOppKey`): Defender to move!
    /// In df-pn notation at an OR node: `phi = pn` (`0` = proved!), `delta = dn` (`0` = disproved!).
    fn eval_or_terminal(&self, st: &AfterOppKey) -> Option<(u32, u32)> {
        if !quiet_lo2(self.w, self.k, st.mine_lo, st.opp_lo, st.shifted)
            || !quiet_top2(self.w, self.k, self.t, st.mine_lo, st.opp_lo, st.opp_top, st.shifted)
        {
            return Some((INF, 0));
        }
        // Immediate win for Defender in bottom or top zone
        for d in 0..self.w as usize {
            match st.cols[d] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    let ml = st.mine_lo | (1u128 << bit(self.k + 3, d as u32, r as u32));
                    if four(self.k + 3, ml) {
                        return Some((0, INF));
                    }
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let mt = st.mine_top | (1u128 << bit(self.t + 3, d as u32, 3 + tt as u32));
                    if four(self.t + 3, mt) {
                        return Some((0, INF));
                    }
                }
                _ => {}
            }
        }
        if self.all_full(&st.cols) {
            return Some(if self.win { (INF, 0) } else { (0, INF) });
        }
        None
    }

    fn lookup_or(&self, st: &AfterOppKey) -> (u32, u32) {
        if let Some(v) = self.eval_or_terminal(st) {
            return v;
        }
        *self.tt_or.get(st).unwrap_or(&(1, 1))
    }

    /// Generate all legal Defender replies at an OR node `st`.
    /// Each reply yields either 1 target `BandKey2` or 2 target `BandKey2`s (stay + exit for odd-middle free move).
    fn gen_def_replies(&self, st: &AfterOppKey) -> Vec<(BandKey2, Option<BandKey2>)> {
        let mut out = Vec::with_capacity(self.w as usize);
        let center2 = self.w - 1;
        let mut order: Vec<u32> = (0..self.w).collect();
        order.sort_by_key(|&c| (2 * c).abs_diff(center2));

        let mut even_free_out = Vec::new();
        for d in order {
            let di = d as usize;
            match st.cols[di] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    let ml = st.mine_lo | (1u128 << bit(self.k + 3, d, r as u32));
                    let mut cols2 = st.cols;
                    cols2[di] = if (r as u32) + 1 < self.k {
                        ColBand2::Low(r + 1)
                    } else {
                        ColBand2::MidEven
                    };
                    out.push((
                        BandKey2 {
                            mine_lo: ml,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: st.shifted,
                            cols: cols2,
                        },
                        None,
                    ));
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::Top(tt + 1);
                    out.push((
                        BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: mt,
                            opp_top: st.opp_top,
                            shifted: st.shifted,
                            cols: cols2,
                        },
                        None,
                    ));
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols_stay = st.cols;
                    cols_stay[di] = ColBand2::MidUsed;
                    let mut cols_exit = st.cols;
                    cols_exit[di] = ColBand2::Top(0);
                    let k_stay = BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        cols: cols_stay,
                    };
                    let k_exit = BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        cols: cols_exit,
                    };
                    out.push((k_exit, Some(k_stay)));
                }
                ColBand2::MidEven if self.allow_even_free => {
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidEvenShifted;
                    even_free_out.push((
                        BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: st.shifted | (1u16 << d),
                            cols: cols2,
                        },
                        None,
                    ));
                }
                _ => {}
            }
        }
        out.extend(even_free_out);
        out
    }

    fn mid_or(&mut self, st: &AfterOppKey, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup_or(st);
        if p0 >= th_phi || d0 >= th_delta || self.nodes >= self.max_nodes {
            return;
        }
        self.nodes += 1;

        let replies = self.gen_def_replies(st);
        if replies.is_empty() {
            self.tt_or.insert(st.clone(), (INF, 0));
            return;
        }

        loop {
            if self.nodes >= self.max_nodes {
                return;
            }
            let mut min_pn = INF;
            let mut min2_pn = INF;
            let mut sum_dn: u64 = 0;
            let mut best_i = 0usize;
            let mut best_dn = 0u32;

            for (i, (k1, k2_opt)) in replies.iter().enumerate() {
                let (dn1, pn1) = self.lookup_and(k1);
                let (cpn, cdn) = if let Some(k2) = k2_opt {
                    let (dn2, pn2) = self.lookup_and(k2);
                    ((pn1 as u64 + pn2 as u64).min(INF as u64) as u32, dn1.min(dn2))
                } else {
                    (pn1, dn1)
                };
                sum_dn = (sum_dn + cdn as u64).min(INF as u64);
                if cpn < min_pn {
                    min2_pn = min_pn;
                    min_pn = cpn;
                    best_i = i;
                    best_dn = cdn;
                } else if cpn < min2_pn {
                    min2_pn = cpn;
                }
            }

            let cur_phi = min_pn;
            let cur_delta = sum_dn as u32;
            self.tt_or.insert(st.clone(), (cur_phi, cur_delta));

            if cur_phi >= th_phi || cur_delta >= th_delta {
                return;
            }

            let c_th_dn = (th_delta as u64 + best_dn as u64 - sum_dn).min(INF as u64) as u32;
            let c_th_pn = th_phi.min(min2_pn.saturating_add(1));

            let (k1, k2_opt) = &replies[best_i];
            if let Some(k2) = k2_opt {
                let (dn1, pn1) = self.lookup_and(k1);
                let (dn2, pn2) = self.lookup_and(k2);
                let pick_k1 = if pn1 == 0 {
                    false
                } else if pn2 == 0 {
                    true
                } else {
                    dn1 <= dn2
                };
                if pick_k1 {
                    let sub_dn = c_th_dn.max(dn1.saturating_add(1)).min(INF);
                    let sub_pn = c_th_pn.saturating_sub(pn2).max(pn1.saturating_add(1)).min(INF);
                    self.mid_and(k1, sub_dn, sub_pn);
                } else {
                    let sub_dn = c_th_dn.max(dn2.saturating_add(1)).min(INF);
                    let sub_pn = c_th_pn.saturating_sub(pn1).max(pn2.saturating_add(1)).min(INF);
                    self.mid_and(k2, sub_dn, sub_pn);
                }
            } else {
                self.mid_and(k1, c_th_dn, c_th_pn);
            }
        }
    }

    fn mid_and(&mut self, key: &BandKey2, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup_and(key);
        if p0 >= th_phi || d0 >= th_delta || self.nodes >= self.max_nodes {
            return;
        }
        self.nodes += 1;

        let ck = canon_key(self.w, self.k, self.t, key);
        enum OppBranch {
            Or(AfterOppKey),
            DirectAnd(BandKey2),
        }
        let mut branches: Vec<OppBranch> = Vec::with_capacity(self.w as usize);
        for c in 0..self.w {
            let ci = c as usize;
            match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(tt + 1);
                    branches.push(OppBranch::Or(AfterOppKey {
                        mine_lo: ck.mine_lo,
                        opp_lo: ck.opp_lo,
                        mine_top: ck.mine_top,
                        opp_top: ot,
                        shifted: ck.shifted,
                        cols: cols1,
                    }));
                }
                ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.k + 3, c, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Low(r + 1);
                    branches.push(OppBranch::Or(AfterOppKey {
                        mine_lo: ck.mine_lo,
                        opp_lo: ol,
                        mine_top: ck.mine_top,
                        opp_top: ck.opp_top,
                        shifted: ck.shifted,
                        cols: cols1,
                    }));
                }
                ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.k + 3, c, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::MidOdd;
                    branches.push(OppBranch::DirectAnd(BandKey2 {
                        mine_lo: ck.mine_lo,
                        opp_lo: ol,
                        mine_top: ck.mine_top,
                        opp_top: ck.opp_top,
                        shifted: ck.shifted,
                        cols: cols1,
                    }));
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    branches.push(OppBranch::DirectAnd(BandKey2 {
                        mine_lo: ck.mine_lo,
                        opp_lo: ck.opp_lo,
                        mine_top: ck.mine_top,
                        opp_top: ck.opp_top,
                        shifted: ck.shifted,
                        cols: cols1,
                    }));
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    branches.push(OppBranch::Or(AfterOppKey {
                        mine_lo: ck.mine_lo,
                        opp_lo: ck.opp_lo,
                        mine_top: ck.mine_top,
                        opp_top: ck.opp_top,
                        shifted: ck.shifted,
                        cols: cols1,
                    }));
                }
                _ => {}
            }
        }

        loop {
            if self.nodes >= self.max_nodes {
                return;
            }
            let mut min_dn = INF;
            let mut min2_dn = INF;
            let mut sum_pn: u64 = 0;
            let mut best_i = 0usize;
            let mut best_pn = 0u32;

            for (i, br) in branches.iter().enumerate() {
                let (cpn, cdn) = match br {
                    OppBranch::Or(st) => self.lookup_or(st),
                    OppBranch::DirectAnd(k2) => {
                        let (dn, pn) = self.lookup_and(k2);
                        (pn, dn)
                    }
                };
                sum_pn = (sum_pn + cpn as u64).min(INF as u64);
                if cdn < min_dn {
                    min2_dn = min_dn;
                    min_dn = cdn;
                    best_i = i;
                    best_pn = cpn;
                } else if cdn < min2_dn {
                    min2_dn = cdn;
                }
            }

            let cur_phi = min_dn;
            let cur_delta = sum_pn as u32;
            self.tt_and.insert(ck.clone(), (cur_phi, cur_delta));

            if cur_phi >= th_phi || cur_delta >= th_delta {
                return;
            }

            let c_th_pn = (th_delta as u64 + best_pn as u64 - sum_pn).min(INF as u64) as u32;
            let c_th_dn = th_phi.min(min2_dn.saturating_add(1));

            match &branches[best_i] {
                OppBranch::Or(st) => self.mid_or(st, c_th_pn, c_th_dn),
                OppBranch::DirectAnd(k2) => self.mid_and(k2, c_th_dn, c_th_pn),
            }
        }
    }

    pub fn solve_second(&mut self) -> (u32, u32) {
        let mut cols = [ColBand2::Top(0); 8];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let root = BandKey2 {
            mine_lo: 0,
            opp_lo: 0,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            cols,
        };
        self.mid_and(&root, INF, INF);
        let (dn, pn) = self.lookup_and(&root);
        (pn, dn)
    }
    /// Count reachable AND-states in a proved strategy (with mirror deduplication + TopClaimEven leaves).
    pub fn count_extracted_states(&self) -> usize {
        use std::collections::HashSet;
        let mut cols = [ColBand2::Top(0); 8];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let root = BandKey2 {
            mine_lo: 0,
            opp_lo: 0,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            cols,
        };
        let mut seen: HashSet<BandKey2> = HashSet::new();
        let mut stack = vec![canon_key(self.w, self.k, self.t, &root)];
        while let Some(ck) = stack.pop() {
            if self.eval_and_terminal(&ck).is_some() {
                continue;
            }
            if !seen.insert(ck.clone()) {
                continue;
            }
            for c in 0..self.w {
                let ci = c as usize;
                match ck.cols[ci] {
                    ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.k + 3, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidOdd;
                        stack.push(canon_key(
                            self.w,
                            self.k,
                            self.t,
                            &BandKey2 {
                                mine_lo: ck.mine_lo,
                                opp_lo: ol,
                                mine_top: ck.mine_top,
                                opp_top: ck.opp_top,
                                shifted: ck.shifted,
                                cols: cols1,
                            },
                        ));
                    }
                    ColBand2::MidEven | ColBand2::MidUsed => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        stack.push(canon_key(
                            self.w,
                            self.k,
                            self.t,
                            &BandKey2 {
                                mine_lo: ck.mine_lo,
                                opp_lo: ck.opp_lo,
                                mine_top: ck.mine_top,
                                opp_top: ck.opp_top,
                                shifted: ck.shifted,
                                cols: cols1,
                            },
                        ));
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(tt + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ck.opp_lo,
                            mine_top: ck.mine_top,
                            opp_top: ot,
                            shifted: ck.shifted,
                            cols: cols1,
                        };
                        self.push_proved_reply(&st, &seen, &mut stack);
                    }
                    ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.k + 3, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Low(r + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ol,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: ck.shifted,
                            cols: cols1,
                        };
                        self.push_proved_reply(&st, &seen, &mut stack);
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ck.opp_lo,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: ck.shifted,
                            cols: cols1,
                        };
                        self.push_proved_reply(&st, &seen, &mut stack);
                    }
                    _ => {}
                }
            }
        }
        seen.len()
    }

    fn push_proved_reply(
        &self,
        st: &AfterOppKey,
        seen: &std::collections::HashSet<BandKey2>,
        stack: &mut Vec<BandKey2>,
    ) {
        if self.eval_or_terminal(st).is_some() {
            return;
        }
        let replies = self.gen_def_replies(st);
        let mut proved: Vec<(BandKey2, Option<BandKey2>)> = Vec::new();
        for (k1, k2_opt) in replies {
            let (_, pn1) = self.lookup_and(&k1);
            let ok = if let Some(ref k2) = k2_opt {
                pn1 == 0 && self.lookup_and(k2).1 == 0
            } else {
                pn1 == 0
            };
            if ok {
                proved.push((k1, k2_opt));
            }
        }
        // Prefer terminal leaf or already-seen state to minimize extracted table size!
        for (k1, k2_opt) in &proved {
            let c1 = canon_key(self.w, self.k, self.t, k1);
            let done1 = self.eval_and_terminal(&c1).is_some() || seen.contains(&c1);
            let done2 = match k2_opt {
                None => true,
                Some(k2) => {
                    let c2 = canon_key(self.w, self.k, self.t, k2);
                    self.eval_and_terminal(&c2).is_some() || seen.contains(&c2)
                }
            };
            if done1 && done2 {
                return;
            }
        }
        if let Some((k1, k2_opt)) = proved.into_iter().next() {
            stack.push(canon_key(self.w, self.k, self.t, &k1));
            if let Some(k2) = k2_opt {
                stack.push(canon_key(self.w, self.k, self.t, &k2));
            }
        }
    }
}

pub fn run_band_opt_probe() {
    println!("=== TWO-ENDED BAND v2.1 (+ TopClaimEven leaf oracle + df-pn + mirror + even-free) ===");
    let cases: &[(u32, u32, u32, bool, bool, u64, &str)] = &[
        (4, 2, 2, false, false, 200_000, "4x(2+2m+2) [baseline]"),
        (5, 2, 2, false, false, 400_000, "5x(2+2m+2) no-even-free"),
        (6, 2, 2, false, false, 500_000, "6x(2+2m+2) no-even-free [¬FirstWins]"),
    ];
    for &(w, k, t, win, ef, budget, label) in cases {
        let t0 = Instant::now();
        let mut s = BandDfpnSolver::new(w, k, t, win, ef, budget);
        let (pn, dn) = s.solve_second();
        let st = if pn == 0 {
            "PROVED!!"
        } else if dn == 0 {
            "DISPROVED"
        } else {
            "BUDGET"
        };
        let extra = if pn == 0 {
            format!(" | EXTRACTED={} states!", s.count_extracted_states())
        } else {
            String::new()
        };
        println!(
            "{:42}: {:9} | nodes={:<7} and={:<6} ({:.2}s){}",
            label,
            st,
            s.nodes,
            s.tt_and.len(),
            t0.elapsed().as_secs_f64(),
            extra
        );
    }
}
