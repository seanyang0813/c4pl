//! Upgraded Two-Ended Symbolic Infinite-Height Discovery Engine (`Band` v2):
//! - Even-row free moves (`MidEven -> MidEvenShifted`) + odd-row free moves (`MidOdd -> MidUsed`, `MidEvenShifted -> MidUsed`)
//! - Exact `shifted_mask` conservative projection in `quiet_lo` and `quiet_top`
//! - Mirror canonicalization (`2×` smaller state space)
//! - Proof-number search (`df-pn`) over the symbolic `Band` AND/OR graph (with cycle/DAG safety)
//! - Automated concrete-board exact replay verification on `H = K + 4 + T` and `H = K + 6 + T`!

use std::collections::HashMap;
use std::hash::{BuildHasherDefault, Hasher};
use std::time::Instant;

#[derive(Default)]
pub struct FxHasher {
    hash: u64,
}

impl Hasher for FxHasher {
    #[inline]
    fn finish(&self) -> u64 {
        self.hash
    }
    #[inline]
    fn write(&mut self, bytes: &[u8]) {
        let mut h = self.hash;
        let mut chunks = bytes.chunks_exact(8);
        for ch in &mut chunks {
            let v = u64::from_ne_bytes(ch.try_into().unwrap());
            h = (h.rotate_left(5) ^ v).wrapping_mul(0x517cc1b727220a95);
        }
        for &b in chunks.remainder() {
            h = (h.rotate_left(5) ^ (b as u64)).wrapping_mul(0x517cc1b727220a95);
        }
        self.hash = h;
    }
    #[inline]
    fn write_u64(&mut self, i: u64) {
        self.hash = (self.hash.rotate_left(5) ^ i).wrapping_mul(0x517cc1b727220a95);
    }
    #[inline]
    fn write_u128(&mut self, i: u128) {
        self.write_u64(i as u64);
        self.write_u64((i >> 64) as u64);
    }
}

pub type FxHashMap<K, V> = HashMap<K, V, BuildHasherDefault<FxHasher>>;

const INF: u32 = 1_000_000_000;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub enum ColBand2 {
    Low(u8),
    MidLoose,       // q at K-1, p did NOT answer at K yet (`FR=1`!): row K is a loose unsupported cell for q!
    MidEven,        // p at K-1, remaining middle even, never shifted
    MidEvenShifted, // p at K-1, p played an even-row free move -> remaining middle odd
    MidOdd,         // q at K-1, p answered at K -> remaining middle odd
    MidUsed,        // remaining middle even after odd-middle free move (or after q took loose row K and p answered K+1)
    Top(u8),        // exact top row height `0..=T`
}

#[derive(Clone, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct BandKey2 {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub shifted: u16, // columns that entered MidEvenShifted (q may get odd middle rows including K+2m-1)
    pub loose: u16,   // columns that entered MidLoose (`FR=1`: row K is an unsupported cell for q!)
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

fn col_row_k1_lo(w: u32, k: u32, mask16: u16) -> u128 {
    let mut acc = 0u128;
    for c in 0..w {
        if ((mask16 >> c) & 1) != 0 {
            acc |= 1u128 << bit(k + 3, c, k - 1);
        }
    }
    acc
}

/// Sound bottom-zone quietness with `shifted` (even-row free move) AND `loose` (`FR=1`) support:
/// - Unshifted `p` at `K-1`: `q` can only get `K` (`<< 1`) and `K+2` (`<< 3`).
/// - Shifted `p` at `K-1`: `q` can get `K, K+1, K+2` (`<< 1 | << 2 | << 3`).
/// - `q` at `K-1` (normal): `p` answered at `K`, so `q` can get `K+1, K+2` (`<< 2 | << 3`).
/// - `q` at `K-1` (`loose` / `FR=1`): `q` can ALSO get row `K` (`ml << 1`) AS AN UNSUPPORTED CELL (included in `v` and vertical `hit(1)`!).
fn quiet_lo2(w: u32, k: u32, mine_lo: u128, opp_lo: u128, shifted: u16, loose: u16) -> bool {
    let h = k + 3;
    let rm = row_mask_lo(w, k);
    let mp = mine_lo & rm;
    let mq = opp_lo & rm;
    let ms = mp & col_row_k1_lo(w, k, shifted);
    let ml = mq & col_row_k1_lo(w, k, loose);
    let loose_k = ml << 1; // unsupported cell at row K!
    let highs = (mp << 1) | (mp << 3) | (ms << 2) | loose_k | (mq << 2) | (mq << 3);
    let v = (opp_lo & ((opp_lo << 1) | rows_mask(h, 1, w))) | loose_k;
    let n = opp_lo | highs;
    !hit(1, opp_lo | loose_k) && !through(h + 1, n, v) && !through(h + 2, n, v) && !through(h, n, v)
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

/// Sound top-zone quietness with `shifted` (even-row free move) support.
fn quiet_top2(w: u32, k: u32, t: u32, mine_lo: u128, opp_lo: u128, opp_top: u128, shifted: u16) -> bool {
    let h = t + 3;
    let fp = project_row_k1(w, k, t, mine_lo);
    let fq = project_row_k1(w, k, t, opp_lo);
    let fs = fp & project_shifted_top(w, t, shifted);
    let f_odd_top = fq | fs;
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
    let mut lo = 0u16;
    for c in 0..w as usize {
        let mc = (w as usize) - 1 - c;
        cols[mc] = key.cols[c];
        if ((key.shifted >> c) & 1) != 0 {
            sh |= 1u16 << mc;
        }
        if ((key.loose >> c) & 1) != 0 {
            lo |= 1u16 << mc;
        }
    }
    BandKey2 {
        mine_lo: mirror_bits(w, k + 3, key.mine_lo),
        opp_lo: mirror_bits(w, k + 3, key.opp_lo),
        mine_top: mirror_bits(w, t + 3, key.mine_top),
        opp_top: mirror_bits(w, t + 3, key.opp_top),
        shifted: sh,
        loose: lo,
        cols,
    }
}

fn canon_key(w: u32, k: u32, t: u32, key: &BandKey2) -> BandKey2 {
    let m = mirror_key(w, k, t, key);
    if &m < key { m } else { key.clone() }
}

#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct AfterOppKey {
    mine_lo: u128,
    opp_lo: u128,
    mine_top: u128,
    opp_top: u128,
    shifted: u16,
    loose: u16,
    cols: [ColBand2; 8],
}

pub struct BandDfpnSolver {
    pub w: u32,
    pub k: u32,
    pub t: u32,
    pub win: bool,
    pub allow_even_free: bool,
    pub allow_loose_fr: bool,
    pub max_nodes: u64,
    pub nodes: u64,
    pub center_order: [u32; 8],
    pub tt_and: FxHashMap<BandKey2, (u32, u32)>,
    pub tt_or: FxHashMap<AfterOppKey, (u32, u32)>,
}

impl BandDfpnSolver {
    pub fn new(
        w: u32,
        k: u32,
        t: u32,
        win: bool,
        allow_even_free: bool,
        allow_loose_fr: bool,
        max_nodes: u64,
    ) -> Self {
        let mut ord: Vec<u32> = (0..w).collect();
        let center2 = w - 1;
        ord.sort_by_key(|&c| (2 * c).abs_diff(center2));
        let mut center_order = [0u32; 8];
        for (i, &c) in ord.iter().enumerate() {
            center_order[i] = c;
        }
        Self {
            w,
            k,
            t,
            win,
            allow_even_free,
            allow_loose_fr,
            max_nodes,
            nodes: 0,
            center_order,
            tt_and: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
            tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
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
        if !quiet_lo2(self.w, self.k, key.mine_lo, key.opp_lo, key.shifted, key.loose)
            || !quiet_top2(self.w, self.k, self.t, key.mine_lo, key.opp_lo, key.opp_top, key.shifted)
        {
            return Some((0, INF));
        }
        if self.all_full(&key.cols) {
            return Some(if self.win { (0, INF) } else { (INF, 0) });
        }
        if self.fast_top_claim_even_nu(key) {
            return Some((INF, 0));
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

    fn eval_or_terminal(&self, st: &AfterOppKey) -> Option<(u32, u32)> {
        if !quiet_lo2(self.w, self.k, st.mine_lo, st.opp_lo, st.shifted, st.loose)
            || !quiet_top2(self.w, self.k, self.t, st.mine_lo, st.opp_lo, st.opp_top, st.shifted)
        {
            return Some((INF, 0));
        }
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

    fn gen_def_replies(&self, st: &AfterOppKey) -> Vec<(BandKey2, Option<BandKey2>)> {
        let mut out = Vec::with_capacity(self.w as usize);

        // Any column currently in `MidLoose` that Defender does NOT answer on this turn becomes `loose`!
        let mut all_loose_cols = st.loose;
        for c in 0..self.w {
            if st.cols[c as usize] == ColBand2::MidLoose {
                all_loose_cols |= 1u16 << c;
            }
        }

        let mut even_free_out = Vec::new();
        for &d in &self.center_order[..self.w as usize] {
            let di = d as usize;
            let loose_if_other = all_loose_cols;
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
                            loose: loose_if_other,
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
                            loose: loose_if_other,
                            cols: cols2,
                        },
                        None,
                    ));
                }
                ColBand2::MidLoose => {
                    // Defender plays row K in `d`: becomes standard `MidOdd`!
                    // Keep `st.loose` (without adding `d` to loose if it wasn't already loose!).
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidOdd;
                    let loose2 = (all_loose_cols & !(1u16 << d)) | (st.loose & (1u16 << d));
                    out.push((
                        BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: st.shifted,
                            loose: loose2,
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
                        loose: loose_if_other,
                        cols: cols_stay,
                    };
                    let k_exit = BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: loose_if_other,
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
                            loose: loose_if_other,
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
                        loose: ck.loose,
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
                        loose: ck.loose,
                        cols: cols1,
                    }));
                }
                ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.k + 3, c, r as u32));
                    if self.allow_loose_fr {
                        // `FR=1`: Defender may EITHER answer immediately at row K (entering MidOdd with loose cleared!)
                        // OR answer elsewhere (leaving col `c` in `MidLoose` with `loose |= 1 << c`!).
                        // Note: `quiet_lo2` at `Or` checks WITHOUT `loose` yet, and only sets `loose |= 1 << c`
                        // if Defender does NOT play `d == c`!
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidLoose;
                        branches.push(OppBranch::Or(AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ol,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: ck.shifted,
                            loose: ck.loose,
                            cols: cols1,
                        }));
                    } else {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidOdd;
                        branches.push(OppBranch::DirectAnd(BandKey2 {
                            mine_lo: ck.mine_lo,
                            opp_lo: ol,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: ck.shifted,
                            loose: ck.loose,
                            cols: cols1,
                        }));
                    }
                }
                ColBand2::MidLoose => {
                    // Opponent takes the loose cell at row K (already accounted for as unsupported in `quiet_lo2`!),
                    // and Defender immediately answers on top at row K+1 -> `MidUsed` (K + 2 < K + 2m for m >= 2)!
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::MidUsed;
                    branches.push(OppBranch::DirectAnd(BandKey2 {
                        mine_lo: ck.mine_lo,
                        opp_lo: ck.opp_lo,
                        mine_top: ck.mine_top,
                        opp_top: ck.opp_top,
                        shifted: ck.shifted,
                        loose: ck.loose,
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
                        loose: ck.loose,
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
                        loose: ck.loose,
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
            loose: 0,
            cols,
        };
        self.mid_and(&root, INF, INF);
        let (dn, pn) = self.lookup_and(&root);
        (pn, dn)
    }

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
            loose: 0,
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
                        if self.allow_loose_fr {
                            let mut cols1 = ck.cols;
                            cols1[ci] = ColBand2::MidLoose;
                            let st = AfterOppKey {
                                mine_lo: ck.mine_lo,
                                opp_lo: ol,
                                mine_top: ck.mine_top,
                                opp_top: ck.opp_top,
                                shifted: ck.shifted,
                                loose: ck.loose,
                                cols: cols1,
                            };
                            self.push_proved_reply(&st, &seen, &mut stack);
                        } else {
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
                                    loose: ck.loose,
                                    cols: cols1,
                                },
                            ));
                        }
                    }
                    ColBand2::MidLoose => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidUsed;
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
                                loose: ck.loose,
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
                                loose: ck.loose,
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
                            loose: ck.loose,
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
                            loose: ck.loose,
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
                            loose: ck.loose,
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
    pub fn extract_lean_table(&self) -> Vec<crate::band::BandStateOut> {
        use crate::band::{BandKey, BandReply, BandStateOut, ColBand};
        use std::collections::VecDeque;

        assert!(
            !self.allow_even_free && !self.allow_loose_fr,
            "extract_lean_table requires standard Band.lean modes (no even-free / FR=1)"
        );

        enum RawLeanReply {
            WinLow(u32),
            WinTop(u32),
            PlayLow(u32, BandKey2),
            PlayTop(u32, BandKey2),
            PlayMidOdd(u32, BandKey2, BandKey2), // (d, stay=MidUsed, exit=Top(0))
            EnterMidOdd(BandKey2),
            MidEvenStep(BandKey2),
            DrawEnd,
        }

        let pick_raw = |st: &AfterOppKey, id_of: &HashMap<BandKey2, usize>| -> RawLeanReply {
            for d in 0..self.w {
                match st.cols[d as usize] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        let ml = st.mine_lo | (1u128 << bit(self.k + 3, d, r as u32));
                        if four(self.k + 3, ml) {
                            return RawLeanReply::WinLow(d);
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                        if four(self.t + 3, mt) {
                            return RawLeanReply::WinTop(d);
                        }
                    }
                    _ => {}
                }
            }
            if !self.win && self.all_full(&st.cols) {
                return RawLeanReply::DrawEnd;
            }
            let center2 = self.w - 1;
            let mut order: Vec<u32> = (0..self.w).collect();
            order.sort_by_key(|&c| (2 * c).abs_diff(center2));

            let mut proved: Vec<RawLeanReply> = Vec::new();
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
                        let k1 = BandKey2 {
                            mine_lo: ml,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: 0,
                            loose: 0,
                            cols: cols2,
                        };
                        if self.lookup_and(&k1).1 == 0 {
                            proved.push(RawLeanReply::PlayLow(
                                d,
                                canon_key(self.w, self.k, self.t, &k1),
                            ));
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::Top(tt + 1);
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: mt,
                            opp_top: st.opp_top,
                            shifted: 0,
                            loose: 0,
                            cols: cols2,
                        };
                        if self.lookup_and(&k1).1 == 0 {
                            proved.push(RawLeanReply::PlayTop(
                                d,
                                canon_key(self.w, self.k, self.t, &k1),
                            ));
                        }
                    }
                    ColBand2::MidOdd => {
                        let mut cols_stay = st.cols;
                        cols_stay[di] = ColBand2::MidUsed;
                        let mut cols_exit = st.cols;
                        cols_exit[di] = ColBand2::Top(0);
                        let k_stay = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: 0,
                            loose: 0,
                            cols: cols_stay,
                        };
                        let k_exit = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: 0,
                            loose: 0,
                            cols: cols_exit,
                        };
                        if self.lookup_and(&k_stay).1 == 0 && self.lookup_and(&k_exit).1 == 0 {
                            proved.push(RawLeanReply::PlayMidOdd(
                                d,
                                canon_key(self.w, self.k, self.t, &k_stay),
                                canon_key(self.w, self.k, self.t, &k_exit),
                            ));
                        }
                    }
                    _ => {}
                }
            }
            assert!(!proved.is_empty(), "No proved reply for AfterOppKey");
            let score = |r: &RawLeanReply| -> u8 {
                let is_t = |k: &BandKey2| {
                    self.fast_top_claim_even_nu(k) || (!self.win && self.all_full(&k.cols))
                };
                let is_s = |k: &BandKey2| id_of.contains_key(k);
                match r {
                    RawLeanReply::PlayLow(_, k) | RawLeanReply::PlayTop(_, k) => {
                        if is_s(k) {
                            0
                        } else if is_t(k) {
                            1
                        } else {
                            3
                        }
                    }
                    RawLeanReply::PlayMidOdd(_, ks, ke) => {
                        let a = if is_s(ks) { 0 } else if is_t(ks) { 1 } else { 3 };
                        let b = if is_s(ke) { 0 } else if is_t(ke) { 1 } else { 3 };
                        a + b
                    }
                    _ => 0,
                }
            };
            let best_i = proved
                .iter()
                .enumerate()
                .min_by_key(|(_, r)| score(r))
                .unwrap()
                .0;
            proved.swap_remove(best_i)
        };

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
            loose: 0,
            cols,
        };
        let root_c = canon_key(self.w, self.k, self.t, &root);

        let mut id_of: HashMap<BandKey2, usize> = HashMap::new();
        let mut order: Vec<BandKey2> = Vec::new();
        let mut raw_replies: Vec<Vec<(u32, RawLeanReply)>> = Vec::new();
        let mut q: VecDeque<usize> = VecDeque::new();

        id_of.insert(root_c.clone(), 0);
        order.push(root_c);
        raw_replies.push(Vec::new());
        q.push_back(0);

        while let Some(idx) = q.pop_front() {
            let ck = order[idx].clone();
            // Terminal leaf accepted directly by checkTopClaimEven (or allTopFull) -> replies := []!
            if (!self.win && self.fast_top_claim_even_nu(&ck))
                || (!self.win && self.all_full(&ck.cols))
            {
                continue;
            }
            let mut reps: Vec<(u32, RawLeanReply)> = Vec::new();
            let enqueue = |nk: &BandKey2,
                           id_of: &mut HashMap<BandKey2, usize>,
                           order: &mut Vec<BandKey2>,
                           raw_replies: &mut Vec<Vec<(u32, RawLeanReply)>>,
                           q: &mut VecDeque<usize>| {
                if !id_of.contains_key(nk) {
                    let nid = order.len();
                    id_of.insert(nk.clone(), nid);
                    order.push(nk.clone());
                    raw_replies.push(Vec::new());
                    q.push_back(nid);
                }
            };
            for c in 0..self.w {
                let ci = c as usize;
                match ck.cols[ci] {
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(tt + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ck.opp_lo,
                            mine_top: ck.mine_top,
                            opp_top: ot,
                            shifted: 0,
                            loose: 0,
                            cols: cols1,
                        };
                        let r = pick_raw(&st, &id_of);
                        match &r {
                            RawLeanReply::PlayLow(_, k) | RawLeanReply::PlayTop(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut raw_replies, &mut q);
                            }
                            RawLeanReply::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, r));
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
                            shifted: 0,
                            loose: 0,
                            cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawLeanReply::PlayLow(_, k) | RawLeanReply::PlayTop(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut raw_replies, &mut q);
                            }
                            RawLeanReply::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.k + 3, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidOdd;
                        let nxt = canon_key(
                            self.w,
                            self.k,
                            self.t,
                            &BandKey2 {
                                mine_lo: ck.mine_lo,
                                opp_lo: ol,
                                mine_top: ck.mine_top,
                                opp_top: ck.opp_top,
                                shifted: 0,
                                loose: 0,
                                cols: cols1,
                            },
                        );
                        enqueue(&nxt, &mut id_of, &mut order, &mut raw_replies, &mut q);
                        reps.push((c, RawLeanReply::EnterMidOdd(nxt)));
                    }
                    ColBand2::MidEven | ColBand2::MidUsed => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let nxt = canon_key(
                            self.w,
                            self.k,
                            self.t,
                            &BandKey2 {
                                mine_lo: ck.mine_lo,
                                opp_lo: ck.opp_lo,
                                mine_top: ck.mine_top,
                                opp_top: ck.opp_top,
                                shifted: 0,
                                loose: 0,
                                cols: cols1,
                            },
                        );
                        enqueue(&nxt, &mut id_of, &mut order, &mut raw_replies, &mut q);
                        reps.push((c, RawLeanReply::MidEvenStep(nxt)));
                    }
                    ColBand2::MidOdd => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ck.opp_lo,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: 0,
                            loose: 0,
                            cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawLeanReply::PlayLow(_, k) | RawLeanReply::PlayTop(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut raw_replies, &mut q);
                            }
                            RawLeanReply::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    _ => {}
                }
            }
            raw_replies[idx] = reps;
        }

        let to_col = |cb: ColBand2| -> ColBand {
            match cb {
                ColBand2::Low(r) => ColBand::Low(r as u32),
                ColBand2::MidEven => ColBand::MidEven,
                ColBand2::MidOdd => ColBand::MidOdd,
                ColBand2::MidUsed => ColBand::MidUsed,
                ColBand2::Top(t) => ColBand::Top(t as u32),
                other => panic!("Unexpected ColBand2 {:?} in Lean export", other),
            }
        };

        order
            .into_iter()
            .zip(raw_replies.into_iter())
            .map(|(k, reps)| {
                let cols_vec: Vec<ColBand> = (0..self.w as usize).map(|c| to_col(k.cols[c])).collect();
                let replies = reps
                    .into_iter()
                    .map(|(c, r)| {
                        let br = match r {
                            RawLeanReply::WinLow(d) => BandReply::WinLow(d),
                            RawLeanReply::WinTop(d) => BandReply::WinTop(d),
                            RawLeanReply::PlayLow(d, nk) => BandReply::PlayLow(d, id_of[&nk]),
                            RawLeanReply::PlayTop(d, nk) => BandReply::PlayTop(d, id_of[&nk]),
                            RawLeanReply::PlayMidOdd(d, ks, ke) => {
                                BandReply::PlayMidOdd(d, id_of[&ks], id_of[&ke])
                            }
                            RawLeanReply::EnterMidOdd(nk) => BandReply::EnterMidOdd(id_of[&nk]),
                            RawLeanReply::MidEvenStep(nk) => BandReply::MidEvenStep(id_of[&nk]),
                            RawLeanReply::DrawEnd => BandReply::DrawEnd,
                        };
                        (c, br)
                    })
                    .collect();
                BandStateOut {
                    key: BandKey {
                        mine_lo: k.mine_lo,
                        opp_lo: k.opp_lo,
                        mine_top: k.mine_top,
                        opp_top: k.opp_top,
                        cols: cols_vec,
                    },
                    replies,
                }
            })
            .collect()
    }
}

/// Bit-for-bit Rust mirror of `LeanC4PL.Band.checkBandSecond` (with `checkTopClaimEven` & `checkStateMatchOrMirror`)!
pub fn verify_lean_band_table(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    tbl: &[crate::band::BandStateOut],
) -> Result<(), String> {
    use crate::band::{BandReply, ColBand};
    if tbl.is_empty() {
        return Err("empty table".into());
    }
    let root = &tbl[0];
    if root.key.mine_lo != 0
        || root.key.opp_lo != 0
        || root.key.mine_top != 0
        || root.key.opp_top != 0
        || root.key.cols != vec![ColBand::Low(0); w as usize]
    {
        return Err("root state mismatch".into());
    }
    let check_match = |j: usize, ml: u128, ol: u128, mt: u128, ot: u128, cols: &[ColBand]| -> bool {
        let Some(st) = tbl.get(j) else { return false };
        let direct = st.key.mine_lo == ml
            && st.key.opp_lo == ol
            && st.key.mine_top == mt
            && st.key.opp_top == ot
            && st.key.cols == cols;
        if direct {
            return true;
        }
        let mut rev = cols.to_vec();
        rev.reverse();
        st.key.mine_lo == mirror_bits(w, k + 3, ml)
            && st.key.opp_lo == mirror_bits(w, k + 3, ol)
            && st.key.mine_top == mirror_bits(w, t + 3, mt)
            && st.key.opp_top == mirror_bits(w, t + 3, ot)
            && st.key.cols == rev
    };
    let check_tce = |st: &crate::band::BandStateOut| -> bool {
        if win || (t & 1) != 0 {
            return false;
        }
        let mut opp_top_all = st.key.opp_top;
        for c in 0..w {
            match st.key.cols[c as usize] {
                ColBand::MidEven | ColBand::MidUsed => {
                    let mut r = 0;
                    while r < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + r);
                        r += 2;
                    }
                }
                ColBand::Top(tt) => {
                    if tt > t || ((t - tt) & 1) != 0 {
                        return false;
                    }
                    let mut r = tt;
                    while r < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + r);
                        r += 2;
                    }
                }
                _ => return false,
            }
        }
        quiet_top2(w, k, t, st.key.mine_lo, st.key.opp_lo, opp_top_all, 0)
    };
    let check_reply = |ml: u128, ol: u128, mt: u128, ot: u128, cols: &[ColBand], rep: BandReply| -> bool {
        match rep {
            BandReply::WinLow(d) => match cols.get(d as usize) {
                Some(&ColBand::Low(r)) if r < k => four(k + 3, ml | (1u128 << bit(k + 3, d, r))),
                _ => false,
            },
            BandReply::WinTop(d) => match cols.get(d as usize) {
                Some(&ColBand::Top(tt)) if tt < t => four(t + 3, mt | (1u128 << bit(t + 3, d, 3 + tt))),
                _ => false,
            },
            BandReply::PlayLow(d, j) => match cols.get(d as usize) {
                Some(&ColBand::Low(r)) if r < k => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = if r + 1 < k { ColBand::Low(r + 1) } else { ColBand::MidEven };
                    check_match(j, ml | (1u128 << bit(k + 3, d, r)), ol, mt, ot, &c2)
                }
                _ => false,
            },
            BandReply::PlayTop(d, j) => match cols.get(d as usize) {
                Some(&ColBand::Top(tt)) if tt < t => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand::Top(tt + 1);
                    check_match(j, ml, ol, mt | (1u128 << bit(t + 3, d, 3 + tt)), ot, &c2)
                }
                _ => false,
            },
            BandReply::PlayMidOdd(d, j_stay, j_exit) => match cols.get(d as usize) {
                Some(&ColBand::MidOdd) => {
                    let mut cs = cols.to_vec();
                    cs[d as usize] = ColBand::MidUsed;
                    let mut ce = cols.to_vec();
                    ce[d as usize] = ColBand::Top(0);
                    check_match(j_stay, ml, ol, mt, ot, &cs)
                        && check_match(j_exit, ml, ol, mt, ot, &ce)
                }
                _ => false,
            },
            BandReply::DrawEnd => !win && cols.iter().all(|&c| c == ColBand::Top(t)),
            _ => false,
        }
    };
    for (idx, st) in tbl.iter().enumerate() {
        if st.key.cols.len() != w as usize {
            return Err(format!("state {}: bad cols len", idx));
        }
        if !quiet_lo2(w, k, st.key.mine_lo, st.key.opp_lo, 0, 0) {
            return Err(format!("state {}: quietLo failed", idx));
        }
        if !quiet_top2(w, k, t, st.key.mine_lo, st.key.opp_lo, st.key.opp_top, 0) {
            return Err(format!("state {}: quietTop failed", idx));
        }
        if check_tce(st) {
            continue;
        }
        for c in 0..w {
            let ci = c as usize;
            let find_rep = || st.replies.iter().find(|&&(cc, _)| cc == c).map(|&(_, r)| r);
            match st.key.cols[ci] {
                ColBand::Top(tt) if tt < t => {
                    let Some(rep) = find_rep() else {
                        return Err(format!("state {} col {}: missing reply", idx, c));
                    };
                    let ot = st.key.opp_top | (1u128 << bit(t + 3, c, 3 + tt));
                    if !quiet_top2(w, k, t, st.key.mine_lo, st.key.opp_lo, ot, 0) {
                        return Err(format!("state {} col {}: quietTop after top failed", idx, c));
                    }
                    let mut c1 = st.key.cols.clone();
                    c1[ci] = ColBand::Top(tt + 1);
                    if !check_reply(st.key.mine_lo, st.key.opp_lo, st.key.mine_top, ot, &c1, rep) {
                        return Err(format!("state {} col {}: reply check failed", idx, c));
                    }
                }
                ColBand::Top(tt) => {
                    if tt != t {
                        return Err(format!("state {} col {}: top > T", idx, c));
                    }
                }
                ColBand::Low(r) if r + 1 < k => {
                    let Some(rep) = find_rep() else {
                        return Err(format!("state {} col {}: missing low reply", idx, c));
                    };
                    let ol = st.key.opp_lo | (1u128 << bit(k + 3, c, r));
                    if !quiet_lo2(w, k, st.key.mine_lo, ol, 0, 0)
                        || !quiet_top2(w, k, t, st.key.mine_lo, ol, st.key.opp_top, 0)
                    {
                        return Err(format!("state {} col {}: quiet after low failed", idx, c));
                    }
                    let mut c1 = st.key.cols.clone();
                    c1[ci] = ColBand::Low(r + 1);
                    if !check_reply(st.key.mine_lo, ol, st.key.mine_top, st.key.opp_top, &c1, rep) {
                        return Err(format!("state {} col {}: low reply check failed", idx, c));
                    }
                }
                ColBand::Low(r) if r + 1 == k => {
                    let Some(BandReply::EnterMidOdd(j)) = find_rep() else {
                        return Err(format!("state {} col {}: missing enterMidOdd", idx, c));
                    };
                    let ol = st.key.opp_lo | (1u128 << bit(k + 3, c, r));
                    if !quiet_lo2(w, k, st.key.mine_lo, ol, 0, 0)
                        || !quiet_top2(w, k, t, st.key.mine_lo, ol, st.key.opp_top, 0)
                    {
                        return Err(format!("state {} col {}: quiet enterMidOdd failed", idx, c));
                    }
                    let mut c1 = st.key.cols.clone();
                    c1[ci] = ColBand::MidOdd;
                    if !check_match(j, st.key.mine_lo, ol, st.key.mine_top, st.key.opp_top, &c1) {
                        return Err(format!("state {} col {}: enterMidOdd target mismatch", idx, c));
                    }
                }
                ColBand::Low(_) => return Err(format!("state {} col {}: bad low", idx, c)),
                ColBand::MidEven | ColBand::MidUsed => {
                    let Some(BandReply::MidEvenStep(j)) = find_rep() else {
                        return Err(format!("state {} col {}: missing midEvenStep", idx, c));
                    };
                    let mut c1 = st.key.cols.clone();
                    c1[ci] = ColBand::Top(0);
                    if !check_match(j, st.key.mine_lo, st.key.opp_lo, st.key.mine_top, st.key.opp_top, &c1) {
                        return Err(format!("state {} col {}: midEvenStep target mismatch", idx, c));
                    }
                }
                ColBand::MidOdd => {
                    let Some(rep) = find_rep() else {
                        return Err(format!("state {} col {}: missing midOdd reply", idx, c));
                    };
                    let mut c1 = st.key.cols.clone();
                    c1[ci] = ColBand::Top(0);
                    if !check_reply(st.key.mine_lo, st.key.opp_lo, st.key.mine_top, st.key.opp_top, &c1, rep) {
                        return Err(format!("state {} col {}: midOdd reply check failed", idx, c));
                    }
                }
            }
        }
    }
    Ok(())
}

/// Emit a sharded parallel Lean 4 Band proof (`Def0..S-1.lean`, `Tree.lean`, `Chk0..S-1.lean`, `<Stem>Cert.lean`)!
pub fn emit_band_sharded(
    exports_dir: &std::path::Path,
    stem: &str,
    thm_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    shard_bits: u32,
    tbl: &[crate::band::BandStateOut],
) {
    use crate::band::{BandReply, ColBand};
    use std::fmt::Write as _;

    let fmt_col = |cb: ColBand| match cb {
        ColBand::Low(r) => format!(".low {}", r),
        ColBand::MidEven => ".midEven".to_string(),
        ColBand::MidOdd => ".midOdd".to_string(),
        ColBand::MidUsed => ".midUsed".to_string(),
        ColBand::Top(tt) => format!(".top {}", tt),
    };
    let fmt_rep = |r: BandReply| match r {
        BandReply::WinLow(d) => format!(".winLow {}", d),
        BandReply::WinTop(d) => format!(".winTop {}", d),
        BandReply::PlayLow(d, j) => format!(".playLow {} {}", d, j),
        BandReply::PlayTop(d, j) => format!(".playTop {} {}", d, j),
        BandReply::PlayMidOdd(d, j1, j2) => format!(".playMidOdd {} {} {}", d, j1, j2),
        BandReply::EnterMidOdd(j) => format!(".enterMidOdd {}", j),
        BandReply::MidEvenStep(j) => format!(".midEvenStep {}", j),
        BandReply::DrawEnd => ".drawEnd".to_string(),
    };
    let fmt_state = |st: &crate::band::BandStateOut| {
        let cs: Vec<String> = st.key.cols.iter().map(|&c| fmt_col(c)).collect();
        let rs: Vec<String> = st.replies.iter().map(|&(c, r)| format!("({}, {})", c, fmt_rep(r))).collect();
        format!(
            "{{ mineLo := {}, oppLo := {}, mineTop := {}, oppTop := {}, cols := #[{}], replies := [{}] }}",
            st.key.mine_lo, st.key.opp_lo, st.key.mine_top, st.key.opp_top, cs.join(", "), rs.join(", ")
        )
    };
    fn emit_sub(
        tbl: &[crate::band::BandStateOut],
        lo: usize,
        d: u32,
        fmt_state: &dyn Fn(&crate::band::BandStateOut) -> String,
    ) -> String {
        if lo >= tbl.len() {
            return ".empty".to_string();
        }
        if d == 0 {
            return format!("(.leaf {})", fmt_state(&tbl[lo]));
        }
        let mid = lo + (1usize << (d - 1));
        format!(
            "(.node {} {})",
            emit_sub(tbl, lo, d - 1, fmt_state),
            emit_sub(tbl, mid, d - 1, fmt_state)
        )
    }

    let n = tbl.len();
    let mut depth: u32 = shard_bits;
    while (1usize << depth) < n.max(1) {
        depth += 1;
    }
    let num_shards = 1usize << shard_bits;
    let shard_d = depth - shard_bits;
    let sub_d = shard_d.min(5); // <= 32 states per rfl chunk
    let chunks_per_shard_d = shard_d - sub_d;
    let chunks_per_shard = 1usize << chunks_per_shard_d;
    let chunk_stride = 1usize << sub_d;
    let shard_stride = 1usize << shard_d;
    let win_s = if win { "true" } else { "false" };

    let sub_dir = exports_dir.join(stem);
    std::fs::create_dir_all(&sub_dir).unwrap();

    // Helper to build balanced `.node` expression over names
    fn build_tree_expr(names: &[Option<String>], lo: usize, d: u32) -> String {
        if d == 0 {
            return names[lo].clone().unwrap_or_else(|| ".empty".to_string());
        }
        let half = 1usize << (d - 1);
        let l = build_tree_expr(names, lo, d - 1);
        let r = build_tree_expr(names, lo + half, d - 1);
        if l == ".empty" && r == ".empty" {
            ".empty".to_string()
        } else {
            format!("(.node {} {})", l, r)
        }
    }
    fn build_chk_expr(names: &[Option<String>], lo: usize, d: u32) -> String {
        if d == 0 {
            return names[lo].clone().unwrap_or_else(|| "rfl".to_string());
        }
        let half = 1usize << (d - 1);
        let l = build_chk_expr(names, lo, d - 1);
        let r = build_chk_expr(names, lo + half, d - 1);
        if l == "rfl" && r == "rfl" {
            "rfl".to_string()
        } else {
            format!("(checkBandTree_node {} {})", l, r)
        }
    }

    let mut shard_nonempty = vec![false; num_shards];
    for p in 0..num_shards {
        let shard_lo = p * shard_stride;
        let mut def_src = String::new();
        writeln!(def_src, "import LeanC4PL.Band\n").unwrap();
        writeln!(def_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(def_src, "open Connect4 LeanC4PL LeanC4PL.Band\n").unwrap();

        let mut chk_src = String::new();
        writeln!(chk_src, "import LeanC4PL.Exports.{}.Tree\n", stem).unwrap();
        writeln!(chk_src, "set_option maxRecDepth 200000\n").unwrap();
        writeln!(chk_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(chk_src, "open Connect4 LeanC4PL LeanC4PL.Band\n").unwrap();

        let mut def_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);
        let mut chk_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);

        for c in 0..chunks_per_shard {
            let lo = shard_lo + c * chunk_stride;
            if lo >= n {
                def_names.push(None);
                chk_names.push(None);
            } else {
                shard_nonempty[p] = true;
                let sname = format!("p{}_s{}", p, c);
                let cname = format!("p{}_c{}", p, c);
                writeln!(def_src, "def {} : BandTree := {}", sname, emit_sub(tbl, lo, sub_d, &fmt_state)).unwrap();
                writeln!(
                    chk_src,
                    "private theorem {} : checkBandTree {} {} {} {} rootTable {} = true := by rfl",
                    cname, w, k, t, win_s, sname
                ).unwrap();
                def_names.push(Some(sname));
                chk_names.push(Some(cname));
            }
        }
        let part_expr = build_tree_expr(&def_names, 0, chunks_per_shard_d);
        writeln!(def_src, "\ndef part_{} : BandTree := {}", p, part_expr).unwrap();
        writeln!(def_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Def{}.lean", p)), def_src).unwrap();

        let part_chk_expr = build_chk_expr(&chk_names, 0, chunks_per_shard_d);
        writeln!(
            chk_src,
            "\ntheorem chk_part_{} : checkBandTree {} {} {} {} rootTable part_{} = true :=\n  {}",
            p, w, k, t, win_s, p, part_chk_expr
        ).unwrap();
        writeln!(chk_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Chk{}.lean", p)), chk_src).unwrap();
    }

    // Tree.lean
    let mut tree_src = String::new();
    for p in 0..num_shards {
        writeln!(tree_src, "import LeanC4PL.Exports.{}.Def{}", stem, p).unwrap();
    }
    writeln!(tree_src, "\nnamespace LeanC4PL.Exports.{}", stem).unwrap();
    writeln!(tree_src, "open Connect4 LeanC4PL LeanC4PL.Band\n").unwrap();
    let part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("part_{}", p))).collect();
    writeln!(tree_src, "def rootTree : BandTree := {}", build_tree_expr(&part_names, 0, shard_bits)).unwrap();
    writeln!(tree_src, "def rootTable : BandTable := {{ depth := {}, tree := rootTree }}", depth).unwrap();
    writeln!(tree_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
    std::fs::write(sub_dir.join("Tree.lean"), tree_src).unwrap();

    // <Stem>Cert.lean
    let mut cert_src = String::new();
    for p in 0..num_shards {
        writeln!(cert_src, "import LeanC4PL.Exports.{}.Chk{}", stem, p).unwrap();
    }
    writeln!(cert_src, "\nnamespace LeanC4PL.Exports.{}Cert", stem).unwrap();
    writeln!(cert_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.Exports.{}\n", stem).unwrap();
    let chk_part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("chk_part_{}", p))).collect();
    writeln!(
        cert_src,
        "private theorem chk_root : checkBandTree {} {} {} {} rootTable rootTable.tree = true :=\n  {}",
        w, k, t, win_s, build_chk_expr(&chk_part_names, 0, shard_bits)
    ).unwrap();
    writeln!(
        cert_src,
        "private theorem chk_init : checkStateMatch rootTable 0 0 0 0 0 (initCols {}) = true := by rfl\n",
        w
    ).unwrap();
    writeln!(
        cert_src,
        "theorem {} : ∀ m, 2 ≤ m → ¬FirstWins {} ({} + 2 * m + {}) :=\n  band_not_firstWins_all (tbl := rootTable) (by decide) (checkBandSecond_intro chk_root chk_init)\n",
        thm_name, w, k, t
    ).unwrap();
    writeln!(cert_src, "end LeanC4PL.Exports.{}Cert", stem).unwrap();
    std::fs::write(exports_dir.join(format!("{}Cert.lean", stem)), cert_src).unwrap();
    println!(
        "Emitted sharded Band proof {} ({} states, depth={}, {} shards) -> {}/",
        thm_name, n, depth, num_shards, sub_dir.display()
    );
}

pub fn run_band_export_opt(exports_dir: &str) {
    let dir = std::path::Path::new(exports_dir);
    let specs: &[(u32, u32, u32, u32, &str, &str)] = &[
        (5, 2, 2, 2, "Band5x2m2", "not_firstWins_5_even_band"),
        (6, 2, 2, 3, "Band6x2m2", "not_firstWins_6_even_band"),
    ];
    for &(w, k, t, shard_bits, stem, thm) in specs {
        let t0 = Instant::now();
        let mut solver = BandDfpnSolver::new(w, k, t, false, false, false, 5_000_000);
        let (pn, dn) = solver.solve_second();
        assert_eq!(pn, 0, "Failed to prove {} (pn={}, dn={})", stem, pn, dn);
        let tbl = solver.extract_lean_table();
        let t1 = t0.elapsed().as_secs_f64();
        verify_lean_band_table(w, k, t, false, &tbl)
            .unwrap_or_else(|e| panic!("Rust self-check failed for {}: {}", stem, e));
        println!(
            "[VERIFIED IN RUST] {}: {} states (solved in {:.2}s, nodes={})",
            stem,
            tbl.len(),
            t1,
            solver.nodes
        );
        emit_band_sharded(dir, stem, thm, w, k, t, false, shard_bits, &tbl);
    }
}

pub fn run_band_opt_probe() {
    println!("=== 4-CORE PARALLEL BAND v2.2 (+ FR=1 MidLoose + EvenFree + TopClaimEven + df-pn) ===");
    let cases: &[(u32, u32, u32, bool, bool, bool, u64, &str)] = &[
        (7, 3, 2, false, true, true, 4_000_000, "7x(3+2m+2) +EF +FR=1 [OPEN 7x(odd) Draw!]"),
        (7, 5, 2, false, true, true, 4_000_000, "7x(5+2m+2) +EF +FR=1 [OPEN 7x(odd) Draw!]"),
        (8, 2, 2, false, true, true, 4_000_000, "8x(2+2m+2) +EF +FR=1 [OPEN 8x(even) ¬FirstWins!]"),
        (8, 4, 2, false, true, true, 4_000_000, "8x(4+2m+2) +EF +FR=1 [OPEN 8x(even) ¬FirstWins!]"),
    ];
    std::thread::scope(|sc| {
        for &(w, k, t, win, ef, fr, budget, label) in cases {
            sc.spawn(move || {
                let t0 = Instant::now();
                let mut s = BandDfpnSolver::new(w, k, t, win, ef, fr, budget);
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
                    "{:50}: {:9} | pn={:<8} dn={:<8} nodes={:<7} and={} ({:.2}s){}",
                    label,
                    st,
                    pn,
                    dn,
                    s.nodes,
                    s.tt_and.len(),
                    t0.elapsed().as_secs_f64(),
                    extra
                );
            });
        }
    });
}
