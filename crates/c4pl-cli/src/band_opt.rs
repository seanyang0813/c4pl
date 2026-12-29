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

pub const MAX_BAND_W: usize = 12;

#[derive(Clone, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct BandKey2 {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub shifted: u16, // columns that entered MidEvenShifted (q may get odd middle rows including K+2m-1)
    pub loose: u16,   // columns that entered MidLoose (`FR=1`: row K is an unsupported cell for q!)
    pub cols: [ColBand2; MAX_BAND_W],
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

/// Bit-parallel mask of single-cell completions that form a 4-in-a-row with `m`
/// (requires `m` to have 0 bits on sentinel rows and above `w * (h + 1)`).
#[inline]
fn winning_squares(h: u32, m: u128) -> u128 {
    let dirs = [1u32, h + 1, h + 2, h];
    let mut win_sq = 0u128;
    for d in dirs {
        if d * 3 >= 128 {
            continue;
        }
        let m1 = m << d;
        let m2 = m << (2 * d);
        let m3 = m << (3 * d);
        let r1 = m >> d;
        let r2 = m >> (2 * d);
        let r3 = m >> (3 * d);
        let t_hi = m1 & m2;
        let t_lo = r1 & r2;
        win_sq |= (t_hi & m3) | (t_hi & r1) | (m1 & t_lo) | (r3 & t_lo);
    }
    win_sq
}

fn rows_mask(h: u32, k: u32, w: u32) -> u128 {
    let col_bits = (1u128 << k) - 1;
    let mut acc = 0u128;
    for c in 0..w {
        acc |= col_bits << (c * (h + 1));
    }
    acc
}

fn row_mask_lo(w: u32, h_lo: u32, k: u32) -> u128 {
    rows_mask(h_lo, k, w) ^ rows_mask(h_lo, k - 1, w)
}

#[inline]
fn col_row_k1_lo(w: u32, h_lo: u32, k: u32, mask16: u16) -> u128 {
    if mask16 == 0 {
        return 0;
    }
    let mut acc = 0u128;
    for c in 0..w {
        if ((mask16 >> c) & 1) != 0 {
            acc |= 1u128 << bit(h_lo, c, k - 1);
        }
    }
    acc
}

/// Sound bottom-zone quietness with `shifted` (even-row free move) AND `loose` (`FR=1`) support:
/// - Standard (`h_lo = K + 3`, `loose = 0`): unsupported cells are `< K`, so any line lies in `0 .. K + 2`.
/// - With `FR=1` (`h_lo = K + 4`): row `K` can be unsupported (`loose_k`), so a diagonal line through
///   row `K` can reach row `K + 3` (`<< 4`), which still stays strictly below `Top(0) = K + 2*m` for `m >= 2`!
/// - Unshifted `p` at `K-1`: `q` can only get even offsets above `K`: `K` (`<< 1`), `K+2` (`<< 3`).
/// - Shifted `p` at `K-1`: `q` can get `K, K+1, K+2` (and `K+3` when `h_lo >= K + 4`).
/// - `q` at `K-1` (normal): `p` answered at `K`, so `q` can get `K+1, K+2` (and `K+3` when `h_lo >= K + 4`).
/// - `q` at `K-1` (`loose` / `FR=1`): `q` can ALSO get row `K` (`ml << 1`) AS AN UNSUPPORTED CELL (in `v` and vertical `hit(1)`).
fn quiet_lo2(w: u32, h_lo: u32, k: u32, mine_lo: u128, opp_lo: u128, shifted: u16, loose: u16) -> bool {
    let rm = row_mask_lo(w, h_lo, k);
    let mp = mine_lo & rm;
    let mq = opp_lo & rm;
    let ms = mp & col_row_k1_lo(w, h_lo, k, shifted);
    let ml = mq & col_row_k1_lo(w, h_lo, k, loose);
    let loose_k = ml << 1; // unsupported cell at row K!
    let mut highs = (mp << 1) | (mp << 3) | (ms << 2) | loose_k | (mq << 2) | (mq << 3);
    if h_lo >= k + 4 {
        highs |= (ms << 4) | (mq << 4);
    }
    let v = (opp_lo & ((opp_lo << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n = opp_lo | highs;
    !hit(1, opp_lo | loose_k)
        && !through(h_lo + 1, n, v)
        && !through(h_lo + 2, n, v)
        && !through(h_lo, n, v)
}

fn project_row_k1(w: u32, h_lo: u32, k: u32, t: u32, mask: u128) -> u128 {
    let mut acc = 0u128;
    for c in 0..w {
        if (mask >> bit(h_lo, c, k - 1)) & 1 == 1 {
            acc |= 1u128 << bit(t + 3, c, 0);
        }
    }
    acc
}

#[inline]
fn project_shifted_top(w: u32, t: u32, shifted: u16) -> u128 {
    if shifted == 0 {
        return 0;
    }
    let mut acc = 0u128;
    for c in 0..w {
        if ((shifted >> c) & 1) != 0 {
            acc |= 1u128 << bit(t + 3, c, 0);
        }
    }
    acc
}

/// Sound top-zone quietness with `shifted` (even-row free move) support.
#[inline]
fn quiet_top2(w: u32, h_lo: u32, k: u32, t: u32, mine_lo: u128, opp_lo: u128, opp_top: u128, shifted: u16) -> bool {
    if opp_top == 0 {
        return true;
    }
    let h = t + 3;
    let fp = project_row_k1(w, h_lo, k, t, mine_lo);
    let fq = project_row_k1(w, h_lo, k, t, opp_lo);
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

/// Exact `MidOdd` + `MidLoose/MidUsed` bottom-zone quietness (discovered via `band-gap-mine`!):
/// - Uninterrupted `MidOdd` (`mq`, `!shifted`, `!loose`): `p` owns `K, K+2, ...`, so `q` gets ONLY `K+1` (`<< 2`) and `K+3` (`<< 4`).
/// - `MidLoose -> MidUsed` (`ml = mq & loose`): `q` takes `K` (`<< 1`), `p` IMMEDIATELY answers `K+1, K+3, ...`,
///   so `q` gets ONLY `K` (`<< 1`) and `K+2` (`<< 3`) — NEVER `K+1` or `K+3`!
/// - `MidOdd -> MidUsed` via free move (`mq_sh = (mq & !ml) & shifted`): `q` can reach `K+1, K+2, K+3`.
#[inline]
fn quiet_lo2_exact(w: u32, h_lo: u32, k: u32, mine_lo: u128, opp_lo: u128, shifted: u16, loose: u16) -> bool {
    let rm = row_mask_lo(w, h_lo, k);
    let mp = mine_lo & rm;
    let mq = opp_lo & rm;
    let (highs, loose_k) = if shifted == 0 && loose == 0 {
        let mut h = (mp << 1) | (mp << 3) | (mq << 2);
        if h_lo >= k + 4 {
            h |= mq << 4;
        }
        (h, 0u128)
    } else {
        let ms = mp & col_row_k1_lo(w, h_lo, k, shifted);
        let ml = mq & col_row_k1_lo(w, h_lo, k, loose);
        let mq_non_loose = mq & !ml;
        let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted);
        let lk = ml << 1;
        let mut h = (mp << 1) | (mp << 3) | (ms << 2)
            | lk | (ml << 3)
            | (mq_non_loose << 2) | (mq_sh << 3);
        if h_lo >= k + 4 {
            h |= (ms << 4) | (mq_non_loose << 4);
        }
        (h, lk)
    };
    let v = (opp_lo & ((opp_lo << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n = opp_lo | highs;
    !hit(1, opp_lo | loose_k)
        && !through(h_lo + 1, n, v)
        && !through(h_lo + 2, n, v)
        && !through(h_lo, n, v)
}

/// Exact `MidOdd` + `MidLoose/MidUsed` top-zone quietness:
/// - Uninterrupted `MidOdd` (`fq_non_loose & !fq_sh`): `p` owns `K+2m-2` (`bit 1`), so `q` gets ONLY `bit 0` and `bit 2`.
/// - `MidLoose -> MidUsed` (`fl = fq & loose`): `p` owns `K+2m-3` (`bit 0`) and `K+2m-1` (`bit 2`),
///   so `q` gets ONLY `K+2m-2` (`fl << 1`), with NO vertical support into `T0`!
#[inline]
fn quiet_top2_exact(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    mine_lo: u128,
    opp_lo: u128,
    opp_top: u128,
    shifted: u16,
    loose: u16,
) -> bool {
    if opp_top == 0 {
        return true;
    }
    let h = t + 3;
    let fp = project_row_k1(w, h_lo, k, t, mine_lo);
    let fq = project_row_k1(w, h_lo, k, t, opp_lo);
    let fs = fp & project_shifted_top(w, t, shifted);
    let fl = fq & project_shifted_top(w, t, loose);
    let fq_non_loose = fq & !fl;
    let fq_sh = fq_non_loose & project_shifted_top(w, t, shifted);
    let f_odd_top = fq_non_loose | fs;
    let f_mid_even_q = fp | fs | fl | fq_sh;
    let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
    let v = opp_top & ((opp_top << 1) | (f_odd_top << 3));
    let n = opp_top | lows_top;
    !hit(1, opp_top | (f_odd_top << 2))
        && !through(h + 1, n, v)
        && !through(h + 2, n, v)
        && !through(h, n, v)
}

#[derive(Clone, Copy)]
struct OddBandCol {
    col: u8,
    lo_bit: u8,  // < 128 if Low(odd_rem) trigger bit in lo, else 255
    top_bit: u8, // < 128 if Top(odd_rem) or MidOdd/MidEvenShifted trigger bit in top, else 255
}

/// Unified generalized `BandBaseInverse` oracle (both `win = false` AND `win = true`, `T` even, `+EvenFree`):
/// - Accepts `Low(even_rem)`, `MidEven`, `MidUsed`, `MidLoose`, `Top(even_rem)` as even-remaining columns (`ClaimEven`).
/// - Pairs any EVEN count (`2, 4, 6, 8`) of odd-remaining columns (`Low(odd_rem)`, `Top(odd_rem)`, `MidOdd`, `MidEvenShifted`).
/// - Kills horizontal/diagonal 4-in-a-rows containing BOTH paired trigger squares `(u, v)` (`EqualColPair`),
///   checking all 3 perfect matchings when `n_odd == 4`.
/// - For `win = true` (`SecondWins`), also verifies a guaranteed Defender 4-in-a-row (`lo`, `top`, `even_cols`, `odd_cols`,
///   or double-threat fork on `{u, v}` when `n_odd == 2`).
/// Returns `Some(mate)` (`mate[c] = partner` for odd cols, `255` for even cols) when sound!
fn band_base_inverse_mate(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    win: bool,
    allow_even_free: bool,
    key: &BandKey2,
    p_sure: (u128, u128, u16, u16),
) -> Option<[u8; MAX_BAND_W]> {
    if (t & 1) != 0 || !allow_even_free {
        return None;
    }
    let (mut plo, mut ptop, even_cols, mut odd_cols) = p_sure;
    let mut mine_lo_all = key.mine_lo;
    let mut opp_lo_all = key.opp_lo;
    let mut opp_top_all = key.opp_top;
    let mut shifted_all = key.shifted;
    let mut loose_all = key.loose;
    let mut odds = [OddBandCol { col: 0, lo_bit: 255, top_bit: 255 }; MAX_BAND_W];
    let mut n_odd = 0usize;

    for c in 0..w {
        let ci = c as usize;
        match key.cols[ci] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                let rem = k - ru;
                if (rem & 1) == 0 {
                    let mut rr = ru;
                    while rr < k {
                        opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                        let mb = 1u128 << bit(h_lo, c, rr + 1);
                        mine_lo_all |= mb;
                        if win {
                            plo |= mb;
                        }
                        rr += 2;
                    }
                } else {
                    let lb = bit(h_lo, c, ru) as u8;
                    odds[n_odd] = OddBandCol { col: c as u8, lo_bit: lb, top_bit: 255 };
                    n_odd += 1;
                    opp_lo_all |= 1u128 << (lb as u32);
                    if ru + 1 == k {
                        loose_all |= 1u16 << c;
                    } else {
                        let mut rr = ru + 1;
                        while rr < k {
                            opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                            let mb = 1u128 << bit(h_lo, c, rr + 1);
                            mine_lo_all |= mb;
                            if win {
                                plo |= mb;
                            }
                            rr += 2;
                        }
                    }
                }
                if win {
                    plo |= 1u128 << bit(h_lo, c, k + 1);
                    if k + 3 < h_lo {
                        plo |= 1u128 << bit(h_lo, c, k + 3);
                    }
                    ptop |= 1u128 << bit(t + 3, c, 0);
                    ptop |= 1u128 << bit(t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidLoose => {
                loose_all |= 1u16 << c;
                if win {
                    plo |= 1u128 << bit(h_lo, c, k + 1);
                    if k + 3 < h_lo {
                        plo |= 1u128 << bit(h_lo, c, k + 3);
                    }
                    ptop |= 1u128 << bit(t + 3, c, 0);
                    ptop |= 1u128 << bit(t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidEven => {
                if win {
                    let has_p_k1 = ((key.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                    let is_sh = ((key.shifted >> c) & 1) != 0;
                    if has_p_k1 && !is_sh {
                        plo |= 1u128 << bit(h_lo, c, k + 1);
                        if k + 3 < h_lo {
                            plo |= 1u128 << bit(h_lo, c, k + 3);
                        }
                        ptop |= 1u128 << bit(t + 3, c, 0);
                        ptop |= 1u128 << bit(t + 3, c, 2);
                        odd_cols |= 1u16 << c;
                    } else {
                        ptop |= 1u128 << bit(t + 3, c, 2);
                    }
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidUsed => {
                if win {
                    ptop |= 1u128 << bit(t + 3, c, 2);
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                let tb = bit(t + 3, c, 2) as u8;
                odds[n_odd] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                n_odd += 1;
                shifted_all |= 1u16 << c;
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::Top(tt) => {
                let ttu = tt as u32;
                let rem = t - ttu;
                let mut tr = if (rem & 1) == 0 {
                    ttu
                } else {
                    let tb = bit(t + 3, c, 3 + ttu) as u8;
                    odds[n_odd] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                    n_odd += 1;
                    opp_top_all |= 1u128 << (tb as u32);
                    ttu + 1
                };
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
        }
    }

    if n_odd == 0 || (n_odd & 1) != 0 {
        return None;
    }

    // For `win = true` (`SecondWins`), verify Defender is guaranteed to win BEFORE checking matchings!
    if win {
        let base_win = four(h_lo, plo)
            || four(t + 3, ptop)
            || hit(1, even_cols as u128)
            || hit(1, odd_cols as u128);
        if !base_win {
            // Double-threat fork on the 2 paired odd cells `{u, v}` when `n_odd == 2`!
            if n_odd == 2 {
                let win_with = |o: OddBandCol| -> bool {
                    if o.lo_bit < 128 {
                        four(h_lo, plo | (1u128 << (o.lo_bit as u32)))
                    } else if o.top_bit < 128 && matches!(key.cols[o.col as usize], ColBand2::Top(_)) {
                        four(t + 3, ptop | (1u128 << (o.top_bit as u32)))
                    } else {
                        false
                    }
                };
                if !(win_with(odds[0]) && win_with(odds[1])) {
                    return None;
                }
            } else {
                return None;
            }
        }
    }

    // Precompute surviving non-vertical threat lines ONCE (vertical 4-in-a-row cannot be killed by cross-col pairs!)
    let rm = row_mask_lo(w, h_lo, k);
    let mp = mine_lo_all & rm;
    let mq = opp_lo_all & rm;
    let ms = mp & col_row_k1_lo(w, h_lo, k, shifted_all);
    let ml = mq & col_row_k1_lo(w, h_lo, k, loose_all);
    let mq_non_loose = mq & !ml;
    let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted_all);
    let loose_k = ml << 1;
    if hit(1, opp_lo_all | loose_k) {
        return None;
    }
    let mut highs = (mp << 1) | (mp << 3) | (ms << 2)
        | loose_k | (ml << 3)
        | (mq_non_loose << 2) | (mq_sh << 3);
    if h_lo >= k + 4 {
        highs |= (ms << 4) | (mq_non_loose << 4);
    }
    let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n_lo = opp_lo_all | highs;
    let lo_lines = [
        lines_in(h_lo + 1, n_lo) & lines_at(h_lo + 1, v_lo),
        lines_in(h_lo + 2, n_lo) & lines_at(h_lo + 2, v_lo),
        lines_in(h_lo, n_lo) & lines_at(h_lo, v_lo),
    ];

    let h_top = t + 3;
    let top_lines = if opp_top_all == 0 {
        [0u128; 3]
    } else {
        let fp = project_row_k1(w, h_lo, k, t, mine_lo_all);
        let fq = project_row_k1(w, h_lo, k, t, opp_lo_all);
        let fs = fp & project_shifted_top(w, t, shifted_all);
        let fl = fq & project_shifted_top(w, t, loose_all);
        let fq_non_loose = fq & !fl;
        let fq_sh = fq_non_loose & project_shifted_top(w, t, shifted_all);
        let f_odd_top = fq_non_loose | fs;
        if hit(1, opp_top_all | (f_odd_top << 2)) {
            return None;
        }
        let f_mid_even_q = fp | fs | fl | fq_sh;
        let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
        let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
        let n_top = opp_top_all | lows_top;
        [
            lines_in(h_top + 1, n_top) & lines_at(h_top + 1, v_top),
            lines_in(h_top + 2, n_top) & lines_at(h_top + 2, v_top),
            lines_in(h_top, n_top) & lines_at(h_top, v_top),
        ]
    };

    let lo_dirty = (lo_lines[0] | lo_lines[1] | lo_lines[2]) != 0;
    let top_dirty = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;

    // Fast path: zero surviving threat lines -> any pairing succeeds immediately!
    if !lo_dirty && !top_dirty {
        let mut mate = [255u8; MAX_BAND_W];
        let mut i = 0;
        while i + 1 < n_odd {
            let ca = odds[i].col;
            let cb = odds[i + 1].col;
            mate[ca as usize] = cb;
            mate[cb as usize] = ca;
            i += 2;
        }
        return Some(mate);
    }

    // Fast path for `n_odd == 2`: single pair `(0, 1)`.
    if n_odd == 2 {
        let a = odds[0];
        let b = odds[1];
        if lo_dirty {
            if a.lo_bit >= 128 || b.lo_bit >= 128 {
                return None;
            }
            let ma = 1u128 << (a.lo_bit as u32);
            let mb = 1u128 << (b.lo_bit as u32);
            let k0 = if lo_lines[0] != 0 { lines_at(h_lo + 1, ma) & lines_at(h_lo + 1, mb) } else { 0 };
            let k1 = if lo_lines[1] != 0 { lines_at(h_lo + 2, ma) & lines_at(h_lo + 2, mb) } else { 0 };
            let k2 = if lo_lines[2] != 0 { lines_at(h_lo, ma) & lines_at(h_lo, mb) } else { 0 };
            if ((lo_lines[0] & !k0) | (lo_lines[1] & !k1) | (lo_lines[2] & !k2)) != 0 {
                return None;
            }
        }
        if top_dirty {
            if a.top_bit >= 128 || b.top_bit >= 128 {
                return None;
            }
            let ma = 1u128 << (a.top_bit as u32);
            let mb = 1u128 << (b.top_bit as u32);
            let k0 = if top_lines[0] != 0 { lines_at(h_top + 1, ma) & lines_at(h_top + 1, mb) } else { 0 };
            let k1 = if top_lines[1] != 0 { lines_at(h_top + 2, ma) & lines_at(h_top + 2, mb) } else { 0 };
            let k2 = if top_lines[2] != 0 { lines_at(h_top, ma) & lines_at(h_top, mb) } else { 0 };
            if ((top_lines[0] & !k0) | (top_lines[1] & !k1) | (top_lines[2] & !k2)) != 0 {
                return None;
            }
        }
        let mut mate = [255u8; MAX_BAND_W];
        mate[a.col as usize] = b.col;
        mate[b.col as usize] = a.col;
        return Some(mate);
    }

    // Exact branch-and-bound killed-line perfect matching for all even `n_odd` in `4..=MAX_BAND_W`!
    // Precompute per-pair killed-line bitmasks and reject immediately if union cannot cover all dirty lines.
    #[derive(Clone, Copy)]
    struct KillPair {
        ia: u8,
        ib: u8,
        kl: [u128; 3],
        kt: [u128; 3],
    }
    let mut useful = [KillPair { ia: 0, ib: 0, kl: [0; 3], kt: [0; 3] }; 66];
    let mut n_useful = 0usize;
    let mut u_lo = [0u128; 3];
    let mut u_top = [0u128; 3];

    for ia in 0..n_odd {
        let a = odds[ia];
        let (a_lo0, a_lo1, a_lo2) = if lo_dirty && a.lo_bit < 128 {
            let ma = 1u128 << (a.lo_bit as u32);
            (
                if lo_lines[0] != 0 { lines_at(h_lo + 1, ma) & lo_lines[0] } else { 0 },
                if lo_lines[1] != 0 { lines_at(h_lo + 2, ma) & lo_lines[1] } else { 0 },
                if lo_lines[2] != 0 { lines_at(h_lo, ma) & lo_lines[2] } else { 0 },
            )
        } else {
            (0, 0, 0)
        };
        let (a_t0, a_t1, a_t2) = if top_dirty && a.top_bit < 128 {
            let ma = 1u128 << (a.top_bit as u32);
            (
                if top_lines[0] != 0 { lines_at(h_top + 1, ma) & top_lines[0] } else { 0 },
                if top_lines[1] != 0 { lines_at(h_top + 2, ma) & top_lines[1] } else { 0 },
                if top_lines[2] != 0 { lines_at(h_top, ma) & top_lines[2] } else { 0 },
            )
        } else {
            (0, 0, 0)
        };
        if (a_lo0 | a_lo1 | a_lo2 | a_t0 | a_t1 | a_t2) == 0 {
            continue;
        }
        for ib in (ia + 1)..n_odd {
            let b = odds[ib];
            let mut kl = [0u128; 3];
            if (a_lo0 | a_lo1 | a_lo2) != 0 && b.lo_bit < 128 {
                let mb = 1u128 << (b.lo_bit as u32);
                if a_lo0 != 0 { kl[0] = a_lo0 & lines_at(h_lo + 1, mb); }
                if a_lo1 != 0 { kl[1] = a_lo1 & lines_at(h_lo + 2, mb); }
                if a_lo2 != 0 { kl[2] = a_lo2 & lines_at(h_lo, mb); }
            }
            let mut kt = [0u128; 3];
            if (a_t0 | a_t1 | a_t2) != 0 && b.top_bit < 128 {
                let mb = 1u128 << (b.top_bit as u32);
                if a_t0 != 0 { kt[0] = a_t0 & lines_at(h_top + 1, mb); }
                if a_t1 != 0 { kt[1] = a_t1 & lines_at(h_top + 2, mb); }
                if a_t2 != 0 { kt[2] = a_t2 & lines_at(h_top, mb); }
            }
            if (kl[0] | kl[1] | kl[2] | kt[0] | kt[1] | kt[2]) != 0 {
                u_lo[0] |= kl[0]; u_lo[1] |= kl[1]; u_lo[2] |= kl[2];
                u_top[0] |= kt[0]; u_top[1] |= kt[1]; u_top[2] |= kt[2];
                useful[n_useful] = KillPair { ia: ia as u8, ib: ib as u8, kl, kt };
                n_useful += 1;
            }
        }
    }

    // Instant O(1) rejection if any surviving line cannot be killed by ANY pair!
    if ((lo_lines[0] & !u_lo[0]) | (lo_lines[1] & !u_lo[1]) | (lo_lines[2] & !u_lo[2])
        | (top_lines[0] & !u_top[0]) | (top_lines[1] & !u_top[1]) | (top_lines[2] & !u_top[2])) != 0
    {
        return None;
    }

    fn dfs_cover(
        useful: &[KillPair],
        used: u16,
        rem_lo: [u128; 3],
        rem_top: [u128; 3],
        chosen: &mut [(u8, u8); 6],
        n_chosen: &mut usize,
    ) -> bool {
        // Pick the first uncovered dirty line bit (exact set-cover branching: typically 1-3 pairs!)
        let (slot, target_bit) = if rem_lo[0] != 0 {
            (0usize, 1u128 << rem_lo[0].trailing_zeros())
        } else if rem_lo[1] != 0 {
            (1, 1u128 << rem_lo[1].trailing_zeros())
        } else if rem_lo[2] != 0 {
            (2, 1u128 << rem_lo[2].trailing_zeros())
        } else if rem_top[0] != 0 {
            (3, 1u128 << rem_top[0].trailing_zeros())
        } else if rem_top[1] != 0 {
            (4, 1u128 << rem_top[1].trailing_zeros())
        } else if rem_top[2] != 0 {
            (5, 1u128 << rem_top[2].trailing_zeros())
        } else {
            return true;
        };

        for p in useful {
            let bit_ab = (1u16 << p.ia) | (1u16 << p.ib);
            if (used & bit_ab) != 0 {
                continue;
            }
            let kills_target = match slot {
                0 => (p.kl[0] & target_bit) != 0,
                1 => (p.kl[1] & target_bit) != 0,
                2 => (p.kl[2] & target_bit) != 0,
                3 => (p.kt[0] & target_bit) != 0,
                4 => (p.kt[1] & target_bit) != 0,
                _ => (p.kt[2] & target_bit) != 0,
            };
            if !kills_target {
                continue;
            }
            chosen[*n_chosen] = (p.ia, p.ib);
            *n_chosen += 1;
            let nl = [rem_lo[0] & !p.kl[0], rem_lo[1] & !p.kl[1], rem_lo[2] & !p.kl[2]];
            let nt = [rem_top[0] & !p.kt[0], rem_top[1] & !p.kt[1], rem_top[2] & !p.kt[2]];
            if dfs_cover(useful, used | bit_ab, nl, nt, chosen, n_chosen) {
                return true;
            }
            *n_chosen -= 1;
        }
        false
    }

    let mut chosen = [(0u8, 0u8); 6];
    let mut n_chosen = 0usize;
    if !dfs_cover(&useful[..n_useful], 0, lo_lines, top_lines, &mut chosen, &mut n_chosen) {
        return None;
    }

    let mut mate = [255u8; MAX_BAND_W];
    let mut used = 0u16;
    for k_idx in 0..n_chosen {
        let (ia, ib) = chosen[k_idx];
        used |= (1u16 << ia) | (1u16 << ib);
        let ca = odds[ia as usize].col;
        let cb = odds[ib as usize].col;
        mate[ca as usize] = cb;
        mate[cb as usize] = ca;
    }
    // Pair any remaining unused odd indices arbitrarily (all dirty lines are already killed!)
    let mut prev: Option<usize> = None;
    for i in 0..n_odd {
        if ((used >> i) & 1) == 0 {
            if let Some(a) = prev.take() {
                let ca = odds[a].col;
                let cb = odds[i].col;
                mate[ca as usize] = cb;
                mate[cb as usize] = ca;
            } else {
                prev = Some(i);
            }
        }
    }
    Some(mate)
}

#[allow(dead_code)]
#[derive(Clone, Debug)]
pub struct Cross2x2Plan {
    pub bi_mate: [u8; MAX_BAND_W],
    pub cross_pairs: Vec<(u8, u8)>,
}

/// Unified `BandCross2x2 + BandBaseInverse` leaf oracle (`win = false`, `T` even, `+EvenFree`):
/// - Pairs odd-remaining columns `(u, v)` via `BandBaseInverse` (kills lines through `{(u, r_u), (v, r_v)}`).
/// - Pairs up to `max_cross` disjoint even-remaining `Low(r)` column pairs `(a, b)` (`k - r >= 2` even,
///   and `r + 2 < k || h_lo >= k + 4`) via `BandCross2x2`:
///     Phase 1: `(a, r_a) <-> (b, r_b)` (kills all lines through both)
///     Phase 2: `(a, r_a+1) <-> (b, r_b+1)` (kills all lines through both)
///     Phase 3: independent `ClaimEven` from `r + 2` upward (if `r + 2 == k`, conservatively marks `loose`!).
/// 100% sound for all `m >= 2`; zero extra state bits in `BandKey2`.
pub fn band_cross2x2_plan(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    key: &BandKey2,
    max_cross: usize,
) -> Option<Cross2x2Plan> {
    if (t & 1) != 0 || max_cross == 0 {
        return None;
    }
    let mut evens = [(0u8, 0u8); MAX_BAND_W]; // (col, r)
    let mut n_even = 0usize;
    let mut n_odd = 0usize;
    for c in 0..w {
        match key.cols[c as usize] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                let rem = k - ru;
                if (rem & 1) == 0 {
                    if rem >= 2 && (ru + 2 < k || h_lo >= k + 4) {
                        evens[n_even] = (c as u8, r);
                        n_even += 1;
                    }
                } else {
                    n_odd += 1;
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                n_odd += 1;
            }
            ColBand2::Top(tt) => {
                if ((t - tt as u32) & 1) != 0 {
                    n_odd += 1;
                }
            }
            ColBand2::MidEven | ColBand2::MidUsed | ColBand2::MidLoose => {}
        }
    }
    if (n_odd & 1) != 0 || n_even < 2 {
        return None;
    }

    let eval_cross = |cross: &[(u8, u8)]| -> Option<Result<[u8; MAX_BAND_W], [u128; 3]>> {
        let mut cross_mask = 0u16;
        for &(a, b) in cross {
            cross_mask |= (1u16 << a) | (1u16 << b);
        }
        let mut mine_lo_all = key.mine_lo;
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut shifted_all = key.shifted;
        let mut loose_all = key.loose;
        let mut odds = [OddBandCol { col: 0, lo_bit: 255, top_bit: 255 }; MAX_BAND_W];
        let mut od_n = 0usize;

        for c in 0..w {
            let ci = c as usize;
            match key.cols[ci] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    let rem = k - ru;
                    if (rem & 1) == 0 {
                        if ((cross_mask >> c) & 1) != 0 {
                            opp_lo_all |= 1u128 << bit(h_lo, c, ru);
                            opp_lo_all |= 1u128 << bit(h_lo, c, ru + 1);
                            if ru + 2 == k {
                                loose_all |= 1u16 << c;
                            } else {
                                let mut rr = ru + 2;
                                while rr < k {
                                    opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                                    mine_lo_all |= 1u128 << bit(h_lo, c, rr + 1);
                                    rr += 2;
                                }
                            }
                        } else {
                            let mut rr = ru;
                            while rr < k {
                                opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                                mine_lo_all |= 1u128 << bit(h_lo, c, rr + 1);
                                rr += 2;
                            }
                        }
                    } else {
                        let lb = bit(h_lo, c, ru) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: lb, top_bit: 255 };
                        od_n += 1;
                        opp_lo_all |= 1u128 << (lb as u32);
                        if ru + 1 == k {
                            loose_all |= 1u16 << c;
                        } else {
                            let mut rr = ru + 1;
                            while rr < k {
                                opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                                mine_lo_all |= 1u128 << bit(h_lo, c, rr + 1);
                                rr += 2;
                            }
                        }
                    }
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
                ColBand2::MidLoose => {
                    loose_all |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let tb = bit(t + 3, c, 2) as u8;
                    odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                    od_n += 1;
                    shifted_all |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    let rem = t - ttu;
                    let mut tr = if (rem & 1) == 0 {
                        ttu
                    } else {
                        let tb = bit(t + 3, c, 3 + ttu) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                        od_n += 1;
                        opp_top_all |= 1u128 << (tb as u32);
                        ttu + 1
                    };
                    while tr < t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
            }
        }

        let rm = row_mask_lo(w, h_lo, k);
        let mp = mine_lo_all & rm;
        let mq = opp_lo_all & rm;
        let ms = mp & col_row_k1_lo(w, h_lo, k, shifted_all);
        let ml = mq & col_row_k1_lo(w, h_lo, k, loose_all);
        let mq_non_loose = mq & !ml;
        let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted_all);
        let loose_k = ml << 1;
        if hit(1, opp_lo_all | loose_k) {
            return None;
        }
        let mut highs = (mp << 1) | (mp << 3) | (ms << 2)
            | loose_k | (ml << 3)
            | (mq_non_loose << 2) | (mq_sh << 3);
        if h_lo >= k + 4 {
            highs |= (ms << 4) | (mq_non_loose << 4);
        }
        let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
        let n_lo = opp_lo_all | highs;
        let mut lo_lines = [
            lines_in(h_lo + 1, n_lo) & lines_at(h_lo + 1, v_lo),
            lines_in(h_lo + 2, n_lo) & lines_at(h_lo + 2, v_lo),
            lines_in(h_lo, n_lo) & lines_at(h_lo, v_lo),
        ];

        // Subtract all lines killed by chosen `Cross2x2` pairs `(a, b)` on both `(r_a, r_b)` and `(r_a+1, r_b+1)`!
        for &(a, b) in cross {
            let ra = match key.cols[a as usize] { ColBand2::Low(r) => r as u32, _ => unreachable!() };
            let rb = match key.cols[b as usize] { ColBand2::Low(r) => r as u32, _ => unreachable!() };
            for off in 0..2u32 {
                let ma = 1u128 << bit(h_lo, a as u32, ra + off);
                let mb = 1u128 << bit(h_lo, b as u32, rb + off);
                if lo_lines[0] != 0 { lo_lines[0] &= !(lines_at(h_lo + 1, ma) & lines_at(h_lo + 1, mb)); }
                if lo_lines[1] != 0 { lo_lines[1] &= !(lines_at(h_lo + 2, ma) & lines_at(h_lo + 2, mb)); }
                if lo_lines[2] != 0 { lo_lines[2] &= !(lines_at(h_lo, ma) & lines_at(h_lo, mb)); }
            }
        }

        let h_top = t + 3;
        let top_lines = if opp_top_all == 0 {
            [0u128; 3]
        } else {
            let fp = project_row_k1(w, h_lo, k, t, mine_lo_all);
            let fq = project_row_k1(w, h_lo, k, t, opp_lo_all);
            let fs = fp & project_shifted_top(w, t, shifted_all);
            let fl = fq & project_shifted_top(w, t, loose_all);
            let fq_non_loose = fq & !fl;
            let fq_sh = fq_non_loose & project_shifted_top(w, t, shifted_all);
            let f_odd_top = fq_non_loose | fs;
            if hit(1, opp_top_all | (f_odd_top << 2)) {
                return None;
            }
            let f_mid_even_q = fp | fs | fl | fq_sh;
            let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
            let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
            let n_top = opp_top_all | lows_top;
            [
                lines_in(h_top + 1, n_top) & lines_at(h_top + 1, v_top),
                lines_in(h_top + 2, n_top) & lines_at(h_top + 2, v_top),
                lines_in(h_top, n_top) & lines_at(h_top, v_top),
            ]
        };

        let lo_dirty = (lo_lines[0] | lo_lines[1] | lo_lines[2]) != 0;
        let top_dirty = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;

        if !lo_dirty && !top_dirty {
            let mut mate = [255u8; MAX_BAND_W];
            let mut i = 0;
            while i + 1 < od_n {
                let ca = odds[i].col;
                let cb = odds[i + 1].col;
                mate[ca as usize] = cb;
                mate[cb as usize] = ca;
                i += 2;
            }
            return Some(Ok(mate));
        }

        if od_n == 0 {
            if top_dirty {
                return None;
            }
            return Some(Err(lo_lines));
        }

        // Check if odd-col `BaseInverse` matching covers remaining `lo_lines` + `top_lines`
        #[derive(Clone, Copy)]
        struct KP { ia: u8, ib: u8, kl: [u128; 3], kt: [u128; 3] }
        let mut useful = [KP { ia: 0, ib: 0, kl: [0; 3], kt: [0; 3] }; 66];
        let mut n_useful = 0usize;
        let mut u_lo = [0u128; 3];
        let mut u_top = [0u128; 3];

        for ia in 0..od_n {
            let a = odds[ia];
            let (al0, al1, al2) = if lo_dirty && a.lo_bit < 128 {
                let ma = 1u128 << (a.lo_bit as u32);
                (
                    if lo_lines[0] != 0 { lines_at(h_lo + 1, ma) & lo_lines[0] } else { 0 },
                    if lo_lines[1] != 0 { lines_at(h_lo + 2, ma) & lo_lines[1] } else { 0 },
                    if lo_lines[2] != 0 { lines_at(h_lo, ma) & lo_lines[2] } else { 0 },
                )
            } else { (0, 0, 0) };
            let (at0, at1, at2) = if top_dirty && a.top_bit < 128 {
                let ma = 1u128 << (a.top_bit as u32);
                (
                    if top_lines[0] != 0 { lines_at(h_top + 1, ma) & top_lines[0] } else { 0 },
                    if top_lines[1] != 0 { lines_at(h_top + 2, ma) & top_lines[1] } else { 0 },
                    if top_lines[2] != 0 { lines_at(h_top, ma) & top_lines[2] } else { 0 },
                )
            } else { (0, 0, 0) };
            if (al0 | al1 | al2 | at0 | at1 | at2) == 0 { continue; }
            for ib in (ia + 1)..od_n {
                let b = odds[ib];
                let mut kl = [0u128; 3];
                if (al0 | al1 | al2) != 0 && b.lo_bit < 128 {
                    let mb = 1u128 << (b.lo_bit as u32);
                    if al0 != 0 { kl[0] = al0 & lines_at(h_lo + 1, mb); }
                    if al1 != 0 { kl[1] = al1 & lines_at(h_lo + 2, mb); }
                    if al2 != 0 { kl[2] = al2 & lines_at(h_lo, mb); }
                }
                let mut kt = [0u128; 3];
                if (at0 | at1 | at2) != 0 && b.top_bit < 128 {
                    let mb = 1u128 << (b.top_bit as u32);
                    if at0 != 0 { kt[0] = at0 & lines_at(h_top + 1, mb); }
                    if at1 != 0 { kt[1] = at1 & lines_at(h_top + 2, mb); }
                    if at2 != 0 { kt[2] = at2 & lines_at(h_top, mb); }
                }
                if (kl[0] | kl[1] | kl[2] | kt[0] | kt[1] | kt[2]) != 0 {
                    u_lo[0] |= kl[0]; u_lo[1] |= kl[1]; u_lo[2] |= kl[2];
                    u_top[0] |= kt[0]; u_top[1] |= kt[1]; u_top[2] |= kt[2];
                    useful[n_useful] = KP { ia: ia as u8, ib: ib as u8, kl, kt };
                    n_useful += 1;
                }
            }
        }

        // If any `top_lines` cannot be killed by odd pairs, `Cross2x2` can never fix it -> abort!
        if ((top_lines[0] & !u_top[0]) | (top_lines[1] & !u_top[1]) | (top_lines[2] & !u_top[2])) != 0 {
            return None;
        }
        let uncov_lo = [lo_lines[0] & !u_lo[0], lo_lines[1] & !u_lo[1], lo_lines[2] & !u_lo[2]];
        if (uncov_lo[0] | uncov_lo[1] | uncov_lo[2]) != 0 {
            return Some(Err(uncov_lo));
        }

        fn dfs_odd(
            useful: &[KP], used: u16, rem_lo: [u128; 3], rem_top: [u128; 3],
            chosen: &mut [(u8, u8); 6], n_chosen: &mut usize,
        ) -> bool {
            let (slot, tb) = if rem_lo[0] != 0 { (0usize, 1u128 << rem_lo[0].trailing_zeros()) }
                else if rem_lo[1] != 0 { (1, 1u128 << rem_lo[1].trailing_zeros()) }
                else if rem_lo[2] != 0 { (2, 1u128 << rem_lo[2].trailing_zeros()) }
                else if rem_top[0] != 0 { (3, 1u128 << rem_top[0].trailing_zeros()) }
                else if rem_top[1] != 0 { (4, 1u128 << rem_top[1].trailing_zeros()) }
                else if rem_top[2] != 0 { (5, 1u128 << rem_top[2].trailing_zeros()) }
                else { return true; };
            for p in useful {
                let bit_ab = (1u16 << p.ia) | (1u16 << p.ib);
                if (used & bit_ab) != 0 { continue; }
                let ok = match slot {
                    0 => (p.kl[0] & tb) != 0,
                    1 => (p.kl[1] & tb) != 0,
                    2 => (p.kl[2] & tb) != 0,
                    3 => (p.kt[0] & tb) != 0,
                    4 => (p.kt[1] & tb) != 0,
                    _ => (p.kt[2] & tb) != 0,
                };
                if !ok { continue; }
                chosen[*n_chosen] = (p.ia, p.ib);
                *n_chosen += 1;
                let nl = [rem_lo[0] & !p.kl[0], rem_lo[1] & !p.kl[1], rem_lo[2] & !p.kl[2]];
                let nt = [rem_top[0] & !p.kt[0], rem_top[1] & !p.kt[1], rem_top[2] & !p.kt[2]];
                if dfs_odd(useful, used | bit_ab, nl, nt, chosen, n_chosen) { return true; }
                *n_chosen -= 1;
            }
            false
        }
        let mut chosen = [(0u8, 0u8); 6];
        let mut n_chosen = 0usize;
        if dfs_odd(&useful[..n_useful], 0, lo_lines, top_lines, &mut chosen, &mut n_chosen) {
            let mut mate = [255u8; MAX_BAND_W];
            let mut used = 0u16;
            for idx in 0..n_chosen {
                let (ia, ib) = chosen[idx];
                used |= (1u16 << ia) | (1u16 << ib);
                let ca = odds[ia as usize].col;
                let cb = odds[ib as usize].col;
                mate[ca as usize] = cb;
                mate[cb as usize] = ca;
            }
            let mut prev: Option<usize> = None;
            for i in 0..od_n {
                if ((used >> i) & 1) == 0 {
                    if let Some(a) = prev.take() {
                        let ca = odds[a].col;
                        let cb = odds[i].col;
                        mate[ca as usize] = cb;
                        mate[cb as usize] = ca;
                    } else {
                        prev = Some(i);
                    }
                }
            }
            return Some(Ok(mate));
        }
        // Odd pairs conflicted on `lo_lines`: try killing one of `lo_lines` with a `Cross2x2` pair!
        if lo_dirty { Some(Err(lo_lines)) } else { None }
    };

    fn search_cross(
        h_lo: u32,
        evens: &[(u8, u8)],
        used_even: u16,
        depth: usize,
        max_depth: usize,
        cross: &mut [(u8, u8); 4],
        eval_cross: &dyn Fn(&[(u8, u8)]) -> Option<Result<[u8; MAX_BAND_W], [u128; 3]>>,
    ) -> Option<Cross2x2Plan> {
        let rem_lo = match eval_cross(&cross[..depth])? {
            Ok(mate) => return Some(Cross2x2Plan { bi_mate: mate, cross_pairs: cross[..depth].to_vec() }),
            Err(r) => r,
        };
        if depth >= max_depth {
            return None;
        }
        let (step, b) = if rem_lo[0] != 0 {
            (h_lo + 1, rem_lo[0].trailing_zeros())
        } else if rem_lo[1] != 0 {
            (h_lo + 2, rem_lo[1].trailing_zeros())
        } else if rem_lo[2] != 0 {
            (h_lo, rem_lo[2].trailing_zeros())
        } else {
            return None;
        };
        let cells = [b, b + step, b + 2 * step, b + 3 * step];
        let mut hits = [0u8; 4];
        let mut n_hits = 0usize;
        for &(col, r) in evens {
            if ((used_even >> col) & 1) != 0 {
                continue;
            }
            let b0 = bit(h_lo, col as u32, r as u32);
            if b0 == cells[0] || b0 == cells[1] || b0 == cells[2] || b0 == cells[3] {
                hits[n_hits] = col;
                n_hits += 1;
                if n_hits == 4 { break; }
            }
        }
        if n_hits < 2 {
            return None;
        }
        for i in 0..n_hits {
            for j in (i + 1)..n_hits {
                let ca = hits[i];
                let cb = hits[j];
                cross[depth] = (ca, cb);
                if let Some(plan) = search_cross(
                    h_lo,
                    evens,
                    used_even | (1u16 << ca) | (1u16 << cb),
                    depth + 1,
                    max_depth,
                    cross,
                    eval_cross,
                ) {
                    return Some(plan);
                }
            }
        }
        None
    }

    let mut cross = [(0u8, 0u8); 4];
    let md = max_cross.min(4).min(n_even / 2);
    search_cross(h_lo, &evens[..n_even], 0, 0, md, &mut cross, &eval_cross)
}

#[allow(dead_code)]
#[inline]
pub fn p_sure_basic_raw(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    key: &BandKey2,
) -> (u128, u128, u16, u16) {
    let mut plo = key.mine_lo;
    let mut ptop = key.mine_top;
    let mut even_cols = 0u16;
    let mut odd_cols = 0u16;
    for c in 0..w {
        let ci = c as usize;
        let has_p_k1 = ((key.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
        let has_q_k1 = ((key.opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
        let is_sh = ((key.shifted >> c) & 1) != 0;
        let is_lo = ((key.loose >> c) & 1) != 0;
        match key.cols[ci] {
            ColBand2::MidOdd | ColBand2::MidUsed if has_q_k1 && !is_lo => {
                plo |= 1u128 << bit(h_lo, c, k);
            }
            ColBand2::MidUsed if has_q_k1 && is_lo => {
                plo |= 1u128 << bit(h_lo, c, k + 1);
            }
            ColBand2::Top(_) => {
                if has_q_k1 && !is_lo {
                    plo |= 1u128 << bit(h_lo, c, k);
                    if !is_sh {
                        plo |= 1u128 << bit(h_lo, c, k + 2);
                        ptop |= 1u128 << bit(t + 3, c, 1);
                        even_cols |= 1u16 << c;
                    }
                } else if (has_p_k1 && !is_sh) || (has_q_k1 && is_lo) {
                    plo |= 1u128 << bit(h_lo, c, k + 1);
                    if k + 3 < h_lo {
                        plo |= 1u128 << bit(h_lo, c, k + 3);
                    }
                    ptop |= 1u128 << bit(t + 3, c, 0);
                    ptop |= 1u128 << bit(t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                }
            }
            _ => {}
        }
    }
    (plo, ptop, even_cols, odd_cols)
}

#[allow(dead_code)]
#[derive(Clone, Debug)]
pub struct AfterevenPlan {
    pub bi_mate: [u8; MAX_BAND_W],
    /// Bitmask of `Low(r)` columns converted to pure `ClaimEven` (includes odd-rem `Low(r)` columns stopped early by Rule A).
    pub ce_stop_mask: u16,
    /// Row `rr + 1` where Defender completes a `def_win` early stop (`255` if column does not stop early).
    pub stop_row: [u8; MAX_BAND_W],
    /// Odd-column trigger rows for `BaseInverse` (`255` if not an active odd `Low` trigger).
    pub bi_trig_h: [u8; MAX_BAND_W],
    /// Number of Rule A early stops (`Low` columns stopped before entering `Mid`).
    pub n_stops: u8,
    /// Number of threat lines killed by Rule B multi-cell `Aftereven`.
    pub n_ae_killed: u32,
    /// Witness `(start_bit, dir)` lines in `p_sure_lo | def_ce_lo` that killed at least one Opponent threat line.
    pub ae_lines: [(u8, u8); 16],
    pub n_ae_lines: u8,
    pub ae_lines_overflow: bool,
}

/// Lift of Allis's `Aftereven` (`on_top_v` + `aftereven_kills_all`) into `BandV2` (`T` even, `+EvenFree`):
/// - **Rule A (`def_win`-stopped `ClaimEven` inside `Low`, using `p_sure_lo`):**
///   For any `Low(r)` column (even-rem OR odd-rem!), walk `rr = r, r + 2, ...` while `rr + 1 < k`.
///   If `(c, rr + 1)` is in `winning_squares(h_lo, p_sure_lo)`, Defender wins immediately upon Opponent
///   playing `(c, rr)`, so column `c` stops at `rr + 1`: ZERO `Mid`/`Top` projections, and an odd-rem
///   column becomes EVEN (removed from `odds`)!
///   For non-stopped odd-rem `Low(r)` columns, also checks `rr = r + 1, r + 3, ... < k` above the `BI` trigger `(c, r)`.
/// - **Rule B (Multi-cell `BandAftereven` `TooLate` across `Low`, `Mid`, and `Top`):**
///   Any Opponent threat line in `lo_lines` or `top_lines` containing a cell strictly above EVERY empty Defender
///   `ClaimEven` square of some line `L ⊆ p_sure_lo | def_ce_lo` is strictly `TooLate` and killed before `BaseInverse` matching.
/// - **`win = true` (`SecondWins` / `FirstWins`):**
///   If `n_stops >= 1`, a full-board draw is impossible so any valid plan certifies `DefWins`.
///   If `n_stops == 0`, Defender must also win via `plo_win`, `ptop_win`, `even_cols`, or `odd_cols`.
/// - **`skip_if_plain = true`:**
///   Fast-path delta filter for search hot paths when plain `TopClaimEven` / `BaseInverse` already failed.
/// 100% sound for all `m >= 2`; zero extra state bits in `BandKey2`.
pub fn band_aftereven_plan(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    key: &BandKey2,
    win: bool,
    skip_if_plain: bool,
    p_sure_opt: Option<(u128, u128, u16, u16)>,
) -> Option<AfterevenPlan> {
    if (t & 1) != 0 {
        return None;
    }

    let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) =
        p_sure_opt.unwrap_or_else(|| p_sure_basic_raw(w, h_lo, k, t, key));
    let mut n_odd_pre = 0u32;
    let mut low_ce_mask = 0u128;
    let stride_lo = h_lo + 1;
    let k_mask = (1u128 << k) - 1;
    for c in 0..w {
        match key.cols[c as usize] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                if ((k - ru) & 1) != 0 {
                    n_odd_pre += 1;
                }
                if ru + 1 < k {
                    let col_bits = k_mask ^ ((1u128 << (ru + 1)) - 1);
                    low_ce_mask |= col_bits << (c * stride_lo);
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => n_odd_pre += 1,
            ColBand2::Top(tt) => {
                if ((t - tt as u32) & 1) != 0 {
                    n_odd_pre += 1;
                }
            }
            _ => {}
        }
    }
    let can_low_four = low_ce_mask != 0 && four(h_lo, p_sure_lo | low_ce_mask);
    if skip_if_plain && !can_low_four && !(win && n_odd_pre >= 2 && (n_odd_pre & 1) == 0) {
        return None;
    }
    let win_sq = if can_low_four {
        winning_squares(h_lo, p_sure_lo)
    } else {
        0u128
    };
    if skip_if_plain && (n_odd_pre & 1) != 0 && (win_sq & low_ce_mask) == 0 {
        return None;
    }

    let mut mine_lo_all = key.mine_lo;
    let mut opp_lo_all = key.opp_lo;
    let mut opp_top_all = key.opp_top;
    let mut shifted_all = key.shifted;
    let mut loose_all = key.loose;
    let mut def_ce_lo = 0u128;
    let mut plo_win = p_sure_lo;
    let mut ptop_win = p_sure_top;
    let even_cols_win = p_even_cols;
    let mut odd_cols_win = p_odd_cols;
    let mut stopped_cols = 0u16;
    let mut ce_stop_mask = 0u16;
    let mut stop_row = [255u8; MAX_BAND_W];
    let mut bi_trig_h = [255u8; MAX_BAND_W];
    let mut n_stops = 0u8;
    let mut odds = [OddBandCol { col: 0, lo_bit: 255, top_bit: 255 }; MAX_BAND_W];
    let mut od_n = 0usize;

    for c in 0..w {
        let ci = c as usize;
        match key.cols[ci] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                let rem = k - ru;
                if (rem & 1) == 0 {
                    let mut rr = ru;
                    let mut stopped = false;
                    while rr + 1 < k {
                        opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        mine_lo_all |= mb;
                        def_ce_lo |= mb;
                        if win {
                            plo_win |= mb;
                        }
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            stopped_cols |= 1u16 << c;
                            ce_stop_mask |= 1u16 << c;
                            stop_row[ci] = (rr + 1) as u8;
                            n_stops += 1;
                            stopped = true;
                            break;
                        }
                        rr += 2;
                    }
                    if !stopped {
                        if win {
                            plo_win |= 1u128 << bit(h_lo, c, k + 1);
                            if k + 3 < h_lo {
                                plo_win |= 1u128 << bit(h_lo, c, k + 3);
                            }
                            ptop_win |= 1u128 << bit(t + 3, c, 0);
                            ptop_win |= 1u128 << bit(t + 3, c, 2);
                            odd_cols_win |= 1u16 << c;
                        }
                        let mut tr = 0u32;
                        while tr < t {
                            opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                            if win {
                                ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                            }
                            tr += 2;
                        }
                    }
                } else {
                    // Trial Rule A on odd-rem `Low(r)`: if Defender hits a `def_win` at `rr + 1 < k`
                    // along `rr = r, r + 2, ...`, column `c` stops as pure `ClaimEven` (removes odd col!).
                    let mut trial_opp = 0u128;
                    let mut trial_mine = 0u128;
                    let mut trial_stop = None;
                    let mut rr = ru;
                    while rr + 1 < k {
                        trial_opp |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        trial_mine |= mb;
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            trial_stop = Some(rr + 1);
                            break;
                        }
                        rr += 2;
                    }
                    if let Some(sr) = trial_stop {
                        opp_lo_all |= trial_opp;
                        mine_lo_all |= trial_mine;
                        def_ce_lo |= trial_mine;
                        if win {
                            plo_win |= trial_mine;
                        }
                        stopped_cols |= 1u16 << c;
                        ce_stop_mask |= 1u16 << c;
                        stop_row[ci] = sr as u8;
                        n_stops += 1;
                    } else {
                        // Standard odd-rem `BaseInverse` trigger at `(c, ru)`, plus Rule A on pairs strictly above `ru`.
                        let lb = bit(h_lo, c, ru) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: lb, top_bit: 255 };
                        od_n += 1;
                        bi_trig_h[ci] = ru as u8;
                        opp_lo_all |= 1u128 << (lb as u32);
                        let mut stopped_above = false;
                        if ru + 1 == k {
                            loose_all |= 1u16 << c;
                        } else {
                            let mut rr2 = ru + 1;
                            while rr2 + 1 < k {
                                opp_lo_all |= 1u128 << bit(h_lo, c, rr2);
                                let mb_idx = bit(h_lo, c, rr2 + 1);
                                let mb = 1u128 << mb_idx;
                                mine_lo_all |= mb;
                                def_ce_lo |= mb;
                                if win {
                                    plo_win |= mb;
                                }
                                if ((win_sq >> mb_idx) & 1) != 0 {
                                    stopped_cols |= 1u16 << c;
                                    stop_row[ci] = (rr2 + 1) as u8;
                                    n_stops += 1;
                                    stopped_above = true;
                                    break;
                                }
                                rr2 += 2;
                            }
                        }
                        if !stopped_above {
                            if win {
                                plo_win |= 1u128 << bit(h_lo, c, k + 1);
                                if k + 3 < h_lo {
                                    plo_win |= 1u128 << bit(h_lo, c, k + 3);
                                }
                                ptop_win |= 1u128 << bit(t + 3, c, 0);
                                ptop_win |= 1u128 << bit(t + 3, c, 2);
                                odd_cols_win |= 1u16 << c;
                            }
                            let mut tr = 0u32;
                            while tr < t {
                                opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                                if win {
                                    ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                                }
                                tr += 2;
                            }
                        }
                    }
                }
            }
            ColBand2::MidLoose => {
                loose_all |= 1u16 << c;
                if win {
                    plo_win |= 1u128 << bit(h_lo, c, k + 1);
                    if k + 3 < h_lo {
                        plo_win |= 1u128 << bit(h_lo, c, k + 3);
                    }
                    ptop_win |= 1u128 << bit(t + 3, c, 0);
                    ptop_win |= 1u128 << bit(t + 3, c, 2);
                    odd_cols_win |= 1u16 << c;
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidEven => {
                if win {
                    let has_p_k1 = ((key.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                    let is_sh = ((key.shifted >> c) & 1) != 0;
                    if has_p_k1 && !is_sh {
                        plo_win |= 1u128 << bit(h_lo, c, k + 1);
                        if k + 3 < h_lo {
                            plo_win |= 1u128 << bit(h_lo, c, k + 3);
                        }
                        ptop_win |= 1u128 << bit(t + 3, c, 0);
                        ptop_win |= 1u128 << bit(t + 3, c, 2);
                        odd_cols_win |= 1u16 << c;
                    } else {
                        ptop_win |= 1u128 << bit(t + 3, c, 2);
                    }
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidUsed => {
                if win {
                    ptop_win |= 1u128 << bit(t + 3, c, 2);
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                let tb = bit(t + 3, c, 2) as u8;
                odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                od_n += 1;
                shifted_all |= 1u16 << c;
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::Top(tt) => {
                let ttu = tt as u32;
                let rem = t - ttu;
                let mut tr = if (rem & 1) == 0 {
                    ttu
                } else {
                    let tb = bit(t + 3, c, 3 + ttu) as u8;
                    odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                    od_n += 1;
                    opp_top_all |= 1u128 << (tb as u32);
                    ttu + 1
                };
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
        }
    }

    if (od_n & 1) != 0 {
        return None;
    }

    if win && n_stops == 0 {
        let base_win = four(h_lo, plo_win)
            || four(t + 3, ptop_win)
            || hit(1, even_cols_win as u128)
            || hit(1, odd_cols_win as u128);
        if !base_win {
            return None;
        }
    }

    let ours = p_sure_lo | def_ce_lo;
    if skip_if_plain && n_stops == 0 && !four(h_lo, ours) && (!win || od_n == 0) {
        return None;
    }

    // Mask out stopped columns from row K-1 projection so a win at row K-1 never projects fake Mid/Top discs!
    let stopped_k1 = col_row_k1_lo(w, h_lo, k, stopped_cols);
    let rm = row_mask_lo(w, h_lo, k) & !stopped_k1;
    let mp = mine_lo_all & rm;
    let mq = opp_lo_all & rm;
    let ms = mp & col_row_k1_lo(w, h_lo, k, shifted_all);
    let ml = mq & col_row_k1_lo(w, h_lo, k, loose_all & !stopped_cols);
    let mq_non_loose = mq & !ml;
    let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted_all);
    let loose_k = ml << 1;
    if hit(1, opp_lo_all | loose_k) {
        return None;
    }
    let mut highs = (mp << 1) | (mp << 3) | (ms << 2)
        | loose_k | (ml << 3)
        | (mq_non_loose << 2) | (mq_sh << 3);
    if h_lo >= k + 4 {
        highs |= (ms << 4) | (mq_non_loose << 4);
    }
    let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n_lo = opp_lo_all | highs;
    let mut lo_lines = [
        lines_in(h_lo + 1, n_lo) & lines_at(h_lo + 1, v_lo),
        lines_in(h_lo + 2, n_lo) & lines_at(h_lo + 2, v_lo),
        lines_in(h_lo, n_lo) & lines_at(h_lo, v_lo),
    ];

    let h_top = t + 3;
    let mut top_lines = if opp_top_all == 0 {
        [0u128; 3]
    } else {
        let mine_lo_proj = mine_lo_all & !stopped_k1;
        let opp_lo_proj = opp_lo_all & !stopped_k1;
        let fp = project_row_k1(w, h_lo, k, t, mine_lo_proj);
        let fq = project_row_k1(w, h_lo, k, t, opp_lo_proj);
        let fs = fp & project_shifted_top(w, t, shifted_all);
        let fl = fq & project_shifted_top(w, t, loose_all & !stopped_cols);
        let fq_non_loose = fq & !fl;
        let fq_sh = fq_non_loose & project_shifted_top(w, t, shifted_all);
        let f_odd_top = fq_non_loose | fs;
        if hit(1, opp_top_all | (f_odd_top << 2)) {
            return None;
        }
        let f_mid_even_q = fp | fs | fl | fq_sh;
        let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
        let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
        let n_top = opp_top_all | lows_top;
        [
            lines_in(h_top + 1, n_top) & lines_at(h_top + 1, v_top),
            lines_in(h_top + 2, n_top) & lines_at(h_top + 2, v_top),
            lines_in(h_top, n_top) & lines_at(h_top, v_top),
        ]
    };

    // Rule B: Multi-cell `BandAftereven` (`TooLate`) over `p_sure_lo | def_ce_lo`.
    let mut n_ae_killed = 0u32;
    let mut ae_lines = [(0u8, 0u8); 16];
    let mut n_ae_lines = 0usize;
    let mut ae_lines_overflow = false;
    if def_ce_lo != 0 && ((lo_lines[0] | lo_lines[1] | lo_lines[2] | top_lines[0] | top_lines[1] | top_lines[2]) != 0) {
        let stride_lo = h_lo + 1;
        let stride_top = h_top + 1;
        let col_top_mask = (1u128 << h_top) - 1;
        let col_above_lo = |bi: u32| -> u128 {
            let c = bi / stride_lo;
            let r = bi % stride_lo;
            let mut m = 0u128;
            for rr in (r + 1)..h_lo {
                m |= 1u128 << (c * stride_lo + rr);
            }
            m
        };
        let dirs = [1u32, stride_lo, stride_lo + 1, h_lo];
        for &d in &dirs {
            let mut ls = lines_in(d, ours);
            while ls != 0 {
                let b = ls & ls.wrapping_neg();
                ls ^= b;
                let line = b | (b << d) | (b << (2 * d)) | (b << (3 * d));
                let mut l_emp = line & def_ce_lo;
                if l_emp == 0 {
                    // Instant guaranteed win for Defender already present in `p_sure_lo`.
                    return Some(AfterevenPlan {
                        bi_mate: [255u8; MAX_BAND_W],
                        ce_stop_mask,
                        stop_row,
                        bi_trig_h,
                        n_stops,
                        n_ae_killed,
                        ae_lines,
                        n_ae_lines: n_ae_lines as u8,
                        ae_lines_overflow,
                    });
                }
                let mut kl = [!0u128; 3];
                let mut kt = [!0u128; 3];
                let mut ok_lo = true;
                let mut ok_top = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;
                while l_emp != 0 {
                    let eb = l_emp & l_emp.wrapping_neg();
                    l_emp ^= eb;
                    let bi = eb.trailing_zeros();
                    if ok_lo {
                        let ab = col_above_lo(bi);
                        if ab == 0 {
                            ok_lo = false;
                        } else {
                            kl[0] &= lines_at(h_lo + 1, ab);
                            kl[1] &= lines_at(h_lo + 2, ab);
                            kl[2] &= lines_at(h_lo, ab);
                            if (kl[0] | kl[1] | kl[2]) == 0 {
                                ok_lo = false;
                            }
                        }
                    }
                    if ok_top {
                        let c = bi / stride_lo;
                        let at = col_top_mask << (c * stride_top);
                        kt[0] &= lines_at(h_top + 1, at);
                        kt[1] &= lines_at(h_top + 2, at);
                        kt[2] &= lines_at(h_top, at);
                        if (kt[0] | kt[1] | kt[2]) == 0 {
                            ok_top = false;
                        }
                    }
                    if !ok_lo && !ok_top {
                        break;
                    }
                }
                let mut killed_any = false;
                if ok_lo {
                    for s in 0..3 {
                        let killed = lo_lines[s] & kl[s];
                        if killed != 0 {
                            n_ae_killed += killed.count_ones();
                            lo_lines[s] &= !killed;
                            killed_any = true;
                        }
                    }
                }
                if ok_top {
                    for s in 0..3 {
                        let killed = top_lines[s] & kt[s];
                        if killed != 0 {
                            n_ae_killed += killed.count_ones();
                            top_lines[s] &= !killed;
                            killed_any = true;
                        }
                    }
                }
                if killed_any {
                    if n_ae_lines < 16 {
                        ae_lines[n_ae_lines] = (b.trailing_zeros() as u8, d as u8);
                        n_ae_lines += 1;
                    } else {
                        ae_lines_overflow = true;
                    }
                }
            }
        }
    }

    let lo_dirty = (lo_lines[0] | lo_lines[1] | lo_lines[2]) != 0;
    let top_dirty = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;

    if !lo_dirty && !top_dirty {
        let mut mate = [255u8; MAX_BAND_W];
        let mut i = 0;
        while i + 1 < od_n {
            let ca = odds[i].col;
            let cb = odds[i + 1].col;
            mate[ca as usize] = cb;
            mate[cb as usize] = ca;
            i += 2;
        }
        return Some(AfterevenPlan {
            bi_mate: mate,
            ce_stop_mask,
            stop_row,
            bi_trig_h,
            n_stops,
            n_ae_killed,
            ae_lines,
            n_ae_lines: n_ae_lines as u8,
            ae_lines_overflow,
        });
    }

    if od_n == 0 {
        return None;
    }

    // Exact branch-and-bound killed-line perfect matching over remaining odd columns.
    #[derive(Clone, Copy)]
    struct KPAe { ia: u8, ib: u8, kl: [u128; 3], kt: [u128; 3] }
    let mut useful = [KPAe { ia: 0, ib: 0, kl: [0; 3], kt: [0; 3] }; 66];
    let mut n_useful = 0usize;
    let mut u_lo = [0u128; 3];
    let mut u_top = [0u128; 3];

    for ia in 0..od_n {
        let a = odds[ia];
        let (al0, al1, al2) = if lo_dirty && a.lo_bit < 128 {
            let ma = 1u128 << (a.lo_bit as u32);
            (
                if lo_lines[0] != 0 { lines_at(h_lo + 1, ma) & lo_lines[0] } else { 0 },
                if lo_lines[1] != 0 { lines_at(h_lo + 2, ma) & lo_lines[1] } else { 0 },
                if lo_lines[2] != 0 { lines_at(h_lo, ma) & lo_lines[2] } else { 0 },
            )
        } else { (0, 0, 0) };
        let (at0, at1, at2) = if top_dirty && a.top_bit < 128 {
            let ma = 1u128 << (a.top_bit as u32);
            (
                if top_lines[0] != 0 { lines_at(h_top + 1, ma) & top_lines[0] } else { 0 },
                if top_lines[1] != 0 { lines_at(h_top + 2, ma) & top_lines[1] } else { 0 },
                if top_lines[2] != 0 { lines_at(h_top, ma) & top_lines[2] } else { 0 },
            )
        } else { (0, 0, 0) };
        if (al0 | al1 | al2 | at0 | at1 | at2) == 0 { continue; }
        for ib in (ia + 1)..od_n {
            let b = odds[ib];
            let mut kl = [0u128; 3];
            if (al0 | al1 | al2) != 0 && b.lo_bit < 128 {
                let mb = 1u128 << (b.lo_bit as u32);
                if al0 != 0 { kl[0] = al0 & lines_at(h_lo + 1, mb); }
                if al1 != 0 { kl[1] = al1 & lines_at(h_lo + 2, mb); }
                if al2 != 0 { kl[2] = al2 & lines_at(h_lo, mb); }
            }
            let mut kt = [0u128; 3];
            if (at0 | at1 | at2) != 0 && b.top_bit < 128 {
                let mb = 1u128 << (b.top_bit as u32);
                if at0 != 0 { kt[0] = at0 & lines_at(h_top + 1, mb); }
                if at1 != 0 { kt[1] = at1 & lines_at(h_top + 2, mb); }
                if at2 != 0 { kt[2] = at2 & lines_at(h_top, mb); }
            }
            if (kl[0] | kl[1] | kl[2] | kt[0] | kt[1] | kt[2]) != 0 {
                u_lo[0] |= kl[0]; u_lo[1] |= kl[1]; u_lo[2] |= kl[2];
                u_top[0] |= kt[0]; u_top[1] |= kt[1]; u_top[2] |= kt[2];
                useful[n_useful] = KPAe { ia: ia as u8, ib: ib as u8, kl, kt };
                n_useful += 1;
            }
        }
    }

    if ((lo_lines[0] & !u_lo[0]) | (lo_lines[1] & !u_lo[1]) | (lo_lines[2] & !u_lo[2])
        | (top_lines[0] & !u_top[0]) | (top_lines[1] & !u_top[1]) | (top_lines[2] & !u_top[2])) != 0
    {
        return None;
    }

    fn dfs_ae(
        useful: &[KPAe], used: u16, rem_lo: [u128; 3], rem_top: [u128; 3],
        chosen: &mut [(u8, u8); 6], n_chosen: &mut usize,
    ) -> bool {
        let (slot, tb) = if rem_lo[0] != 0 { (0usize, 1u128 << rem_lo[0].trailing_zeros()) }
            else if rem_lo[1] != 0 { (1, 1u128 << rem_lo[1].trailing_zeros()) }
            else if rem_lo[2] != 0 { (2, 1u128 << rem_lo[2].trailing_zeros()) }
            else if rem_top[0] != 0 { (3, 1u128 << rem_top[0].trailing_zeros()) }
            else if rem_top[1] != 0 { (4, 1u128 << rem_top[1].trailing_zeros()) }
            else if rem_top[2] != 0 { (5, 1u128 << rem_top[2].trailing_zeros()) }
            else { return true; };
        for p in useful {
            let bit_ab = (1u16 << p.ia) | (1u16 << p.ib);
            if (used & bit_ab) != 0 { continue; }
            let ok = match slot {
                0 => (p.kl[0] & tb) != 0,
                1 => (p.kl[1] & tb) != 0,
                2 => (p.kl[2] & tb) != 0,
                3 => (p.kt[0] & tb) != 0,
                4 => (p.kt[1] & tb) != 0,
                _ => (p.kt[2] & tb) != 0,
            };
            if !ok { continue; }
            chosen[*n_chosen] = (p.ia, p.ib);
            *n_chosen += 1;
            let nl = [rem_lo[0] & !p.kl[0], rem_lo[1] & !p.kl[1], rem_lo[2] & !p.kl[2]];
            let nt = [rem_top[0] & !p.kt[0], rem_top[1] & !p.kt[1], rem_top[2] & !p.kt[2]];
            if dfs_ae(useful, used | bit_ab, nl, nt, chosen, n_chosen) { return true; }
            *n_chosen -= 1;
        }
        false
    }

    let mut chosen = [(0u8, 0u8); 6];
    let mut n_chosen = 0usize;
    if !dfs_ae(&useful[..n_useful], 0, lo_lines, top_lines, &mut chosen, &mut n_chosen) {
        return None;
    }

    let mut mate = [255u8; MAX_BAND_W];
    let mut used = 0u16;
    for idx in 0..n_chosen {
        let (ia, ib) = chosen[idx];
        used |= (1u16 << ia) | (1u16 << ib);
        let ca = odds[ia as usize].col;
        let cb = odds[ib as usize].col;
        mate[ca as usize] = cb;
        mate[cb as usize] = ca;
    }
    let mut prev: Option<usize> = None;
    for i in 0..od_n {
        if ((used >> i) & 1) == 0 {
            if let Some(a) = prev.take() {
                let ca = odds[a].col;
                let cb = odds[i].col;
                mate[ca as usize] = cb;
                mate[cb as usize] = ca;
            } else {
                prev = Some(i);
            }
        }
    }
    Some(AfterevenPlan {
        bi_mate: mate,
        ce_stop_mask,
        stop_row,
        bi_trig_h,
        n_stops,
        n_ae_killed,
        ae_lines,
        n_ae_lines: n_ae_lines as u8,
        ae_lines_overflow,
    })
}

/// Extended zero-state-bit `BandAftereven+` plan (parallel to V3 `AfterevenPlan`, keeping V3 exact):
/// 1. Extended Rule A stop range `sr < K + 4` for `Low(r)` (including `Low(K - 1) -> K` and `K + 1 / K + 3`)
///    and `MidLoose` (`K + 1 / K + 3`).
/// 2. `MidUsed(has_q_k1 && is_lo)` full `Mid` odd-row win bits (`K + 1, K + 3`, `top 0, 2`, `odd_cols_win`).
/// 3. `def_ce_mid` (`(c, K + 1), (c, K + 3)` for unstopped `Low`, `MidLoose`, `MidEven(p,!sh)`, `MidUsed(q,lo)`)
///    inside Rule B `TooLate` (kills `lo_lines` at `K + 2 / K + 3` and all `top_lines` in those columns).
/// 4. Rule A (`top_stop_mask` / `top_stop_row`) + Rule B (`def_ce_top`) inside `Top(T)` when `T >= 2`.
#[allow(dead_code)]
#[derive(Clone, Debug)]
pub struct AfterevenPlusPlan {
    pub bi_mate: [u8; MAX_BAND_W],
    pub ce_stop_mask: u16,
    pub stop_row: [u8; MAX_BAND_W],
    pub top_stop_mask: u16,
    pub top_stop_row: [u8; MAX_BAND_W],
    pub bi_trig_h: [u8; MAX_BAND_W],
    pub bi_trig_h_top: [u8; MAX_BAND_W],
    pub n_stops: u8,
    pub n_ae_killed: u32,
}

pub fn band_aftereven_plus_plan(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    key: &BandKey2,
    win: bool,
    skip_if_plain: bool,
    p_sure_opt: Option<(u128, u128, u16, u16)>,
) -> Option<AfterevenPlusPlan> {
    if (t & 1) != 0 || h_lo < k + 4 {
        return None;
    }

    let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) =
        p_sure_opt.unwrap_or_else(|| p_sure_basic_raw(w, h_lo, k, t, key));
    let h_top = t + 3;
    let win_sq = winning_squares(h_lo, p_sure_lo);
    let win_sq_top = if t >= 2 { winning_squares(h_top, p_sure_top) } else { 0 };

    // Fast parity pre-check: if odd-col count is odd, a Rule A stop (in Low/MidLoose/Top) is required.
    let stride_lo = h_lo + 1;
    {
        let mut n_odd_pre = 0u32;
        let mut can_stop_odd = false;
        for c in 0..w {
            match key.cols[c as usize] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    if ((k - ru) & 1) != 0 {
                        n_odd_pre += 1;
                        if win_sq != 0 && ru + 1 < h_lo {
                            let col_bits = ((1u128 << h_lo) - 1) ^ ((1u128 << (ru + 1)) - 1);
                            if (win_sq & (col_bits << (c * stride_lo))) != 0 {
                                can_stop_odd = true;
                            }
                        }
                    }
                }
                ColBand2::MidOdd => {
                    n_odd_pre += 1;
                    if ((win_sq >> bit(h_lo, c, k + 2)) & 1) != 0
                        || (t >= 2 && ((win_sq_top >> bit(h_top, c, 1)) & 1) != 0)
                    {
                        can_stop_odd = true;
                    }
                }
                ColBand2::MidEvenShifted => n_odd_pre += 1,
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    if ((t - ttu) & 1) != 0 {
                        n_odd_pre += 1;
                        if win_sq_top != 0 && ttu + 1 < t {
                            let col_bits = ((1u128 << h_top) - 1) ^ ((1u128 << (3 + ttu + 1)) - 1);
                            if (win_sq_top & (col_bits << (c * (h_top + 1)))) != 0 {
                                can_stop_odd = true;
                            }
                        }
                    }
                }
                _ => {}
            }
        }
        if (n_odd_pre & 1) != 0 && !can_stop_odd {
            return None;
        }
    }

    let mut mine_lo_all = key.mine_lo;
    let mut opp_lo_all = key.opp_lo;
    let mut opp_top_all = key.opp_top;
    let mut shifted_all = key.shifted;
    let mut loose_all = key.loose;
    let mut def_ce_lo = 0u128;
    let mut def_ce_top = 0u128;
    let mut plo_win = p_sure_lo;
    let mut ptop_win = p_sure_top;
    let even_cols_win = p_even_cols;
    let mut odd_cols_win = p_odd_cols;
    let mut stopped_cols = 0u16;
    let mut stopped_lows_top = 0u128;
    let mut ce_stop_mask = 0u16;
    let mut top_stop_mask = 0u16;
    let mut stop_row = [255u8; MAX_BAND_W];
    let mut top_stop_row = [255u8; MAX_BAND_W];
    let mut bi_trig_h = [255u8; MAX_BAND_W];
    let mut bi_trig_h_top = [255u8; MAX_BAND_W];
    let mut n_stops = 0u8;
    let mut mid_used_loose_any = false;
    let mut odds = [OddBandCol { col: 0, lo_bit: 255, top_bit: 255 }; MAX_BAND_W];
    let mut od_n = 0usize;

    let add_def_mid_and_top = |c: u32,
                               def_ce_lo: &mut u128,
                               def_ce_top: &mut u128,
                               plo_win: &mut u128,
                               ptop_win: &mut u128,
                               odd_cols_win: &mut u16,
                               opp_top_all: &mut u128| {
        let m1 = 1u128 << bit(h_lo, c, k + 1);
        let m3 = 1u128 << bit(h_lo, c, k + 3);
        *def_ce_lo |= m1 | m3;
        let t0 = 1u128 << bit(h_top, c, 0);
        let t2 = 1u128 << bit(h_top, c, 2);
        *def_ce_top |= t0 | t2;
        if win {
            *plo_win |= m1 | m3;
            *ptop_win |= t0 | t2;
            *odd_cols_win |= 1u16 << c;
        }
        let mut tr = 0u32;
        while tr < t {
            *opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
            let tb = 1u128 << bit(h_top, c, 3 + tr + 1);
            *def_ce_top |= tb;
            if win {
                *ptop_win |= tb;
            }
            tr += 2;
        }
    };

    for c in 0..w {
        let ci = c as usize;
        match key.cols[ci] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                let rem = k - ru;
                if (rem & 1) == 0 {
                    let mut rr = ru;
                    let mut stopped = false;
                    while rr + 1 < h_lo {
                        opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        mine_lo_all |= mb;
                        def_ce_lo |= mb;
                        if win {
                            plo_win |= mb;
                        }
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            stopped_cols |= 1u16 << c;
                            ce_stop_mask |= 1u16 << c;
                            stop_row[ci] = (rr + 1) as u8;
                            if t >= 2 {
                                if rr + 1 == k + 2 {
                                    stopped_lows_top |= 1u128 << bit(h_top, c, 0);
                                } else if rr + 1 == k + 3 {
                                    stopped_lows_top |= 1u128 << bit(h_top, c, 1);
                                }
                            }
                            n_stops += 1;
                            stopped = true;
                            break;
                        }
                        rr += 2;
                    }
                    if !stopped {
                        add_def_mid_and_top(
                            c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win,
                            &mut odd_cols_win, &mut opp_top_all,
                        );
                    }
                } else {
                    // Extended trial Rule A on odd-rem `Low(r)` up to `sr < K + 4` (includes `Low(K - 1) -> K`!).
                    let mut trial_opp = 0u128;
                    let mut trial_mine = 0u128;
                    let mut trial_stop = None;
                    let mut rr = ru;
                    while rr + 1 < h_lo {
                        trial_opp |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        trial_mine |= mb;
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            trial_stop = Some(rr + 1);
                            break;
                        }
                        rr += 2;
                    }
                    if let Some(sr) = trial_stop {
                        opp_lo_all |= trial_opp;
                        mine_lo_all |= trial_mine;
                        def_ce_lo |= trial_mine;
                        if win {
                            plo_win |= trial_mine;
                        }
                        stopped_cols |= 1u16 << c;
                        ce_stop_mask |= 1u16 << c;
                        stop_row[ci] = sr as u8;
                        if t >= 2 {
                            if sr == k + 2 {
                                stopped_lows_top |= 1u128 << bit(h_top, c, 0);
                            } else if sr == k + 3 {
                                stopped_lows_top |= 1u128 << bit(h_top, c, 1);
                            }
                        }
                        n_stops += 1;
                    } else {
                        let lb = bit(h_lo, c, ru) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: lb, top_bit: 255 };
                        od_n += 1;
                        bi_trig_h[ci] = ru as u8;
                        opp_lo_all |= 1u128 << (lb as u32);
                        let mut stopped_above = false;
                        let mut rr2 = ru + 1;
                        while rr2 + 1 < h_lo {
                            opp_lo_all |= 1u128 << bit(h_lo, c, rr2);
                            let mb_idx = bit(h_lo, c, rr2 + 1);
                            let mb = 1u128 << mb_idx;
                            mine_lo_all |= mb;
                            def_ce_lo |= mb;
                            if win {
                                plo_win |= mb;
                            }
                            if ((win_sq >> mb_idx) & 1) != 0 {
                                stopped_cols |= 1u16 << c;
                                stop_row[ci] = (rr2 + 1) as u8;
                                if t >= 2 {
                                    if rr2 + 1 == k + 2 {
                                        stopped_lows_top |= 1u128 << bit(h_top, c, 0);
                                    } else if rr2 + 1 == k + 3 {
                                        stopped_lows_top |= 1u128 << bit(h_top, c, 1);
                                    }
                                }
                                n_stops += 1;
                                stopped_above = true;
                                break;
                            }
                            rr2 += 2;
                        }
                        if !stopped_above {
                            if ru + 1 == k {
                                loose_all |= 1u16 << c;
                            }
                            add_def_mid_and_top(
                                c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win,
                                &mut odd_cols_win, &mut opp_top_all,
                            );
                        }
                    }
                }
            }
            ColBand2::MidLoose => {
                // Exact height `K`, `Q` at `K - 1`: check Rule A stops at `K + 1` and `K + 3`.
                let mut stopped = false;
                let mut rr = k;
                let mut ml_opp = 0u128;
                let mut ml_mine = 0u128;
                while rr + 1 < h_lo {
                    ml_opp |= 1u128 << bit(h_lo, c, rr);
                    let mb_idx = bit(h_lo, c, rr + 1);
                    let mb = 1u128 << mb_idx;
                    ml_mine |= mb;
                    if ((win_sq >> mb_idx) & 1) != 0 {
                        opp_lo_all |= ml_opp;
                        mine_lo_all |= ml_mine;
                        def_ce_lo |= ml_mine;
                        if win {
                            plo_win |= ml_mine;
                        }
                        stopped_cols |= 1u16 << c;
                        ce_stop_mask |= 1u16 << c;
                        stop_row[ci] = (rr + 1) as u8;
                        if t >= 2 {
                            if rr + 1 == k + 2 {
                                stopped_lows_top |= 1u128 << bit(h_top, c, 0);
                            } else if rr + 1 == k + 3 {
                                stopped_lows_top |= 1u128 << bit(h_top, c, 1);
                            }
                        }
                        n_stops += 1;
                        stopped = true;
                        break;
                    }
                    rr += 2;
                }
                if !stopped {
                    loose_all |= 1u16 << c;
                    add_def_mid_and_top(
                        c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win,
                        &mut odd_cols_win, &mut opp_top_all,
                    );
                }
            }
            ColBand2::MidEven => {
                let has_p_k1 = ((key.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                let is_sh = ((key.shifted >> c) & 1) != 0;
                if has_p_k1 && !is_sh {
                    add_def_mid_and_top(
                        c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win,
                        &mut odd_cols_win, &mut opp_top_all,
                    );
                } else {
                    let t2 = 1u128 << bit(h_top, c, 2);
                    def_ce_top |= t2;
                    if win {
                        ptop_win |= t2;
                    }
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                        let tb = 1u128 << bit(h_top, c, 3 + tr + 1);
                        def_ce_top |= tb;
                        if win {
                            ptop_win |= tb;
                        }
                        tr += 2;
                    }
                }
            }
            ColBand2::MidUsed => {
                let has_q_k1 = ((key.opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                let is_lo = ((key.loose >> c) & 1) != 0;
                if has_q_k1 && is_lo {
                    mid_used_loose_any = true;
                    add_def_mid_and_top(
                        c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win,
                        &mut odd_cols_win, &mut opp_top_all,
                    );
                } else {
                    let t2 = 1u128 << bit(h_top, c, 2);
                    def_ce_top |= t2;
                    if win {
                        ptop_win |= t2;
                    }
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                        let tb = 1u128 << bit(h_top, c, 3 + tr + 1);
                        def_ce_top |= tb;
                        if win {
                            ptop_win |= tb;
                        }
                        tr += 2;
                    }
                }
            }
            ColBand2::MidOdd => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                let k2_idx = bit(h_lo, c, k + 2);
                let top1_idx = bit(h_top, c, 1);
                if ((win_sq >> k2_idx) & 1) != 0 {
                    opp_lo_all |= 1u128 << bit(h_lo, c, k + 1);
                    let mb = 1u128 << k2_idx;
                    mine_lo_all |= mb;
                    def_ce_lo |= mb;
                    if win {
                        plo_win |= mb;
                    }
                    stopped_cols |= 1u16 << c;
                    ce_stop_mask |= 1u16 << c;
                    stop_row[ci] = (k + 2) as u8;
                    if t >= 2 {
                        stopped_lows_top |= 1u128 << bit(h_top, c, 0);
                    }
                    n_stops += 1;
                } else if t >= 2 && ((win_sq_top >> top1_idx) & 1) != 0 {
                    opp_lo_all |= (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                    let mb_lo = 1u128 << k2_idx;
                    mine_lo_all |= mb_lo;
                    def_ce_lo |= mb_lo;
                    let mb_top = 1u128 << top1_idx;
                    def_ce_top |= mb_top;
                    if win {
                        plo_win |= mb_lo;
                        ptop_win |= mb_top;
                    }
                    stopped_cols |= 1u16 << c;
                    ce_stop_mask |= 1u16 << c;
                    stop_row[ci] = 254;
                    stopped_lows_top |= 1u128 << bit(h_top, c, 0);
                    n_stops += 1;
                } else {
                    let tb = bit(h_top, c, 2) as u8;
                    odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                    od_n += 1;
                    shifted_all |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < t {
                        opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                        let db = 1u128 << bit(h_top, c, 3 + tr + 1);
                        def_ce_top |= db;
                        if win {
                            ptop_win |= db;
                        }
                        tr += 2;
                    }
                }
            }
            ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                let tb = bit(h_top, c, 2) as u8;
                odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                od_n += 1;
                shifted_all |= 1u16 << c;
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                    let db = 1u128 << bit(h_top, c, 3 + tr + 1);
                    def_ce_top |= db;
                    if win {
                        ptop_win |= db;
                    }
                    tr += 2;
                }
            }
            ColBand2::Top(tt) => {
                let ttu = tt as u32;
                let rem = t - ttu;
                if (rem & 1) == 0 {
                    let mut tr = ttu;
                    while tr + 1 < t {
                        opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                        let mb_idx = bit(h_top, c, 3 + tr + 1);
                        let mb = 1u128 << mb_idx;
                        def_ce_top |= mb;
                        if win {
                            ptop_win |= mb;
                        }
                        if t >= 2 && ((win_sq_top >> mb_idx) & 1) != 0 {
                            top_stop_mask |= 1u16 << c;
                            top_stop_row[ci] = (tr + 1) as u8;
                            n_stops += 1;
                            break;
                        }
                        tr += 2;
                    }
                } else {
                    // Trial Rule A on odd-rem `Top(tt)`: if `win_sq_top` hits `tr + 1 < T`, removes odd col!
                    let mut tr = ttu;
                    let mut t_opp = 0u128;
                    let mut t_mine = 0u128;
                    let mut t_stop = None;
                    while tr + 1 < t {
                        t_opp |= 1u128 << bit(h_top, c, 3 + tr);
                        let mb_idx = bit(h_top, c, 3 + tr + 1);
                        t_mine |= 1u128 << mb_idx;
                        if t >= 2 && ((win_sq_top >> mb_idx) & 1) != 0 {
                            t_stop = Some(tr + 1);
                            break;
                        }
                        tr += 2;
                    }
                    if let Some(srt) = t_stop {
                        opp_top_all |= t_opp;
                        def_ce_top |= t_mine;
                        if win {
                            ptop_win |= t_mine;
                        }
                        top_stop_mask |= 1u16 << c;
                        top_stop_row[ci] = srt as u8;
                        n_stops += 1;
                    } else {
                        let tb = bit(h_top, c, 3 + ttu) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                        od_n += 1;
                        bi_trig_h_top[ci] = ttu as u8;
                        opp_top_all |= 1u128 << (tb as u32);
                        let mut tr2 = ttu + 1;
                        while tr2 + 1 < t {
                            opp_top_all |= 1u128 << bit(h_top, c, 3 + tr2);
                            let mb_idx = bit(h_top, c, 3 + tr2 + 1);
                            let mb = 1u128 << mb_idx;
                            def_ce_top |= mb;
                            if win {
                                ptop_win |= mb;
                            }
                            if t >= 2 && ((win_sq_top >> mb_idx) & 1) != 0 {
                                top_stop_mask |= 1u16 << c;
                                top_stop_row[ci] = (tr2 + 1) as u8;
                                n_stops += 1;
                                break;
                            }
                            tr2 += 2;
                        }
                    }
                }
            }
        }
    }

    if (od_n & 1) != 0 {
        return None;
    }

    let base_win = four(h_lo, plo_win)
        || four(h_top, ptop_win)
        || hit(1, even_cols_win as u128)
        || hit(1, odd_cols_win as u128);
    let need_bi_win = win && n_stops == 0 && !base_win;
    let mut win_odd_mask = 0u16;
    if need_bi_win {
        for i in 0..od_n {
            let o = odds[i];
            let wins_lo = o.lo_bit < 128 && four(h_lo, plo_win | (1u128 << (o.lo_bit as u32)));
            let wins_top = o.top_bit < 128
                && matches!(key.cols[o.col as usize], ColBand2::Top(_))
                && four(h_top, ptop_win | (1u128 << (o.top_bit as u32)));
            if wins_lo || wins_top {
                win_odd_mask |= 1u16 << i;
            }
        }
        if win_odd_mask.count_ones() < 2 {
            return None;
        }
    }

    let ours = p_sure_lo | def_ce_lo;
    let ours_top = p_sure_top | def_ce_top;
    if skip_if_plain
        && n_stops == 0
        && !four(h_lo, ours)
        && (t < 2 || !four(h_top, ours_top))
        && (!win || (od_n == 0 && !mid_used_loose_any))
    {
        return None;
    }

    let stopped_k1 = col_row_k1_lo(w, h_lo, k, stopped_cols);
    let rm = row_mask_lo(w, h_lo, k) & !stopped_k1;
    let mp = mine_lo_all & rm;
    let mq = opp_lo_all & rm;
    let ms = mp & col_row_k1_lo(w, h_lo, k, shifted_all);
    let ml = mq & col_row_k1_lo(w, h_lo, k, loose_all & !stopped_cols);
    let mq_non_loose = mq & !ml;
    let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted_all);
    let loose_k = ml << 1;
    if hit(1, opp_lo_all | loose_k) {
        return None;
    }
    let mut highs = (mp << 1) | (mp << 3) | (ms << 2)
        | loose_k | (ml << 3)
        | (mq_non_loose << 2) | (mq_sh << 3);
    if h_lo >= k + 4 {
        highs |= (ms << 4) | (mq_non_loose << 4);
    }
    let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n_lo = opp_lo_all | highs;
    let mut lo_lines = [
        lines_in(h_lo + 1, n_lo) & lines_at(h_lo + 1, v_lo),
        lines_in(h_lo + 2, n_lo) & lines_at(h_lo + 2, v_lo),
        lines_in(h_lo, n_lo) & lines_at(h_lo, v_lo),
    ];

    let mut top_lines = if opp_top_all == 0 {
        [0u128; 3]
    } else {
        let mine_lo_proj = mine_lo_all & !stopped_k1;
        let opp_lo_proj = opp_lo_all & !stopped_k1;
        let fp = project_row_k1(w, h_lo, k, t, mine_lo_proj);
        let fq = project_row_k1(w, h_lo, k, t, opp_lo_proj);
        let fs = fp & project_shifted_top(w, t, shifted_all);
        let fl = fq & project_shifted_top(w, t, loose_all & !stopped_cols);
        let fq_non_loose = fq & !fl;
        let fq_sh = fq_non_loose & project_shifted_top(w, t, shifted_all);
        let f_odd_top = fq_non_loose | fs;
        if hit(1, opp_top_all | (f_odd_top << 2)) {
            return None;
        }
        let f_mid_even_q = fp | fs | fl | fq_sh;
        let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2) | stopped_lows_top;
        let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
        let n_top = opp_top_all | lows_top;
        [
            lines_in(h_top + 1, n_top) & lines_at(h_top + 1, v_top),
            lines_in(h_top + 2, n_top) & lines_at(h_top + 2, v_top),
            lines_in(h_top, n_top) & lines_at(h_top, v_top),
        ]
    };

    let mut n_ae_killed = 0u32;
    let stride_top = h_top + 1;
    let col_top_mask = (1u128 << h_top) - 1;
    let col_above_lo = |bi: u32| -> u128 {
        let c = bi / stride_lo;
        let r = bi % stride_lo;
        let mut m = 0u128;
        for rr in (r + 1)..h_lo {
            m |= 1u128 << (c * stride_lo + rr);
        }
        m
    };
    let col_above_top = |bi: u32| -> u128 {
        let c = bi / stride_top;
        let r = bi % stride_top;
        let mut m = 0u128;
        for rr in (r + 1)..h_top {
            m |= 1u128 << (c * stride_top + rr);
        }
        m
    };

    // Rule B over `ours = p_sure_lo | def_ce_lo` (now includes `def_ce_mid` at `K + 1, K + 3`!).
    if def_ce_lo != 0 && ((lo_lines[0] | lo_lines[1] | lo_lines[2] | top_lines[0] | top_lines[1] | top_lines[2]) != 0) {
        let dirs = [1u32, stride_lo, stride_lo + 1, h_lo];
        for &d in &dirs {
            let mut ls = lines_in(d, ours);
            while ls != 0 {
                let b = ls & ls.wrapping_neg();
                ls ^= b;
                let line = b | (b << d) | (b << (2 * d)) | (b << (3 * d));
                let mut l_emp = line & def_ce_lo;
                if l_emp == 0 {
                    return Some(AfterevenPlusPlan {
                        bi_mate: [255u8; MAX_BAND_W],
                        ce_stop_mask,
                        stop_row,
                        top_stop_mask,
                        top_stop_row,
                        bi_trig_h,
                        bi_trig_h_top,
                        n_stops,
                        n_ae_killed,
                    });
                }
                let mut kl = [!0u128; 3];
                let mut kt = [!0u128; 3];
                let mut ok_lo = (lo_lines[0] | lo_lines[1] | lo_lines[2]) != 0;
                let mut ok_top = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;
                while l_emp != 0 {
                    let eb = l_emp & l_emp.wrapping_neg();
                    l_emp ^= eb;
                    let bi = eb.trailing_zeros();
                    if ok_lo {
                        let ab = col_above_lo(bi);
                        if ab == 0 {
                            ok_lo = false;
                        } else {
                            kl[0] &= lines_at(h_lo + 1, ab);
                            kl[1] &= lines_at(h_lo + 2, ab);
                            kl[2] &= lines_at(h_lo, ab);
                            if (kl[0] | kl[1] | kl[2]) == 0 {
                                ok_lo = false;
                            }
                        }
                    }
                    if ok_top {
                        let c = bi / stride_lo;
                        let r = bi % stride_lo;
                        let row_mask = if r <= k {
                            col_top_mask
                        } else if r == k + 1 {
                            col_top_mask & !1u128
                        } else if r == k + 2 {
                            col_top_mask & !3u128
                        } else {
                            col_top_mask & !7u128
                        };
                        let at = row_mask << (c * stride_top);
                        if at == 0 {
                            ok_top = false;
                        } else {
                            kt[0] &= lines_at(h_top + 1, at);
                            kt[1] &= lines_at(h_top + 2, at);
                            kt[2] &= lines_at(h_top, at);
                            if (kt[0] | kt[1] | kt[2]) == 0 {
                                ok_top = false;
                            }
                        }
                    }
                    if !ok_lo && !ok_top {
                        break;
                    }
                }
                if ok_lo {
                    for s in 0..3 {
                        let killed = lo_lines[s] & kl[s];
                        if killed != 0 {
                            n_ae_killed += killed.count_ones();
                            lo_lines[s] &= !killed;
                        }
                    }
                }
                if ok_top {
                    for s in 0..3 {
                        let killed = top_lines[s] & kt[s];
                        if killed != 0 {
                            n_ae_killed += killed.count_ones();
                            top_lines[s] &= !killed;
                        }
                    }
                }
            }
        }
    }

    // Rule B over `ours_top = p_sure_top | def_ce_top` when `t >= 2` and `top_lines != 0`.
    if t >= 2 && def_ce_top != 0 && ((top_lines[0] | top_lines[1] | top_lines[2]) != 0) {
        let dirs = [1u32, stride_top, stride_top + 1, h_top];
        for &d in &dirs {
            let mut ls = lines_in(d, ours_top);
            while ls != 0 {
                let b = ls & ls.wrapping_neg();
                ls ^= b;
                let line = b | (b << d) | (b << (2 * d)) | (b << (3 * d));
                let mut l_emp = line & def_ce_top;
                if l_emp == 0 {
                    return Some(AfterevenPlusPlan {
                        bi_mate: [255u8; MAX_BAND_W],
                        ce_stop_mask,
                        stop_row,
                        top_stop_mask,
                        top_stop_row,
                        bi_trig_h,
                        bi_trig_h_top,
                        n_stops,
                        n_ae_killed,
                    });
                }
                let mut kt = [!0u128; 3];
                let mut ok_top = true;
                while l_emp != 0 {
                    let eb = l_emp & l_emp.wrapping_neg();
                    l_emp ^= eb;
                    let bi = eb.trailing_zeros();
                    let ab = col_above_top(bi);
                    if ab == 0 {
                        ok_top = false;
                        break;
                    }
                    kt[0] &= lines_at(h_top + 1, ab);
                    kt[1] &= lines_at(h_top + 2, ab);
                    kt[2] &= lines_at(h_top, ab);
                    if (kt[0] | kt[1] | kt[2]) == 0 {
                        ok_top = false;
                        break;
                    }
                }
                if ok_top {
                    for s in 0..3 {
                        let killed = top_lines[s] & kt[s];
                        if killed != 0 {
                            n_ae_killed += killed.count_ones();
                            top_lines[s] &= !killed;
                        }
                    }
                }
            }
        }
    }

    let lo_dirty = (lo_lines[0] | lo_lines[1] | lo_lines[2]) != 0;
    let top_dirty = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;

    if !lo_dirty && !top_dirty {
        let mut mate = [255u8; MAX_BAND_W];
        let mut used = 0u16;
        if need_bi_win {
            let wa = win_odd_mask.trailing_zeros() as usize;
            let rem_w = win_odd_mask & !(1u16 << wa);
            let wb = rem_w.trailing_zeros() as usize;
            let ca = odds[wa].col;
            let cb = odds[wb].col;
            mate[ca as usize] = cb;
            mate[cb as usize] = ca;
            used |= (1u16 << wa) | (1u16 << wb);
        }
        let mut prev: Option<usize> = None;
        for i in 0..od_n {
            if ((used >> i) & 1) == 0 {
                if let Some(a) = prev.take() {
                    let ca = odds[a].col;
                    let cb = odds[i].col;
                    mate[ca as usize] = cb;
                    mate[cb as usize] = ca;
                } else {
                    prev = Some(i);
                }
            }
        }
        return Some(AfterevenPlusPlan {
            bi_mate: mate,
            ce_stop_mask,
            stop_row,
            top_stop_mask,
            top_stop_row,
            bi_trig_h,
            bi_trig_h_top,
            n_stops,
            n_ae_killed,
        });
    }

    if od_n == 0 {
        return None;
    }

    #[derive(Clone, Copy)]
    struct KPAeP { ia: u8, ib: u8, kl: [u128; 3], kt: [u128; 3] }
    let mut useful = [KPAeP { ia: 0, ib: 0, kl: [0; 3], kt: [0; 3] }; 66];
    let mut n_useful = 0usize;
    let mut u_lo = [0u128; 3];
    let mut u_top = [0u128; 3];

    for ia in 0..od_n {
        let a = odds[ia];
        let (al0, al1, al2) = if lo_dirty && a.lo_bit < 128 {
            let ma = 1u128 << (a.lo_bit as u32);
            (
                if lo_lines[0] != 0 { lines_at(h_lo + 1, ma) & lo_lines[0] } else { 0 },
                if lo_lines[1] != 0 { lines_at(h_lo + 2, ma) & lo_lines[1] } else { 0 },
                if lo_lines[2] != 0 { lines_at(h_lo, ma) & lo_lines[2] } else { 0 },
            )
        } else { (0, 0, 0) };
        let (at0, at1, at2) = if top_dirty && a.top_bit < 128 {
            let ma = 1u128 << (a.top_bit as u32);
            (
                if top_lines[0] != 0 { lines_at(h_top + 1, ma) & top_lines[0] } else { 0 },
                if top_lines[1] != 0 { lines_at(h_top + 2, ma) & top_lines[1] } else { 0 },
                if top_lines[2] != 0 { lines_at(h_top, ma) & top_lines[2] } else { 0 },
            )
        } else { (0, 0, 0) };
        if (al0 | al1 | al2 | at0 | at1 | at2) == 0 { continue; }
        for ib in (ia + 1)..od_n {
            let b = odds[ib];
            let mut kl = [0u128; 3];
            if (al0 | al1 | al2) != 0 && b.lo_bit < 128 {
                let mb = 1u128 << (b.lo_bit as u32);
                if al0 != 0 { kl[0] = al0 & lines_at(h_lo + 1, mb); }
                if al1 != 0 { kl[1] = al1 & lines_at(h_lo + 2, mb); }
                if al2 != 0 { kl[2] = al2 & lines_at(h_lo, mb); }
            }
            let mut kt = [0u128; 3];
            if (at0 | at1 | at2) != 0 && b.top_bit < 128 {
                let mb = 1u128 << (b.top_bit as u32);
                if at0 != 0 { kt[0] = at0 & lines_at(h_top + 1, mb); }
                if at1 != 0 { kt[1] = at1 & lines_at(h_top + 2, mb); }
                if at2 != 0 { kt[2] = at2 & lines_at(h_top, mb); }
            }
            if (kl[0] | kl[1] | kl[2] | kt[0] | kt[1] | kt[2]) != 0 {
                u_lo[0] |= kl[0]; u_lo[1] |= kl[1]; u_lo[2] |= kl[2];
                u_top[0] |= kt[0]; u_top[1] |= kt[1]; u_top[2] |= kt[2];
                useful[n_useful] = KPAeP { ia: ia as u8, ib: ib as u8, kl, kt };
                n_useful += 1;
            }
        }
    }

    if ((lo_lines[0] & !u_lo[0]) | (lo_lines[1] & !u_lo[1]) | (lo_lines[2] & !u_lo[2])
        | (top_lines[0] & !u_top[0]) | (top_lines[1] & !u_top[1]) | (top_lines[2] & !u_top[2])) != 0
    {
        return None;
    }

    fn dfs_aep(
        useful: &[KPAeP],
        used: u16,
        rem_lo: [u128; 3],
        rem_top: [u128; 3],
        need_bi_win: bool,
        win_odd_mask: u16,
        has_win_pair: bool,
        chosen: &mut [(u8, u8); 6],
        n_chosen: &mut usize,
    ) -> bool {
        let (slot, tb) = if rem_lo[0] != 0 { (0usize, 1u128 << rem_lo[0].trailing_zeros()) }
            else if rem_lo[1] != 0 { (1, 1u128 << rem_lo[1].trailing_zeros()) }
            else if rem_lo[2] != 0 { (2, 1u128 << rem_lo[2].trailing_zeros()) }
            else if rem_top[0] != 0 { (3, 1u128 << rem_top[0].trailing_zeros()) }
            else if rem_top[1] != 0 { (4, 1u128 << rem_top[1].trailing_zeros()) }
            else if rem_top[2] != 0 { (5, 1u128 << rem_top[2].trailing_zeros()) }
            else {
                return !need_bi_win || has_win_pair || ((win_odd_mask & !used).count_ones() >= 2);
            };
        for p in useful {
            let bit_ab = (1u16 << p.ia) | (1u16 << p.ib);
            if (used & bit_ab) != 0 { continue; }
            let ok = match slot {
                0 => (p.kl[0] & tb) != 0,
                1 => (p.kl[1] & tb) != 0,
                2 => (p.kl[2] & tb) != 0,
                3 => (p.kt[0] & tb) != 0,
                4 => (p.kt[1] & tb) != 0,
                _ => (p.kt[2] & tb) != 0,
            };
            if !ok { continue; }
            let next_win_pair = has_win_pair
                || (((win_odd_mask >> p.ia) & 1) != 0 && ((win_odd_mask >> p.ib) & 1) != 0);
            chosen[*n_chosen] = (p.ia, p.ib);
            *n_chosen += 1;
            let nl = [rem_lo[0] & !p.kl[0], rem_lo[1] & !p.kl[1], rem_lo[2] & !p.kl[2]];
            let nt = [rem_top[0] & !p.kt[0], rem_top[1] & !p.kt[1], rem_top[2] & !p.kt[2]];
            if dfs_aep(useful, used | bit_ab, nl, nt, need_bi_win, win_odd_mask, next_win_pair, chosen, n_chosen) {
                return true;
            }
            *n_chosen -= 1;
        }
        false
    }

    let mut chosen = [(0u8, 0u8); 6];
    let mut n_chosen = 0usize;
    if !dfs_aep(
        &useful[..n_useful], 0, lo_lines, top_lines, need_bi_win, win_odd_mask, false, &mut chosen, &mut n_chosen,
    ) {
        return None;
    }

    let mut mate = [255u8; MAX_BAND_W];
    let mut used = 0u16;
    let mut has_win_pair_chosen = false;
    for idx in 0..n_chosen {
        let (ia, ib) = chosen[idx];
        if ((win_odd_mask >> ia) & 1) != 0 && ((win_odd_mask >> ib) & 1) != 0 {
            has_win_pair_chosen = true;
        }
        used |= (1u16 << ia) | (1u16 << ib);
        let ca = odds[ia as usize].col;
        let cb = odds[ib as usize].col;
        mate[ca as usize] = cb;
        mate[cb as usize] = ca;
    }
    if need_bi_win && !has_win_pair_chosen {
        let rem_w = win_odd_mask & !used;
        let wa = rem_w.trailing_zeros() as usize;
        let wb = (rem_w & !(1u16 << wa)).trailing_zeros() as usize;
        let ca = odds[wa].col;
        let cb = odds[wb].col;
        mate[ca as usize] = cb;
        mate[cb as usize] = ca;
        used |= (1u16 << wa) | (1u16 << wb);
    }
    let mut prev: Option<usize> = None;
    for i in 0..od_n {
        if ((used >> i) & 1) == 0 {
            if let Some(a) = prev.take() {
                let ca = odds[a].col;
                let cb = odds[i].col;
                mate[ca as usize] = cb;
                mate[cb as usize] = ca;
            } else {
                prev = Some(i);
            }
        }
    }
    Some(AfterevenPlusPlan {
        bi_mate: mate,
        ce_stop_mask,
        stop_row,
        top_stop_mask,
        top_stop_row,
        bi_trig_h,
        bi_trig_h_top,
        n_stops,
        n_ae_killed,
    })
}

/// Zero-bit odd-parity singleton cascade (`BandClaimOdd`) for `n_odd == 1` (`T` even, `H_lo >= K + 4`):
/// - Singleton odd column `c*`: Defender replies bottom-up in `c*` (`Q` takes `r, r+2, ..., H-1`).
/// - All other columns `d != c*` are even-remaining:
///   - `Top(T)` (already full): frozen (exact `mine_lo / opp_lo / opp_top / shifted / loose`).
///   - Non-full `d` (`Low(r)`, `MidLoose`, `MidEven`, `MidUsed`, `Top(tt < T)`): Defender may later spend
///     a free move in `d` after `c*` tops out, switching `d`'s parity. Conservative non-vertical masks
///     cover ALL remaining cells of `d`, while vertical checks use the exact invariant that `Q` never
///     gets 2 consecutive vertical stones above `d`'s current height!
/// - For `win = true`, verifies a guaranteed Defender 4-in-a-row using ONLY `p_sure` + `c*`'s forced replies.
pub fn band_claim_odd_plan(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    key: &BandKey2,
    win: bool,
    p_sure_opt: Option<(u128, u128, u16, u16)>,
) -> Option<u8> {
    if (t & 1) != 0 || h_lo < k + 4 {
        return None;
    }
    let h_top = t + 3;
    let stride_lo = h_lo + 1;
    let stride_top = h_top + 1;
    let col_lo_all = (1u128 << h_lo) - 1;
    let col_top_all = (1u128 << h_top) - 1;

    let mut c_star: Option<u32> = None;
    for c in 0..w {
        let is_odd = match key.cols[c as usize] {
            ColBand2::Low(r) => ((k - r as u32) & 1) != 0,
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                true
            }
            ColBand2::Top(tt) => ((t - tt as u32) & 1) != 0,
            ColBand2::MidLoose | ColBand2::MidEven | ColBand2::MidUsed => false,
        };
        if is_odd {
            if c_star.is_some() {
                return None;
            }
            c_star = Some(c);
        }
    }
    let cs = c_star?;

    let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) =
        p_sure_opt.unwrap_or_else(|| p_sure_basic_raw(w, h_lo, k, t, key));
    let mut plo_win = p_sure_lo;
    let mut ptop_win = p_sure_top;
    let mut even_cols_win = p_even_cols;
    let odd_cols_win = p_odd_cols;

    let mut n_lo = key.opp_lo;
    let mut v_lo = key.opp_lo & ((key.opp_lo << 1) | rows_mask(h_lo, 1, w));
    let mut n_top = key.opp_top;
    let mut v_top = 0u128;
    let mut opp_lo_vert = key.opp_lo;
    let mut opp_top_vert = key.opp_top;

    let rm_all = row_mask_lo(w, h_lo, k);
    let col_range_mask = |c: u32, stride: u32, lo_r: u32, hi_r: u32| -> u128 {
        if lo_r >= hi_r {
            return 0;
        }
        let m = ((1u128 << hi_r) - 1) ^ ((1u128 << lo_r) - 1);
        m << (c * stride)
    };

    for c in 0..w {
        let ci = c as usize;
        let col_lo_shift = c * stride_lo;
        let col_top_shift = c * stride_top;
        let col_opp_lo = key.opp_lo & (col_lo_all << col_lo_shift);
        let col_opp_top = key.opp_top & (col_top_all << col_top_shift);

        if c == cs {
            // Singleton odd column: Defender replies bottom-up in `cs` (Q takes odd positions up to H-1).
            match key.cols[ci] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    let mut c_opp_lo = col_opp_lo;
                    let mut rr = ru;
                    while rr < k {
                        c_opp_lo |= 1u128 << bit(h_lo, c, rr);
                        if win && rr + 1 < k {
                            plo_win |= 1u128 << bit(h_lo, c, rr + 1);
                        }
                        rr += 2;
                    }
                    // Mid: Q gets K+1, K+3; P gets K, K+2 (even rows).
                    let mid_q = (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                    opp_lo_vert |= c_opp_lo;
                    n_lo |= c_opp_lo | mid_q;
                    v_lo |= c_opp_lo & ((c_opp_lo << 1) | (1u128 << col_lo_shift));
                    if win {
                        plo_win |= (1u128 << bit(h_lo, c, k)) | (1u128 << bit(h_lo, c, k + 2));
                        even_cols_win |= 1u16 << c;
                        ptop_win |= 1u128 << bit(h_top, c, 1);
                    }
                    let top_q_low = (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                    let mut top_q_hi = 0u128;
                    let mut tr = 1u32;
                    while tr < t {
                        top_q_hi |= 1u128 << bit(h_top, c, 3 + tr);
                        if win {
                            ptop_win |= 1u128 << bit(h_top, c, 3 + tr - 1);
                        }
                        tr += 2;
                    }
                    opp_top_vert |= top_q_hi;
                    n_top |= top_q_low | top_q_hi;
                }
                ColBand2::MidOdd => {
                    let mid_q = (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                    n_lo |= mid_q;
                    if win {
                        plo_win |= (1u128 << bit(h_lo, c, k)) | (1u128 << bit(h_lo, c, k + 2));
                        even_cols_win |= 1u16 << c;
                        ptop_win |= 1u128 << bit(h_top, c, 1);
                    }
                    let top_q_low = (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                    let mut top_q_hi = 0u128;
                    let mut tr = 1u32;
                    while tr < t {
                        top_q_hi |= 1u128 << bit(h_top, c, 3 + tr);
                        if win {
                            ptop_win |= 1u128 << bit(h_top, c, 3 + tr - 1);
                        }
                        tr += 2;
                    }
                    opp_top_vert |= top_q_hi;
                    n_top |= top_q_low | top_q_hi;
                }
                ColBand2::MidEvenShifted => {
                    let mid_q = col_range_mask(c, stride_lo, k, h_lo);
                    n_lo |= mid_q;
                    let top_q_low = (1u128 << bit(h_top, c, 0))
                        | (1u128 << bit(h_top, c, 1))
                        | (1u128 << bit(h_top, c, 2));
                    let mut top_q_hi = 0u128;
                    let mut tr = 1u32;
                    while tr < t {
                        top_q_hi |= 1u128 << bit(h_top, c, 3 + tr);
                        if win {
                            ptop_win |= 1u128 << bit(h_top, c, 3 + tr - 1);
                        }
                        tr += 2;
                    }
                    opp_top_vert |= top_q_hi;
                    n_top |= top_q_low | top_q_hi;
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    // Existing Lo/Mid projection for `cs`.
                    let cm = rm_all & (col_lo_all << col_lo_shift);
                    let mp = key.mine_lo & cm;
                    let mq = key.opp_lo & cm;
                    let ms = mp & col_row_k1_lo(w, h_lo, k, key.shifted);
                    let ml = mq & col_row_k1_lo(w, h_lo, k, key.loose);
                    let mq_nl = mq & !ml;
                    let mq_sh = mq_nl & col_row_k1_lo(w, h_lo, k, key.shifted);
                    let lk = ml << 1;
                    let mut highs = (mp << 1) | (mp << 3) | (ms << 2)
                        | lk | (ml << 3) | (mq_nl << 2) | (mq_sh << 3);
                    if h_lo >= k + 4 {
                        highs |= (ms << 4) | (mq_nl << 4);
                    }
                    n_lo |= highs;
                    v_lo |= lk;
                    opp_lo_vert |= lk;

                    let fp = project_row_k1(w, h_lo, k, t, mp);
                    let fq = project_row_k1(w, h_lo, k, t, mq);
                    let fs = fp & project_shifted_top(w, t, key.shifted);
                    let fl = fq & project_shifted_top(w, t, key.loose);
                    let fq_nl = fq & !fl;
                    let fq_sh = fq_nl & project_shifted_top(w, t, key.shifted);
                    let f_odd_top = fq_nl | fs;
                    let f_me_q = fp | fs | fl | fq_sh;
                    let lows_top = (f_me_q << 1) | f_odd_top | (f_odd_top << 2);

                    let mut top_q_hi = col_opp_top;
                    let mut tr = ttu;
                    while tr < t {
                        top_q_hi |= 1u128 << bit(h_top, c, 3 + tr);
                        if win && tr + 1 < t {
                            ptop_win |= 1u128 << bit(h_top, c, 3 + tr + 1);
                        }
                        tr += 2;
                    }
                    opp_top_vert |= top_q_hi | (f_odd_top << 2);
                    n_top |= lows_top | top_q_hi;
                    v_top |= col_opp_top & ((col_opp_top << 1) | (f_odd_top << 3));
                    if ttu > 0 && ((col_opp_top >> bit(h_top, c, 3 + ttu - 1)) & 1) != 0 {
                        v_top |= 1u128 << bit(h_top, c, 3 + ttu);
                    }
                }
                _ => unreachable!(),
            }
        } else {
            // Non-singleton even-remaining column `d != cs`:
            match key.cols[ci] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    opp_lo_vert |= 1u128 << bit(h_lo, c, ru);
                    n_lo |= col_range_mask(c, stride_lo, ru, h_lo);
                    if ru == 0 || ((col_opp_lo >> bit(h_lo, c, ru - 1)) & 1) != 0 {
                        v_lo |= 1u128 << bit(h_lo, c, ru);
                    }
                    n_top |= col_top_all << col_top_shift;
                }
                ColBand2::MidLoose => {
                    let lk = 1u128 << bit(h_lo, c, k);
                    opp_lo_vert |= lk;
                    v_lo |= lk;
                    n_lo |= col_range_mask(c, stride_lo, k, h_lo);
                    n_top |= col_top_all << col_top_shift;
                }
                ColBand2::MidEven => {
                    n_lo |= col_range_mask(c, stride_lo, k, h_lo);
                    n_top |= col_top_all << col_top_shift;
                }
                ColBand2::MidUsed => {
                    if ((key.loose >> c) & 1) != 0 && ((key.opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0 {
                        let lk = 1u128 << bit(h_lo, c, k);
                        opp_lo_vert |= lk;
                        v_lo |= lk;
                    }
                    n_lo |= col_range_mask(c, stride_lo, k, h_lo);
                    n_top |= col_top_all << col_top_shift;
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    let cm = rm_all & (col_lo_all << col_lo_shift);
                    let mp = key.mine_lo & cm;
                    let mq = key.opp_lo & cm;
                    let ms = mp & col_row_k1_lo(w, h_lo, k, key.shifted);
                    let ml = mq & col_row_k1_lo(w, h_lo, k, key.loose);
                    let mq_nl = mq & !ml;
                    let mq_sh = mq_nl & col_row_k1_lo(w, h_lo, k, key.shifted);
                    let lk = ml << 1;
                    let mut highs = (mp << 1) | (mp << 3) | (ms << 2)
                        | lk | (ml << 3) | (mq_nl << 2) | (mq_sh << 3);
                    if h_lo >= k + 4 {
                        highs |= (ms << 4) | (mq_nl << 4);
                    }
                    n_lo |= highs;
                    v_lo |= lk;
                    opp_lo_vert |= lk;

                    let fp = project_row_k1(w, h_lo, k, t, mp);
                    let fq = project_row_k1(w, h_lo, k, t, mq);
                    let fs = fp & project_shifted_top(w, t, key.shifted);
                    let fl = fq & project_shifted_top(w, t, key.loose);
                    let fq_nl = fq & !fl;
                    let fq_sh = fq_nl & project_shifted_top(w, t, key.shifted);
                    let f_odd_top = fq_nl | fs;
                    let f_me_q = fp | fs | fl | fq_sh;
                    let lows_top = (f_me_q << 1) | f_odd_top | (f_odd_top << 2);

                    if ttu < t {
                        opp_top_vert |= (f_odd_top << 2) | (1u128 << bit(h_top, c, 3 + ttu));
                        let rng_top = col_range_mask(c, stride_top, 3 + ttu, 3 + t);
                        n_top |= lows_top | rng_top;
                        v_top |= col_opp_top & ((col_opp_top << 1) | (f_odd_top << 3));
                        if (ttu == 0 && f_odd_top != 0)
                            || (ttu > 0 && ((col_opp_top >> bit(h_top, c, 3 + ttu - 1)) & 1) != 0)
                        {
                            v_top |= 1u128 << bit(h_top, c, 3 + ttu);
                        }
                    } else {
                        // Already full (`Top(T)`): frozen!
                        opp_top_vert |= f_odd_top << 2;
                        n_top |= lows_top;
                        v_top |= col_opp_top & ((col_opp_top << 1) | (f_odd_top << 3));
                    }
                }
                _ => unreachable!(),
            }
        }
    }

    if win {
        let base_win = four(h_lo, plo_win)
            || four(h_top, ptop_win)
            || hit(1, even_cols_win as u128)
            || hit(1, odd_cols_win as u128);
        if !base_win {
            return None;
        }
    }

    if hit(1, opp_lo_vert) || (t >= 2 && hit(1, opp_top_vert)) {
        return None;
    }
    if through(h_lo + 1, n_lo, v_lo)
        || through(h_lo + 2, n_lo, v_lo)
        || through(h_lo, n_lo, v_lo)
    {
        return None;
    }
    if v_top != 0
        && (through(h_top + 1, n_top, v_top)
            || through(h_top + 2, n_top, v_top)
            || through(h_top, n_top, v_top))
    {
        return None;
    }
    Some(cs as u8)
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

fn mirror_key(w: u32, h_lo: u32, t: u32, key: &BandKey2) -> BandKey2 {
    let mut cols = [ColBand2::Top(0); MAX_BAND_W];
    let mut sh = 0u16;
    let mut lo = 0u16;
    let has_sh = key.shifted != 0;
    let has_lo = key.loose != 0;
    for c in 0..w as usize {
        let mc = (w as usize) - 1 - c;
        cols[mc] = key.cols[c];
        if has_sh && ((key.shifted >> c) & 1) != 0 {
            sh |= 1u16 << mc;
        }
        if has_lo && ((key.loose >> c) & 1) != 0 {
            lo |= 1u16 << mc;
        }
    }
    BandKey2 {
        mine_lo: mirror_bits(w, h_lo, key.mine_lo),
        opp_lo: mirror_bits(w, h_lo, key.opp_lo),
        mine_top: if key.mine_top == 0 { 0 } else { mirror_bits(w, t + 3, key.mine_top) },
        opp_top: if key.opp_top == 0 { 0 } else { mirror_bits(w, t + 3, key.opp_top) },
        shifted: sh,
        loose: lo,
        cols,
    }
}

fn canon_key(w: u32, h_lo: u32, t: u32, key: &BandKey2) -> BandKey2 {
    let m = mirror_key(w, h_lo, t, key);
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
    cols: [ColBand2; MAX_BAND_W],
}

pub struct BandDfpnSolver {
    pub w: u32,
    pub k: u32,
    pub h_lo: u32,
    pub t: u32,
    pub win: bool,
    pub allow_even_free: bool,
    pub allow_loose_fr: bool,
    pub use_bi: bool,
    pub use_cross: bool,
    pub use_aftereven: bool,
    pub use_claim_odd: bool,
    pub allow_tqa_low: bool,
    pub max_nodes: u64,
    pub nodes: u64,
    pub center_order: [u32; MAX_BAND_W],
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
        let mut center_order = [0u32; MAX_BAND_W];
        for (i, &c) in ord.iter().enumerate() {
            center_order[i] = c;
        }
        let h_lo = if allow_loose_fr { k + 4 } else { k + 3 };
        assert!(
            (w as u32) * (h_lo + 1) <= 128 && (w as u32) * (t + 4) <= 128,
            "Band bitboard exceeds u128 (w={}, h_lo={}, t={})",
            w,
            h_lo,
            t
        );
        Self {
            w,
            k,
            h_lo,
            t,
            win,
            allow_even_free,
            allow_loose_fr,
            use_bi: true,
            use_cross: false,
            use_aftereven: false,
            use_claim_odd: false,
            allow_tqa_low: true,
            max_nodes,
            nodes: 0,
            center_order,
            tt_and: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
            tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
        }
    }

    pub fn with_bi(mut self, use_bi: bool) -> Self {
        self.use_bi = use_bi;
        self
    }

    #[allow(dead_code)]
    pub fn with_cross(mut self, use_cross: bool) -> Self {
        self.use_cross = use_cross;
        self
    }

    #[allow(dead_code)]
    pub fn with_aftereven(mut self, use_aftereven: bool) -> Self {
        self.use_aftereven = use_aftereven;
        self
    }

    #[allow(dead_code)]
    pub fn with_claim_odd(mut self, use_claim_odd: bool) -> Self {
        self.use_claim_odd = use_claim_odd;
        self
    }

    /// Configure exact `BandV2.lean` compatibility: unified `h_lo = k + 4`, exact quietness (`allow_even_free = true`),
    /// and `TopQuietAll` restricted to `colsAllPastLo2` (`allow_tqa_low = false`).
    pub fn with_lean_v2_mode(mut self) -> Self {
        self.h_lo = self.k + 4;
        assert!(
            (self.w as u32) * (self.h_lo + 1) <= 128 && (self.w as u32) * (self.t + 4) <= 128,
            "BandV2 bitboard exceeds u128 (w={}, h_lo={}, t={})",
            self.w,
            self.h_lo,
            self.t
        );
        self.allow_even_free = true;
        self.allow_tqa_low = false;
        self
    }

    fn all_full(&self, cols: &[ColBand2; MAX_BAND_W]) -> bool {
        (0..self.w as usize).all(|c| cols[c] == ColBand2::Top(self.t as u8))
    }

    /// Exact guaranteed `p` discs in bottom view (`0..h_lo-1`), top view (`0..t+2`), `even_cols`, and `odd_cols`,
    /// requiring ZERO extra state bits (reuses disjoint `shifted` bit for `mq` free moves)!
    fn p_sure_basic(
        &self,
        mine_lo: u128,
        opp_lo: u128,
        mine_top: u128,
        shifted: u16,
        loose: u16,
        cols: &[ColBand2; MAX_BAND_W],
    ) -> (u128, u128, u16, u16) {
        let mut plo = mine_lo;
        let mut ptop = mine_top;
        let mut even_cols = 0u16;
        let mut odd_cols = 0u16;
        for c in 0..self.w {
            let ci = c as usize;
            let has_p_k1 = ((mine_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
            let has_q_k1 = ((opp_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
            let is_sh = ((shifted >> c) & 1) != 0;
            let is_lo = ((loose >> c) & 1) != 0;
            match cols[ci] {
                ColBand2::MidOdd | ColBand2::MidUsed if has_q_k1 && !is_lo => {
                    plo |= 1u128 << bit(self.h_lo, c, self.k);
                }
                ColBand2::MidUsed if has_q_k1 && is_lo => {
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                }
                ColBand2::Top(_) => {
                    if has_q_k1 && !is_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k);
                        if !is_sh {
                            // Uninterrupted MidOdd -> Top(0): `p` owns EVERY even middle row `K, K+2, ..., K+2m-2`!
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 2);
                            ptop |= 1u128 << bit(self.t + 3, c, 1); // row K+2m-2
                            even_cols |= 1u16 << c;
                        }
                    } else if (has_p_k1 && !is_sh) || (has_q_k1 && is_lo) {
                        // Uninterrupted MidEven -> Top(0) OR MidLoose -> MidUsed -> Top(0):
                        // `p` owns EVERY odd middle row `K+1, K+3, ..., K+2m-1`!
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                        if self.k + 3 < self.h_lo {
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                        }
                        ptop |= 1u128 << bit(self.t + 3, c, 0); // row K+2m-3
                        ptop |= 1u128 << bit(self.t + 3, c, 2); // row K+2m-1
                        odd_cols |= 1u16 << c;
                    }
                }
                _ => {}
            }
        }
        (plo, ptop, even_cols, odd_cols)
    }

    #[inline]
    fn is_quiet_lo(&self, mine_lo: u128, opp_lo: u128, shifted: u16, loose: u16) -> bool {
        if self.allow_even_free {
            quiet_lo2_exact(self.w, self.h_lo, self.k, mine_lo, opp_lo, shifted, loose)
        } else {
            quiet_lo2(self.w, self.h_lo, self.k, mine_lo, opp_lo, shifted, loose)
        }
    }

    #[inline]
    fn is_quiet_top(&self, mine_lo: u128, opp_lo: u128, opp_top: u128, shifted: u16, loose: u16) -> bool {
        if self.allow_even_free {
            quiet_top2_exact(self.w, self.h_lo, self.k, self.t, mine_lo, opp_lo, opp_top, shifted, loose)
        } else {
            quiet_top2(self.w, self.h_lo, self.k, self.t, mine_lo, opp_lo, opp_top, shifted)
        }
    }

    /// Sound `TopClaimEven` / `FullClaimEven` leaf oracle for `win = false` (`T` even):
    /// When `allow_even_free` is enabled, also fires directly from `Low(r)` columns with even remaining height `k - r`!
    fn fast_top_claim_even_nu(&self, key: &BandKey2) -> bool {
        if self.win || (self.t & 1) != 0 {
            return false;
        }
        let mut mine_lo_all = key.mine_lo;
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut loose_all = key.loose;
        let mut touched_low = false;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) if self.allow_even_free => {
                    let ru = r as u32;
                    if ((self.k - ru) & 1) != 0 {
                        return false;
                    }
                    touched_low = true;
                    let mut rr = ru;
                    while rr < self.k {
                        opp_lo_all |= 1u128 << bit(self.h_lo, c, rr);
                        mine_lo_all |= 1u128 << bit(self.h_lo, c, rr + 1);
                        rr += 2;
                    }
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
                ColBand2::MidLoose if self.allow_even_free => {
                    loose_all |= 1u16 << c;
                    touched_low = true;
                    let mut r = 0u32;
                    while r < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                        r += 2;
                    }
                }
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
        if touched_low && !self.is_quiet_lo(mine_lo_all, opp_lo_all, key.shifted, loose_all) {
            return false;
        }
        self.is_quiet_top(mine_lo_all, opp_lo_all, opp_top_all, key.shifted, loose_all)
    }

    /// Sound `TopClaimEvenMu` / `FullClaimEvenMu` leaf oracle for `win = true` (`SecondWins`, `T` even):
    /// Every column has even remaining height (`Low(even_rem)`, `MidLoose`, `MidEven`, `MidUsed`, `Top(even_rem)`),
    /// `opp` stays completely quiet under `ClaimEven`, AND `mine` guarantees a 4-in-a-row in `lo`, `top`, or `INNER`!
    fn fast_top_claim_even_mu(&self, key: &BandKey2) -> bool {
        if !self.win || (self.t & 1) != 0 || !self.allow_even_free {
            return false;
        }
        let (mut plo, mut ptop, even_cols, mut odd_cols) = self.p_sure_basic(
            key.mine_lo,
            key.opp_lo,
            key.mine_top,
            key.shifted,
            key.loose,
            &key.cols,
        );
        let mut mine_lo_all = key.mine_lo;
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut loose_all = key.loose;
        let mut touched_low = false;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    if ((self.k - ru) & 1) != 0 {
                        return false;
                    }
                    touched_low = true;
                    let mut rr = ru;
                    while rr < self.k {
                        opp_lo_all |= 1u128 << bit(self.h_lo, c, rr);
                        let mb = 1u128 << bit(self.h_lo, c, rr + 1);
                        mine_lo_all |= mb;
                        plo |= mb;
                        rr += 2;
                    }
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                    if self.k + 3 < self.h_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                    }
                    ptop |= 1u128 << bit(self.t + 3, c, 0);
                    ptop |= 1u128 << bit(self.t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::MidLoose => {
                    loose_all |= 1u16 << c;
                    touched_low = true;
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                    if self.k + 3 < self.h_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                    }
                    ptop |= 1u128 << bit(self.t + 3, c, 0);
                    ptop |= 1u128 << bit(self.t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::MidEven => {
                    let has_p_k1 = ((key.mine_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
                    let is_sh = ((key.shifted >> c) & 1) != 0;
                    if has_p_k1 && !is_sh {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                        if self.k + 3 < self.h_lo {
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                        }
                        ptop |= 1u128 << bit(self.t + 3, c, 0);
                        ptop |= 1u128 << bit(self.t + 3, c, 2);
                        odd_cols |= 1u16 << c;
                    } else {
                        ptop |= 1u128 << bit(self.t + 3, c, 2);
                    }
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::MidUsed => {
                    ptop |= 1u128 << bit(self.t + 3, c, 2);
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    if ((self.t - ttu) & 1) != 0 {
                        return false;
                    }
                    let mut tr = ttu;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                _ => return false,
            }
        }
        if touched_low && !self.is_quiet_lo(mine_lo_all, opp_lo_all, key.shifted, loose_all) {
            return false;
        }
        if !self.is_quiet_top(mine_lo_all, opp_lo_all, opp_top_all, key.shifted, loose_all) {
            return false;
        }
        four(self.h_lo, plo)
            || four(self.t + 3, ptop)
            || hit(1, even_cols as u128)
            || hit(1, odd_cols as u128)
    }

    fn fast_band_base_inverse_mate(&self, key: &BandKey2) -> Option<[u8; MAX_BAND_W]> {
        if !self.use_bi {
            return None;
        }
        let ps = if self.win {
            self.p_sure_basic(key.mine_lo, key.opp_lo, key.mine_top, key.shifted, key.loose, &key.cols)
        } else {
            (0, 0, 0, 0)
        };
        band_base_inverse_mate(self.w, self.h_lo, self.k, self.t, self.win, self.allow_even_free, key, ps)
    }

    fn fast_band_base_inverse_nu(&self, key: &BandKey2) -> bool {
        self.fast_band_base_inverse_mate(key).is_some()
    }

    /// Universal parity-free `TopQuietAll` leaf oracle for `win = false`!
    /// When `allow_even_free == false`, only fires when all columns are `Mid* | Top(*)` (exact `checkTopQuietAll`).
    fn fast_top_quiet_all_nu(&self, key: &BandKey2) -> bool {
        if self.win {
            return false;
        }
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut mid_fill_lo = 0u128;
        let mut touched_low = false;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) => {
                    if !self.allow_even_free || !self.allow_tqa_low {
                        return false;
                    }
                    touched_low = true;
                    for rr in (r as u32)..self.k {
                        opp_lo_all |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for rr in self.k..self.h_lo {
                        mid_fill_lo |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for r in 0..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
                ColBand2::MidLoose => {
                    if !self.allow_even_free || !self.allow_tqa_low {
                        return false;
                    }
                    touched_low = true;
                    for rr in self.k..self.h_lo {
                        mid_fill_lo |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for r in 0..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
                ColBand2::MidEven | ColBand2::MidEvenShifted | ColBand2::MidOdd | ColBand2::MidUsed => {
                    for rr in self.k..self.h_lo {
                        mid_fill_lo |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for r in 0..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
                ColBand2::Top(tt) => {
                    for r in (tt as u32)..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
            }
        }
        let shifted_all = (1u16 << self.w) - 1;
        if touched_low {
            if four(self.h_lo, opp_lo_all | mid_fill_lo) {
                return false;
            }
            quiet_top2(self.w, self.h_lo, self.k, self.t, key.mine_lo, opp_lo_all, opp_top_all, shifted_all)
        } else {
            quiet_lo2(self.w, self.h_lo, self.k, key.mine_lo, key.opp_lo, shifted_all, key.loose)
                && quiet_top2(self.w, self.h_lo, self.k, self.t, key.mine_lo, key.opp_lo, opp_top_all, shifted_all)
        }
    }

    fn fast_band_cross2x2_nu(&self, key: &BandKey2) -> bool {
        if !self.use_cross || self.win || !self.allow_even_free || (self.t & 1) != 0 {
            return false;
        }
        band_cross2x2_plan(self.w, self.h_lo, self.k, self.t, key, 2).is_some()
    }

    fn fast_band_aftereven_nu(&self, key: &BandKey2, p_sure_opt: Option<(u128, u128, u16, u16)>) -> bool {
        if !self.use_aftereven || !self.allow_even_free || (self.t & 1) != 0 {
            return false;
        }
        band_aftereven_plan(self.w, self.h_lo, self.k, self.t, key, self.win, true, p_sure_opt).is_some()
    }

    fn fast_band_claim_odd_nu(&self, key: &BandKey2, p_sure_opt: Option<(u128, u128, u16, u16)>) -> bool {
        self.use_claim_odd
            && band_claim_odd_plan(self.w, self.h_lo, self.k, self.t, key, self.win, p_sure_opt).is_some()
    }

    fn eval_and_terminal(&self, key: &BandKey2) -> Option<(u32, u32)> {
        if !self.is_quiet_lo(key.mine_lo, key.opp_lo, key.shifted, key.loose)
            || !self.is_quiet_top(key.mine_lo, key.opp_lo, key.opp_top, key.shifted, key.loose)
        {
            return Some((0, INF));
        }
        let p_sure_opt = if self.allow_even_free {
            let ps = self.p_sure_basic(key.mine_lo, key.opp_lo, key.mine_top, key.shifted, key.loose, &key.cols);
            if four(self.h_lo, ps.0) || four(self.t + 3, ps.1) {
                return Some((INF, 0));
            }
            Some(ps)
        } else {
            None
        };
        if self.all_full(&key.cols) {
            return Some(if self.win { (0, INF) } else { (INF, 0) });
        }
        if self.fast_top_claim_even_nu(key)
            || self.fast_top_claim_even_mu(key)
            || self.fast_band_base_inverse_nu(key)
            || self.fast_band_aftereven_nu(key, p_sure_opt)
            || self.fast_band_claim_odd_nu(key, p_sure_opt)
            || self.fast_band_cross2x2_nu(key)
            || self.fast_top_quiet_all_nu(key)
        {
            return Some((INF, 0));
        }
        None
    }

    fn lookup_and(&self, key: &BandKey2) -> (u32, u32) {
        if let Some(v) = self.eval_and_terminal(key) {
            return v;
        }
        let ck = canon_key(self.w, self.h_lo, self.t, key);
        *self.tt_and.get(&ck).unwrap_or(&(1, 1))
    }

    fn eval_or_terminal(&self, st: &AfterOppKey) -> Option<(u32, u32)> {
        if !self.is_quiet_lo(st.mine_lo, st.opp_lo, st.shifted, st.loose)
            || !self.is_quiet_top(st.mine_lo, st.opp_lo, st.opp_top, st.shifted, st.loose)
        {
            return Some((INF, 0));
        }
        let (plo, ptop, even_cols, odd_cols) = if self.allow_even_free {
            self.p_sure_basic(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols)
        } else {
            (st.mine_lo, st.mine_top, 0u16, 0u16)
        };
        if self.allow_even_free && (four(self.h_lo, plo) || four(self.t + 3, ptop)) {
            return Some((0, INF));
        }
        for d in 0..self.w as usize {
            match st.cols[d] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    let ml = plo | (1u128 << bit(self.h_lo, d as u32, r as u32));
                    if four(self.h_lo, ml) {
                        return Some((0, INF));
                    }
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let mt = ptop | (1u128 << bit(self.t + 3, d as u32, 3 + tt as u32));
                    if four(self.t + 3, mt) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidLoose if self.allow_even_free => {
                    if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d as u32, self.k))) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidEven if self.allow_even_free => {
                    if hit(1, (even_cols | (1u16 << d)) as u128) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidOdd if self.allow_even_free => {
                    if hit(1, (odd_cols | (1u16 << d)) as u128) {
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
                    let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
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
                    // Defender plays row K in `d`: becomes standard `MidOdd` and `q` never gets `(d, K)`!
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidOdd;
                    let loose2 = all_loose_cols & !(1u16 << d);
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
                    let sh2 = if self.allow_even_free { st.shifted | (1u16 << d) } else { st.shifted };
                    let k_stay = BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: sh2,
                        loose: loose_if_other,
                        cols: cols_stay,
                    };
                    let k_exit = BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: sh2,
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

        let ck = canon_key(self.w, self.h_lo, self.t, key);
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
                    let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                    let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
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

    pub fn solve_first(&mut self, open_col: u32) -> (u32, u32) {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        cols[open_col as usize] = ColBand2::Low(1);
        let root = BandKey2 {
            mine_lo: 1u128 << bit(self.h_lo, open_col, 0),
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
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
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
        let mut stack = vec![canon_key(self.w, self.h_lo, self.t, &root)];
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
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                                self.h_lo,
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
                            self.h_lo,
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
                            self.h_lo,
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
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
            let c1 = canon_key(self.w, self.h_lo, self.t, k1);
            let done1 = self.eval_and_terminal(&c1).is_some() || seen.contains(&c1);
            let done2 = match k2_opt {
                None => true,
                Some(k2) => {
                    let c2 = canon_key(self.w, self.h_lo, self.t, k2);
                    self.eval_and_terminal(&c2).is_some() || seen.contains(&c2)
                }
            };
            if done1 && done2 {
                return;
            }
        }
        if let Some((k1, k2_opt)) = proved.into_iter().next() {
            stack.push(canon_key(self.w, self.h_lo, self.t, &k1));
            if let Some(k2) = k2_opt {
                stack.push(canon_key(self.w, self.h_lo, self.t, &k2));
            }
        }
    }

    /// Analyze the exact extracted winning strategy DAG for BandV2 (counting only reachable
    /// strategy states, exact leaf oracle breakdown, and exact transition usage).
    pub fn analyze_extracted_v2(&self, open_col: Option<u32>) -> ExtractedV2Stats {
        use std::collections::HashSet;
        let mut st_out = ExtractedV2Stats::default();
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let mut mine_lo = 0u128;
        if let Some(oc) = open_col {
            cols[oc as usize] = ColBand2::Low(1);
            mine_lo = 1u128 << bit(self.h_lo, oc, 0);
        }
        let root = BandKey2 {
            mine_lo,
            opp_lo: 0,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols,
        };
        let mut seen: HashSet<BandKey2> = HashSet::new();
        let mut seen_leaves: HashSet<BandKey2> = HashSet::new();
        let mut stack = vec![canon_key(self.w, self.h_lo, self.t, &root)];

        let classify_and = |ck: &BandKey2, out: &mut ExtractedV2Stats| -> bool {
            if !self.is_quiet_lo(ck.mine_lo, ck.opp_lo, ck.shifted, ck.loose)
                || !self.is_quiet_top(ck.mine_lo, ck.opp_lo, ck.opp_top, ck.shifted, ck.loose)
            {
                panic!("Reached non-quiet AND state in extracted strategy!");
            }
            if self.allow_even_free {
                let (plo, ptop, _, _) = self.p_sure_basic(ck.mine_lo, ck.opp_lo, ck.mine_top, ck.shifted, ck.loose, &ck.cols);
                if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                    out.leaf_psure += 1;
                    return true;
                }
            }
            if self.all_full(&ck.cols) {
                out.leaf_full += 1;
                return true;
            }
            let has_low_or_loose = (0..self.w as usize).any(|c| matches!(ck.cols[c], ColBand2::Low(_) | ColBand2::MidLoose));
            if self.fast_top_claim_even_nu(ck) {
                if has_low_or_loose { out.leaf_tce_low += 1; } else { out.leaf_tce_top += 1; }
                return true;
            }
            if self.fast_top_quiet_all_nu(ck) {
                if has_low_or_loose { out.leaf_tqa_low += 1; } else { out.leaf_tqa_top += 1; }
                return true;
            }
            if self.fast_band_base_inverse_nu(ck) {
                out.leaf_bi += 1;
                return true;
            }
            false
        };

        let pick_reply = |st: &AfterOppKey, seen: &HashSet<BandKey2>, out: &mut ExtractedV2Stats, stack: &mut Vec<BandKey2>| {
            if self.eval_or_terminal(st).is_some() {
                // Check if plain WinLow/WinTop/DrawEnd suffices, or if p_sure / Mid win was needed
                let mut plain_win = !self.win && self.all_full(&st.cols);
                if !plain_win {
                    for d in 0..self.w as usize {
                        match st.cols[d] {
                            ColBand2::Low(r) if (r as u32) < self.k => {
                                if four(self.h_lo, st.mine_lo | (1u128 << bit(self.h_lo, d as u32, r as u32))) {
                                    plain_win = true;
                                    break;
                                }
                            }
                            ColBand2::Top(tt) if (tt as u32) < self.t => {
                                if four(self.t + 3, st.mine_top | (1u128 << bit(self.t + 3, d as u32, 3 + tt as u32))) {
                                    plain_win = true;
                                    break;
                                }
                            }
                            _ => {}
                        }
                    }
                }
                if !plain_win {
                    out.or_psure_wins += 1;
                }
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
            assert!(!proved.is_empty(), "No proved reply in analyze_extracted_v2");
            // Prefer replies reusing already-seen states or immediate terminals (same greedy DAG compaction!)
            let score = |(k1, k2_opt): &(BandKey2, Option<BandKey2>)| -> u8 {
                let s1 = |k: &BandKey2| {
                    let ck = canon_key(self.w, self.h_lo, self.t, k);
                    if seen.contains(&ck) { 0 } else if self.eval_and_terminal(&ck).is_some() { 1 } else { 3 }
                };
                match k2_opt {
                    None => s1(k1),
                    Some(k2) => s1(k1) + s1(k2),
                }
            };
            let best_i = proved.iter().enumerate().min_by_key(|(_, r)| score(r)).unwrap().0;
            let (k1, k2_opt) = proved.swap_remove(best_i);
            if k1.shifted != st.shifted {
                out.used_even_free += 1;
            }
            let had_ml = (0..self.w as usize).any(|c| st.cols[c] == ColBand2::MidLoose);
            if had_ml {
                if k1.loose != st.loose {
                    out.used_mid_loose_defer += 1;
                } else {
                    out.used_mid_loose_answer += 1;
                }
            }
            stack.push(canon_key(self.w, self.h_lo, self.t, &k1));
            if let Some(k2) = k2_opt {
                stack.push(canon_key(self.w, self.h_lo, self.t, &k2));
            }
        };

        while let Some(ck) = stack.pop() {
            if self.eval_and_terminal(&ck).is_some() {
                if seen_leaves.insert(ck.clone()) {
                    classify_and(&ck, &mut st_out);
                }
                continue;
            }
            if !seen.insert(ck.clone()) {
                continue;
            }
            for c in 0..self.w {
                let ci = c as usize;
                match ck.cols[ci] {
                    ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                            pick_reply(&st, &seen, &mut st_out, &mut stack);
                        } else {
                            let mut cols1 = ck.cols;
                            cols1[ci] = ColBand2::MidOdd;
                            stack.push(canon_key(
                                self.w,
                                self.h_lo,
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
                            self.h_lo,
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
                            self.h_lo,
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
                        pick_reply(&st, &seen, &mut st_out, &mut stack);
                    }
                    ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                        pick_reply(&st, &seen, &mut st_out, &mut stack);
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
                        pick_reply(&st, &seen, &mut st_out, &mut stack);
                    }
                    _ => {}
                }
            }
        }
        st_out.internal_states = seen.len();
        st_out
    }

    pub fn extract_lean_table(&self) -> Vec<crate::band::BandStateOut> {
        self.extract_lean_table_opt(None)
    }

    pub fn extract_lean_table_first(&self, open_col: u32) -> Vec<crate::band::BandStateOut> {
        self.extract_lean_table_opt(Some(open_col))
    }

    fn extract_lean_table_opt(&self, open_col: Option<u32>) -> Vec<crate::band::BandStateOut> {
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
                        let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
                        if four(self.h_lo, ml) {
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
                        let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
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
                                canon_key(self.w, self.h_lo, self.t, &k1),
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
                                canon_key(self.w, self.h_lo, self.t, &k1),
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
                                canon_key(self.w, self.h_lo, self.t, &k_stay),
                                canon_key(self.w, self.h_lo, self.t, &k_exit),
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

        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let mut mine_lo = 0u128;
        if let Some(oc) = open_col {
            cols[oc as usize] = ColBand2::Low(1);
            mine_lo = 1u128 << bit(self.h_lo, oc, 0);
        }
        let root = BandKey2 {
            mine_lo,
            opp_lo: 0,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols,
        };
        let root_c = canon_key(self.w, self.h_lo, self.t, &root);

        let mut id_of: HashMap<BandKey2, usize> = HashMap::new();
        let mut order: Vec<BandKey2> = Vec::new();
        let mut raw_replies: Vec<Vec<(u32, RawLeanReply)>> = Vec::new();
        let mut q: VecDeque<usize> = VecDeque::new();

        id_of.insert(root_c, 0);
        order.push(root);
        raw_replies.push(Vec::new());
        q.push_back(0);

        while let Some(idx) = q.pop_front() {
            let ck = order[idx].clone();
            // Terminal leaf accepted directly by checkTopClaimEven / checkTopQuietAll / allTopFull -> replies := []!
            if (!self.win && (self.fast_top_claim_even_nu(&ck) || self.fast_top_quiet_all_nu(&ck)))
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
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidOdd;
                        let nxt = canon_key(
                            self.w,
                            self.h_lo,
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
                            self.h_lo,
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
    verify_lean_band_table_opt(w, k, t, win, None, tbl)
}

/// Bit-for-bit Rust mirror of `LeanC4PL.Band.checkBandFirst`!
pub fn verify_lean_band_table_first(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: u32,
    tbl: &[crate::band::BandStateOut],
) -> Result<(), String> {
    verify_lean_band_table_opt(w, k, t, win, Some(open_col), tbl)
}

fn verify_lean_band_table_opt(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    tbl: &[crate::band::BandStateOut],
) -> Result<(), String> {
    use crate::band::{BandReply, ColBand};
    if tbl.is_empty() {
        return Err("empty table".into());
    }
    let root = &tbl[0];
    let mut exp_cols = vec![ColBand::Low(0); w as usize];
    let mut exp_mine_lo = 0u128;
    if let Some(oc) = open_col {
        if oc >= w {
            return Err("open_col >= w".into());
        }
        exp_cols[oc as usize] = ColBand::Low(1);
        exp_mine_lo = 1u128 << bit(k + 3, oc, 0);
    }
    if root.key.mine_lo != exp_mine_lo
        || root.key.opp_lo != 0
        || root.key.mine_top != 0
        || root.key.opp_top != 0
        || root.key.cols != exp_cols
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
        quiet_top2(w, k + 3, k, t, st.key.mine_lo, st.key.opp_lo, opp_top_all, 0)
    };
    let check_tqa = |st: &crate::band::BandStateOut| -> bool {
        if win {
            return false;
        }
        let mut opp_top_all = st.key.opp_top;
        for c in 0..w {
            match st.key.cols[c as usize] {
                ColBand::MidEven | ColBand::MidOdd | ColBand::MidUsed => {
                    for r in 0..t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + r);
                    }
                }
                ColBand::Top(tt) => {
                    if tt > t {
                        return false;
                    }
                    for r in tt..t {
                        opp_top_all |= 1u128 << bit(t + 3, c, 3 + r);
                    }
                }
                ColBand::Low(_) => return false,
            }
        }
        let shifted_all = (1u16 << w) - 1;
        quiet_lo2(w, k + 3, k, st.key.mine_lo, st.key.opp_lo, shifted_all, 0)
            && quiet_top2(w, k + 3, k, t, st.key.mine_lo, st.key.opp_lo, opp_top_all, shifted_all)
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
        if !quiet_lo2(w, k + 3, k, st.key.mine_lo, st.key.opp_lo, 0, 0) {
            return Err(format!("state {}: quietLo failed", idx));
        }
        if !quiet_top2(w, k + 3, k, t, st.key.mine_lo, st.key.opp_lo, st.key.opp_top, 0) {
            return Err(format!("state {}: quietTop failed", idx));
        }
        if check_tce(st) || check_tqa(st) {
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
                    if !quiet_top2(w, k + 3, k, t, st.key.mine_lo, st.key.opp_lo, ot, 0) {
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
                    if !quiet_lo2(w, k + 3, k, st.key.mine_lo, ol, 0, 0)
                        || !quiet_top2(w, k + 3, k, t, st.key.mine_lo, ol, st.key.opp_top, 0)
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
                    if !quiet_lo2(w, k + 3, k, st.key.mine_lo, ol, 0, 0)
                        || !quiet_top2(w, k + 3, k, t, st.key.mine_lo, ol, st.key.opp_top, 0)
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
    emit_band_sharded_opt(exports_dir, stem, thm_name, w, k, t, win, None, shard_bits, tbl);
}

pub fn emit_band_sharded_first(
    exports_dir: &std::path::Path,
    stem: &str,
    thm_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: u32,
    shard_bits: u32,
    tbl: &[crate::band::BandStateOut],
) {
    emit_band_sharded_opt(exports_dir, stem, thm_name, w, k, t, win, Some(open_col), shard_bits, tbl);
}

fn emit_band_sharded_opt(
    exports_dir: &std::path::Path,
    stem: &str,
    thm_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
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
    if let Some(oc) = open_col {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch rootTable 0 (2 ^ bit ({} + 3) {} 0) 0 0 0 ((initCols {}).set {} (.low 1) (by decide)) = true := by rfl\n",
            k, oc, w, oc
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("FirstWins {} ({} + 2 * m + {})", w, k, t), "band_firstWins_all")
        } else {
            (format!("¬SecondWins {} ({} + 2 * m + {})", w, k, t), "band_not_secondWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandFirst {} {} {} {} {} rootTable = true :=\n  checkBandFirst_intro (by decide) chk_root chk_init\n",
            w, k, t, win_s, oc
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (c := {}) (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s, oc
        ).unwrap();
    } else {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch rootTable 0 0 0 0 0 (initCols {}) = true := by rfl\n",
            w
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("SecondWins {} ({} + 2 * m + {})", w, k, t), "band_secondWins_all")
        } else {
            (format!("¬FirstWins {} ({} + 2 * m + {})", w, k, t), "band_not_firstWins_all")
        };
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (tbl := rootTable) (by decide) (checkBandSecond_intro chk_root chk_init)\n",
            thm_name, prop_s, lemma_s
        ).unwrap();
    }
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
        (4, 3, 2, 1, "Band4x3m2", "not_firstWins_4_odd_band"),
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

/// Probe First-player infinite-height Band theorems (`¬SecondWins` and `FirstWins`)
/// under base `Band.lean` rules (`EF=false, FR=false`, immediately Lean-exportable!).
pub fn run_band_first_probe() {
    println!("=== FIRST-PLAYER BAND PROBE (EF=true, FR=false & FR=true) ===");
    let cases: &[(&str, u32, u32, u32, bool, u64)] = &[
        ("4x(2+2m+0) ~SecondWins [4xEven >=6!]", 4, 2, 0, false, 1_000_000),
        ("4x(3+2m+0) ~SecondWins [4xOdd  >=7!]", 4, 3, 0, false, 1_000_000),
        ("4x(3+2m+1) ~SecondWins [4xEven >=8!]", 4, 3, 1, false, 1_000_000),
        ("4x(3+2m+2) ~SecondWins [4xOdd  >=9!]", 4, 3, 2, false, 1_000_000),
        ("5x(2+2m+0) ~SecondWins [5xEven >=6!]", 5, 2, 0, false, 1_500_000),
        ("5x(3+2m+0) ~SecondWins [5xOdd  >=7!]", 5, 3, 0, false, 1_500_000),
        ("5x(3+2m+1) ~SecondWins [5xEven >=8!]", 5, 3, 1, false, 1_500_000),
        ("5x(3+2m+2) ~SecondWins [5xOdd  >=9!]", 5, 3, 2, false, 1_500_000),
        ("6x(3+2m+0) ~SecondWins [6xOdd  >=7!]", 6, 3, 0, false, 1_500_000),
        ("6x(3+2m+2) ~SecondWins [6xOdd  >=9!]", 6, 3, 2, false, 1_500_000),
        ("7x(2+2m+0) ~SecondWins [7xEven >=6!]", 7, 2, 0, false, 1_500_000),
        ("7x(3+2m+0) ~SecondWins [7xOdd  >=7!]", 7, 3, 0, false, 1_500_000),
        ("7x(3+2m+1) ~SecondWins [7xEven >=8!]", 7, 3, 1, false, 1_500_000),
    ];
    for &(ef, fr, tag) in &[(true, false, "+EF"), (true, true, "+EF+FR1")] {
        println!("\n--- Mode {} ---", tag);
        for &(label, w, k, t, win, budget) in cases {
            let half = (w + 1) / 2;
            let mut proved = false;
            for oc in (0..half).rev() {
                let t0 = Instant::now();
                let mut s = BandDfpnSolver::new(w, k, t, win, ef, fr, budget);
                let (pn, dn) = s.solve_first(oc);
                if pn == 0 {
                    println!(
                        "  PROVED!! {:38} open={} | nodes={:<7} and={:<7} | {:.2}s",
                        label, oc, s.nodes, s.tt_and.len(), t0.elapsed().as_secs_f64()
                    );
                    proved = true;
                    break;
                } else if oc == 0 || dn > 0 {
                    let st = if dn == 0 { "DISPROVED" } else { "BUDGET" };
                    println!(
                        "  {:9} {:38} open={} | pn={:<7} dn={:<7} nodes={:<7} | {:.2}s",
                        st, label, oc, pn, dn, s.nodes, t0.elapsed().as_secs_f64()
                    );
                }
            }
            let _ = proved;
        }
    }
}

pub fn run_band_export_draw(exports_dir: &str) {
    let dir = std::path::Path::new(exports_dir);
    // Export verified First-player `¬SecondWins` certificates (`Band.lean` with `checkTopQuietAll`!)
    let specs: &[(u32, u32, u32, u32, u32, &str, &str)] = &[
        // (w, k, t, open_col, shard_bits, stem, thm)
        (4, 3, 0, 1, 1, "Band4x3m0First", "not_secondWins_4_odd_all"),
    ];
    for &(w, k, t, oc, shard_bits, stem, thm) in specs {
        let t0 = Instant::now();
        let mut solver = BandDfpnSolver::new(w, k, t, false, false, false, 5_000_000);
        let (pn, dn) = solver.solve_first(oc);
        if pn != 0 {
            println!("  SKIP {}: pn={} dn={}", stem, pn, dn);
            continue;
        }
        let tbl = solver.extract_lean_table_first(oc);
        verify_lean_band_table_first(w, k, t, false, oc, &tbl)
            .unwrap_or_else(|e| panic!("Rust self-check failed for {}: {}", stem, e));
        println!(
            "[VERIFIED IN RUST] {} (open={}): {} states (solved in {:.2}s, nodes={})",
            stem, oc, tbl.len(), t0.elapsed().as_secs_f64(), solver.nodes
        );
        emit_band_sharded_first(dir, stem, thm, w, k, t, false, oc, shard_bits, &tbl);
    }
}

// ============================================================================
// BandV2 Lean 4 Extractor, Bit-for-Bit Verifier, and Sharded Exporter
// ============================================================================

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum BandLeaf2Out {
    Branch,
    PSureWin,
    TopQuietAll,
    BaseInverse(Vec<(u32, u32)>),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BandReply2Out {
    WinLow(u32),
    WinTop(u32),
    WinMidLoose(u32),
    WinMidEven(u32),
    WinMidOdd(u32),
    WinPSure,
    PlayLow(u32, usize),
    PlayTop(u32, usize),
    PlayMidLoose(u32, usize),
    PlayMidEven(u32, usize),
    PlayMidOdd(u32, usize, usize), // (d, nextStay=MidUsed, nextExit=Top(0))
    EnterMidOdd(usize),
    MidLooseStep(usize),
    MidEvenStep(usize),
    DrawEnd,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct BandState2Out {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub shifted: u16,
    pub loose: u16,
    pub cols: Vec<ColBand2>,
    pub leaf: BandLeaf2Out,
    pub replies: Vec<(u32, BandReply2Out)>,
}

impl BandDfpnSolver {
    /// Extract a complete, mirror-deduplicated `BandTable2` certificate matching `LeanC4PL/BandV2.lean`.
    pub fn extract_lean_v2_table(&self, open_col: Option<u32>) -> Vec<BandState2Out> {
        self.extract_lean_v2_table_with(open_col, |k| self.lookup_and(k).1 == 0)
    }

    /// Extract a complete, mirror-deduplicated `BandTable2` certificate using a custom AND-state proved oracle
    /// (e.g., directly from a multi-threaded `SharedBandTT` without re-solving!).
    pub fn extract_lean_v2_table_with<F: Fn(&BandKey2) -> bool>(
        &self,
        open_col: Option<u32>,
        is_and_proved: F,
    ) -> Vec<BandState2Out> {
        use std::collections::VecDeque;

        assert_eq!(self.h_lo, self.k + 4, "BandV2 requires unified H_lo = K + 4");
        assert!(self.allow_even_free, "BandV2 requires allow_even_free = true");
        assert!(!self.allow_tqa_low, "BandV2 requires allow_tqa_low = false");

        enum RawReply2 {
            WinLow(u32),
            WinTop(u32),
            WinMidLoose(u32),
            WinMidEven(u32),
            WinMidOdd(u32),
            WinPSure,
            PlayLow(u32, BandKey2),
            PlayTop(u32, BandKey2),
            PlayMidLoose(u32, BandKey2),
            PlayMidEven(u32, BandKey2),
            PlayMidOdd(u32, BandKey2, BandKey2), // (d, stay=MidUsed, exit=Top(0))
            EnterMidOdd(BandKey2),
            MidLooseStep(BandKey2),
            MidEvenStep(BandKey2),
            DrawEnd,
        }

        let is_proved_leaf = |k: &BandKey2| -> bool {
            if !self.is_quiet_lo(k.mine_lo, k.opp_lo, k.shifted, k.loose)
                || !self.is_quiet_top(k.mine_lo, k.opp_lo, k.opp_top, k.shifted, k.loose)
            {
                return false;
            }
            let (plo, ptop, _, _) =
                self.p_sure_basic(k.mine_lo, k.opp_lo, k.mine_top, k.shifted, k.loose, &k.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                return true;
            }
            if !self.win {
                self.all_full(&k.cols)
                    || self.fast_top_claim_even_nu(k)
                    || self.fast_band_base_inverse_nu(k)
                    || self.fast_top_quiet_all_nu(k)
            } else {
                false
            }
        };

        let pick_raw = |st: &AfterOppKey, id_of: &HashMap<BandKey2, usize>| -> RawReply2 {
            let (plo, ptop, even_cols, odd_cols) =
                self.p_sure_basic(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                return RawReply2::WinPSure;
            }
            for d in 0..self.w {
                match st.cols[d as usize] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, r as u32))) {
                            return RawReply2::WinLow(d);
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        if four(self.t + 3, ptop | (1u128 << bit(self.t + 3, d, 3 + tt as u32))) {
                            return RawReply2::WinTop(d);
                        }
                    }
                    ColBand2::MidLoose => {
                        if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, self.k))) {
                            return RawReply2::WinMidLoose(d);
                        }
                    }
                    ColBand2::MidEven => {
                        if hit(1, (even_cols | (1u16 << d)) as u128) {
                            return RawReply2::WinMidEven(d);
                        }
                    }
                    ColBand2::MidOdd => {
                        if hit(1, (odd_cols | (1u16 << d)) as u128) {
                            return RawReply2::WinMidOdd(d);
                        }
                    }
                    _ => {}
                }
            }
            if !self.win && self.all_full(&st.cols) {
                return RawReply2::DrawEnd;
            }

            let mut all_loose = st.loose;
            for c in 0..self.w {
                if st.cols[c as usize] == ColBand2::MidLoose {
                    all_loose |= 1u16 << c;
                }
            }

            let mut proved: Vec<RawReply2> = Vec::new();
            for &d in &self.center_order[..self.w as usize] {
                let di = d as usize;
                match st.cols[di] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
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
                            shifted: st.shifted,
                            loose: all_loose,
                            cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply2::PlayLow(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k1),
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
                            shifted: st.shifted,
                            loose: all_loose,
                            cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply2::PlayTop(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k1),
                            ));
                        }
                    }
                    ColBand2::MidLoose => {
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::MidOdd;
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: st.shifted,
                            loose: all_loose & !(1u16 << d),
                            cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply2::PlayMidLoose(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k1),
                            ));
                        }
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols_stay = st.cols;
                        cols_stay[di] = ColBand2::MidUsed;
                        let mut cols_exit = st.cols;
                        cols_exit[di] = ColBand2::Top(0);
                        let sh2 = st.shifted | (1u16 << d);
                        let k_stay = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: sh2,
                            loose: all_loose,
                            cols: cols_stay,
                        };
                        let k_exit = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: sh2,
                            loose: all_loose,
                            cols: cols_exit,
                        };
                        if is_and_proved(&k_stay) && is_and_proved(&k_exit) {
                            proved.push(RawReply2::PlayMidOdd(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k_stay),
                                canon_key(self.w, self.h_lo, self.t, &k_exit),
                            ));
                        }
                    }
                    ColBand2::MidEven => {
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::MidEvenShifted;
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: st.shifted | (1u16 << d),
                            loose: all_loose,
                            cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply2::PlayMidEven(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k1),
                            ));
                        }
                    }
                    _ => {}
                }
            }
            assert!(!proved.is_empty(), "BandV2 extraction: no proved reply for AfterOppKey");

            let score_k = |k: &BandKey2| -> u8 {
                if id_of.contains_key(k) {
                    0
                } else if is_proved_leaf(k) {
                    1
                } else {
                    3
                }
            };
            let score = |r: &RawReply2| -> u8 {
                match r {
                    RawReply2::PlayLow(_, k)
                    | RawReply2::PlayTop(_, k)
                    | RawReply2::PlayMidLoose(_, k) => score_k(k) * 2,
                    RawReply2::PlayMidEven(_, k) => score_k(k) * 2 + 1,
                    RawReply2::PlayMidOdd(_, ks, ke) => (score_k(ks) + score_k(ke)) * 2,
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

        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let mut mine_lo = 0u128;
        if let Some(oc) = open_col {
            cols[oc as usize] = ColBand2::Low(1);
            mine_lo = 1u128 << bit(self.h_lo, oc, 0);
        }
        let root = BandKey2 {
            mine_lo,
            opp_lo: 0,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols,
        };
        let root_c = canon_key(self.w, self.h_lo, self.t, &root);

        let mut id_of: HashMap<BandKey2, usize> = HashMap::new();
        let mut order: Vec<BandKey2> = Vec::new();
        let mut leaves: Vec<BandLeaf2Out> = Vec::new();
        let mut raw_replies: Vec<Vec<(u32, RawReply2)>> = Vec::new();
        let mut q: VecDeque<usize> = VecDeque::new();

        id_of.insert(root_c, 0);
        order.push(root);
        leaves.push(BandLeaf2Out::Branch);
        raw_replies.push(Vec::new());
        q.push_back(0);

        let enqueue = |nk: &BandKey2,
                       id_of: &mut HashMap<BandKey2, usize>,
                       order: &mut Vec<BandKey2>,
                       leaves: &mut Vec<BandLeaf2Out>,
                       raw_replies: &mut Vec<Vec<(u32, RawReply2)>>,
                       q: &mut VecDeque<usize>| {
            if !id_of.contains_key(nk) {
                let nid = order.len();
                id_of.insert(nk.clone(), nid);
                order.push(nk.clone());
                leaves.push(BandLeaf2Out::Branch);
                raw_replies.push(Vec::new());
                q.push_back(nid);
            }
        };

        while let Some(idx) = q.pop_front() {
            let ck = order[idx].clone();
            let (plo, ptop, _, _) =
                self.p_sure_basic(ck.mine_lo, ck.opp_lo, ck.mine_top, ck.shifted, ck.loose, &ck.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                leaves[idx] = BandLeaf2Out::PSureWin;
                continue;
            }
            if !self.win && self.all_full(&ck.cols) {
                leaves[idx] = BandLeaf2Out::Branch;
                continue;
            }
            if !self.win && self.fast_top_claim_even_nu(&ck) {
                leaves[idx] = BandLeaf2Out::BaseInverse(Vec::new());
                continue;
            }
            if !self.win {
                if let Some(mate) = self.fast_band_base_inverse_mate(&ck) {
                    let mut pairs = Vec::new();
                    for a in 0..self.w {
                        let b = mate[a as usize] as u32;
                        if b < self.w && a < b {
                            pairs.push((a, b));
                        }
                    }
                    leaves[idx] = BandLeaf2Out::BaseInverse(pairs);
                    continue;
                }
            }
            if !self.win && self.fast_top_quiet_all_nu(&ck) {
                leaves[idx] = BandLeaf2Out::TopQuietAll;
                continue;
            }

            let mut reps: Vec<(u32, RawReply2)> = Vec::new();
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
                            shifted: ck.shifted,
                            loose: ck.loose,
                            cols: cols1,
                        };
                        let r = pick_raw(&st, &id_of);
                        match &r {
                            RawReply2::PlayLow(_, k)
                            | RawReply2::PlayTop(_, k)
                            | RawReply2::PlayMidLoose(_, k)
                            | RawReply2::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply2::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, r));
                    }
                    ColBand2::Top(_) => {}
                    ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply2::PlayLow(_, k)
                            | RawReply2::PlayTop(_, k)
                            | RawReply2::PlayMidLoose(_, k)
                            | RawReply2::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply2::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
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
                            let rep = pick_raw(&st, &id_of);
                            match &rep {
                                RawReply2::PlayLow(_, k)
                                | RawReply2::PlayTop(_, k)
                                | RawReply2::PlayMidLoose(_, k)
                                | RawReply2::PlayMidEven(_, k) => {
                                    enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                }
                                RawReply2::PlayMidOdd(_, ks, ke) => {
                                    enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                    enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                }
                                _ => {}
                            }
                            reps.push((c, rep));
                        } else {
                            let mut cols1 = ck.cols;
                            cols1[ci] = ColBand2::MidOdd;
                            let nk = canon_key(
                                self.w,
                                self.h_lo,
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
                            );
                            enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            reps.push((c, RawReply2::EnterMidOdd(nk)));
                        }
                    }
                    ColBand2::MidLoose => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidUsed;
                        let nk = canon_key(
                            self.w,
                            self.h_lo,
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
                        );
                        enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                        reps.push((c, RawReply2::MidLooseStep(nk)));
                    }
                    ColBand2::MidEven | ColBand2::MidUsed => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let nk = canon_key(
                            self.w,
                            self.h_lo,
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
                        );
                        enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                        reps.push((c, RawReply2::MidEvenStep(nk)));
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
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply2::PlayLow(_, k)
                            | RawReply2::PlayTop(_, k)
                            | RawReply2::PlayMidLoose(_, k)
                            | RawReply2::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply2::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(_) => unreachable!(),
                }
            }
            raw_replies[idx] = reps;
        }

        let mut out = Vec::with_capacity(order.len());
        for (idx, k) in order.into_iter().enumerate() {
            let replies = raw_replies[idx]
                .iter()
                .map(|(c, rr)| {
                    let r = match rr {
                        RawReply2::WinLow(d) => BandReply2Out::WinLow(*d),
                        RawReply2::WinTop(d) => BandReply2Out::WinTop(*d),
                        RawReply2::WinMidLoose(d) => BandReply2Out::WinMidLoose(*d),
                        RawReply2::WinMidEven(d) => BandReply2Out::WinMidEven(*d),
                        RawReply2::WinMidOdd(d) => BandReply2Out::WinMidOdd(*d),
                        RawReply2::WinPSure => BandReply2Out::WinPSure,
                        RawReply2::PlayLow(d, nk) => BandReply2Out::PlayLow(*d, id_of[nk]),
                        RawReply2::PlayTop(d, nk) => BandReply2Out::PlayTop(*d, id_of[nk]),
                        RawReply2::PlayMidLoose(d, nk) => BandReply2Out::PlayMidLoose(*d, id_of[nk]),
                        RawReply2::PlayMidEven(d, nk) => BandReply2Out::PlayMidEven(*d, id_of[nk]),
                        RawReply2::PlayMidOdd(d, ks, ke) => {
                            BandReply2Out::PlayMidOdd(*d, id_of[ks], id_of[ke])
                        }
                        RawReply2::EnterMidOdd(nk) => BandReply2Out::EnterMidOdd(id_of[nk]),
                        RawReply2::MidLooseStep(nk) => BandReply2Out::MidLooseStep(id_of[nk]),
                        RawReply2::MidEvenStep(nk) => BandReply2Out::MidEvenStep(id_of[nk]),
                        RawReply2::DrawEnd => BandReply2Out::DrawEnd,
                    };
                    (*c, r)
                })
                .collect();
            out.push(BandState2Out {
                mine_lo: k.mine_lo,
                opp_lo: k.opp_lo,
                mine_top: k.mine_top,
                opp_top: k.opp_top,
                shifted: k.shifted,
                loose: k.loose,
                cols: k.cols[..self.w as usize].to_vec(),
                leaf: leaves[idx].clone(),
                replies,
            });
        }
        out
    }
}

/// Bit-for-bit Rust mirror of `LeanC4PL/BandV2.lean`'s `checkBandFirst2` / `checkBandSecond2`.
pub fn verify_lean_v2_table(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    tbl: &[BandState2Out],
) -> Result<(), String> {
    let h_lo = k + 4;
    let h_top = t + 3;
    if tbl.is_empty() {
        return Err("empty BandV2 table".into());
    }

    // Check root state 0
    {
        let st0 = &tbl[0];
        let mut exp_cols = vec![ColBand2::Low(0); w as usize];
        let exp_ml = if let Some(oc) = open_col {
            if oc >= w {
                return Err(format!("open_col {} >= w {}", oc, w));
            }
            exp_cols[oc as usize] = ColBand2::Low(1);
            1u128 << bit(h_lo, oc, 0)
        } else {
            0u128
        };
        if st0.mine_lo != exp_ml
            || st0.opp_lo != 0
            || st0.mine_top != 0
            || st0.opp_top != 0
            || st0.shifted != 0
            || st0.loose != 0
            || st0.cols != exp_cols
        {
            return Err("root state 0 does not match initial board".into());
        }
    }

    let mirror_col_mask = |mask: u16| -> u16 {
        let mut acc = 0u16;
        for c in 0..w {
            if ((mask >> c) & 1) != 0 {
                acc |= 1u16 << (w - 1 - c);
            }
        }
        acc
    };

    let check_match = |j: usize,
                       mine_lo: u128,
                       opp_lo: u128,
                       mine_top: u128,
                       opp_top: u128,
                       shifted: u16,
                       loose: u16,
                       cols: &[ColBand2]|
     -> bool {
        let Some(st) = tbl.get(j) else {
            return false;
        };
        let direct = st.mine_lo == mine_lo
            && st.opp_lo == opp_lo
            && st.mine_top == mine_top
            && st.opp_top == opp_top
            && st.shifted == shifted
            && st.loose == loose
            && st.cols.as_slice() == cols;
        if direct {
            return true;
        }
        let rev_cols: Vec<ColBand2> = cols.iter().rev().copied().collect();
        st.mine_lo == mirror_bits(w, h_lo, mine_lo)
            && st.opp_lo == mirror_bits(w, h_lo, opp_lo)
            && st.mine_top == mirror_bits(w, h_top, mine_top)
            && st.opp_top == mirror_bits(w, h_top, opp_top)
            && st.shifted == mirror_col_mask(shifted)
            && st.loose == mirror_col_mask(loose)
            && st.cols == rev_cols
    };

    let p_sure_v2 = |mine_lo: u128,
                     opp_lo: u128,
                     mine_top: u128,
                     shifted: u16,
                     loose: u16,
                     cols: &[ColBand2]|
     -> (u128, u128, u16, u16) {
        let mut plo = mine_lo;
        let mut ptop = mine_top;
        let mut ev = 0u16;
        let mut od = 0u16;
        for c in 0..w {
            let has_p = ((mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
            let has_q = ((opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
            let is_sh = ((shifted >> c) & 1) != 0;
            let is_lo = ((loose >> c) & 1) != 0;
            match cols[c as usize] {
                ColBand2::MidOdd => {
                    if has_q && !is_lo {
                        plo |= 1u128 << bit(h_lo, c, k);
                    }
                }
                ColBand2::MidUsed => {
                    if has_q && !is_lo {
                        plo |= 1u128 << bit(h_lo, c, k);
                    } else if has_q && is_lo {
                        plo |= 1u128 << bit(h_lo, c, k + 1);
                    }
                }
                ColBand2::Top(_) => {
                    if has_q && !is_lo {
                        plo |= 1u128 << bit(h_lo, c, k);
                        if !is_sh {
                            plo |= 1u128 << bit(h_lo, c, k + 2);
                            ptop |= 1u128 << bit(h_top, c, 1);
                            ev |= 1u16 << c;
                        }
                    } else if (has_p && !is_sh) || (has_q && is_lo) {
                        plo |= (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                        ptop |= (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                        od |= 1u16 << c;
                    }
                }
                _ => {}
            }
        }
        (plo, ptop, ev, od)
    };

    let check_reply_after = |mine_lo: u128,
                             opp_lo: u128,
                             mine_top: u128,
                             opp_top: u128,
                             shifted: u16,
                             loose: u16,
                             cols: &[ColBand2],
                             rep: BandReply2Out|
     -> bool {
        let mut all_loose = loose;
        for c in 0..w {
            if cols[c as usize] == ColBand2::MidLoose {
                all_loose |= 1u16 << c;
            }
        }
        let (plo, ptop, ev, od) = p_sure_v2(mine_lo, opp_lo, mine_top, shifted, loose, cols);
        match rep {
            BandReply2Out::WinPSure => four(h_lo, plo) || four(h_top, ptop),
            BandReply2Out::WinLow(d) => match cols.get(d as usize).copied() {
                Some(ColBand2::Low(r)) if (r as u32) < k => {
                    four(h_lo, plo | (1u128 << bit(h_lo, d, r as u32)))
                }
                _ => false,
            },
            BandReply2Out::WinTop(d) => match cols.get(d as usize).copied() {
                Some(ColBand2::Top(tt)) if (tt as u32) < t => {
                    four(h_top, ptop | (1u128 << bit(h_top, d, 3 + tt as u32)))
                }
                _ => false,
            },
            BandReply2Out::WinMidLoose(d) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidLoose) => four(h_lo, plo | (1u128 << bit(h_lo, d, k))),
                _ => false,
            },
            BandReply2Out::WinMidEven(d) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidEven) => hit(1, (ev | (1u16 << d)) as u128),
                _ => false,
            },
            BandReply2Out::WinMidOdd(d) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidOdd) => hit(1, (od | (1u16 << d)) as u128),
                _ => false,
            },
            BandReply2Out::PlayLow(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::Low(r)) if (r as u32) < k => {
                    let ml = mine_lo | (1u128 << bit(h_lo, d, r as u32));
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = if (r as u32) + 1 < k {
                        ColBand2::Low(r + 1)
                    } else {
                        ColBand2::MidEven
                    };
                    check_match(j, ml, opp_lo, mine_top, opp_top, shifted, all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayTop(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::Top(tt)) if (tt as u32) < t => {
                    let mt = mine_top | (1u128 << bit(h_top, d, 3 + tt as u32));
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::Top(tt + 1);
                    check_match(j, mine_lo, opp_lo, mt, opp_top, shifted, all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidLoose(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidLoose) => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::MidOdd;
                    check_match(j, mine_lo, opp_lo, mine_top, opp_top, shifted, all_loose & !(1u16 << d), &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidEven(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidEven) => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::MidEvenShifted;
                    check_match(j, mine_lo, opp_lo, mine_top, opp_top, shifted | (1u16 << d), all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidOdd(d, j_stay, j_exit) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidOdd | ColBand2::MidEvenShifted) => {
                    let sh2 = shifted | (1u16 << d);
                    let mut cs = cols.to_vec();
                    cs[d as usize] = ColBand2::MidUsed;
                    let mut ce = cols.to_vec();
                    ce[d as usize] = ColBand2::Top(0);
                    check_match(j_stay, mine_lo, opp_lo, mine_top, opp_top, sh2, all_loose, &cs)
                        && check_match(j_exit, mine_lo, opp_lo, mine_top, opp_top, sh2, all_loose, &ce)
                }
                _ => false,
            },
            BandReply2Out::DrawEnd => !win && cols.iter().all(|&cb| cb == ColBand2::Top(t as u8)),
            _ => false,
        }
    };

    for (idx, st) in tbl.iter().enumerate() {
        if st.cols.len() != w as usize {
            return Err(format!("state {}: cols.len {} != w {}", idx, st.cols.len(), w));
        }
        if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, st.opp_lo, st.shifted, st.loose) {
            return Err(format!("state {}: quietLo2 failed", idx));
        }
        if !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, st.opp_lo, st.opp_top, st.shifted, st.loose) {
            return Err(format!("state {}: quietTop2 failed", idx));
        }

        match &st.leaf {
            BandLeaf2Out::PSureWin => {
                let (plo, ptop, _, _) =
                    p_sure_v2(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
                if !(four(h_lo, plo) || four(h_top, ptop)) {
                    return Err(format!("state {}: pSureWin failed", idx));
                }
            }
            BandLeaf2Out::TopQuietAll => {
                if win {
                    return Err(format!("state {}: topQuietAll not allowed for win=true", idx));
                }
                let mut top_fill = 0u128;
                for c in 0..w {
                    match st.cols[c as usize] {
                        ColBand2::MidEven | ColBand2::MidEvenShifted | ColBand2::MidOdd | ColBand2::MidUsed => {
                            for r in 0..t {
                                top_fill |= 1u128 << bit(h_top, c, 3 + r);
                            }
                        }
                        ColBand2::Top(tt) if (tt as u32) <= t => {
                            for r in (tt as u32)..t {
                                top_fill |= 1u128 << bit(h_top, c, 3 + r);
                            }
                        }
                        _ => return Err(format!("state {}: topQuietAll bad col {}", idx, c)),
                    }
                }
                let shifted_all = (1u16 << w) - 1;
                if !quiet_lo2(w, h_lo, k, st.mine_lo, st.opp_lo, shifted_all, st.loose)
                    || !quiet_top2(w, h_lo, k, t, st.mine_lo, st.opp_lo, st.opp_top | top_fill, shifted_all)
                {
                    return Err(format!("state {}: topQuietAll quiet check failed", idx));
                }
            }
            BandLeaf2Out::BaseInverse(pairs) => {
                if win || (t & 1) != 0 {
                    return Err(format!("state {}: baseInverse invalid win/T", idx));
                }
                let is_odd = |c: u32, cb: ColBand2| -> bool {
                    match cb {
                        ColBand2::Low(r) => (r as u32) < k && ((k - r as u32) & 1) == 1,
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => ((st.loose >> c) & 1) == 0,
                        ColBand2::Top(tt) => (tt as u32) < t && ((t - tt as u32) & 1) == 1,
                        _ => false,
                    }
                };
                let is_even = |cb: ColBand2| -> bool {
                    match cb {
                        ColBand2::Low(r) => (r as u32) < k && ((k - r as u32) & 1) == 0,
                        ColBand2::MidLoose | ColBand2::MidEven | ColBand2::MidUsed => true,
                        ColBand2::Top(tt) => (tt as u32) <= t && ((t - tt as u32) & 1) == 0,
                        _ => false,
                    }
                };
                let mut used = 0u16;
                for &(a, b) in pairs {
                    if a >= w || b >= w || a == b || ((used >> a) & 1) != 0 || ((used >> b) & 1) != 0 {
                        return Err(format!("state {}: baseInverse bad pair ({},{})", idx, a, b));
                    }
                    if !is_odd(a, st.cols[a as usize]) || !is_odd(b, st.cols[b as usize]) {
                        return Err(format!("state {}: baseInverse non-odd pair ({},{})", idx, a, b));
                    }
                    used |= (1u16 << a) | (1u16 << b);
                }
                for c in 0..w {
                    if ((used >> c) & 1) == 0 && !is_even(st.cols[c as usize]) {
                        return Err(format!("state {}: baseInverse unpaired odd col {}", idx, c));
                    }
                }
                let mut mine_lo_all = st.mine_lo;
                let mut opp_lo_all = st.opp_lo;
                let mut opp_top_all = st.opp_top;
                let mut shifted_all = st.shifted;
                let mut loose_all = st.loose;
                for c in 0..w {
                    match st.cols[c as usize] {
                        ColBand2::Low(r) => {
                            let ru = r as u32;
                            if ((k - ru) & 1) == 0 {
                                let mut rr = ru;
                                while rr < k {
                                    opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                                    mine_lo_all |= 1u128 << bit(h_lo, c, rr + 1);
                                    rr += 2;
                                }
                            } else {
                                opp_lo_all |= 1u128 << bit(h_lo, c, ru);
                                if ru + 1 == k {
                                    loose_all |= 1u16 << c;
                                } else {
                                    let mut rr = ru + 1;
                                    while rr < k {
                                        opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                                        mine_lo_all |= 1u128 << bit(h_lo, c, rr + 1);
                                        rr += 2;
                                    }
                                }
                            }
                            let mut tr = 0;
                            while tr < t {
                                opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                                tr += 2;
                            }
                        }
                        ColBand2::MidLoose => {
                            loose_all |= 1u16 << c;
                            let mut tr = 0;
                            while tr < t {
                                opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                                tr += 2;
                            }
                        }
                        ColBand2::MidEven | ColBand2::MidUsed => {
                            let mut tr = 0;
                            while tr < t {
                                opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                                tr += 2;
                            }
                        }
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                            shifted_all |= 1u16 << c;
                            let mut tr = 0;
                            while tr < t {
                                opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                                tr += 2;
                            }
                        }
                        ColBand2::Top(tt) => {
                            let ttu = tt as u32;
                            let mut tr = if ((t - ttu) & 1) == 0 {
                                ttu
                            } else {
                                opp_top_all |= 1u128 << bit(h_top, c, 3 + ttu);
                                ttu + 1
                            };
                            while tr < t {
                                opp_top_all |= 1u128 << bit(h_top, c, 3 + tr);
                                tr += 2;
                            }
                        }
                    }
                }
                let odd_lo_bit = |c: u32| -> Option<u32> {
                    match st.cols[c as usize] {
                        ColBand2::Low(r) if (r as u32) < k && ((k - r as u32) & 1) == 1 => {
                            Some(bit(h_lo, c, r as u32))
                        }
                        _ => None,
                    }
                };
                let odd_top_bit = |c: u32| -> Option<u32> {
                    match st.cols[c as usize] {
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => Some(bit(h_top, c, 2)),
                        ColBand2::Top(tt) if (tt as u32) < t && ((t - tt as u32) & 1) == 1 => {
                            Some(bit(h_top, c, 3 + tt as u32))
                        }
                        _ => None,
                    }
                };
                // Check quietLo2Killed
                {
                    let rm = row_mask_lo(w, h_lo, k);
                    let mp = mine_lo_all & rm;
                    let mq = opp_lo_all & rm;
                    let sh_lo = col_row_k1_lo(w, h_lo, k, shifted_all);
                    let lo_lo = col_row_k1_lo(w, h_lo, k, loose_all);
                    let ms = mp & sh_lo;
                    let ml = mq & lo_lo;
                    let mq_nl = mq ^ ml;
                    let mq_sh = mq_nl & sh_lo;
                    let loose_k = ml << 1;
                    let highs = (mp << 1)
                        | (mp << 3)
                        | (ms << 2)
                        | (ms << 4)
                        | loose_k
                        | (ml << 3)
                        | (mq_nl << 2)
                        | (mq_nl << 4)
                        | (mq_sh << 3);
                    let v = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
                    let n = opp_lo_all | highs;
                    if hit(1, opp_lo_all | loose_k) {
                        return Err(format!("state {}: baseInverse quietLo2 vertical hit", idx));
                    }
                    for &d in &[h_lo + 1, h_lo + 2, h_lo] {
                        let lines = lines_in(d, n) & lines_at(d, v);
                        let mut killed = 0u128;
                        for &(a, b) in pairs {
                            if let (Some(ba), Some(bb)) = (odd_lo_bit(a), odd_lo_bit(b)) {
                                killed |= lines_at(d, 1u128 << ba) & lines_at(d, 1u128 << bb);
                            }
                        }
                        if (lines & killed) != lines {
                            return Err(format!("state {}: baseInverse quietLo2Killed d={} failed", idx, d));
                        }
                    }
                }
                // Check quietTop2Killed
                {
                    let fp = project_row_k1(w, h_lo, k, t, mine_lo_all);
                    let fq = project_row_k1(w, h_lo, k, t, opp_lo_all);
                    let sh_top = project_shifted_top(w, t, shifted_all);
                    let lo_top = project_shifted_top(w, t, loose_all);
                    let fs = fp & sh_top;
                    let fl = fq & lo_top;
                    let fq_nl = fq ^ fl;
                    let fq_sh = fq_nl & sh_top;
                    let f_odd_top = fq_nl | fs;
                    let f_mid_even_q = fp | fs | fl | fq_sh;
                    let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
                    let v = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
                    let n = opp_top_all | lows_top;
                    if hit(1, opp_top_all | (f_odd_top << 2)) {
                        return Err(format!("state {}: baseInverse quietTop2 vertical hit", idx));
                    }
                    for &d in &[h_top + 1, h_top + 2, h_top] {
                        let lines = lines_in(d, n) & lines_at(d, v);
                        let mut killed = 0u128;
                        for &(a, b) in pairs {
                            if let (Some(ba), Some(bb)) = (odd_top_bit(a), odd_top_bit(b)) {
                                killed |= lines_at(d, 1u128 << ba) & lines_at(d, 1u128 << bb);
                            }
                        }
                        if (lines & killed) != lines {
                            return Err(format!("state {}: baseInverse quietTop2Killed d={} failed", idx, d));
                        }
                    }
                }
            }
            BandLeaf2Out::Branch => {
                if win && !st.cols.iter().any(|&cb| cb != ColBand2::Top(t as u8)) {
                    return Err(format!("state {}: win=true with no playable col", idx));
                }
                for c in 0..w {
                    let lookup = || st.replies.iter().find(|&&(cc, _)| cc == c).map(|&(_, r)| r);
                    match st.cols[c as usize] {
                        ColBand2::Top(tt) if (tt as u32) < t => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing reply", idx, c))?;
                            let ot = st.opp_top | (1u128 << bit(h_top, c, 3 + tt as u32));
                            if !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, st.opp_lo, ot, st.shifted, st.loose) {
                                return Err(format!("state {} col {}: Top quietTop2 failed", idx, c));
                            }
                            let mut c1 = st.cols.clone();
                            c1[c as usize] = ColBand2::Top(tt + 1);
                            if !check_reply_after(st.mine_lo, st.opp_lo, st.mine_top, ot, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: Top reply {:?} failed", idx, c, rep));
                            }
                        }
                        ColBand2::Top(tt) => {
                            if (tt as u32) != t {
                                return Err(format!("state {} col {}: Top({}) > T={}", idx, c, tt, t));
                            }
                        }
                        ColBand2::Low(r) if (r as u32) + 1 < k => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing Low reply", idx, c))?;
                            let ol = st.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                            if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, ol, st.shifted, st.loose)
                                || !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, ol, st.opp_top, st.shifted, st.loose)
                            {
                                return Err(format!("state {} col {}: Low quiet failed", idx, c));
                            }
                            let mut c1 = st.cols.clone();
                            c1[c as usize] = ColBand2::Low(r + 1);
                            if !check_reply_after(st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: Low reply {:?} failed", idx, c, rep));
                            }
                        }
                        ColBand2::Low(r) if (r as u32) + 1 == k => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing Low(K-1) reply", idx, c))?;
                            let ol = st.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                            if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, ol, st.shifted, st.loose)
                                || !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, ol, st.opp_top, st.shifted, st.loose)
                            {
                                return Err(format!("state {} col {}: Low(K-1) quiet failed", idx, c));
                            }
                            match rep {
                                BandReply2Out::EnterMidOdd(j) => {
                                    let mut c1 = st.cols.clone();
                                    c1[c as usize] = ColBand2::MidOdd;
                                    if !check_match(j, st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                        return Err(format!("state {} col {}: EnterMidOdd({}) mismatch", idx, c, j));
                                    }
                                }
                                other => {
                                    let mut c1 = st.cols.clone();
                                    c1[c as usize] = ColBand2::MidLoose;
                                    if !check_reply_after(st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, other) {
                                        return Err(format!("state {} col {}: Low(K-1) reply {:?} failed", idx, c, other));
                                    }
                                }
                            }
                        }
                        ColBand2::Low(r) => return Err(format!("state {} col {}: Low({}) >= K={}", idx, c, r, k)),
                        ColBand2::MidLoose => match lookup() {
                            Some(BandReply2Out::MidLooseStep(j)) => {
                                let mut c1 = st.cols.clone();
                                c1[c as usize] = ColBand2::MidUsed;
                                if !check_match(j, st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                    return Err(format!("state {} col {}: MidLooseStep({}) mismatch", idx, c, j));
                                }
                            }
                            other => return Err(format!("state {} col {}: MidLoose bad reply {:?}", idx, c, other)),
                        },
                        ColBand2::MidEven | ColBand2::MidUsed => match lookup() {
                            Some(BandReply2Out::MidEvenStep(j)) => {
                                let mut c1 = st.cols.clone();
                                c1[c as usize] = ColBand2::Top(0);
                                if !check_match(j, st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                    return Err(format!("state {} col {}: MidEvenStep({}) mismatch", idx, c, j));
                                }
                            }
                            other => return Err(format!("state {} col {}: MidEven/Used bad reply {:?}", idx, c, other)),
                        },
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing MidOdd reply", idx, c))?;
                            let mut c1 = st.cols.clone();
                            c1[c as usize] = ColBand2::Top(0);
                            if !check_reply_after(st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: MidOdd reply {:?} failed", idx, c, rep));
                            }
                        }
                    }
                }
            }
        }
    }
    Ok(())
}

/// Emit a sharded parallel Lean 4 `BandV2` proof (`Def0..S-1.lean`, `Tree.lean`, `Chk0..S-1.lean`, `<Stem>Cert.lean`).
pub fn emit_band_v2_sharded(
    exports_dir: &std::path::Path,
    stem: &str,
    thm_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    shard_bits: u32,
    max_sub_d: u32,
    tbl: &[BandState2Out],
) {
    use std::fmt::Write as _;

    let fmt_col = |cb: ColBand2| match cb {
        ColBand2::Low(r) => format!(".low {}", r),
        ColBand2::MidLoose => ".midLoose".to_string(),
        ColBand2::MidEven => ".midEven".to_string(),
        ColBand2::MidEvenShifted => ".midEvenShifted".to_string(),
        ColBand2::MidOdd => ".midOdd".to_string(),
        ColBand2::MidUsed => ".midUsed".to_string(),
        ColBand2::Top(tt) => format!(".top {}", tt),
    };
    let fmt_rep = |r: BandReply2Out| match r {
        BandReply2Out::WinLow(d) => format!(".winLow {}", d),
        BandReply2Out::WinTop(d) => format!(".winTop {}", d),
        BandReply2Out::WinMidLoose(d) => format!(".winMidLoose {}", d),
        BandReply2Out::WinMidEven(d) => format!(".winMidEven {}", d),
        BandReply2Out::WinMidOdd(d) => format!(".winMidOdd {}", d),
        BandReply2Out::WinPSure => ".winPSure".to_string(),
        BandReply2Out::PlayLow(d, j) => format!(".playLow {} {}", d, j),
        BandReply2Out::PlayTop(d, j) => format!(".playTop {} {}", d, j),
        BandReply2Out::PlayMidLoose(d, j) => format!(".playMidLoose {} {}", d, j),
        BandReply2Out::PlayMidEven(d, j) => format!(".playMidEven {} {}", d, j),
        BandReply2Out::PlayMidOdd(d, js, je) => format!(".playMidOdd {} {} {}", d, js, je),
        BandReply2Out::EnterMidOdd(j) => format!(".enterMidOdd {}", j),
        BandReply2Out::MidLooseStep(j) => format!(".midLooseStep {}", j),
        BandReply2Out::MidEvenStep(j) => format!(".midEvenStep {}", j),
        BandReply2Out::DrawEnd => ".drawEnd".to_string(),
    };
    let fmt_leaf = |lf: &BandLeaf2Out| match lf {
        BandLeaf2Out::Branch => ".branch".to_string(),
        BandLeaf2Out::PSureWin => ".pSureWin".to_string(),
        BandLeaf2Out::TopQuietAll => ".topQuietAll".to_string(),
        BandLeaf2Out::BaseInverse(pairs) => {
            let ps: Vec<String> = pairs.iter().map(|&(a, b)| format!("({}, {})", a, b)).collect();
            format!(".baseInverse [{}]", ps.join(", "))
        }
    };
    let fmt_state = |st: &BandState2Out| {
        let cs: Vec<String> = st.cols.iter().map(|&c| fmt_col(c)).collect();
        let rs: Vec<String> = st.replies.iter().map(|&(c, r)| format!("({}, {})", c, fmt_rep(r))).collect();
        format!(
            "⟨{}, {}, {}, {}, {}, {}, #[{}], {}, [{}]⟩",
            st.mine_lo,
            st.opp_lo,
            st.mine_top,
            st.opp_top,
            st.shifted,
            st.loose,
            cs.join(", "),
            fmt_leaf(&st.leaf),
            rs.join(", ")
        )
    };
    fn emit_sub(
        tbl: &[BandState2Out],
        lo: usize,
        d: u32,
        fmt_state: &dyn Fn(&BandState2Out) -> String,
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
            format!("(checkBandTree2_node {} {})", l, r)
        }
    }

    let n = tbl.len();
    let mut depth: u32 = shard_bits;
    while (1usize << depth) < n.max(1) {
        depth += 1;
    }
    let num_shards = 1usize << shard_bits;
    let shard_d = depth - shard_bits;
    let sub_d = shard_d.min(max_sub_d);
    let chunks_per_shard_d = shard_d - sub_d;
    let chunks_per_shard = 1usize << chunks_per_shard_d;
    let chunk_stride = 1usize << sub_d;
    let shard_stride = 1usize << shard_d;
    let win_s = if win { "true" } else { "false" };

    let sub_dir = exports_dir.join(stem);
    std::fs::create_dir_all(&sub_dir).unwrap();

    for p in 0..num_shards {
        let shard_lo = p * shard_stride;
        let mut def_src = String::new();
        writeln!(def_src, "import LeanC4PL.BandV2\n").unwrap();
        writeln!(def_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(def_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2\n").unwrap();

        let mut chk_src = String::new();
        writeln!(chk_src, "import LeanC4PL.Exports.{}.Tree\n", stem).unwrap();
        writeln!(chk_src, "set_option maxRecDepth 200000\n").unwrap();
        writeln!(chk_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(chk_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2\n").unwrap();

        let mut def_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);
        let mut chk_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);

        for c in 0..chunks_per_shard {
            let lo = shard_lo + c * chunk_stride;
            if lo >= n {
                def_names.push(None);
                chk_names.push(None);
            } else {
                let sname = format!("p{}_s{}", p, c);
                let cname = format!("p{}_c{}", p, c);
                writeln!(def_src, "def {} : BandTree2 := {}", sname, emit_sub(tbl, lo, sub_d, &fmt_state)).unwrap();
                writeln!(
                    chk_src,
                    "private theorem {} : checkBandTree2 {} {} {} {} rootTable {} = true := Eq.refl true",
                    cname, w, k, t, win_s, sname
                ).unwrap();
                def_names.push(Some(sname));
                chk_names.push(Some(cname));
            }
        }
        let part_expr = build_tree_expr(&def_names, 0, chunks_per_shard_d);
        writeln!(def_src, "\ndef part_{} : BandTree2 := {}", p, part_expr).unwrap();
        writeln!(def_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Def{}.lean", p)), def_src).unwrap();

        let part_chk_expr = build_chk_expr(&chk_names, 0, chunks_per_shard_d);
        writeln!(
            chk_src,
            "\ntheorem chk_part_{} : checkBandTree2 {} {} {} {} rootTable part_{} = true :=\n  {}",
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
    writeln!(tree_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2\n").unwrap();
    let part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("part_{}", p))).collect();
    writeln!(tree_src, "def rootTree : BandTree2 := {}", build_tree_expr(&part_names, 0, shard_bits)).unwrap();
    writeln!(tree_src, "def rootTable : BandTable2 := {{ depth := {}, tree := rootTree }}", depth).unwrap();
    writeln!(tree_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
    std::fs::write(sub_dir.join("Tree.lean"), tree_src).unwrap();

    // <Stem>Cert.lean
    let mut cert_src = String::new();
    writeln!(cert_src, "import LeanC4PL.BandV2Sound").unwrap();
    for p in 0..num_shards {
        writeln!(cert_src, "import LeanC4PL.Exports.{}.Chk{}", stem, p).unwrap();
    }
    writeln!(cert_src, "\nnamespace LeanC4PL.Exports.{}Cert", stem).unwrap();
    writeln!(cert_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.Exports.{}\n", stem).unwrap();
    let chk_part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("chk_part_{}", p))).collect();
    writeln!(
        cert_src,
        "private theorem chk_root : checkBandTree2 {} {} {} {} rootTable rootTable.tree = true :=\n  {}",
        w, k, t, win_s, build_chk_expr(&chk_part_names, 0, shard_bits)
    ).unwrap();
    if let Some(oc) = open_col {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch2 rootTable 0 (2 ^ bit ({} + 4) {} 0) 0 0 0 0 0 ((initCols2 {}).set {} (.low 1) (by decide)) = true := by rfl\n",
            k, oc, w, oc
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("FirstWins {} ({} + 2 * m + {})", w, k, t), "band2_firstWins_all")
        } else {
            (format!("¬SecondWins {} ({} + 2 * m + {})", w, k, t), "band2_not_secondWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandFirst2 {} {} {} {} {} rootTable = true :=\n  checkBandFirst2_intro (by decide) chk_root chk_init\n",
            w, k, t, win_s, oc
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (c := {}) (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s, oc
        ).unwrap();
    } else {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch2 rootTable 0 0 0 0 0 0 0 (initCols2 {}) = true := by rfl\n",
            w
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("SecondWins {} ({} + 2 * m + {})", w, k, t), "band2_secondWins_all")
        } else {
            (format!("¬FirstWins {} ({} + 2 * m + {})", w, k, t), "band2_not_firstWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandSecond2 {} {} {} {} rootTable = true :=\n  checkBandSecond2_intro chk_root chk_init\n",
            w, k, t, win_s
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s
        ).unwrap();
    }
    writeln!(cert_src, "end LeanC4PL.Exports.{}Cert", stem).unwrap();
    std::fs::write(exports_dir.join(format!("{}Cert.lean", stem)), cert_src).unwrap();
    println!(
        "Emitted sharded BandV2 proof {} ({} states, depth={}, {} shards, sub_d={}) -> {}/",
        thm_name, n, depth, num_shards, sub_d, sub_dir.display()
    );
}

pub fn run_band_export_v2(which: &str, exports_dir: &str) {
    let dir = std::path::Path::new(exports_dir);
    // (w, k, t, open_col, fr1, use_bi, budget, shard_bits, max_sub_d, stem, thm)
    let mut specs: Vec<(u32, u32, u32, Option<u32>, bool, bool, u64, u32, u32, &str, &str)> = Vec::new();
    if which == "4even" || which == "all" {
        specs.push((4, 4, 0, Some(0), true, true, 2_000_000, 1, 4, "Band4x4m0First", "not_secondWins_4_even_band"));
    }
    if which == "5" || which == "56" || which == "all" {
        specs.push((5, 3, 0, Some(0), false, true, 2_000_000, 1, 4, "Band5x3m0First", "not_secondWins_5_odd_band"));
    }
    if which == "6" || which == "56" || which == "all" {
        specs.push((6, 3, 0, Some(2), false, true, 4_000_000, 3, 4, "Band6x3m0First", "not_secondWins_6_odd_band"));
    }
    if which == "7" || which == "all" {
        specs.push((7, 3, 0, Some(3), true, true, 15_000_000, 5, 4, "Band7x3m0First", "not_secondWins_7_odd_band"));
    }
    for (w, k, t, oc, fr1, use_bi, budget, shard_bits, max_sub_d, stem, thm) in specs {
        let t0 = Instant::now();
        let mut solver = BandDfpnSolver::new(w, k, t, false, true, fr1, budget)
            .with_bi(use_bi)
            .with_lean_v2_mode();
        let (pn, dn) = match oc {
            Some(c) => solver.solve_first(c),
            None => solver.solve_second(),
        };
        assert_eq!(pn, 0, "Failed to prove {} (pn={}, dn={}, nodes={})", stem, pn, dn, solver.nodes);
        let tbl = solver.extract_lean_v2_table(oc);
        verify_lean_v2_table(w, k, t, false, oc, &tbl)
            .unwrap_or_else(|e| panic!("BandV2 Rust self-check failed for {}: {}", stem, e));
        let mut n_ps = 0usize;
        let mut n_tqa = 0usize;
        let mut n_bi0 = 0usize;
        let mut n_bip = 0usize;
        let mut n_br = 0usize;
        for st in &tbl {
            match &st.leaf {
                BandLeaf2Out::PSureWin => n_ps += 1,
                BandLeaf2Out::TopQuietAll => n_tqa += 1,
                BandLeaf2Out::BaseInverse(ps) if ps.is_empty() => n_bi0 += 1,
                BandLeaf2Out::BaseInverse(_) => n_bip += 1,
                BandLeaf2Out::Branch => n_br += 1,
            }
        }
        println!(
            "[VERIFIED IN RUST BandV2] {} (open={:?}): {} states (branch={} pSure={} tqa={} tce={} bi={}) in {:.2}s (nodes={})",
            stem, oc, tbl.len(), n_br, n_ps, n_tqa, n_bi0, n_bip, t0.elapsed().as_secs_f64(), solver.nodes
        );
        emit_band_v2_sharded(dir, stem, thm, w, k, t, false, oc, shard_bits, max_sub_d, &tbl);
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

// ============================================================================
// Exhaustive Concrete-Board Replay Soundness Verifier for +EvenFree +FR=1
// ============================================================================

#[derive(Default)]
pub struct ReplayStats {
    pub concrete_nodes: u64,
    pub tce_nodes: u64,
    pub even_free_used: u64,
    pub mid_loose_deferred: u64,
    pub mid_loose_taken: u64,
    pub def_wins: u64,
}

fn canon_with_flip(w: u32, h_lo: u32, t: u32, key: &BandKey2, mir: bool) -> (BandKey2, bool) {
    let m = mirror_key(w, h_lo, t, key);
    if &m < key {
        (m, !mir)
    } else {
        (key.clone(), mir)
    }
}

fn verify_tce_concrete(
    w: u32,
    h: u32,
    require_win: bool,
    mine: u128,
    opp: u128,
    heights: [u8; MAX_BAND_W],
    seen: &mut std::collections::HashSet<(u128, u128), std::hash::BuildHasherDefault<FxHasher>>,
    stats: &mut ReplayStats,
) -> Result<(), String> {
    if !seen.insert((mine, opp)) {
        return Ok(());
    }
    stats.tce_nodes += 1;
    let mut any_move = false;
    for c in 0..w {
        let ci = c as usize;
        let hc = heights[ci] as u32;
        if hc >= h {
            continue;
        }
        any_move = true;
        let opp1 = opp | (1u128 << bit(h, c, hc));
        if four(h, opp1) {
            return Err(format!("SOUNDNESS BUG in TopClaimEven: opp wins at col {} row {}!", c, hc));
        }
        if hc + 1 >= h {
            return Err(format!("SOUNDNESS BUG in TopClaimEven: odd height at col {} ({}/{})!", c, hc, h));
        }
        let mine2 = mine | (1u128 << bit(h, c, hc + 1));
        if four(h, mine2) {
            stats.def_wins += 1;
            continue;
        }
        let mut h2 = heights;
        h2[ci] += 2;
        verify_tce_concrete(w, h, require_win, mine2, opp1, h2, seen, stats)?;
    }
    if !any_move && require_win {
        return Err("SOUNDNESS BUG in TopClaimEvenMu: board filled without Defender winning!".into());
    }
    Ok(())
}

/// Exhaustive concrete-board adversary replay for generalized `BandBaseInverse` (both `nu` and `mu`):
/// pairs any even number of odd-remaining columns (`Low(odd)`, `Top(odd)`, `MidOdd`, `MidEvenShifted`)
/// using the exact `mate` matching certified by `band_base_inverse_mate`, firing at `trig_h[c]`
/// (`init_h[c]` for `Low`/`Top`, `k + 2*m - 1` for `MidOdd`/`MidEvenShifted`), and plays `ClaimEven` elsewhere!
fn verify_band_bi_concrete(
    w: u32,
    h: u32,
    require_win: bool,
    mine: u128,
    opp: u128,
    heights: [u8; MAX_BAND_W],
    mate: [u8; MAX_BAND_W],
    trig_h: [u8; MAX_BAND_W],
    active_mask: u8,
    seen: &mut std::collections::HashSet<(u128, u128, u8), std::hash::BuildHasherDefault<FxHasher>>,
    stats: &mut ReplayStats,
) -> Result<(), String> {
    if !seen.insert((mine, opp, active_mask)) {
        return Ok(());
    }
    stats.tce_nodes += 1;
    let mut any_move = false;
    for c in 0..w {
        let ci = c as usize;
        let hc = heights[ci] as u32;
        if hc >= h {
            continue;
        }
        any_move = true;
        let opp1 = opp | (1u128 << bit(h, c, hc));
        if four(h, opp1) {
            return Err(format!("SOUNDNESS BUG in BandBaseInverse: opp wins at col {} row {}!", c, hc));
        }
        let mut h1 = heights;
        h1[ci] += 1;
        let m = mate[ci] as usize;
        let (dc, next_active) = if ((active_mask >> ci) & 1) != 0 && hc == trig_h[ci] as u32 {
            (m, active_mask & !((1u8 << ci) | (1u8 << m)))
        } else {
            (ci, active_mask)
        };
        let hdc = h1[dc] as u32;
        if hdc >= h {
            return Err(format!(
                "SOUNDNESS BUG in BandBaseInverse: reply col {} full ({}/{}, opp col {} row {}, active={:#x})!",
                dc, hdc, h, c, hc, active_mask
            ));
        }
        let mine2 = mine | (1u128 << bit(h, dc as u32, hdc));
        if four(h, mine2) {
            stats.def_wins += 1;
            continue;
        }
        h1[dc] += 1;
        verify_band_bi_concrete(w, h, require_win, mine2, opp1, h1, mate, trig_h, next_active, seen, stats)?;
    }
    if !any_move && require_win {
        return Err("SOUNDNESS BUG in BandBaseInverseMu: board filled without Defender winning!".into());
    }
    Ok(())
}

/// Exhaustive concrete-board adversary replay for `TopQuietAll`:
/// whenever Opponent plays `(c, hc)`, Defender answers `(c, hc + 1)` if `hc + 1 < h`,
/// else plays the first remaining non-full column (or draws if the board is full).
fn verify_tqa_concrete(
    w: u32,
    h: u32,
    mine: u128,
    opp: u128,
    heights: [u8; MAX_BAND_W],
    seen: &mut std::collections::HashSet<(u128, u128), std::hash::BuildHasherDefault<FxHasher>>,
    stats: &mut ReplayStats,
) -> Result<(), String> {
    if !seen.insert((mine, opp)) {
        return Ok(());
    }
    stats.tce_nodes += 1;
    for c in 0..w {
        let ci = c as usize;
        let hc = heights[ci] as u32;
        if hc >= h {
            continue;
        }
        let opp1 = opp | (1u128 << bit(h, c, hc));
        if four(h, opp1) {
            return Err(format!("SOUNDNESS BUG in TopQuietAll: opp wins at col {} row {}!", c, hc));
        }
        let mut h2 = heights;
        h2[ci] += 1;
        let d_col = if hc + 1 < h {
            Some(c)
        } else {
            (0..w).find(|&c2| (h2[c2 as usize] as u32) < h)
        };
        let Some(dc) = d_col else {
            // Board full after Opponent's non-winning move -> Draw!
            continue;
        };
        let hdc = h2[dc as usize] as u32;
        let mine2 = mine | (1u128 << bit(h, dc, hdc));
        if four(h, mine2) {
            stats.def_wins += 1;
            continue;
        }
        h2[dc as usize] += 1;
        verify_tqa_concrete(w, h, mine2, opp1, h2, seen, stats)?;
    }
    Ok(())
}

/// Picks a proved defender reply `(d_sym, next_key)` for `AfterOppKey`, optionally preferring
/// `EvenFree` / `FR=1` branches when `prefer_advanced = true` so those rules are actively stress-tested!
fn pick_proved_band2_reply(
    solver: &BandDfpnSolver,
    st: &AfterOppKey,
    heights: &[u8; MAX_BAND_W],
    mir: bool,
    k: u32,
    m: u32,
    prefer_advanced: bool,
) -> Result<Option<(u32, BandKey2, bool, bool)>, String> {
    // (d_sym, next_key, is_even_free, is_mid_loose_deferred)
    let w = solver.w;
    let h_lo = solver.h_lo;
    let t = solver.t;

    // 1. Immediate win in Low, Top, MidLoose (`row K`), MidEven/MidOdd (`INNER`) using exact `p_sure_basic`
    let (plo, ptop, even_cols, odd_cols) = if solver.allow_even_free {
        solver.p_sure_basic(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols)
    } else {
        (st.mine_lo, st.mine_top, 0u16, 0u16)
    };
    for d in 0..w {
        let di = d as usize;
        match st.cols[di] {
            ColBand2::Low(r) if (r as u32) < k => {
                if four(h_lo, plo | (1u128 << bit(h_lo, d, r as u32))) {
                    return Ok(Some((d, BandKey2 {
                        mine_lo: st.mine_lo | (1u128 << bit(h_lo, d, r as u32)),
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: st.loose,
                        cols: st.cols,
                    }, false, false)));
                }
            }
            ColBand2::Top(tt) if (tt as u32) < t => {
                if four(t + 3, ptop | (1u128 << bit(t + 3, d, 3 + tt as u32))) {
                    return Ok(Some((d, BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top | (1u128 << bit(t + 3, d, 3 + tt as u32)),
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: st.loose,
                        cols: st.cols,
                    }, false, false)));
                }
            }
            ColBand2::MidLoose if solver.allow_even_free => {
                if four(h_lo, plo | (1u128 << bit(h_lo, d, k))) {
                    return Ok(Some((d, BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: st.loose,
                        cols: st.cols,
                    }, false, false)));
                }
            }
            ColBand2::MidEven if solver.allow_even_free => {
                if hit(1, (even_cols | (1u16 << d)) as u128) {
                    return Ok(Some((d, BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: st.loose,
                        cols: st.cols,
                    }, false, false)));
                }
            }
            ColBand2::MidOdd if solver.allow_even_free => {
                if hit(1, (odd_cols | (1u16 << d)) as u128) {
                    return Ok(Some((d, BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: st.loose,
                        cols: st.cols,
                    }, false, false)));
                }
            }
            _ => {}
        }
    }
    if !solver.win && solver.all_full(&st.cols) {
        return Ok(None); // draw end
    }

    let mut all_loose_cols = st.loose;
    let mut had_new_loose = false;
    for c in 0..w {
        if st.cols[c as usize] == ColBand2::MidLoose {
            if ((st.loose >> c) & 1) == 0 {
                had_new_loose = true;
            }
            all_loose_cols |= 1u16 << c;
        }
    }

    let mut cands: Vec<(u8, u32, BandKey2, bool, bool)> = Vec::new();
    for &d in &solver.center_order[..w as usize] {
        let di = d as usize;
        let dc = if mir { (w - 1 - d) as usize } else { di };
        let h_dc = heights[dc] as u32;
        match st.cols[di] {
            ColBand2::Low(r) if (r as u32) < k => {
                let ml = st.mine_lo | (1u128 << bit(h_lo, d, r as u32));
                let mut cols2 = st.cols;
                cols2[di] = if (r as u32) + 1 < k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                let k1 = BandKey2 {
                    mine_lo: ml,
                    opp_lo: st.opp_lo,
                    mine_top: st.mine_top,
                    opp_top: st.opp_top,
                    shifted: st.shifted,
                    loose: all_loose_cols,
                    cols: cols2,
                };
                if solver.lookup_and(&k1).1 == 0 {
                    let prio = if prefer_advanced && had_new_loose { 1 } else { 2 };
                    cands.push((prio, d, k1, false, had_new_loose));
                }
            }
            ColBand2::Top(tt) if (tt as u32) < t => {
                let mt = st.mine_top | (1u128 << bit(t + 3, d, 3 + tt as u32));
                let mut cols2 = st.cols;
                cols2[di] = ColBand2::Top(tt + 1);
                let k1 = BandKey2 {
                    mine_lo: st.mine_lo,
                    opp_lo: st.opp_lo,
                    mine_top: mt,
                    opp_top: st.opp_top,
                    shifted: st.shifted,
                    loose: all_loose_cols,
                    cols: cols2,
                };
                if solver.lookup_and(&k1).1 == 0 {
                    let prio = if prefer_advanced && had_new_loose { 1 } else { 2 };
                    cands.push((prio, d, k1, false, had_new_loose));
                }
            }
            ColBand2::MidLoose => {
                let mut cols2 = st.cols;
                cols2[di] = ColBand2::MidOdd;
                let loose2 = all_loose_cols & !(1u16 << d);
                let k1 = BandKey2 {
                    mine_lo: st.mine_lo,
                    opp_lo: st.opp_lo,
                    mine_top: st.mine_top,
                    opp_top: st.opp_top,
                    shifted: st.shifted,
                    loose: loose2,
                    cols: cols2,
                };
                if solver.lookup_and(&k1).1 == 0 {
                    let prio = if prefer_advanced { 3 } else { 2 };
                    cands.push((prio, d, k1, false, false));
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                let mut cols_stay = st.cols;
                cols_stay[di] = ColBand2::MidUsed;
                let mut cols_exit = st.cols;
                cols_exit[di] = ColBand2::Top(0);
                let sh2 = if solver.allow_even_free { st.shifted | (1u16 << d) } else { st.shifted };
                let k_stay = BandKey2 {
                    mine_lo: st.mine_lo,
                    opp_lo: st.opp_lo,
                    mine_top: st.mine_top,
                    opp_top: st.opp_top,
                    shifted: sh2,
                    loose: all_loose_cols,
                    cols: cols_stay,
                };
                let k_exit = BandKey2 {
                    mine_lo: st.mine_lo,
                    opp_lo: st.opp_lo,
                    mine_top: st.mine_top,
                    opp_top: st.opp_top,
                    shifted: sh2,
                    loose: all_loose_cols,
                    cols: cols_exit,
                };
                if solver.lookup_and(&k_stay).1 == 0 && solver.lookup_and(&k_exit).1 == 0 {
                    let chosen = if h_dc + 1 < k + 2 * m { k_stay } else { k_exit };
                    let prio = if prefer_advanced && had_new_loose { 1 } else { 2 };
                    cands.push((prio, d, chosen, false, had_new_loose));
                }
            }
            ColBand2::MidEven if solver.allow_even_free => {
                let mut cols2 = st.cols;
                cols2[di] = ColBand2::MidEvenShifted;
                let k1 = BandKey2 {
                    mine_lo: st.mine_lo,
                    opp_lo: st.opp_lo,
                    mine_top: st.mine_top,
                    opp_top: st.opp_top,
                    shifted: st.shifted | (1u16 << d),
                    loose: all_loose_cols,
                    cols: cols2,
                };
                if solver.lookup_and(&k1).1 == 0 {
                    let prio = if prefer_advanced { 0 } else { 4 };
                    cands.push((prio, d, k1, true, had_new_loose));
                }
            }
            _ => {}
        }
    }
    cands.sort_by_key(|c| c.0);
    if let Some((_, d, nk, is_ef, is_ml)) = cands.into_iter().next() {
        Ok(Some((d, nk, is_ef, is_ml)))
    } else {
        Err("SOUNDNESS BUG: no proved defender reply found during concrete replay!".to_string())
    }
}

pub fn verify_band2_concrete(
    solver: &BandDfpnSolver,
    m: u32,
    prefer_advanced: bool,
) -> Result<ReplayStats, String> {
    verify_band2_concrete_opt(solver, None, m, prefer_advanced)
}

pub fn verify_band2_concrete_first(
    solver: &BandDfpnSolver,
    open_col: u32,
    m: u32,
    prefer_advanced: bool,
) -> Result<ReplayStats, String> {
    verify_band2_concrete_opt(solver, Some(open_col), m, prefer_advanced)
}

fn verify_band2_concrete_opt(
    solver: &BandDfpnSolver,
    open_col: Option<u32>,
    m: u32,
    prefer_advanced: bool,
) -> Result<ReplayStats, String> {
    let w = solver.w;
    let k = solver.k;
    let t = solver.t;
    let h = k + 2 * m + t;
    assert!(w * (h + 1) <= 128, "concrete board exceeds u128 ({}x{})", w, h);

    let mut cols = [ColBand2::Top(0); MAX_BAND_W];
    for c in 0..w as usize {
        cols[c] = ColBand2::Low(0);
    }
    let mut init_mine_lo = 0u128;
    let mut init_mine_c = 0u128;
    let mut init_h = [0u8; MAX_BAND_W];
    if let Some(oc) = open_col {
        cols[oc as usize] = ColBand2::Low(1);
        init_mine_lo = 1u128 << bit(solver.h_lo, oc, 0);
        init_mine_c = 1u128 << bit(h, oc, 0);
        init_h[oc as usize] = 1;
    }
    let root = BandKey2 {
        mine_lo: init_mine_lo,
        opp_lo: 0,
        mine_top: 0,
        opp_top: 0,
        shifted: 0,
        loose: 0,
        cols,
    };
    let (ck0, mir0) = canon_with_flip(w, solver.h_lo, t, &root, false);

    let mut seen: std::collections::HashSet<(u128, u128), std::hash::BuildHasherDefault<FxHasher>> =
        Default::default();
    let mut stats = ReplayStats::default();

    fn dfs(
        solver: &BandDfpnSolver,
        m: u32,
        h: u32,
        prefer_advanced: bool,
        mine: u128,
        opp: u128,
        heights: [u8; MAX_BAND_W],
        ck: BandKey2,
        mir: bool,
        seen: &mut std::collections::HashSet<(u128, u128), std::hash::BuildHasherDefault<FxHasher>>,
        stats: &mut ReplayStats,
    ) -> Result<(), String> {
        let w = solver.w;
        let k = solver.k;
        let t = solver.t;
        let h_lo = solver.h_lo;
        if four(h, opp) {
            return Err("SOUNDNESS BUG: opp already has 4 at AND node!".into());
        }
        if !seen.insert((mine, opp)) {
            return Ok(());
        }
        stats.concrete_nodes += 1;

        // Verify column height invariants!
        for c in 0..w {
            let sc = if mir { (w - 1 - c) as usize } else { c as usize };
            let hc = heights[c as usize] as u32;
            match ck.cols[sc] {
                ColBand2::Low(r) => {
                    if hc != r as u32 {
                        return Err(format!("INVARIANT BUG: col {} Low({}) vs h={}", c, r, hc));
                    }
                }
                ColBand2::MidLoose => {
                    if hc != k {
                        return Err(format!("INVARIANT BUG: col {} MidLoose vs h={}", c, hc));
                    }
                }
                ColBand2::MidEven => {
                    if hc < k || hc >= k + 2 * m || (hc - k) % 2 != 0 {
                        return Err(format!("INVARIANT BUG: col {} MidEven vs h={}", c, hc));
                    }
                }
                ColBand2::MidEvenShifted | ColBand2::MidOdd => {
                    if hc <= k || hc >= k + 2 * m || (hc - k) % 2 != 1 {
                        return Err(format!("INVARIANT BUG: col {} MidOdd/Shifted vs h={}", c, hc));
                    }
                }
                ColBand2::MidUsed => {
                    if hc < k + 2 || hc >= k + 2 * m || (hc - k) % 2 != 0 {
                        return Err(format!("INVARIANT BUG: col {} MidUsed vs h={}", c, hc));
                    }
                }
                ColBand2::Top(tt) => {
                    if hc != k + 2 * m + tt as u32 {
                        return Err(format!("INVARIANT BUG: col {} Top({}) vs h={}", c, tt, hc));
                    }
                }
            }
        }

        if !solver.win && solver.fast_top_claim_even_nu(&ck) {
            return verify_tce_concrete(w, h, false, mine, opp, heights, seen, stats);
        }
        if solver.win && solver.fast_top_claim_even_mu(&ck) {
            return verify_tce_concrete(w, h, true, mine, opp, heights, seen, stats);
        }
        if let Some(mate_sym) = solver.fast_band_base_inverse_mate(&ck) {
            let mut mate = [255u8; MAX_BAND_W];
            let mut trig_h = [255u8; MAX_BAND_W];
            let mut active_mask = 0u8;
            for c in 0..w as usize {
                let sc = if mir { (w as usize) - 1 - c } else { c };
                let ms = mate_sym[sc];
                if ms < w as u8 {
                    let mc = if mir { (w as usize) - 1 - ms as usize } else { ms as usize };
                    mate[c] = mc as u8;
                    active_mask |= 1u8 << c;
                    trig_h[c] = match ck.cols[sc] {
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => (k + 2 * m - 1) as u8,
                        _ => heights[c],
                    };
                }
            }
            let mut bi_seen: std::collections::HashSet<(u128, u128, u8), std::hash::BuildHasherDefault<FxHasher>> =
                Default::default();
            return verify_band_bi_concrete(
                w,
                h,
                solver.win,
                mine,
                opp,
                heights,
                mate,
                trig_h,
                active_mask,
                &mut bi_seen,
                stats,
            );
        }
        if !solver.win && solver.fast_top_quiet_all_nu(&ck) {
            return verify_tqa_concrete(w, h, mine, opp, heights, seen, stats);
        }

        for c in 0..w {
            let ci = c as usize;
            let hc = heights[ci] as u32;
            if hc >= h {
                continue;
            }
            let opp1 = opp | (1u128 << bit(h, c, hc));
            if four(h, opp1) {
                return Err(format!(
                    "SOUNDNESS BUG: Opponent formed 4-in-a-row on concrete {}x{} board at col {} row {} (mode={:?}, shifted={:#x}, loose={:#x})!",
                    w, h, c, hc, ck.cols[if mir { (w - 1 - c) as usize } else { ci }], ck.shifted, ck.loose
                ));
            }
            let mut h1 = heights;
            h1[ci] += 1;
            let sc = if mir { (w - 1 - c) as usize } else { ci };
            let sc_u32 = sc as u32;

            match ck.cols[sc] {
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mine2 = mine | (1u128 << bit(h, c, hc + 1));
                    if four(h, mine2) {
                        stats.def_wins += 1;
                        continue;
                    }
                    let mut h2 = h1;
                    h2[ci] += 1;
                    let (ck2, mir2) = if hc + 2 < k + 2 * m {
                        (ck.clone(), mir)
                    } else {
                        let mut cols1 = ck.cols;
                        cols1[sc] = ColBand2::Top(0);
                        let nk = BandKey2 { cols: cols1, ..ck.clone() };
                        canon_with_flip(w, h_lo, t, &nk, mir)
                    };
                    dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                }
                ColBand2::MidLoose => {
                    stats.mid_loose_taken += 1;
                    let mine2 = mine | (1u128 << bit(h, c, hc + 1));
                    if four(h, mine2) {
                        stats.def_wins += 1;
                        continue;
                    }
                    let mut h2 = h1;
                    h2[ci] += 1;
                    let mut cols1 = ck.cols;
                    cols1[sc] = ColBand2::MidUsed;
                    let nk = BandKey2 { cols: cols1, ..ck.clone() };
                    let (ck2, mir2) = canon_with_flip(w, h_lo, t, &nk, mir);
                    dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    if hc + 1 < k + 2 * m {
                        let mine2 = mine | (1u128 << bit(h, c, hc + 1));
                        if four(h, mine2) {
                            stats.def_wins += 1;
                            continue;
                        }
                        let mut h2 = h1;
                        h2[ci] += 1;
                        dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck.clone(), mir, seen, stats)?;
                    } else {
                        let mut cols1 = ck.cols;
                        cols1[sc] = ColBand2::Top(0);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ck.opp_lo,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: ck.shifted,
                            loose: ck.loose,
                            cols: cols1,
                        };
                        if let Some((d_sym, nk, is_ef, is_ml)) =
                            pick_proved_band2_reply(solver, &st, &h1, mir, k, m, prefer_advanced)?
                        {
                            if is_ef { stats.even_free_used += 1; }
                            if is_ml { stats.mid_loose_deferred += 1; }
                            let d = if mir { w - 1 - d_sym } else { d_sym };
                            let di = d as usize;
                            let hd = h1[di] as u32;
                            if hd >= h {
                                return Err(format!("SOUNDNESS BUG: illegal defender reply col {}", d));
                            }
                            let mine2 = mine | (1u128 << bit(h, d, hd));
                            if four(h, mine2) {
                                stats.def_wins += 1;
                                continue;
                            }
                            let mut h2 = h1;
                            h2[di] += 1;
                            let (ck2, mir2) = canon_with_flip(w, h_lo, t, &nk, mir);
                            dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                        }
                    }
                }
                ColBand2::Low(r) if (r as u32) + 1 == k => {
                    let ol = ck.opp_lo | (1u128 << bit(h_lo, sc_u32, r as u32));
                    if solver.allow_loose_fr {
                        let mut cols1 = ck.cols;
                        cols1[sc] = ColBand2::MidLoose;
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo,
                            opp_lo: ol,
                            mine_top: ck.mine_top,
                            opp_top: ck.opp_top,
                            shifted: ck.shifted,
                            loose: ck.loose,
                            cols: cols1,
                        };
                        if let Some((d_sym, nk, is_ef, is_ml)) =
                            pick_proved_band2_reply(solver, &st, &h1, mir, k, m, prefer_advanced)?
                        {
                            if is_ef { stats.even_free_used += 1; }
                            if is_ml { stats.mid_loose_deferred += 1; }
                            let d = if mir { w - 1 - d_sym } else { d_sym };
                            let di = d as usize;
                            let hd = h1[di] as u32;
                            if hd >= h {
                                return Err(format!("SOUNDNESS BUG: illegal defender reply col {}", d));
                            }
                            let mine2 = mine | (1u128 << bit(h, d, hd));
                            if four(h, mine2) {
                                stats.def_wins += 1;
                                continue;
                            }
                            let mut h2 = h1;
                            h2[di] += 1;
                            let (ck2, mir2) = canon_with_flip(w, h_lo, t, &nk, mir);
                            dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                        }
                    } else {
                        let mine2 = mine | (1u128 << bit(h, c, hc + 1));
                        if four(h, mine2) {
                            stats.def_wins += 1;
                            continue;
                        }
                        let mut h2 = h1;
                        h2[ci] += 1;
                        let mut cols1 = ck.cols;
                        cols1[sc] = ColBand2::MidOdd;
                        let nk = BandKey2 { opp_lo: ol, cols: cols1, ..ck.clone() };
                        let (ck2, mir2) = canon_with_flip(w, h_lo, t, &nk, mir);
                        dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                    }
                }
                ColBand2::Low(r) if (r as u32) + 1 < k => {
                    let ol = ck.opp_lo | (1u128 << bit(h_lo, sc_u32, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[sc] = ColBand2::Low(r + 1);
                    let st = AfterOppKey {
                        mine_lo: ck.mine_lo,
                        opp_lo: ol,
                        mine_top: ck.mine_top,
                        opp_top: ck.opp_top,
                        shifted: ck.shifted,
                        loose: ck.loose,
                        cols: cols1,
                    };
                    if let Some((d_sym, nk, is_ef, is_ml)) =
                        pick_proved_band2_reply(solver, &st, &h1, mir, k, m, prefer_advanced)?
                    {
                        if is_ef { stats.even_free_used += 1; }
                        if is_ml { stats.mid_loose_deferred += 1; }
                        let d = if mir { w - 1 - d_sym } else { d_sym };
                        let di = d as usize;
                        let hd = h1[di] as u32;
                        if hd >= h {
                            return Err(format!("SOUNDNESS BUG: illegal defender reply col {}", d));
                        }
                        let mine2 = mine | (1u128 << bit(h, d, hd));
                        if four(h, mine2) {
                            stats.def_wins += 1;
                            continue;
                        }
                        let mut h2 = h1;
                        h2[di] += 1;
                        let (ck2, mir2) = canon_with_flip(w, h_lo, t, &nk, mir);
                        dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                    }
                }
                ColBand2::Top(tt) if (tt as u32) < t => {
                    let ot = ck.opp_top | (1u128 << bit(t + 3, sc_u32, 3 + tt as u32));
                    let mut cols1 = ck.cols;
                    cols1[sc] = ColBand2::Top(tt + 1);
                    let st = AfterOppKey {
                        mine_lo: ck.mine_lo,
                        opp_lo: ck.opp_lo,
                        mine_top: ck.mine_top,
                        opp_top: ot,
                        shifted: ck.shifted,
                        loose: ck.loose,
                        cols: cols1,
                    };
                    if let Some((d_sym, nk, is_ef, is_ml)) =
                        pick_proved_band2_reply(solver, &st, &h1, mir, k, m, prefer_advanced)?
                    {
                        if is_ef { stats.even_free_used += 1; }
                        if is_ml { stats.mid_loose_deferred += 1; }
                        let d = if mir { w - 1 - d_sym } else { d_sym };
                        let di = d as usize;
                        let hd = h1[di] as u32;
                        if hd >= h {
                            return Err(format!("SOUNDNESS BUG: illegal defender reply col {}", d));
                        }
                        let mine2 = mine | (1u128 << bit(h, d, hd));
                        if four(h, mine2) {
                            stats.def_wins += 1;
                            continue;
                        }
                        let mut h2 = h1;
                        h2[di] += 1;
                        let (ck2, mir2) = canon_with_flip(w, h_lo, t, &nk, mir);
                        dfs(solver, m, h, prefer_advanced, mine2, opp1, h2, ck2, mir2, seen, stats)?;
                    }
                }
                _ => {}
            }
        }
        Ok(())
    }

    dfs(solver, m, h, prefer_advanced, init_mine_c, 0, init_h, ck0, mir0, &mut seen, &mut stats)?;
    Ok(stats)
}

pub fn run_band_verify_first() {
    println!("=== EXHAUSTIVE CONCRETE-BOARD SOUNDNESS VERIFIER (First-Player ~SecondWins: 4x7..7x7!) ===");
    let cases: &[(u32, u32, u32, u32, bool, u64, &[u32])] = &[
        // (w, k, t, open_col, fr1, budget, ms)
        (4, 3, 0, 1, true,  1_000_000, &[2, 3]),
        (5, 3, 0, 0, false, 2_000_000, &[2, 3]),
        (6, 3, 0, 2, false, 4_000_000, &[2]),
        (7, 3, 0, 3, true, 12_000_000, &[2]),
    ];
    for &(w, k, t, oc, fr1, budget, ms) in cases {
        let t0 = Instant::now();
        let mut s = BandDfpnSolver::new(w, k, t, false, true, fr1, budget);
        let (pn, dn) = s.solve_first(oc);
        assert_eq!(pn, 0, "{}x({}+2m+{}) open={} FR={} failed (pn={}, dn={})", w, k, t, oc, fr1, pn, dn);
        println!(
            "Solved {}x({}+2m+{}) open={} +EF FR={} (H_lo={}) in {:.2}s (nodes={}, and={})",
            w, k, t, oc, fr1 as u8, s.h_lo, t0.elapsed().as_secs_f64(), s.nodes, s.tt_and.len()
        );
        for &m in ms {
            for &prefer_adv in &[false, true] {
                let tv = Instant::now();
                let st = verify_band2_concrete_first(&s, oc, m, prefer_adv)
                    .unwrap_or_else(|e| panic!("{}x{} open={} (prefer_adv={}): {}", w, k + 2 * m + t, oc, prefer_adv, e));
                println!(
                    "  [PASS EXHAUSTIVE {}x{} open={} prefer_adv={:<5}] concrete={} tce={} evenFree={} midLooseDef={} midLooseTaken={} defWins={} ({:.2}s)",
                    w, k + 2 * m + t, oc, prefer_adv,
                    st.concrete_nodes, st.tce_nodes, st.even_free_used,
                    st.mid_loose_deferred, st.mid_loose_taken, st.def_wins,
                    tv.elapsed().as_secs_f64()
                );
            }
        }
    }
    println!("ALL FIRST-PLAYER EXHAUSTIVE CONCRETE-BOARD SOUNDNESS CHECKS PASSED!");
}

#[derive(Default, Debug)]
pub struct ExtractedV2Stats {
    pub internal_states: usize,
    pub leaf_psure: usize,
    pub leaf_full: usize,
    pub leaf_tce_top: usize,
    pub leaf_tce_low: usize,
    pub leaf_tqa_top: usize,
    pub leaf_tqa_low: usize,
    pub leaf_bi: usize,
    pub or_psure_wins: usize,
    pub used_even_free: usize,
    pub used_mid_loose_defer: usize,
    pub used_mid_loose_answer: usize,
}

pub fn run_band_v2_probe(which: &str) {
    println!("=== BAND V2 EXTRACTED STRATEGY DAG & RULE BREAKDOWN ({}) ===", which);
    let mut cases: Vec<(&str, u32, u32, u32, Option<u32>, bool, bool, bool, u64)> = Vec::new();
    if which == "56" || which == "all" {
        cases.push(("5x(3+2m+0) open=0 +EF FR=0 noBI", 5, 3, 0, Some(0), true, false, false, 2_000_000));
        cases.push(("5x(3+2m+0) open=0 +EF FR=0 +BI ", 5, 3, 0, Some(0), true, false, true,  2_000_000));
        cases.push(("6x(3+2m+0) open=2 +EF FR=0 noBI", 6, 3, 0, Some(2), true, false, false, 4_000_000));
        cases.push(("6x(3+2m+0) open=2 +EF FR=0 +BI ", 6, 3, 0, Some(2), true, false, true,  4_000_000));
    }
    if which == "7" || which == "all" {
        cases.push(("7x(3+2m+0) open=3 +EF FR=1 noBI", 7, 3, 0, Some(3), true, true, false, 15_000_000));
        cases.push(("7x(3+2m+0) open=3 +EF FR=1 +BI ", 7, 3, 0, Some(3), true, true, true,  15_000_000));
    }
    for (lbl, w, k, t, oc, ef, fr1, use_bi, budget) in cases {
        let t0 = Instant::now();
        let mut s = BandDfpnSolver::new(w, k, t, false, ef, fr1, budget).with_bi(use_bi);
        let (pn, dn) = match oc {
            Some(c) => s.solve_first(c),
            None => s.solve_second(),
        };
        let dt = t0.elapsed().as_secs_f64();
        if pn == 0 {
            let st = s.analyze_extracted_v2(oc);
            let total_states = st.internal_states
                + st.leaf_psure + st.leaf_full + st.leaf_tce_top + st.leaf_tce_low
                + st.leaf_tqa_top + st.leaf_tqa_low + st.leaf_bi;
            println!(
                "  {} | PROVED ({:.2}s, nodes={}, tt_and={}) -> internal={} total={} | leaves(psure={} full={} tceTop={} tceLow={} tqaTop={} tqaLow={} bi={}) | orPsure={} ef={} mlDef={} mlAns={}",
                lbl, dt, s.nodes, s.tt_and.len(), st.internal_states, total_states,
                st.leaf_psure, st.leaf_full, st.leaf_tce_top, st.leaf_tce_low,
                st.leaf_tqa_top, st.leaf_tqa_low, st.leaf_bi,
                st.or_psure_wins, st.used_even_free, st.used_mid_loose_defer, st.used_mid_loose_answer
            );
        } else {
            let tag = if dn == 0 { "DISPROVED" } else { "BUDGET" };
            println!(
                "  {} | {} ({:.2}s, nodes={}, pn={}, dn={})",
                lbl, tag, dt, s.nodes, pn, dn
            );
        }
    }
}

pub fn run_band_verify_fr1() {
    println!("=== EXHAUSTIVE CONCRETE-BOARD SOUNDNESS VERIFIER (+EvenFree +FR=1, H_lo=K+4) ===");
    let cases: &[(u32, u32, u32, &[u32])] = &[
        (4, 2, 2, &[2, 3]),
        (4, 3, 2, &[2, 3]),
        (5, 2, 2, &[2, 3]),
        (6, 2, 2, &[2]),
    ];
    for &(w, k, t, ms) in cases {
        let t0 = Instant::now();
        let mut s = BandDfpnSolver::new(w, k, t, false, true, true, 5_000_000);
        let (pn, dn) = s.solve_second();
        assert_eq!(pn, 0, "{}x({}+2m+{}) +EF +FR=1 failed (pn={}, dn={})", w, k, t, pn, dn);
        println!(
            "Solved {}x({}+2m+{}) +EF +FR=1 (H_lo={}) in {:.2}s (nodes={}, and={})",
            w, k, t, s.h_lo, t0.elapsed().as_secs_f64(), s.nodes, s.tt_and.len()
        );
        for &m in ms {
            for &prefer_adv in &[false, true] {
                let tv = Instant::now();
                let st = verify_band2_concrete(&s, m, prefer_adv)
                    .unwrap_or_else(|e| panic!("{}x{} (prefer_adv={}): {}", w, k + 2 * m + t, prefer_adv, e));
                println!(
                    "  [PASS EXHAUSTIVE {}x{} prefer_adv={:<5}] concrete={} tce={} evenFree={} midLooseDef={} midLooseTaken={} defWins={} ({:.2}s)",
                    w,
                    k + 2 * m + t,
                    prefer_adv,
                    st.concrete_nodes,
                    st.tce_nodes,
                    st.even_free_used,
                    st.mid_loose_deferred,
                    st.mid_loose_taken,
                    st.def_wins,
                    tv.elapsed().as_secs_f64()
                );
            }
        }
    }
    println!("ALL EXHAUSTIVE CONCRETE-BOARD SOUNDNESS CHECKS PASSED!");
}

// ============================================================================
// N-Core Root-Split + Shared 256-Shard Packed TT Cooperative BandDfpnSolver
// ============================================================================

const SHARDS: usize = 256;

/// 64-byte, 8-byte-aligned lossless key for `SharedBandTT` (supports all `w <= 12`, `k <= 15`, `lo` up to 128 bits).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct PackedBandKey {
    mine_lo: [u64; 2],
    opp_lo: [u64; 2],
    mine_top: u64,
    opp_top: u64,
    meta_cols: u64,
    meta_flags: u64,
}

impl PackedBandKey {
    #[inline]
    pub fn pack(k: &BandKey2) -> Self {
        debug_assert!((k.mine_top >> 64) == 0 && (k.opp_top >> 64) == 0);
        let mut meta_cols = 0u64;
        for c in 0..MAX_BAND_W {
            let code: u64 = match k.cols[c] {
                ColBand2::Low(r) => {
                    debug_assert!(r < 16);
                    r as u64
                }
                ColBand2::Top(tt) => {
                    debug_assert!(tt < 8);
                    16 + tt as u64
                }
                ColBand2::MidLoose => 24,
                ColBand2::MidEven => 25,
                ColBand2::MidEvenShifted => 26,
                ColBand2::MidOdd => 27,
                ColBand2::MidUsed => 28,
            };
            meta_cols |= code << (c * 5);
        }
        let meta_flags = (k.shifted as u64) | ((k.loose as u64) << 16);
        Self {
            mine_lo: [k.mine_lo as u64, (k.mine_lo >> 64) as u64],
            opp_lo: [k.opp_lo as u64, (k.opp_lo >> 64) as u64],
            mine_top: k.mine_top as u64,
            opp_top: k.opp_top as u64,
            meta_cols,
            meta_flags,
        }
    }
}

pub struct SharedBandTT {
    shards: Vec<std::sync::Mutex<FxHashMap<PackedBandKey, (u32, u32)>>>,
}

impl SharedBandTT {
    pub fn new() -> Self {
        let mut shards = Vec::with_capacity(SHARDS);
        for _ in 0..SHARDS {
            shards.push(std::sync::Mutex::new(FxHashMap::with_capacity_and_hasher(
                1 << 12,
                Default::default(),
            )));
        }
        Self { shards }
    }

    #[inline]
    fn shard_idx(key: &PackedBandKey) -> usize {
        use std::hash::{Hash, Hasher};
        let mut h = FxHasher::default();
        key.hash(&mut h);
        (h.finish() as usize) & (SHARDS - 1)
    }

    #[inline]
    pub fn get(&self, ck: &BandKey2) -> (u32, u32) {
        let pk = PackedBandKey::pack(ck);
        let idx = Self::shard_idx(&pk);
        let guard = self.shards[idx].lock().unwrap();
        *guard.get(&pk).unwrap_or(&(1, 1))
    }

    #[inline]
    pub fn insert(&self, ck: BandKey2, val: (u32, u32)) {
        let pk = PackedBandKey::pack(&ck);
        let idx = Self::shard_idx(&pk);
        let mut guard = self.shards[idx].lock().unwrap();
        // Sticky solved entries: never overwrite a proved/disproved entry with an unsolved bound
        if let Some(&old) = guard.get(&pk) {
            if (old.0 == 0 || old.1 == 0) && val.0 != 0 && val.1 != 0 {
                return;
            }
        }
        guard.insert(pk, val);
    }

    pub fn total_len(&self) -> usize {
        self.shards.iter().map(|s| s.lock().unwrap().len()).sum()
    }
}

struct SharedBandWorker<'a> {
    w: u32,
    k: u32,
    h_lo: u32,
    t: u32,
    win: bool,
    allow_even_free: bool,
    allow_loose_fr: bool,
    allow_tqa_low: bool,
    use_cross: bool,
    use_aftereven: bool,
    use_aftereven_ext: bool,
    use_claim_odd: bool,
    tid: usize,
    center_order: [u32; MAX_BAND_W],
    tt_and: &'a SharedBandTT,
    tt_or: FxHashMap<AfterOppKey, (u32, u32)>,
    total_nodes: &'a std::sync::atomic::AtomicU64,
    abort: Option<&'a std::sync::atomic::AtomicBool>,
    max_total_nodes: u64,
    local_nodes: u64,
}

impl<'a> SharedBandWorker<'a> {
    #[inline]
    fn bump_node(&mut self) -> bool {
        self.local_nodes += 1;
        if (self.local_nodes & 1023) == 0 {
            if self.abort.is_some_and(|a| a.load(std::sync::atomic::Ordering::Relaxed)) {
                return false;
            }
            let prev = self.total_nodes.fetch_add(1024, std::sync::atomic::Ordering::Relaxed);
            return prev + 1024 < self.max_total_nodes;
        }
        true
    }

    #[inline]
    fn over_budget(&self) -> bool {
        self.abort.is_some_and(|a| a.load(std::sync::atomic::Ordering::Relaxed))
            || self.total_nodes.load(std::sync::atomic::Ordering::Relaxed) >= self.max_total_nodes
    }

    #[inline]
    fn all_full(&self, cols: &[ColBand2; MAX_BAND_W]) -> bool {
        (0..self.w as usize).all(|c| cols[c] == ColBand2::Top(self.t as u8))
    }

    fn p_sure_basic(
        &self,
        mine_lo: u128,
        opp_lo: u128,
        mine_top: u128,
        shifted: u16,
        loose: u16,
        cols: &[ColBand2; MAX_BAND_W],
    ) -> (u128, u128, u16, u16) {
        let mut plo = mine_lo;
        let mut ptop = mine_top;
        let mut even_cols = 0u16;
        let mut odd_cols = 0u16;
        for c in 0..self.w {
            let ci = c as usize;
            let has_p_k1 = ((mine_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
            let has_q_k1 = ((opp_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
            let is_sh = ((shifted >> c) & 1) != 0;
            let is_lo = ((loose >> c) & 1) != 0;
            match cols[ci] {
                ColBand2::MidOdd | ColBand2::MidUsed if has_q_k1 && !is_lo => {
                    plo |= 1u128 << bit(self.h_lo, c, self.k);
                }
                ColBand2::MidUsed if has_q_k1 && is_lo => {
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                }
                ColBand2::Top(_) => {
                    if has_q_k1 && !is_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k);
                        if !is_sh {
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 2);
                            ptop |= 1u128 << bit(self.t + 3, c, 1);
                            even_cols |= 1u16 << c;
                        }
                    } else if (has_p_k1 && !is_sh) || (has_q_k1 && is_lo) {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                        if self.k + 3 < self.h_lo {
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                        }
                        ptop |= 1u128 << bit(self.t + 3, c, 0);
                        ptop |= 1u128 << bit(self.t + 3, c, 2);
                        odd_cols |= 1u16 << c;
                    }
                }
                _ => {}
            }
        }
        (plo, ptop, even_cols, odd_cols)
    }

    #[inline]
    fn is_quiet_lo(&self, mine_lo: u128, opp_lo: u128, shifted: u16, loose: u16) -> bool {
        if self.allow_even_free {
            quiet_lo2_exact(self.w, self.h_lo, self.k, mine_lo, opp_lo, shifted, loose)
        } else {
            quiet_lo2(self.w, self.h_lo, self.k, mine_lo, opp_lo, shifted, loose)
        }
    }

    #[inline]
    fn is_quiet_top(&self, mine_lo: u128, opp_lo: u128, opp_top: u128, shifted: u16, loose: u16) -> bool {
        if self.allow_even_free {
            quiet_top2_exact(self.w, self.h_lo, self.k, self.t, mine_lo, opp_lo, opp_top, shifted, loose)
        } else {
            quiet_top2(self.w, self.h_lo, self.k, self.t, mine_lo, opp_lo, opp_top, shifted)
        }
    }

    fn fast_top_claim_even_nu(&self, key: &BandKey2) -> bool {
        if self.win || (self.t & 1) != 0 {
            return false;
        }
        let mut mine_lo_all = key.mine_lo;
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut loose_all = key.loose;
        let mut touched_low = false;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) if self.allow_even_free => {
                    let ru = r as u32;
                    if ((self.k - ru) & 1) != 0 {
                        return false;
                    }
                    touched_low = true;
                    let mut rr = ru;
                    while rr < self.k {
                        opp_lo_all |= 1u128 << bit(self.h_lo, c, rr);
                        mine_lo_all |= 1u128 << bit(self.h_lo, c, rr + 1);
                        rr += 2;
                    }
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        tr += 2;
                    }
                }
                ColBand2::MidLoose if self.allow_even_free => {
                    loose_all |= 1u16 << c;
                    touched_low = true;
                    let mut r = 0u32;
                    while r < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                        r += 2;
                    }
                }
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
        if touched_low && !self.is_quiet_lo(mine_lo_all, opp_lo_all, key.shifted, loose_all) {
            return false;
        }
        self.is_quiet_top(mine_lo_all, opp_lo_all, opp_top_all, key.shifted, loose_all)
    }

    fn fast_top_claim_even_mu(&self, key: &BandKey2) -> bool {
        if !self.win || (self.t & 1) != 0 || !self.allow_even_free {
            return false;
        }
        let (mut plo, mut ptop, even_cols, mut odd_cols) = self.p_sure_basic(
            key.mine_lo,
            key.opp_lo,
            key.mine_top,
            key.shifted,
            key.loose,
            &key.cols,
        );
        let mut mine_lo_all = key.mine_lo;
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut loose_all = key.loose;
        let mut touched_low = false;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    if ((self.k - ru) & 1) != 0 {
                        return false;
                    }
                    touched_low = true;
                    let mut rr = ru;
                    while rr < self.k {
                        opp_lo_all |= 1u128 << bit(self.h_lo, c, rr);
                        let mb = 1u128 << bit(self.h_lo, c, rr + 1);
                        mine_lo_all |= mb;
                        plo |= mb;
                        rr += 2;
                    }
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                    if self.k + 3 < self.h_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                    }
                    ptop |= 1u128 << bit(self.t + 3, c, 0);
                    ptop |= 1u128 << bit(self.t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::MidLoose => {
                    loose_all |= 1u16 << c;
                    touched_low = true;
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                    if self.k + 3 < self.h_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                    }
                    ptop |= 1u128 << bit(self.t + 3, c, 0);
                    ptop |= 1u128 << bit(self.t + 3, c, 2);
                    odd_cols |= 1u16 << c;
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::MidEven => {
                    let has_p_k1 = ((key.mine_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
                    let is_sh = ((key.shifted >> c) & 1) != 0;
                    if has_p_k1 && !is_sh {
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                        if self.k + 3 < self.h_lo {
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                        }
                        ptop |= 1u128 << bit(self.t + 3, c, 0);
                        ptop |= 1u128 << bit(self.t + 3, c, 2);
                        odd_cols |= 1u16 << c;
                    } else {
                        ptop |= 1u128 << bit(self.t + 3, c, 2);
                    }
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::MidUsed => {
                    ptop |= 1u128 << bit(self.t + 3, c, 2);
                    let mut tr = 0u32;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    if ((self.t - ttu) & 1) != 0 {
                        return false;
                    }
                    let mut tr = ttu;
                    while tr < self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + tr);
                        ptop |= 1u128 << bit(self.t + 3, c, 3 + tr + 1);
                        tr += 2;
                    }
                }
                _ => return false,
            }
        }
        if touched_low && !self.is_quiet_lo(mine_lo_all, opp_lo_all, key.shifted, loose_all) {
            return false;
        }
        if !self.is_quiet_top(mine_lo_all, opp_lo_all, opp_top_all, key.shifted, loose_all) {
            return false;
        }
        four(self.h_lo, plo)
            || four(self.t + 3, ptop)
            || hit(1, even_cols as u128)
            || hit(1, odd_cols as u128)
    }

    fn fast_band_base_inverse_nu(&self, key: &BandKey2) -> bool {
        let ps = if self.win {
            self.p_sure_basic(key.mine_lo, key.opp_lo, key.mine_top, key.shifted, key.loose, &key.cols)
        } else {
            (0, 0, 0, 0)
        };
        band_base_inverse_mate(self.w, self.h_lo, self.k, self.t, self.win, self.allow_even_free, key, ps).is_some()
    }

    fn fast_top_quiet_all_nu(&self, key: &BandKey2) -> bool {
        if self.win {
            return false;
        }
        let mut opp_lo_all = key.opp_lo;
        let mut opp_top_all = key.opp_top;
        let mut mid_fill_lo = 0u128;
        let mut touched_low = false;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) => {
                    if !self.allow_even_free || !self.allow_tqa_low {
                        return false;
                    }
                    touched_low = true;
                    for rr in (r as u32)..self.k {
                        opp_lo_all |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for rr in self.k..self.h_lo {
                        mid_fill_lo |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for r in 0..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
                ColBand2::MidLoose => {
                    if !self.allow_even_free || !self.allow_tqa_low {
                        return false;
                    }
                    touched_low = true;
                    for rr in self.k..self.h_lo {
                        mid_fill_lo |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for r in 0..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
                ColBand2::MidEven | ColBand2::MidEvenShifted | ColBand2::MidOdd | ColBand2::MidUsed => {
                    for rr in self.k..self.h_lo {
                        mid_fill_lo |= 1u128 << bit(self.h_lo, c, rr);
                    }
                    for r in 0..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
                ColBand2::Top(tt) => {
                    for r in (tt as u32)..self.t {
                        opp_top_all |= 1u128 << bit(self.t + 3, c, 3 + r);
                    }
                }
            }
        }
        let shifted_all = (1u16 << self.w) - 1;
        if touched_low {
            if four(self.h_lo, opp_lo_all | mid_fill_lo) {
                return false;
            }
            quiet_top2(self.w, self.h_lo, self.k, self.t, key.mine_lo, opp_lo_all, opp_top_all, shifted_all)
        } else {
            quiet_lo2(self.w, self.h_lo, self.k, key.mine_lo, key.opp_lo, shifted_all, key.loose)
                && quiet_top2(self.w, self.h_lo, self.k, self.t, key.mine_lo, key.opp_lo, opp_top_all, shifted_all)
        }
    }

    #[inline]
    fn count_parity_cols(&self, cols: &[ColBand2; MAX_BAND_W]) -> (u32, u32) {
        let mut n_odd = 0u32;
        let mut n_even_cross = 0u32;
        for c in 0..self.w as usize {
            match cols[c] {
                ColBand2::Low(r) => {
                    let ru = r as u32;
                    let rem = self.k - ru;
                    if (rem & 1) != 0 {
                        n_odd += 1;
                    } else if rem >= 2 && (ru + 2 < self.k || self.h_lo >= self.k + 4) {
                        n_even_cross += 1;
                    }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    n_odd += 1;
                }
                ColBand2::Top(tt) => {
                    if ((self.t - tt as u32) & 1) != 0 {
                        n_odd += 1;
                    }
                }
                ColBand2::MidEven | ColBand2::MidUsed | ColBand2::MidLoose => {}
            }
        }
        (n_odd, n_even_cross)
    }

    #[inline]
    fn eval_and_terminal(&self, key: &BandKey2) -> Option<(u32, u32)> {
        if !self.is_quiet_lo(key.mine_lo, key.opp_lo, key.shifted, key.loose)
            || !self.is_quiet_top(key.mine_lo, key.opp_lo, key.opp_top, key.shifted, key.loose)
        {
            return Some((0, INF));
        }
        let p_sure_opt = if self.allow_even_free {
            let ps = self.p_sure_basic(key.mine_lo, key.opp_lo, key.mine_top, key.shifted, key.loose, &key.cols);
            if four(self.h_lo, ps.0) || four(self.t + 3, ps.1) {
                return Some((INF, 0));
            }
            Some(ps)
        } else {
            None
        };
        if self.all_full(&key.cols) {
            return Some(if self.win { (0, INF) } else { (INF, 0) });
        }
        // Lossless 1-ply opponent immediate-win check on playable Low(r) and Top(tt) squares.
        // Since p_sure_basic already ran above, if opponent can immediately complete a 4-in-a-row
        // on their turn, no Band strategy can save `key`, so reject it before leaf checks or TT insert.
        let mut playable_lo = 0u128;
        let mut playable_top = 0u128;
        for c in 0..self.w {
            match key.cols[c as usize] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    playable_lo |= 1u128 << bit(self.h_lo, c, r as u32);
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    playable_top |= 1u128 << bit(self.t + 3, c, 3 + tt as u32);
                }
                _ => {}
            }
        }
        if playable_lo != 0 && (winning_squares(self.h_lo, key.opp_lo) & playable_lo) != 0 {
            return Some((0, INF));
        }
        if playable_top != 0 && (winning_squares(self.t + 3, key.opp_top) & playable_top) != 0 {
            return Some((0, INF));
        }
        let (n_odd, n_even_cross) = self.count_parity_cols(&key.cols);
        let settled = if n_odd == 0 {
            self.fast_top_claim_even_nu(key) || self.fast_top_claim_even_mu(key)
        } else if (n_odd & 1) == 0 {
            self.fast_band_base_inverse_nu(key)
        } else {
            false
        };
        if settled
            || (self.use_claim_odd
                && self.allow_even_free
                && (self.t & 1) == 0
                && n_odd == 1
                && band_claim_odd_plan(self.w, self.h_lo, self.k, self.t, key, self.win, p_sure_opt).is_some())
            || (self.use_aftereven
                && self.allow_even_free
                && (self.t & 1) == 0
                && ((self.win && n_odd >= 2 && (n_odd & 1) == 0)
                    || (0..self.w as usize).any(|c| matches!(key.cols[c], ColBand2::Low(r) if (r as u32) + 1 < self.k)))
                && band_aftereven_plan(self.w, self.h_lo, self.k, self.t, key, self.win, true, p_sure_opt).is_some())
            || (self.use_aftereven_ext
                && self.allow_even_free
                && (self.t & 1) == 0
                && (self.t >= 2
                    || (n_odd & 1) == 0
                    || (0..self.w as usize).any(|c| matches!(key.cols[c], ColBand2::Low(_) | ColBand2::MidLoose | ColBand2::MidOdd)))
                && band_aftereven_plus_plan(self.w, self.h_lo, self.k, self.t, key, self.win, true, p_sure_opt).is_some())
            || (self.use_cross
                && !self.win
                && self.allow_even_free
                && (self.t & 1) == 0
                && (n_odd & 1) == 0
                && n_even_cross >= 2
                && band_cross2x2_plan(self.w, self.h_lo, self.k, self.t, key, 2).is_some())
            || self.fast_top_quiet_all_nu(key)
        {
            return Some((INF, 0));
        }
        None
    }

    #[inline]
    fn lookup_and(&self, key: &BandKey2) -> (u32, u32) {
        if let Some(v) = self.eval_and_terminal(key) {
            return v;
        }
        let ck = canon_key(self.w, self.h_lo, self.t, key);
        self.tt_and.get(&ck)
    }

    #[inline]
    fn eval_or_terminal(&self, st: &AfterOppKey) -> Option<(u32, u32)> {
        if !self.is_quiet_lo(st.mine_lo, st.opp_lo, st.shifted, st.loose)
            || !self.is_quiet_top(st.mine_lo, st.opp_lo, st.opp_top, st.shifted, st.loose)
        {
            return Some((INF, 0));
        }
        let (plo, ptop, even_cols, odd_cols) = if self.allow_even_free {
            self.p_sure_basic(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols)
        } else {
            (st.mine_lo, st.mine_top, 0u16, 0u16)
        };
        if self.allow_even_free && (four(self.h_lo, plo) || four(self.t + 3, ptop)) {
            return Some((0, INF));
        }
        for d in 0..self.w as usize {
            match st.cols[d] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    let ml = plo | (1u128 << bit(self.h_lo, d as u32, r as u32));
                    if four(self.h_lo, ml) {
                        return Some((0, INF));
                    }
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let mt = ptop | (1u128 << bit(self.t + 3, d as u32, 3 + tt as u32));
                    if four(self.t + 3, mt) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidLoose if self.allow_even_free => {
                    if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d as u32, self.k))) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidEven if self.allow_even_free => {
                    if hit(1, (even_cols | (1u16 << d)) as u128) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidOdd if self.allow_even_free => {
                    if hit(1, (odd_cols | (1u16 << d)) as u128) {
                        return Some((0, INF));
                    }
                }
                _ => {}
            }
        }
        if self.all_full(&st.cols) {
            return Some(if self.win { (INF, 0) } else { (0, INF) });
        }
        // Lossless double-threat pruning: if opponent has >= 2 distinct immediate winning columns
        // on playable Low(r)/Top(tt) squares, `p` can block at most one, so `st` is immediately
        // disproved (unless a MidOdd/MidEvenShifted exit could win immediately via p_sure_basic).
        let mut playable_lo = 0u128;
        let mut playable_top = 0u128;
        for c in 0..self.w {
            match st.cols[c as usize] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    playable_lo |= 1u128 << bit(self.h_lo, c, r as u32);
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    playable_top |= 1u128 << bit(self.t + 3, c, 3 + tt as u32);
                }
                _ => {}
            }
        }
        let threats_lo = if playable_lo != 0 { winning_squares(self.h_lo, st.opp_lo) & playable_lo } else { 0 };
        let threats_top = if playable_top != 0 { winning_squares(self.t + 3, st.opp_top) & playable_top } else { 0 };
        if threats_lo.count_ones() + threats_top.count_ones() >= 2 {
            let mut has_mid_psure = false;
            if self.allow_even_free {
                for c in 0..self.w {
                    if matches!(st.cols[c as usize], ColBand2::MidOdd | ColBand2::MidEvenShifted) {
                        if ((st.opp_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0 {
                            let is_lo = ((st.loose >> c) & 1) != 0;
                            let b = 1u128 << bit(self.h_lo, c, if is_lo { self.k + 1 } else { self.k });
                            if four(self.h_lo, plo | b) {
                                has_mid_psure = true;
                                break;
                            }
                        }
                    }
                }
            }
            if !has_mid_psure {
                return Some((INF, 0));
            }
        }
        None
    }

    #[inline]
    fn lookup_or(&self, st: &AfterOppKey) -> (u32, u32) {
        if let Some(v) = self.eval_or_terminal(st) {
            return v;
        }
        *self.tt_or.get(st).unwrap_or(&(1, 1))
    }

    fn gen_def_replies(&self, st: &AfterOppKey, out: &mut [(BandKey2, Option<BandKey2>); 2 * MAX_BAND_W]) -> usize {
        let mut n = 0usize;
        let mut all_loose_cols = st.loose;
        for c in 0..self.w {
            if st.cols[c as usize] == ColBand2::MidLoose {
                all_loose_cols |= 1u16 << c;
            }
        }
        let mut ef_buf: [Option<BandKey2>; MAX_BAND_W] = Default::default();
        let mut ef_n = 0usize;

        for idx in 0..self.w as usize {
            let d = self.center_order[(idx + self.tid) % (self.w as usize)];
            let di = d as usize;
            match st.cols[di] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
                    let mut cols2 = st.cols;
                    cols2[di] = if (r as u32) + 1 < self.k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                    out[n] = (BandKey2 {
                        mine_lo: ml,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: all_loose_cols,
                        cols: cols2,
                    }, None);
                    n += 1;
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::Top(tt + 1);
                    out[n] = (BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: mt,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: all_loose_cols,
                        cols: cols2,
                    }, None);
                    n += 1;
                }
                ColBand2::MidLoose => {
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidOdd;
                    let loose2 = all_loose_cols & !(1u16 << d);
                    out[n] = (BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted,
                        loose: loose2,
                        cols: cols2,
                    }, None);
                    n += 1;
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols_stay = st.cols;
                    cols_stay[di] = ColBand2::MidUsed;
                    let mut cols_exit = st.cols;
                    cols_exit[di] = ColBand2::Top(0);
                    let sh2 = if self.allow_even_free { st.shifted | (1u16 << d) } else { st.shifted };
                    out[n] = (
                        BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: sh2,
                            loose: all_loose_cols,
                            cols: cols_exit,
                        },
                        Some(BandKey2 {
                            mine_lo: st.mine_lo,
                            opp_lo: st.opp_lo,
                            mine_top: st.mine_top,
                            opp_top: st.opp_top,
                            shifted: sh2,
                            loose: all_loose_cols,
                            cols: cols_stay,
                        }),
                    );
                    n += 1;
                }
                ColBand2::MidEven if self.allow_even_free => {
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidEvenShifted;
                    ef_buf[ef_n] = Some(BandKey2 {
                        mine_lo: st.mine_lo,
                        opp_lo: st.opp_lo,
                        mine_top: st.mine_top,
                        opp_top: st.opp_top,
                        shifted: st.shifted | (1u16 << d),
                        loose: all_loose_cols,
                        cols: cols2,
                    });
                    ef_n += 1;
                }
                _ => {}
            }
        }
        for i in 0..ef_n {
            out[n] = (ef_buf[i].take().unwrap(), None);
            n += 1;
        }
        n
    }

    fn mid_or(&mut self, st: &AfterOppKey, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup_or(st);
        if p0 >= th_phi || d0 >= th_delta || !self.bump_node() {
            return;
        }
        let dummy = BandKey2 {
            mine_lo: 0, opp_lo: 0, mine_top: 0, opp_top: 0, shifted: 0, loose: 0,
            cols: [ColBand2::Top(0); MAX_BAND_W],
        };
        let mut raw_replies: [(BandKey2, Option<BandKey2>); 2 * MAX_BAND_W] = std::array::from_fn(|_| (dummy.clone(), None));
        let n_raw = self.gen_def_replies(st, &mut raw_replies);

        enum ActiveRep {
            None,
            Single(BandKey2),
            Pair(BandKey2, BandKey2),
        }
        let mut replies: [ActiveRep; 2 * MAX_BAND_W] = std::array::from_fn(|_| ActiveRep::None);
        let mut n_rep = 0usize;

        for i in 0..n_raw {
            let (ref k1, ref k2_opt) = raw_replies[i];
            let t1 = self.eval_and_terminal(k1);
            if t1 == Some((0, INF)) {
                continue; // dead reply
            }
            if let Some(ref k2) = k2_opt {
                let t2 = self.eval_and_terminal(k2);
                if t2 == Some((0, INF)) {
                    continue; // dead reply
                }
                match (t1, t2) {
                    (Some((INF, 0)), Some((INF, 0))) => {
                        self.mid_or_bounded_insert(st.clone(), (0, INF));
                        return;
                    }
                    (Some((INF, 0)), None) => {
                        let ck2 = canon_key(self.w, self.h_lo, self.t, k2);
                        if self.tt_and.get(&ck2).1 == 0 {
                            self.mid_or_bounded_insert(st.clone(), (0, INF));
                            return;
                        }
                        replies[n_rep] = ActiveRep::Single(ck2);
                        n_rep += 1;
                    }
                    (None, Some((INF, 0))) => {
                        let ck1 = canon_key(self.w, self.h_lo, self.t, k1);
                        if self.tt_and.get(&ck1).1 == 0 {
                            self.mid_or_bounded_insert(st.clone(), (0, INF));
                            return;
                        }
                        replies[n_rep] = ActiveRep::Single(ck1);
                        n_rep += 1;
                    }
                    (None, None) => {
                        let ck1 = canon_key(self.w, self.h_lo, self.t, k1);
                        let ck2 = canon_key(self.w, self.h_lo, self.t, k2);
                        if self.tt_and.get(&ck1).1 == 0 && self.tt_and.get(&ck2).1 == 0 {
                            self.mid_or_bounded_insert(st.clone(), (0, INF));
                            return;
                        }
                        replies[n_rep] = ActiveRep::Pair(ck1, ck2);
                        n_rep += 1;
                    }
                    _ => unreachable!(),
                }
            } else {
                if t1 == Some((INF, 0)) {
                    self.mid_or_bounded_insert(st.clone(), (0, INF));
                    return;
                }
                let ck1 = canon_key(self.w, self.h_lo, self.t, k1);
                if self.tt_and.get(&ck1).1 == 0 {
                    self.mid_or_bounded_insert(st.clone(), (0, INF));
                    return;
                }
                replies[n_rep] = ActiveRep::Single(ck1);
                n_rep += 1;
            }
        }

        if n_rep == 0 {
            self.mid_or_bounded_insert(st.clone(), (INF, 0));
            return;
        }

        loop {
            if self.over_budget() {
                return;
            }
            let mut min_pn = INF;
            let mut min2_pn = INF;
            let mut sum_dn: u64 = 0;
            let mut best_i = 0usize;
            let mut best_pn = INF;
            let mut best_dn = 0u32;
            let mut best_score = u64::MAX;
            let h_base = if self.tid > 0 {
                (st.mine_lo as u64 ^ (st.mine_lo >> 64) as u64 ^ st.opp_lo as u64 ^ (st.opp_lo >> 64) as u64)
                    .wrapping_mul(0x9e37_79b9_7f4a_7c15)
                    ^ (self.tid as u64).wrapping_mul(0xbf58_476d_1ce4_e5b9)
            } else {
                0
            };

            for i in 0..n_rep {
                let (cpn, cdn) = match &replies[i] {
                    ActiveRep::Single(ck1) => {
                        let (dn1, pn1) = self.tt_and.get(ck1);
                        (pn1, dn1)
                    }
                    ActiveRep::Pair(ck1, ck2) => {
                        let (dn1, pn1) = self.tt_and.get(ck1);
                        let (dn2, pn2) = self.tt_and.get(ck2);
                        ((pn1 as u64 + pn2 as u64).min(INF as u64) as u32, dn1.min(dn2))
                    }
                    ActiveRep::None => unreachable!(),
                };
                sum_dn = (sum_dn + cdn as u64).min(INF as u64);
                if cpn < min_pn {
                    min2_pn = min_pn;
                    min_pn = cpn;
                } else if cpn < min2_pn {
                    min2_pn = cpn;
                }
                let score = if self.tid == 0 || cpn == 0 || cpn >= th_phi {
                    cpn as u64
                } else {
                    let h = h_base ^ (i as u64).wrapping_mul(0x94d0_49bb_1331_11eb);
                    let jitter = match self.tid % 3 {
                        1 => (h & 3) * ((cpn as u64) >> 4),
                        2 => (h & 7) * ((cpn as u64) >> 4),
                        _ => (h & 3) * ((cpn as u64) >> 5),
                    };
                    (cpn as u64).saturating_add(jitter)
                };
                let eligible = cpn < th_phi;
                if (eligible && (best_pn >= th_phi || score < best_score))
                    || (!eligible && best_pn >= th_phi && cpn < best_pn)
                {
                    best_score = score;
                    best_i = i;
                    best_pn = cpn;
                    best_dn = cdn;
                }
            }

            let cur_phi = min_pn;
            let cur_delta = sum_dn as u32;
            self.mid_or_bounded_insert(st.clone(), (cur_phi, cur_delta));

            if cur_phi >= th_phi || cur_delta >= th_delta {
                return;
            }

            let c_th_dn = (th_delta as u64 + best_dn as u64 - sum_dn).min(INF as u64) as u32;
            let base_pn = min2_pn.max(best_pn);
            let step_pn = if (self.tid & 1) == 1 { (base_pn / 2).max(1) } else { (base_pn / 4).max(1) };
            let c_th_pn = th_phi.min(base_pn.saturating_add(step_pn)).max(best_pn.saturating_add(1)).min(th_phi);

            match &replies[best_i] {
                ActiveRep::Single(ck1) => {
                    let k1 = ck1.clone();
                    self.mid_and(&k1, c_th_dn, c_th_pn);
                }
                ActiveRep::Pair(ck1, ck2) => {
                    let (dn1, pn1) = self.tt_and.get(ck1);
                    let (dn2, pn2) = self.tt_and.get(ck2);
                    let pick_k1 = if pn1 == 0 {
                        false
                    } else if pn2 == 0 {
                        true
                    } else {
                        dn1 <= dn2
                    };
                    if pick_k1 {
                        let k1 = ck1.clone();
                        let sub_dn = c_th_dn.max(dn1.saturating_add(1)).min(INF);
                        let sub_pn = c_th_pn.saturating_sub(pn2).max(pn1.saturating_add(1)).min(INF);
                        self.mid_and(&k1, sub_dn, sub_pn);
                    } else {
                        let k2 = ck2.clone();
                        let sub_dn = c_th_dn.max(dn2.saturating_add(1)).min(INF);
                        let sub_pn = c_th_pn.saturating_sub(pn1).max(pn2.saturating_add(1)).min(INF);
                        self.mid_and(&k2, sub_dn, sub_pn);
                    }
                }
                ActiveRep::None => unreachable!(),
            }
        }
    }

    fn mid_and(&mut self, key: &BandKey2, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup_and(key);
        if p0 >= th_phi || d0 >= th_delta || !self.bump_node() {
            return;
        }
        let ck = canon_key(self.w, self.h_lo, self.t, key);
        enum OppBr {
            None,
            Or(AfterOppKey),
            And(BandKey2),
        }
        let mut branches: [OppBr; MAX_BAND_W] = std::array::from_fn(|_| OppBr::None);
        let mut n_br = 0usize;

        for idx in 0..self.w as usize {
            let c = ((idx + self.tid) % (self.w as usize)) as u32;
            let ci = c as usize;
            let cand = match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(tt + 1);
                    OppBr::Or(AfterOppKey {
                        mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ot,
                        shifted: ck.shifted, loose: ck.loose, cols: cols1,
                    })
                }
                ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Low(r + 1);
                    OppBr::Or(AfterOppKey {
                        mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                        shifted: ck.shifted, loose: ck.loose, cols: cols1,
                    })
                }
                ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    if self.allow_loose_fr {
                        cols1[ci] = ColBand2::MidLoose;
                        OppBr::Or(AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        })
                    } else {
                        cols1[ci] = ColBand2::MidOdd;
                        OppBr::And(BandKey2 {
                            mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        })
                    }
                }
                ColBand2::MidLoose => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::MidUsed;
                    OppBr::And(BandKey2 {
                        mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                        shifted: ck.shifted, loose: ck.loose, cols: cols1,
                    })
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    OppBr::And(BandKey2 {
                        mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                        shifted: ck.shifted, loose: ck.loose, cols: cols1,
                    })
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    OppBr::Or(AfterOppKey {
                        mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                        shifted: ck.shifted, loose: ck.loose, cols: cols1,
                    })
                }
                _ => OppBr::None,
            };

            match cand {
                OppBr::Or(st) => match self.eval_or_terminal(&st) {
                    Some((INF, 0)) => {
                        self.tt_and.insert(ck, (0, INF));
                        return;
                    }
                    Some((0, INF)) => {} // already proved
                    None => {
                        branches[n_br] = OppBr::Or(st);
                        n_br += 1;
                    }
                    _ => unreachable!(),
                },
                OppBr::And(k2) => match self.eval_and_terminal(&k2) {
                    Some((0, INF)) => {
                        self.tt_and.insert(ck, (0, INF));
                        return;
                    }
                    Some((INF, 0)) => {} // already proved
                    None => {
                        branches[n_br] = OppBr::And(canon_key(self.w, self.h_lo, self.t, &k2));
                        n_br += 1;
                    }
                    _ => unreachable!(),
                },
                OppBr::None => {}
            }
        }

        if n_br == 0 {
            self.tt_and.insert(ck, (INF, 0));
            return;
        }

        let h_base = if self.tid > 0 {
            (ck.mine_lo as u64 ^ (ck.mine_lo >> 64) as u64 ^ ck.opp_lo as u64 ^ (ck.opp_lo >> 64) as u64)
                .wrapping_mul(0x9e37_79b9_7f4a_7c15)
                ^ (self.tid as u64).wrapping_mul(0xbf58_476d_1ce4_e5b9)
        } else {
            0
        };

        loop {
            if self.over_budget() {
                return;
            }
            let mut min_dn = INF;
            let mut min2_dn = INF;
            let mut sum_pn: u64 = 0;
            let mut best_i = 0usize;
            let mut best_dn = INF;
            let mut best_pn = 0u32;
            let mut best_score = u64::MAX;

            for i in 0..n_br {
                let (cpn, cdn) = match &branches[i] {
                    OppBr::Or(st) => *self.tt_or.get(st).unwrap_or(&(1, 1)),
                    OppBr::And(ck2) => {
                        let (dn, pn) = self.tt_and.get(ck2);
                        (pn, dn)
                    }
                    OppBr::None => unreachable!(),
                };
                sum_pn = (sum_pn + cpn as u64).min(INF as u64);
                if cdn < min_dn {
                    min2_dn = min_dn;
                    min_dn = cdn;
                } else if cdn < min2_dn {
                    min2_dn = cdn;
                }
                let score = if self.tid == 0 || cdn == 0 || cdn >= th_phi {
                    cdn as u64
                } else {
                    let h = h_base ^ (i as u64).wrapping_mul(0x94d0_49bb_1331_11eb);
                    let jitter = match self.tid % 3 {
                        1 => (h & 3) * ((cdn as u64) >> 4),
                        2 => (h & 7) * ((cdn as u64) >> 4),
                        _ => (h & 3) * ((cdn as u64) >> 5),
                    };
                    (cdn as u64).saturating_add(jitter)
                };
                let eligible = cdn < th_phi;
                if (eligible && (best_dn >= th_phi || score < best_score))
                    || (!eligible && best_dn >= th_phi && cdn < best_dn)
                {
                    best_score = score;
                    best_i = i;
                    best_dn = cdn;
                    best_pn = cpn;
                }
            }

            let cur_phi = min_dn;
            let cur_delta = sum_pn as u32;
            self.tt_and.insert(ck.clone(), (cur_phi, cur_delta));

            if cur_phi >= th_phi || cur_delta >= th_delta {
                return;
            }

            let c_th_pn = (th_delta as u64 + best_pn as u64 - sum_pn).min(INF as u64) as u32;
            let base_dn = min2_dn.max(best_dn);
            let step_dn = if (self.tid & 1) == 1 { (base_dn / 2).max(1) } else { (base_dn / 4).max(1) };
            let c_th_dn = th_phi.min(base_dn.saturating_add(step_dn)).max(best_dn.saturating_add(1)).min(th_phi);

            match &branches[best_i] {
                OppBr::Or(st) => {
                    let st_c = st.clone();
                    self.mid_or(&st_c, c_th_pn, c_th_dn);
                }
                OppBr::And(ck2) => {
                    let k2_c = ck2.clone();
                    self.mid_and(&k2_c, c_th_dn, c_th_pn);
                }
                OppBr::None => unreachable!(),
            }
        }
    }
    fn mid_or_bounded_insert(&mut self, st: AfterOppKey, val: (u32, u32)) {
        if self.tt_or.len() >= 1_000_000 {
            self.tt_or.clear();
        }
        self.tt_or.insert(st, val);
    }

    /// Recompute exact `(pn, dn)` of an OR node directly from `tt_and` (immune to `tt_or` eviction).
    fn eval_or_from_tt(&self, st: &AfterOppKey) -> (u32, u32) {
        if let Some(v) = self.eval_or_terminal(st) {
            return v;
        }
        let dummy = BandKey2 {
            mine_lo: 0, opp_lo: 0, mine_top: 0, opp_top: 0, shifted: 0, loose: 0,
            cols: [ColBand2::Top(0); MAX_BAND_W],
        };
        let mut raw_replies: [(BandKey2, Option<BandKey2>); 2 * MAX_BAND_W] = std::array::from_fn(|_| (dummy.clone(), None));
        let n_raw = self.gen_def_replies(st, &mut raw_replies);
        let mut min_pn = INF;
        let mut sum_dn: u64 = 0;
        for i in 0..n_raw {
            let (ref k1, ref k2_opt) = raw_replies[i];
            let (dn1, pn1) = self.lookup_and(k1);
            let (cpn, cdn) = if let Some(ref k2) = k2_opt {
                let (dn2, pn2) = self.lookup_and(k2);
                ((pn1 as u64 + pn2 as u64).min(INF as u64) as u32, dn1.min(dn2))
            } else {
                (pn1, dn1)
            };
            sum_dn = (sum_dn + cdn as u64).min(INF as u64);
            if cpn < min_pn {
                min_pn = cpn;
            }
        }
        (min_pn, sum_dn as u32)
    }
}

fn read_rss_mb() -> f64 {
    if let Ok(s) = std::fs::read_to_string("/proc/self/status") {
        for line in s.lines() {
            if let Some(rest) = line.strip_prefix("VmRSS:") {
                if let Some(kb_str) = rest.split_whitespace().next() {
                    if let Ok(kb) = kb_str.parse::<f64>() {
                        return kb / 1024.0;
                    }
                }
            }
        }
    }
    0.0
}

pub fn run_band8_attack(
    w: u32,
    k: u32,
    t: u32,
    max_total_nodes: u64,
    allow_loose_fr: bool,
    num_threads: usize,
) {
    run_band8_attack_win(w, k, t, max_total_nodes, allow_loose_fr, num_threads, false);
}

pub fn run_band8_attack_win(
    w: u32,
    k: u32,
    t: u32,
    max_total_nodes: u64,
    allow_loose_fr: bool,
    num_threads: usize,
    win: bool,
) {
    run_band8_attack_win_ae(w, k, t, max_total_nodes, allow_loose_fr, num_threads, win, false);
}

pub fn run_band8_attack_win_ae(
    w: u32,
    k: u32,
    t: u32,
    max_total_nodes: u64,
    allow_loose_fr: bool,
    num_threads: usize,
    win: bool,
    use_aftereven: bool,
) {
    run_band8_attack_win_ae_impl(
        w, k, t, max_total_nodes, allow_loose_fr, num_threads, win, false, use_aftereven, false, true, false,
    );
}

fn run_band8_attack_win_ae_impl(
    w: u32,
    k: u32,
    t: u32,
    max_total_nodes: u64,
    allow_loose_fr: bool,
    num_threads: usize,
    win: bool,
    use_cross: bool,
    use_aftereven: bool,
    use_aftereven_ext: bool,
    allow_tqa_low: bool,
    use_claim_odd: bool,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let threads = if num_threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else {
        num_threads
    };
    let h_lo = if allow_loose_fr { k + 4 } else { k + 3 };
    let half = ((w + 1) / 2) as usize;
    let mode_lbl = format!(
        "+EvenFree +TQA{} +BI{}{}{}{}{}",
        if allow_loose_fr { " +FR=1" } else { " (FR=0)" },
        if use_aftereven { " +AE" } else { "" },
        if use_aftereven_ext { " +AE+" } else { "" },
        if use_claim_odd { " +ClaimOdd" } else { "" },
        if use_cross { " +Cross2x2" } else { "" },
        if !allow_tqa_low { " (no-tqa-low)" } else { "" },
    );
    let goal_lbl = if win { "SecondWins" } else { "~FirstWins" };
    println!(
        "=== {}-CORE SHARED-TT ROOT-SPLIT ATTACK: {}x({}+2m+{}) {} {} (H_lo={}, budget={}M nodes) ===",
        threads, w, k, t, goal_lbl, mode_lbl, h_lo, max_total_nodes / 1_000_000
    );
    let t0 = Instant::now();
    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let disproved = AtomicBool::new(false);
    let finished = AtomicBool::new(false);
    let done_flags: Vec<AtomicBool> = (0..half).map(|_| AtomicBool::new(false)).collect();
    let results: Vec<std::sync::Mutex<(u32, u32)>> = (0..half).map(|_| std::sync::Mutex::new((1, 1))).collect();

    let mut ord: Vec<u32> = (0..w).collect();
    let center2 = w - 1;
    ord.sort_by_key(|&c| (2 * c).abs_diff(center2));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() {
        center_order[i] = c;
    }

    let make_open_or = |open_c: u32| -> AfterOppKey {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize {
            cols[c] = ColBand2::Low(0);
        }
        cols[open_c as usize] = ColBand2::Low(1);
        AfterOppKey {
            mine_lo: 0,
            opp_lo: 1u128 << bit(h_lo, open_c, 0),
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols,
        }
    };

    let eval_opening_live = |tt_ref: &SharedBandTT, nodes_ref: &AtomicU64, open_c: u32| -> (u32, u32) {
        let probe = SharedBandWorker {
            w, k, h_lo, t,
            win,
            allow_even_free: true,
            allow_loose_fr,
            allow_tqa_low,
            use_cross,
            use_aftereven,
            use_aftereven_ext,
            use_claim_odd,
            tid: 0,
            center_order,
            tt_and: tt_ref,
            tt_or: FxHashMap::default(),
            total_nodes: nodes_ref,
            abort: None,
            max_total_nodes,
            local_nodes: 0,
        };
        let st0 = make_open_or(open_c);
        probe.eval_or_from_tt(&st0)
    };

    std::thread::scope(|sc| {
        // Periodic telemetry monitor thread (every 30s) with live per-opening (pn, dn) directly from SharedBandTT
        let tt_mon = &tt_and;
        let nodes_mon = &total_nodes;
        let fin_mon = &finished;
        sc.spawn(move || {
            let mut next_tick = 30.0f64;
            while !fin_mon.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_millis(500));
                let el = t0.elapsed().as_secs_f64();
                if el >= next_tick && !fin_mon.load(Ordering::Relaxed) {
                    let tn = nodes_mon.load(Ordering::Relaxed);
                    let st = tt_mon.total_len();
                    let rss = read_rss_mb();
                    let mut pndn = String::new();
                    for c in 0..half {
                        let (p, d) = eval_opening_live(tt_mon, nodes_mon, c as u32);
                        pndn.push_str(&format!(" c{}:{}/{}", c, p, d));
                    }
                    println!(
                        "  [heartbeat t={:6.1}s] nodes={:.2}M ({:.0} n/s) | unique_and={} | RSS={:.0} MB |{}",
                        el, tn as f64 / 1e6, tn as f64 / el.max(1e-6), st, rss, pndn
                    );
                    next_tick += 30.0;
                }
            }
        });

        std::thread::scope(|wsc| {
            for tid in 0..threads {
                let tt_ref = &tt_and;
                let nodes_ref = &total_nodes;
                let disp_ref = &disproved;
                let done_ref = &done_flags;
                let res_ref = &results;
                wsc.spawn(move || {
                    let mut worker = SharedBandWorker {
                        w, k, h_lo, t,
                        win,
                        allow_even_free: true,
                        allow_loose_fr,
                        allow_tqa_low,
                        use_cross,
                        use_aftereven,
                        use_aftereven_ext,
                        use_claim_odd,
                        tid,
                        center_order,
                        tt_and: tt_ref,
                        tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                        total_nodes: nodes_ref,
                        abort: Some(disp_ref),
                        max_total_nodes,
                        local_nodes: 0,
                    };
                    // Primary opening = tid % half, then help any remaining unsolved openings!
                    for pass in 0..half {
                        let c_idx = (tid + pass) % half;
                        if done_ref[c_idx].load(Ordering::Relaxed) || disp_ref.load(Ordering::Relaxed) {
                            continue;
                        }
                        let st0 = make_open_or(c_idx as u32);
                        worker.mid_or(&st0, INF, INF);
                        let (pn, dn) = worker.eval_or_from_tt(&st0);
                        {
                            let mut g = res_ref[c_idx].lock().unwrap();
                            if pn == 0 || dn == 0 || (g.0 != 0 && g.1 != 0 && (dn > g.1 || pn < g.0)) {
                                *g = (pn, dn);
                            }
                        }
                        if pn == 0 || dn == 0 {
                            if !done_ref[c_idx].swap(true, Ordering::Relaxed) {
                                let label = if pn == 0 { "PROVED!!" } else { "DISPROVED!" };
                                println!(
                                    "  [t={:6.2}s | tid={}] opening col {}: {} (pn={}, dn={}, total_nodes={}, shared_and={}, RSS={:.0}MB)",
                                    t0.elapsed().as_secs_f64(),
                                    tid,
                                    c_idx,
                                    label,
                                    pn,
                                    dn,
                                    nodes_ref.load(Ordering::Relaxed),
                                    tt_ref.total_len(),
                                    read_rss_mb()
                                );
                                if dn == 0 {
                                    disp_ref.store(true, Ordering::Relaxed);
                                }
                            }
                        }
                        if worker.over_budget() {
                            break;
                        }
                    }
                });
            }
        });
        finished.store(true, Ordering::Relaxed);
    });

    let elapsed = t0.elapsed().as_secs_f64();
    let tn = total_nodes.load(Ordering::Relaxed);
    let rss = read_rss_mb();
    let uniq = tt_and.total_len();
    let mut sum_pn: u64 = 0;
    let mut min_dn: u32 = INF;
    println!(
        "--- Summary ({:.2}s, {} threads, {} nodes, {:.0} nodes/s, {} unique AND states, RSS={:.0} MB, {:.1} B/state) ---",
        elapsed,
        threads,
        tn,
        tn as f64 / elapsed.max(1e-6),
        uniq,
        rss,
        if uniq > 0 { (rss * 1024.0 * 1024.0) / uniq as f64 } else { 0.0 }
    );
    for c_idx in 0..half {
        let (pn_live, dn_live) = eval_opening_live(&tt_and, &total_nodes, c_idx as u32);
        let (pn_rec, dn_rec) = *results[c_idx].lock().unwrap();
        let (pn, dn) = if pn_rec == 0 || dn_rec == 0 {
            (pn_rec, dn_rec)
        } else {
            (pn_live, dn_live)
        };
        let st = if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" };
        println!("  opening col {}: {:9} | pn={:<8} dn={:<8}", c_idx, st, pn, dn);
        sum_pn = (sum_pn + pn as u64).min(INF as u64);
        min_dn = min_dn.min(dn);
    }
    let overall = if sum_pn == 0 { "ALL PROVED!!" } else if min_dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!("OVERALL {}x({}+2m+{}): {} (root pn={}, dn={})", w, k, t, overall, sum_pn, min_dn);
}

/// Multi-threaded SharedBandTT root-split attack for First-player infinite-height Band theorems
/// (`¬SecondWins` when `win=false`, `FirstWins` when `win=true`) from opening move `open_col`.
pub fn run_band_first_attack(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    allow_loose_fr: bool,
    num_threads: usize,
    win: bool,
    use_cross: bool,
    use_aftereven: bool,
) {
    run_band_first_attack_impl(
        w, k, t, open_col, max_total_nodes, allow_loose_fr, num_threads, win, use_cross, use_aftereven, false, true, false, None,
    );
}

/// Multi-threaded SharedBandTT probe with selectable BandV4 ablation mode:
/// - `"v4"` (default): `AE+ + ClaimOdd`, `allow_tqa_low = true`
/// - `"v3co"`: exact `BandV3 + ClaimOdd` (`use_aftereven = true, use_aftereven_ext = false, allow_tqa_low = false`)
/// - `"co"`: exact `BandV2 + ClaimOdd` (`use_aftereven = false, use_aftereven_ext = false, allow_tqa_low = false`)
/// - `"v4nolow"`: `AE+ + ClaimOdd`, `allow_tqa_low = false`
pub fn run_band_v4_probe(
    role_first: bool,
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    num_threads: usize,
    win: bool,
    use_cross: bool,
    mode: &str,
) {
    let (use_ae, use_ae_ext, use_co, allow_tqa_low) = match mode {
        "v4" => (false, true, true, true),
        "v3co" => (true, false, true, false),
        "co" => (false, false, true, false),
        "v4nolow" => (false, true, true, false),
        other => panic!("unknown band-v4-probe mode '{}'; expected v4|v3co|co|v4nolow", other),
    };
    if role_first {
        run_band_first_attack_impl(
            w, k, t, open_col, max_total_nodes, true, num_threads, win, use_cross, use_ae, use_ae_ext, allow_tqa_low, use_co, None,
        );
    } else {
        run_band8_attack_win_ae_impl(
            w, k, t, max_total_nodes, true, num_threads, win, use_cross, use_ae, use_ae_ext, allow_tqa_low, use_co,
        );
    }
}

fn diag_aftereven_plus_reason(w: u32, h_lo: u32, k: u32, t: u32, key: &BandKey2, win: bool) -> String {
    if (t & 1) != 0 || h_lo < k + 4 {
        return "unsupported_t_or_h".to_string();
    }
    let h_top = t + 3;
    let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) = p_sure_basic_raw(w, h_lo, k, t, key);
    let win_sq = winning_squares(h_lo, p_sure_lo);
    let win_sq_top = if t >= 2 { winning_squares(h_top, p_sure_top) } else { 0 };
    let stride_lo = h_lo + 1;
    let mut n_odd_pre = 0u32;
    let mut can_stop_odd = false;
    for c in 0..w {
        match key.cols[c as usize] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                if ((k - ru) & 1) != 0 {
                    n_odd_pre += 1;
                    if win_sq != 0 && ru + 1 < h_lo {
                        let col_bits = ((1u128 << h_lo) - 1) ^ ((1u128 << (ru + 1)) - 1);
                        if (win_sq & (col_bits << (c * stride_lo))) != 0 {
                            can_stop_odd = true;
                        }
                    }
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => n_odd_pre += 1,
            ColBand2::Top(tt) => {
                let ttu = tt as u32;
                if ((t - ttu) & 1) != 0 {
                    n_odd_pre += 1;
                    if win_sq_top != 0 && ttu + 1 < t {
                        let col_bits = ((1u128 << h_top) - 1) ^ ((1u128 << (3 + ttu + 1)) - 1);
                        if (win_sq_top & (col_bits << (c * (h_top + 1)))) != 0 {
                            can_stop_odd = true;
                        }
                    }
                }
            }
            _ => {}
        }
    }
    if (n_odd_pre & 1) != 0 && !can_stop_odd {
        return format!("odd_parity_pre(n_odd={})", n_odd_pre);
    }

    let mut mine_lo_all = key.mine_lo;
    let mut opp_lo_all = key.opp_lo;
    let mut opp_top_all = key.opp_top;
    let mut shifted_all = key.shifted;
    let mut loose_all = key.loose;
    let mut def_ce_lo = 0u128;
    let mut def_ce_top = 0u128;
    let mut plo_win = p_sure_lo;
    let mut ptop_win = p_sure_top;
    let mut odd_cols_win = p_odd_cols;
    let mut stopped_cols = 0u16;
    let mut stopped_lows_top = 0u128;
    let mut n_stops = 0u8;
    let mut od_n = 0usize;
    let mut odds = [OddBandCol { col: 0, lo_bit: 255, top_bit: 255 }; MAX_BAND_W];

    let add_def = |c: u32, dcl: &mut u128, dct: &mut u128, plw: &mut u128, ptw: &mut u128, ocw: &mut u16, ota: &mut u128| {
        let m1 = 1u128 << bit(h_lo, c, k + 1);
        let m3 = 1u128 << bit(h_lo, c, k + 3);
        *dcl |= m1 | m3;
        let t0 = 1u128 << bit(h_top, c, 0);
        let t2 = 1u128 << bit(h_top, c, 2);
        *dct |= t0 | t2;
        if win { *plw |= m1 | m3; *ptw |= t0 | t2; *ocw |= 1u16 << c; }
        let mut tr = 0u32;
        while tr < t {
            *ota |= 1u128 << bit(h_top, c, 3 + tr);
            let tb = 1u128 << bit(h_top, c, 3 + tr + 1);
            *dct |= tb;
            if win { *ptw |= tb; }
            tr += 2;
        }
    };
    for c in 0..w {
        let ci = c as usize;
        match key.cols[ci] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                if ((k - ru) & 1) == 0 {
                    let mut rr = ru;
                    let mut stopped = false;
                    while rr + 1 < h_lo {
                        opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        mine_lo_all |= mb; def_ce_lo |= mb; if win { plo_win |= mb; }
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            stopped_cols |= 1u16 << c;
                            if t >= 2 && rr + 1 == k + 2 { stopped_lows_top |= 1u128 << bit(h_top, c, 0); }
                            if t >= 2 && rr + 1 == k + 3 { stopped_lows_top |= 1u128 << bit(h_top, c, 1); }
                            n_stops += 1; stopped = true; break;
                        }
                        rr += 2;
                    }
                    if !stopped { add_def(c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win, &mut odd_cols_win, &mut opp_top_all); }
                } else {
                    let mut trial_opp = 0u128; let mut trial_mine = 0u128; let mut trial_stop = None; let mut rr = ru;
                    while rr + 1 < h_lo {
                        trial_opp |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        trial_mine |= 1u128 << mb_idx;
                        if ((win_sq >> mb_idx) & 1) != 0 { trial_stop = Some(rr + 1); break; }
                        rr += 2;
                    }
                    if let Some(sr) = trial_stop {
                        opp_lo_all |= trial_opp; mine_lo_all |= trial_mine; def_ce_lo |= trial_mine; if win { plo_win |= trial_mine; }
                        stopped_cols |= 1u16 << c;
                        if t >= 2 && sr == k + 2 { stopped_lows_top |= 1u128 << bit(h_top, c, 0); }
                        if t >= 2 && sr == k + 3 { stopped_lows_top |= 1u128 << bit(h_top, c, 1); }
                        n_stops += 1;
                    } else {
                        let lb = bit(h_lo, c, ru) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: lb, top_bit: 255 }; od_n += 1;
                        opp_lo_all |= 1u128 << (lb as u32);
                        let mut sa = false; let mut rr2 = ru + 1;
                        while rr2 + 1 < h_lo {
                            opp_lo_all |= 1u128 << bit(h_lo, c, rr2);
                            let mb_idx = bit(h_lo, c, rr2 + 1);
                            let mb = 1u128 << mb_idx;
                            mine_lo_all |= mb; def_ce_lo |= mb; if win { plo_win |= mb; }
                            if ((win_sq >> mb_idx) & 1) != 0 {
                                stopped_cols |= 1u16 << c;
                                if t >= 2 && rr2 + 1 == k + 2 { stopped_lows_top |= 1u128 << bit(h_top, c, 0); }
                                if t >= 2 && rr2 + 1 == k + 3 { stopped_lows_top |= 1u128 << bit(h_top, c, 1); }
                                n_stops += 1; sa = true; break;
                            }
                            rr2 += 2;
                        }
                        if !sa {
                            if ru + 1 == k { loose_all |= 1u16 << c; }
                            add_def(c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win, &mut odd_cols_win, &mut opp_top_all);
                        }
                    }
                }
            }
            ColBand2::MidLoose => {
                let mut stopped = false; let mut rr = k; let mut mlo = 0u128; let mut mlm = 0u128;
                while rr + 1 < h_lo {
                    mlo |= 1u128 << bit(h_lo, c, rr);
                    let mb_idx = bit(h_lo, c, rr + 1);
                    mlm |= 1u128 << mb_idx;
                    if ((win_sq >> mb_idx) & 1) != 0 {
                        opp_lo_all |= mlo; mine_lo_all |= mlm; def_ce_lo |= mlm; if win { plo_win |= mlm; }
                        stopped_cols |= 1u16 << c;
                        if t >= 2 && rr + 1 == k + 2 { stopped_lows_top |= 1u128 << bit(h_top, c, 0); }
                        if t >= 2 && rr + 1 == k + 3 { stopped_lows_top |= 1u128 << bit(h_top, c, 1); }
                        n_stops += 1; stopped = true; break;
                    }
                    rr += 2;
                }
                if !stopped {
                    loose_all |= 1u16 << c;
                    add_def(c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win, &mut odd_cols_win, &mut opp_top_all);
                }
            }
            ColBand2::MidEven => {
                let has_p_k1 = ((key.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                let is_sh = ((key.shifted >> c) & 1) != 0;
                if has_p_k1 && !is_sh {
                    add_def(c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win, &mut odd_cols_win, &mut opp_top_all);
                } else {
                    def_ce_top |= 1u128 << bit(h_top, c, 2);
                }
            }
            ColBand2::MidUsed => {
                let has_q_k1 = ((key.opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                let is_lo = ((key.loose >> c) & 1) != 0;
                if has_q_k1 && is_lo {
                    add_def(c, &mut def_ce_lo, &mut def_ce_top, &mut plo_win, &mut ptop_win, &mut odd_cols_win, &mut opp_top_all);
                } else {
                    def_ce_top |= 1u128 << bit(h_top, c, 2);
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 { return "mid_odd_loose".to_string(); }
                odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: bit(h_top, c, 2) as u8 }; od_n += 1;
                shifted_all |= 1u16 << c;
            }
            ColBand2::Top(tt) => {
                let ttu = tt as u32;
                if ((t - ttu) & 1) != 0 {
                    let mut tr = ttu; let mut t_stop = false;
                    while tr + 1 < t {
                        let mb_idx = bit(h_top, c, 3 + tr + 1);
                        if t >= 2 && ((win_sq_top >> mb_idx) & 1) != 0 { t_stop = true; n_stops += 1; break; }
                        tr += 2;
                    }
                    if !t_stop {
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: bit(h_top, c, 3 + ttu) as u8 }; od_n += 1;
                        opp_top_all |= 1u128 << bit(h_top, c, 3 + ttu);
                    }
                }
            }
        }
    }
    if (od_n & 1) != 0 {
        return format!("odd_parity_after_stops(od_n={}, n_stops={})", od_n, n_stops);
    }
    let base_win = four(h_lo, plo_win) || four(h_top, ptop_win) || hit(1, p_even_cols as u128) || hit(1, odd_cols_win as u128);
    if win && n_stops == 0 && !base_win {
        let mut wc = 0u32;
        for i in 0..od_n {
            let o = odds[i];
            let wl = o.lo_bit < 128 && four(h_lo, plo_win | (1u128 << (o.lo_bit as u32)));
            let wt = o.top_bit < 128 && matches!(key.cols[o.col as usize], ColBand2::Top(_)) && four(h_top, ptop_win | (1u128 << (o.top_bit as u32)));
            if wl || wt { wc += 1; }
        }
        if wc < 2 { return format!("base_win_failed(win_odds={})", wc); }
    }
    let stopped_k1 = col_row_k1_lo(w, h_lo, k, stopped_cols);
    let rm = row_mask_lo(w, h_lo, k) & !stopped_k1;
    let mp = mine_lo_all & rm;
    let mq = opp_lo_all & rm;
    let ms = mp & col_row_k1_lo(w, h_lo, k, shifted_all);
    let ml = mq & col_row_k1_lo(w, h_lo, k, loose_all & !stopped_cols);
    let mq_non_loose = mq & !ml;
    let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted_all);
    let loose_k = ml << 1;
    if hit(1, opp_lo_all | loose_k) {
        return format!("vertical_on_odd_or_low(od_n={}, n_stops={})", od_n, n_stops);
    }
    let mut highs = (mp << 1) | (mp << 3) | (ms << 2) | loose_k | (ml << 3) | (mq_non_loose << 2) | (mq_sh << 3);
    if h_lo >= k + 4 { highs |= (ms << 4) | (mq_non_loose << 4); }
    let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n_lo = opp_lo_all | highs;
    let lo_lines = [
        lines_in(h_lo + 1, n_lo) & lines_at(h_lo + 1, v_lo),
        lines_in(h_lo + 2, n_lo) & lines_at(h_lo + 2, v_lo),
        lines_in(h_lo, n_lo) & lines_at(h_lo, v_lo),
    ];
    let _ = stopped_lows_top;
    let _ = (def_ce_lo, def_ce_top);
    let total_lo = lo_lines[0].count_ones() + lo_lines[1].count_ones() + lo_lines[2].count_ones();
    let mut sample = String::new();
    let slot_d = [(0usize, h_lo + 1, "D/"), (1, h_lo + 2, "H"), (2, h_lo, "D\\")];
    for &(s, d, nm) in &slot_d {
        if lo_lines[s] != 0 {
            let bi = lo_lines[s].trailing_zeros();
            let c0 = bi / stride_lo;
            let r0 = bi % stride_lo;
            let c3 = (bi + 3 * d) / stride_lo;
            let r3 = (bi + 3 * d) % stride_lo;
            sample = format!(" {}({},{})->({},{})", nm, c0, r0, c3, r3);
            break;
        }
    }
    if od_n == 0 && total_lo > 0 {
        return format!("unkilled_lo_no_odds(n={}, n_stops={}){}", total_lo, n_stops, sample);
    }
    format!("bi_or_ae_failed(od_n={}, n_stops={}, pre_lo={}){}", od_n, n_stops, total_lo, sample)
}

fn format_band_ascii(w: u32, h_lo: u32, k: u32, key: &BandKey2) -> String {
    let mut s = String::new();
    for r in (0..k).rev() {
        s.push_str(&format!("r{}:", r));
        for c in 0..w {
            let idx = bit(h_lo, c, r);
            let ch = if ((key.mine_lo >> idx) & 1) != 0 { 'P' }
                else if ((key.opp_lo >> idx) & 1) != 0 { 'Q' }
                else { '.' };
            s.push(ch);
        }
        s.push(' ');
    }
    s.push_str(&format!("cols={:?} sh={:#x} lo={:#x}", &key.cols[..w as usize], key.shifted, key.loose));
    s
}

/// Diagnoses a single `band-v4` disproof branch (`open_col` for second-player, or `opp_reply` of `open_col` for first-player).
pub fn run_band_v4_diag(
    role_first: bool,
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    num_threads: usize,
    win: bool,
    use_cross: bool,
    opp_reply: Option<u32>,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let h_lo = k + 4;
    let threads = num_threads.max(1);
    let mut ord: Vec<u32> = (0..w).collect();
    ord.sort_by_key(|&c| (2 * c).abs_diff(w - 1));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() { center_order[i] = c; }

    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let done = AtomicBool::new(false);
    let st0 = if role_first {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize { cols[c] = ColBand2::Low(0); }
        cols[open_col as usize] = ColBand2::Low(1);
        let opp_c = opp_reply.unwrap_or((open_col + 1) % w);
        let opp_r = if opp_c == open_col { 1u32 } else { 0u32 };
        cols[opp_c as usize] = ColBand2::Low((opp_r + 1) as u8);
        AfterOppKey { mine_lo: 1u128 << bit(h_lo, open_col, 0), opp_lo: 1u128 << bit(h_lo, opp_c, opp_r), mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols }
    } else {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize { cols[c] = ColBand2::Low(0); }
        cols[open_col as usize] = ColBand2::Low(1);
        AfterOppKey { mine_lo: 0, opp_lo: 1u128 << bit(h_lo, open_col, 0), mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols }
    };
    let t0 = Instant::now();
    std::thread::scope(|sc| {
        for tid in 0..threads {
            let (tt_r, n_r, d_r) = (&tt_and, &total_nodes, &done);
            let st_c = st0.clone();
            sc.spawn(move || {
                let mut wk = SharedBandWorker {
                    w, k, h_lo, t, win,
                    allow_even_free: true, allow_loose_fr: true, allow_tqa_low: true,
                    use_cross, use_aftereven: false, use_aftereven_ext: true, use_claim_odd: true,
                    tid, center_order, tt_and: tt_r,
                    tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                    total_nodes: n_r, abort: Some(d_r), max_total_nodes, local_nodes: 0,
                };
                if !d_r.load(Ordering::Relaxed) {
                    wk.mid_or(&st_c, INF, INF);
                    let (p, d) = wk.eval_or_from_tt(&st_c);
                    if p == 0 || d == 0 {
                        d_r.store(true, Ordering::Relaxed);
                    }
                }
            });
        }
    });
    let probe = SharedBandWorker {
        w, k, h_lo, t, win,
        allow_even_free: true, allow_loose_fr: true, allow_tqa_low: true,
        use_cross, use_aftereven: false, use_aftereven_ext: true, use_claim_odd: true,
        tid: 0, center_order, tt_and: &tt_and,
        tt_or: FxHashMap::default(), total_nodes: &total_nodes, abort: None, max_total_nodes, local_nodes: 0,
    };
    let (pn, dn) = probe.eval_or_from_tt(&st0);
    println!(
        "=== BAND-V4-DIAG {}x({}+2m+{}) role={} oc={} reply={:?} win={} cross={} | {:.2}s nodes={} uniq={} | pn={} dn={} ===",
        w, k, t, if role_first { "first" } else { "second" }, open_col, opp_reply, win, use_cross,
        t0.elapsed().as_secs_f64(), total_nodes.load(Ordering::Relaxed), tt_and.total_len(), pn, dn
    );
    if dn != 0 {
        println!("Branch did NOT disprove (dn={}); nothing to X-ray.", dn);
        return;
    }

    #[derive(Default)]
    struct Stats {
        quiet_lo_vert: usize,
        quiet_lo_hd: usize,
        quiet_top: usize,
        all_full_draw: usize,
        expanded_disproved: usize,
        missing_in_tt: usize,
        n_odd_1_count: usize,
        reasons: std::collections::BTreeMap<String, usize>,
        non_parity_samples: Vec<(usize, String, String)>,
        n_odd_1_samples: Vec<(usize, String, String)>,
        terminal_quiet_fail_samples: Vec<(usize, String, String)>,
    }
    let dummy = BandKey2 { mine_lo: 0, opp_lo: 0, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols: [ColBand2::Top(0); MAX_BAND_W] };
    let mut visited_and: std::collections::HashSet<BandKey2, std::hash::BuildHasherDefault<FxHasher>> = Default::default();
    let mut stats = Stats::default();

    let classify_quiet = |k2: &BandKey2, depth: usize, st: &mut Stats| -> bool {
        let rm = row_mask_lo(w, h_lo, k);
        let ml = (k2.opp_lo & rm) & col_row_k1_lo(w, h_lo, k, k2.loose);
        let loose_k = ml << 1;
        if !probe.is_quiet_lo(k2.mine_lo, k2.opp_lo, k2.shifted, k2.loose) {
            let tag = if hit(1, k2.opp_lo | loose_k) {
                st.quiet_lo_vert += 1;
                "quiet_lo_vert"
            } else {
                st.quiet_lo_hd += 1;
                "quiet_lo_hd"
            };
            if st.terminal_quiet_fail_samples.len() < 6 {
                st.terminal_quiet_fail_samples.push((depth, tag.to_string(), format_band_ascii(w, h_lo, k, k2)));
            }
            return false;
        }
        if !probe.is_quiet_top(k2.mine_lo, k2.opp_lo, k2.opp_top, k2.shifted, k2.loose) {
            st.quiet_top += 1;
            if st.terminal_quiet_fail_samples.len() < 6 {
                st.terminal_quiet_fail_samples.push((depth, "quiet_top".to_string(), format_band_ascii(w, h_lo, k, k2)));
            }
            return false;
        }
        if probe.all_full(&k2.cols) && win {
            st.all_full_draw += 1;
            return false;
        }
        true
    };

    let mut stack: Vec<(Option<AfterOppKey>, Option<BandKey2>, usize)> = vec![(Some(st0), None, 0)];
    let mut visits = 0usize;
    while let Some((or_opt, and_opt, depth)) = stack.pop() {
        if visits >= 4000 || depth > 28 {
            continue;
        }
        visits += 1;
        if let Some(st) = or_opt {
            let mut raw: [(BandKey2, Option<BandKey2>); 2 * MAX_BAND_W] = std::array::from_fn(|_| (dummy.clone(), None));
            let n_raw = probe.gen_def_replies(&st, &mut raw);
            for i in 0..n_raw {
                let (ref k1, ref k2_opt) = raw[i];
                let t1 = probe.eval_and_terminal(k1);
                if t1 == Some((0, INF)) {
                    let _ = classify_quiet(k1, depth + 1, &mut stats);
                    continue;
                }
                if let Some(ref k2) = k2_opt {
                    let t2 = probe.eval_and_terminal(k2);
                    if t2 == Some((0, INF)) {
                        let _ = classify_quiet(k2, depth + 1, &mut stats);
                        continue;
                    }
                    if t1.is_none() {
                        let ck1 = canon_key(w, h_lo, t, k1);
                        if tt_and.get(&ck1).0 == 0 {
                            stack.push((None, Some(ck1), depth + 1));
                            continue;
                        }
                    }
                    if t2.is_none() {
                        let ck2 = canon_key(w, h_lo, t, k2);
                        if tt_and.get(&ck2).0 == 0 {
                            stack.push((None, Some(ck2), depth + 1));
                        }
                    }
                } else if t1.is_none() {
                    let ck1 = canon_key(w, h_lo, t, k1);
                    if tt_and.get(&ck1).0 == 0 {
                        stack.push((None, Some(ck1), depth + 1));
                    }
                }
            }
        } else if let Some(ck) = and_opt {
            if !visited_and.insert(ck.clone()) { continue; }
            if !classify_quiet(&ck, depth, &mut stats) { continue; }
            stats.expanded_disproved += 1;
            let rsn = diag_aftereven_plus_reason(w, h_lo, k, t, &ck, win);
            let bucket = rsn.split('(').next().unwrap_or(&rsn).to_string();
            *stats.reasons.entry(bucket.clone()).or_insert(0) += 1;
            let is_parity = bucket == "odd_parity_pre" || bucket == "odd_parity_after_stops";
            if !is_parity && stats.non_parity_samples.len() < 6 {
                stats.non_parity_samples.push((depth, rsn.clone(), format_band_ascii(w, h_lo, k, &ck)));
            }
            let (n_odd, _) = probe.count_parity_cols(&ck.cols);
            if n_odd == 1 {
                stats.n_odd_1_count += 1;
                if depth >= 8 && stats.n_odd_1_samples.len() < 6 {
                    stats.n_odd_1_samples.push((depth, rsn.clone(), format_band_ascii(w, h_lo, k, &ck)));
                }
            }
            let mut found = false;
            for c in 0..w {
                let ci = c as usize;
                let cand: Option<(Option<AfterOppKey>, Option<BandKey2>)> = match ck.cols[ci] {
                    ColBand2::Top(tt) if (tt as u32) < t => {
                        let ot = ck.opp_top | (1u128 << bit(t + 3, c, 3 + tt as u32));
                        let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(tt + 1);
                        Some((Some(AfterOppKey { mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ot, shifted: ck.shifted, loose: ck.loose, cols: cols1 }), None))
                    }
                    ColBand2::Low(r) if (r as u32) + 1 < k => {
                        let ol = ck.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                        let mut cols1 = ck.cols; cols1[ci] = ColBand2::Low(r + 1);
                        Some((Some(AfterOppKey { mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose, cols: cols1 }), None))
                    }
                    ColBand2::Low(r) if (r as u32) + 1 == k => {
                        let ol = ck.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                        let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidLoose;
                        Some((Some(AfterOppKey { mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose, cols: cols1 }), None))
                    }
                    ColBand2::MidLoose => {
                        let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidUsed;
                        Some((None, Some(BandKey2 { cols: cols1, ..ck.clone() })))
                    }
                    ColBand2::MidEven | ColBand2::MidUsed => {
                        let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                        Some((None, Some(BandKey2 { cols: cols1, ..ck.clone() })))
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                        Some((Some(AfterOppKey { mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose, cols: cols1 }), None))
                    }
                    _ => None,
                };
                if let Some((co, ca)) = cand {
                    if let Some(o_st) = co {
                        if probe.eval_or_terminal(&o_st) == Some((INF, 0)) {
                            if stats.terminal_quiet_fail_samples.len() < 6 {
                                let ktmp = BandKey2 { mine_lo: o_st.mine_lo, opp_lo: o_st.opp_lo, mine_top: o_st.mine_top, opp_top: o_st.opp_top, shifted: o_st.shifted, loose: o_st.loose, cols: o_st.cols };
                                stats.terminal_quiet_fail_samples.push((depth + 1, "or_quiet_break".to_string(), format_band_ascii(w, h_lo, k, &ktmp)));
                            }
                            found = true;
                            break;
                        }
                        if probe.eval_or_from_tt(&o_st).1 == 0 {
                            stack.push((Some(o_st), None, depth + 1));
                            found = true;
                            break;
                        }
                    } else if let Some(a_k2) = ca {
                        if probe.eval_and_terminal(&a_k2) == Some((0, INF)) {
                            let _ = classify_quiet(&a_k2, depth + 1, &mut stats);
                            found = true;
                            break;
                        }
                        let ck2 = canon_key(w, h_lo, t, &a_k2);
                        if tt_and.get(&ck2).0 == 0 {
                            stack.push((None, Some(ck2), depth + 1));
                            found = true;
                            break;
                        }
                    }
                }
            }
            if !found { stats.missing_in_tt += 1; }
        }
    }
    println!(
        "Histogram (visits={}): quiet_lo_vert={} quiet_lo_hd={} quiet_top={} all_full_draw={} expanded_disproved={} n_odd_1={} missing_in_tt={}",
        visits, stats.quiet_lo_vert, stats.quiet_lo_hd, stats.quiet_top, stats.all_full_draw, stats.expanded_disproved, stats.n_odd_1_count, stats.missing_in_tt
    );
    println!("AE+ rejection buckets: {:?}", stats.reasons);
    println!("-- Non-parity samples ({}):", stats.non_parity_samples.len());
    for (i, (dep, rsn, asc)) in stats.non_parity_samples.iter().enumerate() {
        println!("  [np #{} d={}] {} | {}", i + 1, dep, rsn, asc);
    }
    println!("-- n_odd==1 samples (d>=8, {}):", stats.n_odd_1_samples.len());
    for (i, (dep, rsn, asc)) in stats.n_odd_1_samples.iter().enumerate() {
        println!("  [o1 #{} d={}] {} | {}", i + 1, dep, rsn, asc);
    }
    println!("-- Terminal quiet-fail samples ({}):", stats.terminal_quiet_fail_samples.len());
    for (i, (dep, rsn, asc)) in stats.terminal_quiet_fail_samples.iter().enumerate() {
        println!("  [tq #{} d={}] {} | {}", i + 1, dep, rsn, asc);
    }
}

/// Multi-threaded SharedBandTT solver in exact `BandV2.lean` mode (`H_lo = K + 4`, `allow_even_free = true`,
/// `allow_loose_fr = true`, `allow_tqa_low = false`) that extracts, verifies bit-for-bit in Rust, and emits
/// a sharded Lean 4 `BandV2` certificate directly from `SharedBandTT` without re-solving!
pub fn run_band_first_export_par(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    num_threads: usize,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
) {
    run_band_first_attack_impl(
        w,
        k,
        t,
        open_col,
        max_total_nodes,
        true,
        num_threads,
        false,
        false,
        false,
        false,
        false,
        false,
        Some((exports_dir, stem, thm_name, shard_bits)),
    );
}

fn run_band_first_attack_impl(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    allow_loose_fr: bool,
    num_threads: usize,
    win: bool,
    use_cross: bool,
    use_aftereven: bool,
    use_aftereven_ext: bool,
    allow_tqa_low: bool,
    use_claim_odd: bool,
    export_spec: Option<(&str, &str, &str, u32)>,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let threads = if num_threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else {
        num_threads
    };
    let h_lo = if allow_loose_fr || export_spec.is_some() { k + 4 } else { k + 3 };
    let sym_center = (w & 1) == 1 && open_col == w / 2;
    let n_resp = if sym_center { ((w + 1) / 2) as usize } else { w as usize };
    let mode_lbl = if export_spec.is_some() {
        "+BandV2-EXACT (+EvenFree +FR=1 +BI)".to_string()
    } else {
        format!(
            "+EvenFree{} +TQA +BI{}{}{}{}{}",
            if allow_loose_fr { " +FR=1" } else { " (FR=0)" },
            if use_aftereven { " +AE" } else { "" },
            if use_aftereven_ext { " +AE+" } else { "" },
            if use_claim_odd { " +ClaimOdd" } else { "" },
            if use_cross { " +Cross2x2" } else { "" },
            if !allow_tqa_low { " (no-tqa-low)" } else { "" },
        )
    };
    let goal_lbl = if win { "FirstWins" } else { "~SecondWins" };
    println!(
        "=== {}-CORE SHARED-TT FIRST-PLAYER ATTACK: {}x({}+2m+{}) {} open={} {} (H_lo={}, budget={}M) ===",
        threads, w, k, t, goal_lbl, open_col, mode_lbl, h_lo, max_total_nodes / 1_000_000
    );
    let t0 = Instant::now();
    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let disproved = AtomicBool::new(false);
    let finished = AtomicBool::new(false);
    let done_flags: Vec<AtomicBool> = (0..n_resp).map(|_| AtomicBool::new(false)).collect();
    let results: Vec<std::sync::Mutex<(u32, u32)>> = (0..n_resp).map(|_| std::sync::Mutex::new((1, 1))).collect();

    let mut ord: Vec<u32> = (0..w).collect();
    let center2 = w - 1;
    ord.sort_by_key(|&c| (2 * c).abs_diff(center2));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() {
        center_order[i] = c;
    }

    let make_resp_or = |opp_c: u32| -> AfterOppKey {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize {
            cols[c] = ColBand2::Low(0);
        }
        cols[open_col as usize] = ColBand2::Low(1);
        let mine_lo = 1u128 << bit(h_lo, open_col, 0);
        let opp_r = if opp_c == open_col { 1u32 } else { 0u32 };
        cols[opp_c as usize] = ColBand2::Low((opp_r + 1) as u8);
        let opp_lo = 1u128 << bit(h_lo, opp_c, opp_r);
        AfterOppKey {
            mine_lo,
            opp_lo,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols,
        }
    };

    let eval_resp_live = |tt_ref: &SharedBandTT, nodes_ref: &AtomicU64, opp_c: u32| -> (u32, u32) {
        let probe = SharedBandWorker {
            w, k, h_lo, t, win,
            allow_even_free: true,
            allow_loose_fr,
            allow_tqa_low,
            use_cross,
            use_aftereven,
            use_aftereven_ext,
            use_claim_odd,
            tid: 0,
            center_order,
            tt_and: tt_ref,
            tt_or: FxHashMap::default(),
            total_nodes: nodes_ref,
            abort: None,
            max_total_nodes,
            local_nodes: 0,
        };
        let st0 = make_resp_or(opp_c);
        probe.eval_or_from_tt(&st0)
    };

    std::thread::scope(|sc| {
        let tt_mon = &tt_and;
        let nodes_mon = &total_nodes;
        let fin_mon = &finished;
        sc.spawn(move || {
            let mut next_tick = 30.0f64;
            while !fin_mon.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_millis(500));
                let el = t0.elapsed().as_secs_f64();
                if el >= next_tick && !fin_mon.load(Ordering::Relaxed) {
                    let tn = nodes_mon.load(Ordering::Relaxed);
                    let st = tt_mon.total_len();
                    let rss = read_rss_mb();
                    let mut pndn = String::new();
                    for c in 0..n_resp {
                        let (p, d) = eval_resp_live(tt_mon, nodes_mon, c as u32);
                        pndn.push_str(&format!(" r{}:{}/{}", c, p, d));
                    }
                    println!(
                        "  [heartbeat t={:6.1}s] nodes={:.2}M ({:.0} n/s) | unique_and={} | RSS={:.0} MB |{}",
                        el, tn as f64 / 1e6, tn as f64 / el.max(1e-6), st, rss, pndn
                    );
                    next_tick += 30.0;
                }
            }
        });

        let mut resp_order: Vec<usize> = (0..n_resp).collect();
        resp_order.sort_by_key(|&c| ((c as u32).abs_diff(open_col), (2 * c as u32).abs_diff(w - 1)));
        let resp_order_ref = &resp_order;

        std::thread::scope(|wsc| {
            for tid in 0..threads {
                let tt_ref = &tt_and;
                let nodes_ref = &total_nodes;
                let disp_ref = &disproved;
                let done_ref = &done_flags;
                let res_ref = &results;
                wsc.spawn(move || {
                    let mut worker = SharedBandWorker {
                        w, k, h_lo, t, win,
                        allow_even_free: true,
                        allow_loose_fr,
                        allow_tqa_low,
                        use_cross,
                        use_aftereven,
                        use_aftereven_ext,
                        use_claim_odd,
                        tid,
                        center_order,
                        tt_and: tt_ref,
                        tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                        total_nodes: nodes_ref,
                        abort: Some(disp_ref),
                        max_total_nodes,
                        local_nodes: 0,
                    };
                    for pass in 0..n_resp {
                        let c_idx = resp_order_ref[(tid + pass) % n_resp];
                        if done_ref[c_idx].load(Ordering::Relaxed) || disp_ref.load(Ordering::Relaxed) {
                            continue;
                        }
                        let st0 = make_resp_or(c_idx as u32);
                        worker.mid_or(&st0, INF, INF);
                        let (pn, dn) = worker.eval_or_from_tt(&st0);
                        {
                            let mut g = res_ref[c_idx].lock().unwrap();
                            if pn == 0 || dn == 0 || (g.0 != 0 && g.1 != 0 && (dn > g.1 || pn < g.0)) {
                                *g = (pn, dn);
                            }
                        }
                        if pn == 0 || dn == 0 {
                            if !done_ref[c_idx].swap(true, Ordering::Relaxed) {
                                let label = if pn == 0 { "PROVED!!" } else { "DISPROVED!" };
                                println!(
                                    "  [t={:6.2}s | tid={}] opp reply col {}: {} (pn={}, dn={}, total_nodes={}, shared_and={}, RSS={:.0}MB)",
                                    t0.elapsed().as_secs_f64(), tid, c_idx, label, pn, dn,
                                    nodes_ref.load(Ordering::Relaxed), tt_ref.total_len(), read_rss_mb()
                                );
                            }
                            if dn == 0 {
                                disp_ref.store(true, Ordering::Relaxed);
                            }
                        }
                    }
                    let rem = worker.local_nodes & 1023;
                    if rem > 0 {
                        nodes_ref.fetch_add(rem, Ordering::Relaxed);
                    }
                });
            }
        });
        finished.store(true, Ordering::Relaxed);
    });

    let elapsed = t0.elapsed().as_secs_f64();
    let nodes = total_nodes.load(Ordering::Relaxed);
    let unique_and = tt_and.total_len();
    let rss = read_rss_mb();
    let bytes_per_state = if unique_and > 0 { (rss * 1024.0 * 1024.0) / unique_and as f64 } else { 0.0 };
    println!(
        "--- Summary ({:.2}s, {} threads, {} nodes, {:.0} nodes/s, {} unique AND states, RSS={:.0} MB, {:.1} B/state) ---",
        elapsed, threads, nodes, nodes as f64 / elapsed.max(1e-6), unique_and, rss, bytes_per_state
    );
    let mut sum_pn: u64 = 0;
    let mut min_dn: u32 = INF;
    for c_idx in 0..n_resp {
        let (p0, d0) = *results[c_idx].lock().unwrap();
        let (p1, d1) = eval_resp_live(&tt_and, &total_nodes, c_idx as u32);
        let (pn, dn) = if p0 == 0 || d0 == 0 { (p0, d0) } else { (p1, d1) };
        let st = if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" };
        println!("  opp reply col {}: {:9} | pn={:<8} dn={:<8}", c_idx, st, pn, dn);
        sum_pn = (sum_pn + pn as u64).min(INF as u64);
        min_dn = min_dn.min(dn);
    }
    let overall = if sum_pn == 0 { "ALL PROVED!!" } else if min_dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!("OVERALL {}x({}+2m+{}) open={}: {} (root pn={}, dn={})", w, k, t, open_col, overall, sum_pn, min_dn);

    if sum_pn == 0 {
        if let Some((exports_dir, stem, thm_name, shard_bits)) = export_spec {
            let te = Instant::now();
            let extractor = BandDfpnSolver::new(w, k, t, false, true, true, 0)
                .with_bi(true)
                .with_lean_v2_mode();
            let tbl = extractor.extract_lean_v2_table_with(Some(open_col), |key| {
                if let Some(v) = extractor.eval_and_terminal(key) {
                    v.1 == 0
                } else {
                    let ck = canon_key(w, h_lo, t, key);
                    tt_and.get(&ck).1 == 0
                }
            });
            verify_lean_v2_table(w, k, t, false, Some(open_col), &tbl)
                .unwrap_or_else(|e| panic!("BandV2 Rust self-check failed for {}: {}", stem, e));
            let mut n_ps = 0usize;
            let mut n_tqa = 0usize;
            let mut n_bi0 = 0usize;
            let mut n_bip = 0usize;
            let mut n_br = 0usize;
            for st in &tbl {
                match &st.leaf {
                    BandLeaf2Out::PSureWin => n_ps += 1,
                    BandLeaf2Out::TopQuietAll => n_tqa += 1,
                    BandLeaf2Out::BaseInverse(ps) if ps.is_empty() => n_bi0 += 1,
                    BandLeaf2Out::BaseInverse(_) => n_bip += 1,
                    BandLeaf2Out::Branch => n_br += 1,
                }
            }
            println!(
                "[VERIFIED IN RUST BandV2 PAR] {} (open={}): {} states (branch={} pSure={} tqa={} tce={} bi={}) extracted+verified in {:.2}s!",
                stem, open_col, tbl.len(), n_br, n_ps, n_tqa, n_bi0, n_bip, te.elapsed().as_secs_f64()
            );
            emit_band_v2_sharded(
                std::path::Path::new(exports_dir),
                stem,
                thm_name,
                w,
                k,
                t,
                false,
                Some(open_col),
                shard_bits,
                4,
                &tbl,
            );
        }
    }
}

/// Pareto frontier scaling & abstraction sweep: measures thread scaling (4 -> N cores),
/// FR=0 vs FR=1 efficiency (nodes/s, unique states, RSS MB, dn/pn), and pushes the best target deep.
pub fn run_band_pareto(max_threads_arg: usize, sweep_budget: u64, deep_budget: u64) {
    let max_t = if max_threads_arg == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else {
        max_threads_arg
    };
    println!("=== C4PL PARETO FRONTIER BENCHMARK (max_threads={}, sweep={}M, deep={}M) ===", max_t, sweep_budget / 1_000_000, deep_budget / 1_000_000);
    // 1. Thread-scaling curve on 7x(5+2m+2) FR=1
    let mut thread_pts: Vec<usize> = vec![4, 8, 16, max_t].into_iter().filter(|&t| t <= max_t).collect();
    thread_pts.sort();
    thread_pts.dedup();
    println!("--- Phase 1: Thread Scaling Curve on 7x(5+2m+2) FR=1 ---");
    for &nt in &thread_pts {
        run_band8_attack(7, 5, 2, sweep_budget, true, nt);
    }
    // 2. Abstraction Pareto: FR=0 vs FR=1 on both open targets at max_t
    println!("--- Phase 2: Abstraction Pareto (FR=0 vs FR=1) at {} threads ---", max_t);
    run_band8_attack(7, 5, 2, sweep_budget, false, max_t);
    run_band8_attack(8, 4, 2, sweep_budget, false, max_t);
    run_band8_attack(8, 4, 2, sweep_budget, true, max_t);
    // 3. Deep attack on highest-signal open target 7x(5+2m+2) FR=1
    if deep_budget > 0 {
        println!("--- Phase 3: Deep Attack on 7x(5+2m+2) FR=1 ({}M nodes, {} threads) ---", deep_budget / 1_000_000, max_t);
        run_band8_attack(7, 5, 2, deep_budget, true, max_t);
    }
}

/// Controlled comparison of bottom-only (`T = 0`) vs two-ended (`T = 2, 4`) on the
/// 7-column full-center-column position (`col 3` completely filled alternating First/Second,
/// First to move, goal: `FirstWins 7 (K + 2*m + T)` for all `m >= 2`), WITH exact middle-boundary
/// `p` disc tracking (`p_sure_lo` at rows `K, K+1, K+2` and `p_sure_top` at `K+2m-3, K+2m-2, K+2m-1`)
/// plus `INNER` horizontal middle wins!
#[derive(Clone, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
struct WinBandKey {
    mine_lo: u128,
    opp_lo: u128,
    mine_top: u128,
    opp_top: u128,
    shifted: u16,
    loose: u16,
    free_used: u16, // columns where `p` spent a middle free move (parity inside middle switched)
    cols: [ColBand2; MAX_BAND_W],
}

fn mirror_win_key(w: u32, h_lo: u32, t: u32, key: &WinBandKey) -> WinBandKey {
    let mut cols = [ColBand2::Top(0); MAX_BAND_W];
    let mut sh = 0u16;
    let mut lo = 0u16;
    let mut fu = 0u16;
    for c in 0..w as usize {
        let mc = (w as usize) - 1 - c;
        cols[mc] = key.cols[c];
        if ((key.shifted >> c) & 1) != 0 { sh |= 1u16 << mc; }
        if ((key.loose >> c) & 1) != 0 { lo |= 1u16 << mc; }
        if ((key.free_used >> c) & 1) != 0 { fu |= 1u16 << mc; }
    }
    WinBandKey {
        mine_lo: mirror_bits(w, h_lo, key.mine_lo),
        opp_lo: mirror_bits(w, h_lo, key.opp_lo),
        mine_top: mirror_bits(w, t + 3, key.mine_top),
        opp_top: mirror_bits(w, t + 3, key.opp_top),
        shifted: sh,
        loose: lo,
        free_used: fu,
        cols,
    }
}

fn canon_win_key(w: u32, h_lo: u32, t: u32, key: &WinBandKey) -> WinBandKey {
    let m = mirror_win_key(w, h_lo, t, key);
    if &m < key { m } else { key.clone() }
}

struct SevenFullSolver {
    w: u32,
    k: u32,
    h_lo: u32,
    t: u32,
    allow_even_free: bool,
    allow_loose_fr: bool,
    use_inner: bool,
    max_nodes: u64,
    nodes: u64,
    center_order: [u32; MAX_BAND_W],
    tt_and: FxHashMap<WinBandKey, (u32, u32)>,
    tt_or: FxHashMap<WinBandKey, (u32, u32)>,
}

impl SevenFullSolver {
    fn new(w: u32, k: u32, t: u32, allow_even_free: bool, allow_loose_fr: bool, use_inner: bool, max_nodes: u64) -> Self {
        let h_lo = if allow_loose_fr { k + 4 } else { k + 3 };
        let mut ord: Vec<u32> = (0..w).collect();
        let center2 = w - 1;
        ord.sort_by_key(|&c| (2 * c).abs_diff(center2));
        let mut center_order = [0u32; MAX_BAND_W];
        for (i, &c) in ord.iter().enumerate() { center_order[i] = c; }
        Self {
            w, k, h_lo, t, allow_even_free, allow_loose_fr, use_inner, max_nodes, nodes: 0, center_order,
            tt_and: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
            tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
        }
    }

    /// Exact guaranteed `p` discs in bottom view (`0..h_lo-1`), top view (`0..t+2`),
    /// plus `even_mid_cols` (guaranteed `p` on all even middle rows `K, K+2, ...`) and
    /// `odd_mid_cols` (guaranteed `p` on all odd middle rows `K+1, K+3, ...`).
    fn p_sure(&self, st: &WinBandKey) -> (u128, u128, u16, u16) {
        let mut plo = st.mine_lo;
        let mut ptop = st.mine_top;
        let mut even_cols = 0u16;
        let mut odd_cols = 0u16;
        if !self.use_inner {
            return (plo, ptop, 0, 0);
        }
        for c in 0..self.w {
            let ci = c as usize;
            let has_p_k1 = ((st.mine_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
            let has_q_k1 = ((st.opp_lo >> bit(self.h_lo, c, self.k - 1)) & 1) != 0;
            let is_sh = ((st.shifted >> c) & 1) != 0;
            let is_lo = ((st.loose >> c) & 1) != 0;
            let is_fu = ((st.free_used >> c) & 1) != 0;
            match st.cols[ci] {
                ColBand2::MidOdd if has_q_k1 && !is_lo => {
                    // `p` already answered `(c, K)`!
                    plo |= 1u128 << bit(self.h_lo, c, self.k);
                }
                ColBand2::MidUsed if has_q_k1 && !is_lo => {
                    // `p` answered `(c, K)` before spending a free move higher up.
                    plo |= 1u128 << bit(self.h_lo, c, self.k);
                }
                ColBand2::MidUsed if has_q_k1 && is_lo => {
                    // `MidLoose -> MidUsed`: `p` immediately answered `(c, K+1)`!
                    plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                }
                ColBand2::Top(_) => {
                    if has_q_k1 && !is_lo {
                        plo |= 1u128 << bit(self.h_lo, c, self.k);
                        if !is_fu {
                            // Uninterrupted MidOdd -> Top(0) (including full center col!):
                            // `p` has every even middle row `K, K+2, ..., K+2m-2`!
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 2);
                            ptop |= 1u128 << bit(self.t + 3, c, 1); // row K+2m-2
                            even_cols |= 1u16 << c;
                        } else {
                            // MidOdd -> MidUsed -> Top(0): `p` answered top of middle `K+2m-1`!
                            ptop |= 1u128 << bit(self.t + 3, c, 2);
                        }
                    } else if (has_p_k1 && !is_sh && !is_fu) || (has_q_k1 && is_lo) {
                        // Uninterrupted MidEven -> Top(0) OR MidLoose -> MidUsed -> Top(0):
                        // `p` has every odd middle row `K+1, K+3, ..., K+2m-1`!
                        plo |= 1u128 << bit(self.h_lo, c, self.k + 1);
                        if self.k + 3 < self.h_lo {
                            plo |= 1u128 << bit(self.h_lo, c, self.k + 3);
                        }
                        ptop |= 1u128 << bit(self.t + 3, c, 0); // row K+2m-3
                        ptop |= 1u128 << bit(self.t + 3, c, 2); // row K+2m-1
                        odd_cols |= 1u16 << c;
                    } else if has_p_k1 && is_sh && !is_fu {
                        // MidEvenShifted -> Top(0): `p` spent an even free move and did NOT spend a second free move,
                        // so `p` owns `K+2m-2` (bit 1 of top view)!
                        ptop |= 1u128 << bit(self.t + 3, c, 1); // row K+2m-2
                    } else if has_p_k1 && is_sh && is_fu {
                        // MidEvenShifted -> MidUsed -> Top(0): `p` answered `K+2m-1`!
                        ptop |= 1u128 << bit(self.t + 3, c, 2);
                    }
                }
                _ => {}
            }
        }
        (plo, ptop, even_cols, odd_cols)
    }

    fn all_full(&self, cols: &[ColBand2; MAX_BAND_W]) -> bool {
        (0..self.w as usize).all(|c| cols[c] == ColBand2::Top(self.t as u8))
    }

    fn eval_and_terminal(&self, key: &WinBandKey) -> Option<(u32, u32)> {
        let (plo, ptop, _, _) = self.p_sure(key);
        if four(self.h_lo, plo) || four(self.t + 3, ptop) {
            return Some((INF, 0)); // `p` already won!
        }
        let sh = key.shifted | key.free_used;
        if !quiet_lo2_exact(self.w, self.h_lo, self.k, key.mine_lo, key.opp_lo, sh, key.loose)
            || !quiet_top2_exact(self.w, self.h_lo, self.k, self.t, key.mine_lo, key.opp_lo, key.opp_top, sh, key.loose)
        {
            return Some((0, INF)); // `q` threatens win -> disproved
        }
        if self.all_full(&key.cols) {
            return Some((0, INF)); // full board without `p` win -> disproved (win=true)
        }
        None
    }

    fn lookup_and(&self, key: &WinBandKey) -> (u32, u32) {
        if let Some(v) = self.eval_and_terminal(key) {
            return v;
        }
        let ck = canon_win_key(self.w, self.h_lo, self.t, key);
        *self.tt_and.get(&ck).unwrap_or(&(1, 1))
    }

    fn eval_or_terminal(&self, st: &WinBandKey) -> Option<(u32, u32)> {
        // First check if `p` already won BEFORE `q`'s move (impossible here unless just entered Top/MidOdd)
        let (plo, ptop, even_cols, odd_cols) = self.p_sure(st);
        if four(self.h_lo, plo) || four(self.t + 3, ptop) {
            return Some((0, INF));
        }
        let sh = st.shifted | st.free_used;
        if !quiet_lo2_exact(self.w, self.h_lo, self.k, st.mine_lo, st.opp_lo, sh, st.loose)
            || !quiet_top2_exact(self.w, self.h_lo, self.k, self.t, st.mine_lo, st.opp_lo, st.opp_top, sh, st.loose)
        {
            return Some((INF, 0)); // `q` already broke quietness -> disproved
        }
        for d in 0..self.w {
            let di = d as usize;
            match st.cols[di] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, r as u32))) {
                        return Some((0, INF));
                    }
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    if four(self.t + 3, ptop | (1u128 << bit(self.t + 3, d, 3 + tt as u32))) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidLoose => {
                    if self.use_inner && four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, self.k))) {
                        return Some((0, INF));
                    }
                }
                ColBand2::MidEven if self.allow_even_free && self.use_inner => {
                    if hit(1, (even_cols | (1u16 << d)) as u128) {
                        return Some((0, INF)); // INNER horizontal win on even middle row!
                    }
                }
                ColBand2::MidOdd if self.use_inner => {
                    if hit(1, (odd_cols | (1u16 << d)) as u128) {
                        return Some((0, INF)); // INNER horizontal win on odd middle row!
                    }
                }
                _ => {}
            }
        }
        if self.all_full(&st.cols) {
            return Some((INF, 0));
        }
        None
    }

    fn lookup_or(&self, st: &WinBandKey) -> (u32, u32) {
        if let Some(v) = self.eval_or_terminal(st) {
            return v;
        }
        *self.tt_or.get(st).unwrap_or(&(1, 1))
    }

    fn gen_def_replies(&self, st: &WinBandKey) -> Vec<(WinBandKey, Option<WinBandKey>)> {
        let mut out = Vec::with_capacity(self.w as usize + 4);
        let mut all_loose_cols = st.loose;
        for c in 0..self.w {
            if st.cols[c as usize] == ColBand2::MidLoose {
                all_loose_cols |= 1u16 << c;
            }
        }
        let mut ef_out = Vec::new();
        for &d in &self.center_order[..self.w as usize] {
            let di = d as usize;
            match st.cols[di] {
                ColBand2::Low(r) if (r as u32) < self.k => {
                    let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
                    let mut cols2 = st.cols;
                    cols2[di] = if (r as u32) + 1 < self.k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                    out.push((WinBandKey { mine_lo: ml, loose: all_loose_cols, cols: cols2, ..st.clone() }, None));
                }
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::Top(tt + 1);
                    out.push((WinBandKey { mine_top: mt, loose: all_loose_cols, cols: cols2, ..st.clone() }, None));
                }
                ColBand2::MidLoose => {
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidOdd;
                    let loose2 = all_loose_cols & !(1u16 << d);
                    out.push((WinBandKey { loose: loose2, cols: cols2, ..st.clone() }, None));
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols_stay = st.cols;
                    cols_stay[di] = ColBand2::MidUsed;
                    let mut cols_exit = st.cols;
                    cols_exit[di] = ColBand2::Top(0);
                    let fu2 = st.free_used | (1u16 << d);
                    out.push((
                        WinBandKey { loose: all_loose_cols, free_used: fu2, cols: cols_exit, ..st.clone() },
                        Some(WinBandKey { loose: all_loose_cols, free_used: fu2, cols: cols_stay, ..st.clone() }),
                    ));
                }
                ColBand2::MidEven if self.allow_even_free => {
                    let mut cols2 = st.cols;
                    cols2[di] = ColBand2::MidEvenShifted;
                    ef_out.push((
                        WinBandKey {
                            shifted: st.shifted | (1u16 << d),
                            loose: all_loose_cols,
                            cols: cols2,
                            ..st.clone()
                        },
                        None,
                    ));
                }
                _ => {}
            }
        }
        out.extend(ef_out);
        out
    }

    fn mid_or(&mut self, st: &WinBandKey, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup_or(st);
        if p0 >= th_phi || d0 >= th_delta || self.nodes >= self.max_nodes { return; }
        self.nodes += 1;
        let raw = self.gen_def_replies(st);
        let mut replies: Vec<(WinBandKey, Option<WinBandKey>)> = Vec::with_capacity(raw.len());
        for (k1, k2_opt) in raw {
            let t1 = self.eval_and_terminal(&k1);
            if t1 == Some((0, INF)) { continue; }
            if let Some(k2) = k2_opt {
                let t2 = self.eval_and_terminal(&k2);
                if t2 == Some((0, INF)) { continue; }
                match (t1, t2) {
                    (Some((INF, 0)), Some((INF, 0))) => { self.tt_or.insert(st.clone(), (0, INF)); return; }
                    (Some((INF, 0)), None) => replies.push((canon_win_key(self.w, self.h_lo, self.t, &k2), None)),
                    (None, Some((INF, 0))) => replies.push((canon_win_key(self.w, self.h_lo, self.t, &k1), None)),
                    (None, None) => replies.push((canon_win_key(self.w, self.h_lo, self.t, &k1), Some(canon_win_key(self.w, self.h_lo, self.t, &k2)))),
                    _ => unreachable!(),
                }
            } else {
                if t1 == Some((INF, 0)) { self.tt_or.insert(st.clone(), (0, INF)); return; }
                replies.push((canon_win_key(self.w, self.h_lo, self.t, &k1), None));
            }
        }
        if replies.is_empty() {
            self.tt_or.insert(st.clone(), (INF, 0));
            return;
        }
        loop {
            if self.nodes >= self.max_nodes { return; }
            let mut min_pn = INF;
            let mut min2_pn = INF;
            let mut sum_dn: u64 = 0;
            let mut best_i = 0usize;
            let mut best_dn = 0u32;
            for (i, (ck1, ck2_opt)) in replies.iter().enumerate() {
                let (dn1, pn1) = *self.tt_and.get(ck1).unwrap_or(&(1, 1));
                let (cpn, cdn) = if let Some(ck2) = ck2_opt {
                    let (dn2, pn2) = *self.tt_and.get(ck2).unwrap_or(&(1, 1));
                    ((pn1 as u64 + pn2 as u64).min(INF as u64) as u32, dn1.min(dn2))
                } else { (pn1, dn1) };
                sum_dn = (sum_dn + cdn as u64).min(INF as u64);
                if cpn < min_pn { min2_pn = min_pn; min_pn = cpn; best_i = i; best_dn = cdn; }
                else if cpn < min2_pn { min2_pn = cpn; }
            }
            let cur_phi = min_pn;
            let cur_delta = sum_dn as u32;
            self.tt_or.insert(st.clone(), (cur_phi, cur_delta));
            if cur_phi >= th_phi || cur_delta >= th_delta { return; }
            let c_th_dn = (th_delta as u64 + best_dn as u64 - sum_dn).min(INF as u64) as u32;
            let base_pn = min2_pn.max(cur_phi);
            let c_th_pn = th_phi.min(base_pn.saturating_add((base_pn / 4).max(1)));
            let (ck1, ck2_opt) = replies[best_i].clone();
            if let Some(ck2) = ck2_opt {
                let (dn1, pn1) = *self.tt_and.get(&ck1).unwrap_or(&(1, 1));
                let (dn2, pn2) = *self.tt_and.get(&ck2).unwrap_or(&(1, 1));
                let pick1 = if pn1 == 0 { false } else if pn2 == 0 { true } else { dn1 <= dn2 };
                if pick1 {
                    self.mid_and(&ck1, c_th_dn.max(dn1.saturating_add(1)).min(INF), c_th_pn.saturating_sub(pn2).max(pn1.saturating_add(1)).min(INF));
                } else {
                    self.mid_and(&ck2, c_th_dn.max(dn2.saturating_add(1)).min(INF), c_th_pn.saturating_sub(pn1).max(pn2.saturating_add(1)).min(INF));
                }
            } else {
                self.mid_and(&ck1, c_th_dn, c_th_pn);
            }
        }
    }

    fn mid_and(&mut self, key: &WinBandKey, th_phi: u32, th_delta: u32) {
        let (p0, d0) = self.lookup_and(key);
        if p0 >= th_phi || d0 >= th_delta || self.nodes >= self.max_nodes { return; }
        self.nodes += 1;
        let ck = canon_win_key(self.w, self.h_lo, self.t, key);
        enum Br { Or(WinBandKey), And(WinBandKey) }
        let mut branches = Vec::with_capacity(self.w as usize);
        for c in 0..self.w {
            let ci = c as usize;
            let cand = match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < self.t => {
                    let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(tt + 1);
                    Some(Br::Or(WinBandKey { opp_top: ot, cols: cols1, ..ck.clone() }))
                }
                ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Low(r + 1);
                    Some(Br::Or(WinBandKey { opp_lo: ol, cols: cols1, ..ck.clone() }))
                }
                ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                    let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    if self.allow_loose_fr {
                        cols1[ci] = ColBand2::MidLoose;
                        Some(Br::Or(WinBandKey { opp_lo: ol, cols: cols1, ..ck.clone() }))
                    } else {
                        cols1[ci] = ColBand2::MidOdd;
                        Some(Br::And(WinBandKey { opp_lo: ol, cols: cols1, ..ck.clone() }))
                    }
                }
                ColBand2::MidLoose => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidUsed;
                    Some(Br::And(WinBandKey { cols: cols1, ..ck.clone() }))
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                    Some(Br::And(WinBandKey { cols: cols1, ..ck.clone() }))
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                    Some(Br::Or(WinBandKey { cols: cols1, ..ck.clone() }))
                }
                _ => None,
            };
            if let Some(br) = cand {
                match br {
                    Br::Or(st) => match self.eval_or_terminal(&st) {
                        Some((INF, 0)) => { self.tt_and.insert(ck, (0, INF)); return; }
                        Some((0, INF)) => {}
                        None => branches.push(Br::Or(st)),
                        _ => unreachable!(),
                    },
                    Br::And(k2) => match self.eval_and_terminal(&k2) {
                        Some((0, INF)) => { self.tt_and.insert(ck, (0, INF)); return; }
                        Some((INF, 0)) => {}
                        None => branches.push(Br::And(canon_win_key(self.w, self.h_lo, self.t, &k2))),
                        _ => unreachable!(),
                    },
                }
            }
        }
        if branches.is_empty() {
            self.tt_and.insert(ck, (INF, 0));
            return;
        }
        loop {
            if self.nodes >= self.max_nodes { return; }
            let mut min_dn = INF;
            let mut min2_dn = INF;
            let mut sum_pn: u64 = 0;
            let mut best_i = 0usize;
            let mut best_pn = 0u32;
            for (i, br) in branches.iter().enumerate() {
                let (cpn, cdn) = match br {
                    Br::Or(st) => *self.tt_or.get(st).unwrap_or(&(1, 1)),
                    Br::And(ck2) => { let (dn, pn) = *self.tt_and.get(ck2).unwrap_or(&(1, 1)); (pn, dn) }
                };
                sum_pn = (sum_pn + cpn as u64).min(INF as u64);
                if cdn < min_dn { min2_dn = min_dn; min_dn = cdn; best_i = i; best_pn = cpn; }
                else if cdn < min2_dn { min2_dn = cdn; }
            }
            let cur_phi = min_dn;
            let cur_delta = sum_pn as u32;
            self.tt_and.insert(ck.clone(), (cur_phi, cur_delta));
            if cur_phi >= th_phi || cur_delta >= th_delta { return; }
            let c_th_pn = (th_delta as u64 + best_pn as u64 - sum_pn).min(INF as u64) as u32;
            let base_dn = min2_dn.max(cur_phi);
            let c_th_dn = th_phi.min(base_dn.saturating_add((base_dn / 4).max(1)));
            match &branches[best_i] {
                Br::Or(st) => { let s2 = st.clone(); self.mid_or(&s2, c_th_pn, c_th_dn); }
                Br::And(ck2) => { let k2 = ck2.clone(); self.mid_and(&k2, c_th_dn, c_th_pn); }
            }
        }
    }
}

pub fn run_band_seven_full_experiment() {
    println!("=== CONTROLLED EXPERIMENT: 7-col FULL CENTER COLUMN (FirstWins, +BoundaryWins +INNER) ===");
    let configs: &[(u32, u32, bool, bool, bool, u64)] = &[
        // (K, T, ef, fr, use_inner, budget)
        (6, 0, true,  true,  true,  15_000_000),
        (6, 2, true,  true,  true,  15_000_000),
        (6, 4, true,  true,  true,  25_000_000),
    ];

    for &(k, t, ef, fr, inner, budget) in configs {
        let w = 7u32;
        let t0 = Instant::now();
        let mut s = SevenFullSolver::new(w, k, t, ef, fr, inner, budget);
        let mut mine_lo = 0u128;
        let mut opp_lo = 0u128;
        for r in 0..k {
            if r % 2 == 0 {
                mine_lo |= 1u128 << bit(s.h_lo, 3, r);
            } else {
                opp_lo |= 1u128 << bit(s.h_lo, 3, r);
            }
        }
        let mut mine_top = 0u128;
        let mut opp_top = 0u128;
        for r in 0..t {
            if r % 2 == 0 {
                mine_top |= 1u128 << bit(t + 3, 3, 3 + r);
            } else {
                opp_top |= 1u128 << bit(t + 3, 3, 3 + r);
            }
        }
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize {
            cols[c] = ColBand2::Low(0);
        }
        cols[3] = ColBand2::Top(t as u8);
        let st0 = WinBandKey {
            mine_lo,
            opp_lo,
            mine_top,
            opp_top,
            shifted: 0,
            loose: 0,
            free_used: 0,
            cols,
        };
        s.mid_or(&st0, INF, INF);
        let (pn, dn) = s.lookup_or(&st0);
        let status = if pn == 0 {
            "PROVED!!"
        } else if dn == 0 {
            "DISPROVED"
        } else {
            "BUDGET"
        };
        println!(
            "  7x({}+2m+{}) exact={:<2} EF={:<5} FR={:<5} INNER={:<5} | {:9} | {:6.2}s | nodes={:<7} | and={:<7} | pn={:<8} dn={:<8}",
            k, t, k + t, ef, fr, inner, status, t0.elapsed().as_secs_f64(), s.nodes, s.tt_and.len(), pn, dn
        );
    }
}

/// Controlled bottom-only (`T = 0`) vs two-ended (`T = 2`) ablation with matched exact rows (`K + T`)
/// and identical solver rules (`Band.lean` base: `EF = false, FR = false`) & node budget (`2M` nodes).
pub fn run_band_ablation() {
    println!("=== CONTROLLED ABLATION: Bottom-Only (T=0) vs Two-Ended (T=2) [Band.lean base rules, budget=2M] ===");
    let cases: &[(&str, u32, u32, u32, bool)] = &[
        // (label, w, k, t, win)
        ("4-col odd  ~FirstWins (K=3,T=0 vs K=3,T=2)", 4, 3, 0, false),
        ("4-col odd  ~FirstWins (K=5,T=0, 5 exact)  ", 4, 5, 0, false),
        ("4-col odd  ~FirstWins (K=3,T=2, 5 exact)  ", 4, 3, 2, false),
        ("5-col even ~FirstWins (K=2,T=0, 2 exact)  ", 5, 2, 0, false),
        ("5-col even ~FirstWins (K=4,T=0, 4 exact)  ", 5, 4, 0, false),
        ("5-col even ~FirstWins (K=2,T=2, 4 exact)  ", 5, 2, 2, false),
        ("6-col even ~FirstWins (K=2,T=0, 2 exact)  ", 6, 2, 0, false),
        ("6-col even ~FirstWins (K=4,T=0, 4 exact)  ", 6, 4, 0, false),
        ("6-col even ~FirstWins (K=2,T=2, 4 exact)  ", 6, 2, 2, false),
        ("6-col even SecondWins (K=6,T=0, 6 exact)  ", 6, 6, 0, true),
        ("6-col even SecondWins (K=4,T=2, 6 exact)  ", 6, 4, 2, true),
        ("6-col even SecondWins (K=2,T=4, 6 exact)  ", 6, 2, 4, true),
    ];
    for &(lbl, w, k, t, win) in cases {
        let t0 = Instant::now();
        let mut s = BandDfpnSolver::new(w, k, t, win, false, false, 2_000_000);
        let (pn, dn) = s.solve_second();
        let status = if pn == 0 {
            "PROVED!!"
        } else if dn == 0 {
            "DISPROVED"
        } else {
            "BUDGET"
        };
        let extracted = if pn == 0 && !win {
            format!("lean_states={}", s.extract_lean_table().len())
        } else {
            format!("pn={} dn={}", pn, dn)
        };
        println!(
            "  {} | {:9} | {:6.2}s | nodes={:<7} | and={:<7} | {}",
            lbl, status, t0.elapsed().as_secs_f64(), s.nodes, s.tt_and.len(), extracted
        );
    }
}

/// Concrete-to-Infinite `Band` Gap Miner (`band-gap-mine`):
/// Runs `BandDfpnSolver` on narrow `DISPROVED` Band geometries whose concrete boards are actually
/// `SecondWins` / `Draw` (`6×(2+2m+4)` SecondWins, `7×(3+2m+2)` ¬FirstWins, `8×(2+2m+2)` ¬FirstWins),
/// then walks the exact `dn == 0` adversary counterexample witness to classify the EXACT abstraction
/// failure causes (`OVERAPPROX_LO`, `OVERAPPROX_TOP`, `REAL_LO_4`, `REAL_TOP_4`, `ALL_FULL_NO_WIN`,
/// `MID_USED_BLOCKED`) and print the shallowest failing board in ASCII!
pub fn run_band_gap_mine() {
    println!("=== CONCRETE-TO-INFINITE BAND GAP MINER ===");
    let targets: &[(&str, u32, u32, u32, bool, bool, bool, u64, Option<u32>)] = &[
        ("6x(2+2m+4) SecondWins [open c2]", 6, 2, 4, true, true, true, 6_000_000, Some(2)),
        ("8x(2+2m+2) ~FirstWins [open c3]", 8, 2, 2, false, true, true, 8_000_000, Some(3)),
    ];

    #[derive(Default)]
    struct GapStats {
        leaves: usize,
        overapprox_lo: usize,
        real_lo_4: usize,
        overapprox_top: usize,
        real_top_4: usize,
        all_full_no_win: usize,
        had_mid_used: usize,
        had_mid_loose: usize,
        had_shifted: usize,
        shallowest_depth: usize,
        shallowest_desc: String,
    }

    fn format_band_board(w: u32, h_lo: u32, k: u32, t: u32, mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128, shifted: u16, loose: u16, cols: &[ColBand2; MAX_BAND_W]) -> String {
        let mut s = String::new();
        s.push_str(&format!("  cols={:?} shifted={:#x} loose={:#x}\n", &cols[..w as usize], shifted, loose));
        if t > 0 {
            for r in (0..t).rev() {
                s.push_str(&format!("  T{}: ", r));
                for c in 0..w {
                    let b = 1u128 << bit(t + 3, c, 3 + r);
                    let ch = if (mine_top & b) != 0 { 'P' } else if (opp_top & b) != 0 { 'Q' } else { '.' };
                    s.push(ch);
                    s.push(' ');
                }
                s.push('\n');
            }
        }
        s.push_str("  --- mid (2m) ---\n");
        for r in (0..k).rev() {
            s.push_str(&format!("  L{}: ", r));
            for c in 0..w {
                let b = 1u128 << bit(h_lo, c, r);
                let ch = if (mine_lo & b) != 0 { 'P' } else if (opp_lo & b) != 0 { 'Q' } else { '.' };
                s.push(ch);
                s.push(' ');
            }
            s.push('\n');
        }
        s
    }

    fn classify_leaf(
        s: &BandDfpnSolver,
        depth: usize,
        reason_tag: &str,
        mine_lo: u128,
        opp_lo: u128,
        mine_top: u128,
        opp_top: u128,
        shifted: u16,
        loose: u16,
        cols: &[ColBand2; MAX_BAND_W],
        stats: &mut GapStats,
    ) {
        stats.leaves += 1;
        let qlo = s.is_quiet_lo(mine_lo, opp_lo, shifted, loose);
        let qtop = s.is_quiet_top(mine_lo, opp_lo, opp_top, shifted, loose);
        let real_lo = four(s.h_lo, opp_lo);
        let real_top = four(s.t + 3, opp_top);
        let cause = if !qlo {
            if real_lo {
                stats.real_lo_4 += 1;
                "REAL_LO_4"
            } else {
                stats.overapprox_lo += 1;
                "OVERAPPROX_LO"
            }
        } else if !qtop {
            if real_top {
                stats.real_top_4 += 1;
                "REAL_TOP_4"
            } else {
                stats.overapprox_top += 1;
                "OVERAPPROX_TOP"
            }
        } else if s.all_full(cols) {
            stats.all_full_no_win += 1;
            "ALL_FULL_NO_WIN"
        } else {
            "OTHER"
        };
        if (0..s.w as usize).any(|c| cols[c] == ColBand2::MidUsed) {
            stats.had_mid_used += 1;
        }
        if loose != 0 || (0..s.w as usize).any(|c| cols[c] == ColBand2::MidLoose) {
            stats.had_mid_loose += 1;
        }
        if shifted != 0 {
            stats.had_shifted += 1;
        }
        if depth < stats.shallowest_depth {
            stats.shallowest_depth = depth;
            stats.shallowest_desc = format!(
                "depth={} cause={} ({})\n{}",
                depth,
                cause,
                reason_tag,
                format_band_board(s.w, s.h_lo, s.k, s.t, mine_lo, opp_lo, mine_top, opp_top, shifted, loose, cols)
            );
        }
    }

    fn walk_disproof_and(
        s: &BandDfpnSolver,
        key: &BandKey2,
        depth: usize,
        seen: &mut std::collections::HashSet<BandKey2>,
        stats: &mut GapStats,
    ) {
        if stats.leaves >= 400 || depth > 24 {
            return;
        }
        let ck = canon_key(s.w, s.h_lo, s.t, key);
        if s.eval_and_terminal(&ck) == Some((0, INF)) {
            classify_leaf(s, depth, "AND_TERM", ck.mine_lo, ck.opp_lo, ck.mine_top, ck.opp_top, ck.shifted, ck.loose, &ck.cols, stats);
            return;
        }
        if !seen.insert(ck.clone()) {
            return;
        }
        // Pick the FIRST opponent move with `dn == 0` (adversary winning attack!)
        for c in 0..s.w {
            let ci = c as usize;
            match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < s.t => {
                    let ot = ck.opp_top | (1u128 << bit(s.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(tt + 1);
                    let st = AfterOppKey { opp_top: ot, cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_disproof_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::Low(r) if (r as u32) + 1 < s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Low(r + 1);
                    let st = AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_disproof_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::Low(r) if (r as u32) + 1 == s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    if s.allow_loose_fr {
                        cols1[ci] = ColBand2::MidLoose;
                        let st = AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                        if s.lookup_or(&st).1 == 0 {
                            walk_disproof_or(s, &st, depth + 1, seen, stats);
                            return;
                        }
                    } else {
                        cols1[ci] = ColBand2::MidOdd;
                        let k2 = BandKey2 { opp_lo: ol, cols: cols1, ..ck.clone() };
                        if s.lookup_and(&k2).0 == 0 {
                            walk_disproof_and(s, &k2, depth + 1, seen, stats);
                            return;
                        }
                    }
                }
                ColBand2::MidLoose => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::MidUsed;
                    let k2 = BandKey2 { cols: cols1, ..ck.clone() };
                    if s.lookup_and(&k2).0 == 0 {
                        walk_disproof_and(s, &k2, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    let k2 = BandKey2 { cols: cols1, ..ck.clone() };
                    if s.lookup_and(&k2).0 == 0 {
                        walk_disproof_and(s, &k2, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    let st = AfterOppKey { cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_disproof_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                _ => {}
            }
        }
    }

    fn walk_disproof_or(
        s: &BandDfpnSolver,
        st: &AfterOppKey,
        depth: usize,
        seen: &mut std::collections::HashSet<BandKey2>,
        stats: &mut GapStats,
    ) {
        if stats.leaves >= 400 || depth > 24 {
            return;
        }
        if s.eval_or_terminal(st) == Some((INF, 0)) {
            classify_leaf(s, depth, "OR_TERM", st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &st.cols, stats);
            return;
        }
        let replies = s.gen_def_replies(st);
        for (k1, k2_opt) in replies {
            if stats.leaves >= 400 {
                break;
            }
            if let Some(k2) = k2_opt {
                if s.lookup_and(&k1).0 == 0 {
                    walk_disproof_and(s, &k1, depth + 1, seen, stats);
                } else if s.lookup_and(&k2).0 == 0 {
                    walk_disproof_and(s, &k2, depth + 1, seen, stats);
                }
            } else if s.lookup_and(&k1).0 == 0 {
                walk_disproof_and(s, &k1, depth + 1, seen, stats);
            }
        }
    }

    for &(lbl, w, k, t, win, ef, fr, budget, open_opt) in targets {
        let t0 = Instant::now();
        let mut s = BandDfpnSolver::new(w, k, t, win, ef, fr, budget);
        let (pn, dn, open_st) = if let Some(oc) = open_opt {
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            for c in 0..w as usize {
                cols[c] = ColBand2::Low(0);
            }
            cols[oc as usize] = ColBand2::Low(1);
            let st0 = AfterOppKey {
                mine_lo: 0,
                opp_lo: 1u128 << bit(s.h_lo, oc, 0),
                mine_top: 0,
                opp_top: 0,
                shifted: 0,
                loose: 0,
                cols,
            };
            s.mid_or(&st0, INF, INF);
            let (p, d) = s.lookup_or(&st0);
            (p, d, Some(st0))
        } else {
            let (p, d) = s.solve_second();
            (p, d, None)
        };
        let st_str = if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" };
        println!(
            "\n--- {} | {} ({:.2}s, nodes={}, pn={}, dn={}) ---",
            lbl, st_str, t0.elapsed().as_secs_f64(), s.nodes, pn, dn
        );
        if dn == 0 {
            let mut stats = GapStats { shallowest_depth: usize::MAX, ..Default::default() };
            let mut seen = std::collections::HashSet::new();
            if let Some(st0) = open_st {
                walk_disproof_or(&s, &st0, 0, &mut seen, &mut stats);
            } else {
                let mut cols = [ColBand2::Top(0); MAX_BAND_W];
                for c in 0..w as usize {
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
                walk_disproof_and(&s, &root, 0, &mut seen, &mut stats);
            }
            let n = stats.leaves.max(1) as f64;
            println!(
                "  Disproof leaves={} | OVERAPPROX_LO={} ({:.0}%) | REAL_LO_4={} ({:.0}%) | OVERAPPROX_TOP={} ({:.0}%) | REAL_TOP_4={} ({:.0}%) | ALL_FULL_NO_WIN={} ({:.0}%)",
                stats.leaves,
                stats.overapprox_lo, 100.0 * stats.overapprox_lo as f64 / n,
                stats.real_lo_4, 100.0 * stats.real_lo_4 as f64 / n,
                stats.overapprox_top, 100.0 * stats.overapprox_top as f64 / n,
                stats.real_top_4, 100.0 * stats.real_top_4 as f64 / n,
                stats.all_full_no_win, 100.0 * stats.all_full_no_win as f64 / n,
            );
            println!(
                "  Context on failing leaves: had_mid_used={} ({:.0}%), had_mid_loose={} ({:.0}%), had_shifted={} ({:.0}%)",
                stats.had_mid_used, 100.0 * stats.had_mid_used as f64 / n,
                stats.had_mid_loose, 100.0 * stats.had_mid_loose as f64 / n,
                stats.had_shifted, 100.0 * stats.had_shifted as f64 / n,
            );
            println!("  Shallowest disproof witness:\n{}", stats.shallowest_desc);
        }
    }
}

/// First-player `BandV2` gap miner (`win = false`, `H_lo = K + 4`, `+EvenFree +FR=1 +BI`):
/// Runs from `(open_col, opp_reply)` OR-node, classifies up to 400 disproof leaves if `dn == 0`
/// (printing the 2 shallowest ASCII witnesses), AND scans `solver.tt_and` to measure how many
/// unsolved/expanded AND-states `BandAftereven` (Rule A `def_win` cutoff + Rule B multi-cell `TooLate`)
/// and `BandCross2x2` would immediately close!
pub fn run_band_gap_mine_first(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    opp_reply: u32,
    budget: u64,
) {
    let t0 = Instant::now();
    let mut s = BandDfpnSolver::new(w, k, t, false, true, true, budget)
        .with_bi(true)
        .with_lean_v2_mode();
    let h_lo = s.h_lo;
    let mut cols = [ColBand2::Top(0); MAX_BAND_W];
    for c in 0..w as usize {
        cols[c] = ColBand2::Low(0);
    }
    cols[open_col as usize] = ColBand2::Low(1);
    let mine_lo = 1u128 << bit(h_lo, open_col, 0);
    let opp_r = if opp_reply == open_col { 1u32 } else { 0u32 };
    cols[opp_reply as usize] = ColBand2::Low((opp_r + 1) as u8);
    let opp_lo = 1u128 << bit(h_lo, opp_reply, opp_r);
    let st0 = AfterOppKey {
        mine_lo,
        opp_lo,
        mine_top: 0,
        opp_top: 0,
        shifted: 0,
        loose: 0,
        cols,
    };
    s.mid_or(&st0, INF, INF);
    let (pn, dn) = s.lookup_or(&st0);
    let st_str = if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!(
        "\n=== BANDV2 FIRST GAP-MINE: {}x({}+2m+{}) open={} opp={} | {} ({:.2}s, nodes={}, tt_and={}, pn={}, dn={}) ===",
        w, k, t, open_col, opp_reply, st_str, t0.elapsed().as_secs_f64(), s.nodes, s.tt_and.len(), pn, dn
    );

    // Measure potential leaf-oracle hit rate across unsolved/expanded AND-states in `tt_and`.
    let mut n_total_and = 0usize;
    let mut n_unsolved_and = 0usize;
    let mut n_disproved_and = 0usize;
    let mut n_ae_hit = 0usize;
    let mut n_ae_rule_a = 0usize;
    let mut n_ae_rule_b = 0usize;
    let mut n_ae_disproved = 0usize;
    let mut n_cross_hit = 0usize;
    let mut n_sample_scanned = 0usize;
    let max_scan = 200_000usize;
    for (key, &(dn_v, pn_v)) in &s.tt_and {
        n_total_and += 1;
        if pn_v == 0 {
            continue;
        }
        let is_unsolved = dn_v != 0;
        if is_unsolved {
            n_unsolved_and += 1;
        } else {
            n_disproved_and += 1;
        }
        if n_sample_scanned >= max_scan {
            continue;
        }
        n_sample_scanned += 1;
        if let Some(plan) = band_aftereven_plan(w, h_lo, k, t, key, false, false, None) {
            if is_unsolved {
                n_ae_hit += 1;
                if plan.n_stops > 0 { n_ae_rule_a += 1; }
                if plan.n_ae_killed > 0 { n_ae_rule_b += 1; }
            } else {
                n_ae_disproved += 1;
            }
        }
        if is_unsolved && band_cross2x2_plan(w, h_lo, k, t, key, 2).is_some() {
            n_cross_hit += 1;
        }
    }
    println!(
        "  tt_and scan ({}/{} non-proved): unsolved={} disproved={} | BandAftereven hits: {} ({:.2}%) [ruleA_stops={} ruleB_killed={}] + {} on disproved! | Cross2x2 hits: {} ({:.2}%)",
        n_sample_scanned, n_total_and, n_unsolved_and, n_disproved_and,
        n_ae_hit, 100.0 * n_ae_hit as f64 / n_sample_scanned.max(1) as f64,
        n_ae_rule_a, n_ae_rule_b, n_ae_disproved,
        n_cross_hit, 100.0 * n_cross_hit as f64 / n_sample_scanned.max(1) as f64
    );

    if dn != 0 {
        return;
    }

    #[derive(Default)]
    struct FGStats {
        leaves: usize,
        real_lo_4: usize,
        overapprox_lo: usize,
        real_top_4: usize,
        overapprox_top: usize,
        no_reply: usize,
        had_shifted: usize,
        had_loose: usize,
        had_mid_used: usize,
        shallowest: Vec<(usize, String)>,
    }

    fn fmt_board(w: u32, h_lo: u32, k: u32, t: u32, mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128, shifted: u16, loose: u16, cols: &[ColBand2; MAX_BAND_W]) -> String {
        let mut s = String::new();
        s.push_str(&format!("  cols={:?} shifted={:#x} loose={:#x}\n", &cols[..w as usize], shifted, loose));
        if t > 0 {
            for r in (0..t).rev() {
                s.push_str(&format!("  T{}: ", r));
                for c in 0..w {
                    let b = 1u128 << bit(t + 3, c, 3 + r);
                    s.push(if (mine_top & b) != 0 { 'P' } else if (opp_top & b) != 0 { 'Q' } else { '.' });
                    s.push(' ');
                }
                s.push('\n');
            }
        }
        s.push_str("  --- mid (2m) ---\n");
        for r in (0..k).rev() {
            s.push_str(&format!("  L{}: ", r));
            for c in 0..w {
                let b = 1u128 << bit(h_lo, c, r);
                s.push(if (mine_lo & b) != 0 { 'P' } else if (opp_lo & b) != 0 { 'Q' } else { '.' });
                s.push(' ');
            }
            s.push('\n');
        }
        s
    }

    fn classify(
        s: &BandDfpnSolver,
        depth: usize,
        tag: &str,
        mine_lo: u128,
        opp_lo: u128,
        mine_top: u128,
        opp_top: u128,
        shifted: u16,
        loose: u16,
        cols: &[ColBand2; MAX_BAND_W],
        stats: &mut FGStats,
    ) {
        stats.leaves += 1;
        let qlo = s.is_quiet_lo(mine_lo, opp_lo, shifted, loose);
        let qtop = s.is_quiet_top(mine_lo, opp_lo, opp_top, shifted, loose);
        let cause = if !qlo {
            if four(s.h_lo, opp_lo) { stats.real_lo_4 += 1; "REAL_LO_4" }
            else { stats.overapprox_lo += 1; "OVERAPPROX_LO" }
        } else if !qtop {
            if four(s.t + 3, opp_top) { stats.real_top_4 += 1; "REAL_TOP_4" }
            else { stats.overapprox_top += 1; "OVERAPPROX_TOP" }
        } else {
            stats.no_reply += 1;
            "NO_REPLY"
        };
        if shifted != 0 { stats.had_shifted += 1; }
        if loose != 0 || (0..s.w as usize).any(|c| cols[c] == ColBand2::MidLoose) { stats.had_loose += 1; }
        if (0..s.w as usize).any(|c| cols[c] == ColBand2::MidUsed) { stats.had_mid_used += 1; }
        let desc = format!(
            "depth={} cause={} ({})\n{}",
            depth, cause, tag,
            fmt_board(s.w, s.h_lo, s.k, s.t, mine_lo, opp_lo, mine_top, opp_top, shifted, loose, cols)
        );
        stats.shallowest.push((depth, desc));
        stats.shallowest.sort_by_key(|x| x.0);
        if stats.shallowest.len() > 2 {
            stats.shallowest.truncate(2);
        }
    }

    fn walk_and(
        s: &BandDfpnSolver,
        key: &BandKey2,
        depth: usize,
        seen: &mut std::collections::HashSet<BandKey2>,
        stats: &mut FGStats,
    ) {
        if stats.leaves >= 400 || depth > 28 { return; }
        let ck = canon_key(s.w, s.h_lo, s.t, key);
        if s.eval_and_terminal(&ck) == Some((0, INF)) {
            classify(s, depth, "AND_TERM", ck.mine_lo, ck.opp_lo, ck.mine_top, ck.opp_top, ck.shifted, ck.loose, &ck.cols, stats);
            return;
        }
        if !seen.insert(ck.clone()) { return; }
        for c in 0..s.w {
            let ci = c as usize;
            match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < s.t => {
                    let ot = ck.opp_top | (1u128 << bit(s.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(tt + 1);
                    let st = AfterOppKey { opp_top: ot, cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::Low(r) if (r as u32) + 1 < s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Low(r + 1);
                    let st = AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::Low(r) if (r as u32) + 1 == s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::MidLoose;
                    let st = AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::MidLoose => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::MidUsed;
                    let k2 = BandKey2 { cols: cols1, ..ck.clone() };
                    if s.lookup_and(&k2).0 == 0 {
                        walk_and(s, &k2, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    let k2 = BandKey2 { cols: cols1, ..ck.clone() };
                    if s.lookup_and(&k2).0 == 0 {
                        walk_and(s, &k2, depth + 1, seen, stats);
                        return;
                    }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols;
                    cols1[ci] = ColBand2::Top(0);
                    let st = AfterOppKey { cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&st).1 == 0 {
                        walk_or(s, &st, depth + 1, seen, stats);
                        return;
                    }
                }
                _ => {}
            }
        }
    }

    fn walk_or(
        s: &BandDfpnSolver,
        st: &AfterOppKey,
        depth: usize,
        seen: &mut std::collections::HashSet<BandKey2>,
        stats: &mut FGStats,
    ) {
        if stats.leaves >= 400 || depth > 28 { return; }
        if s.eval_or_terminal(st) == Some((INF, 0)) {
            classify(s, depth, "OR_TERM", st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &st.cols, stats);
            return;
        }
        let replies = s.gen_def_replies(st);
        if replies.is_empty() {
            classify(s, depth, "OR_NO_REPLY", st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &st.cols, stats);
            return;
        }
        for (k1, k2_opt) in replies {
            if stats.leaves >= 400 { break; }
            if let Some(k2) = k2_opt {
                if s.lookup_and(&k1).0 == 0 {
                    walk_and(s, &k1, depth + 1, seen, stats);
                } else if s.lookup_and(&k2).0 == 0 {
                    walk_and(s, &k2, depth + 1, seen, stats);
                }
            } else if s.lookup_and(&k1).0 == 0 {
                walk_and(s, &k1, depth + 1, seen, stats);
            }
        }
    }

    let mut stats = FGStats::default();
    let mut seen = std::collections::HashSet::new();
    walk_or(&s, &st0, 0, &mut seen, &mut stats);
    let nf = stats.leaves.max(1) as f64;
    println!(
        "  Disproof leaves={} | REAL_LO_4={} ({:.0}%) | OVERAPPROX_LO={} ({:.0}%) | REAL_TOP_4={} ({:.0}%) | OVERAPPROX_TOP={} ({:.0}%) | NO_REPLY={} ({:.0}%)",
        stats.leaves,
        stats.real_lo_4, 100.0 * stats.real_lo_4 as f64 / nf,
        stats.overapprox_lo, 100.0 * stats.overapprox_lo as f64 / nf,
        stats.real_top_4, 100.0 * stats.real_top_4 as f64 / nf,
        stats.overapprox_top, 100.0 * stats.overapprox_top as f64 / nf,
        stats.no_reply, 100.0 * stats.no_reply as f64 / nf,
    );
    println!(
        "  Context: had_shifted={} ({:.0}%), had_loose={} ({:.0}%), had_mid_used={} ({:.0}%)",
        stats.had_shifted, 100.0 * stats.had_shifted as f64 / nf,
        stats.had_loose, 100.0 * stats.had_loose as f64 / nf,
        stats.had_mid_used, 100.0 * stats.had_mid_used as f64 / nf,
    );
    for (idx, (_, desc)) in stats.shallowest.iter().enumerate() {
        println!("  Shallowest witness #{}:\n{}", idx + 1, desc);
    }
}

/// Gap-miner for Second-player `~FirstWins` openings WITH optional `+AE` (`use_aftereven`),
/// printing exact disproof causes and the shallowest 5 counterexample witnesses.
pub fn run_band_gap_mine_second(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    budget: u64,
    use_aftereven: bool,
) {
    let t0 = Instant::now();
    let mut s = BandDfpnSolver::new(w, k, t, false, true, true, budget)
        .with_bi(true)
        .with_aftereven(use_aftereven);
    let h_lo = s.h_lo;
    let mut cols = [ColBand2::Top(0); MAX_BAND_W];
    for c in 0..w as usize {
        cols[c] = ColBand2::Low(0);
    }
    cols[open_col as usize] = ColBand2::Low(1);
    let st0 = AfterOppKey {
        mine_lo: 0,
        opp_lo: 1u128 << bit(h_lo, open_col, 0),
        mine_top: 0,
        opp_top: 0,
        shifted: 0,
        loose: 0,
        cols,
    };
    s.mid_or(&st0, INF, INF);
    let (pn, dn) = s.lookup_or(&st0);
    let st_str = if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!(
        "\n=== BANDV2 SECOND GAP-MINE{}: {}x({}+2m+{}) open={} | {} ({:.2}s, nodes={}, tt_and={}, pn={}, dn={}) ===",
        if use_aftereven { " +AE" } else { "" },
        w, k, t, open_col, st_str, t0.elapsed().as_secs_f64(), s.nodes, s.tt_and.len(), pn, dn
    );
    if dn != 0 {
        return;
    }

    #[derive(Default)]
    struct SGStats {
        leaves: usize,
        real_lo_4: usize,
        overapprox_lo: usize,
        real_top_4: usize,
        overapprox_top: usize,
        no_reply: usize,
        had_shifted: usize,
        had_loose: usize,
        had_mid_used: usize,
        shallowest: Vec<(usize, String)>,
    }

    fn fmt_b(s: &BandDfpnSolver, mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128, shifted: u16, loose: u16, cols: &[ColBand2; MAX_BAND_W]) -> String {
        let mut out = String::new();
        out.push_str(&format!("  cols={:?} shifted={:#x} loose={:#x}\n", &cols[..s.w as usize], shifted, loose));
        if s.t > 0 {
            for r in (0..s.t).rev() {
                out.push_str(&format!("  T{}: ", r));
                for c in 0..s.w {
                    let b = 1u128 << bit(s.t + 3, c, 3 + r);
                    out.push(if (mine_top & b) != 0 { 'P' } else if (opp_top & b) != 0 { 'Q' } else { '.' });
                    out.push(' ');
                }
                out.push('\n');
            }
        }
        out.push_str("  --- mid (2m) ---\n");
        for r in (0..s.k).rev() {
            out.push_str(&format!("  L{}: ", r));
            for c in 0..s.w {
                let b = 1u128 << bit(s.h_lo, c, r);
                out.push(if (mine_lo & b) != 0 { 'P' } else if (opp_lo & b) != 0 { 'Q' } else { '.' });
                out.push(' ');
            }
            out.push('\n');
        }
        out
    }

    fn cls(s: &BandDfpnSolver, depth: usize, tag: &str, mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128, shifted: u16, loose: u16, cols: &[ColBand2; MAX_BAND_W], st: &mut SGStats) {
        st.leaves += 1;
        let qlo = s.is_quiet_lo(mine_lo, opp_lo, shifted, loose);
        let qtop = s.is_quiet_top(mine_lo, opp_lo, opp_top, shifted, loose);
        let mut extra = String::new();
        let cause = if !qlo {
            if four(s.h_lo, opp_lo) { st.real_lo_4 += 1; "REAL_LO_4" }
            else {
                st.overapprox_lo += 1;
                let rm = row_mask_lo(s.w, s.h_lo, s.k);
                let mp = mine_lo & rm;
                let mq = opp_lo & rm;
                let ms = mp & col_row_k1_lo(s.w, s.h_lo, s.k, shifted);
                let ml = mq & col_row_k1_lo(s.w, s.h_lo, s.k, loose);
                let mq_nl = mq & !ml;
                let mq_sh = mq_nl & col_row_k1_lo(s.w, s.h_lo, s.k, shifted);
                let loose_k = ml << 1;
                let mut highs = (mp << 1) | (mp << 3) | (ms << 2) | loose_k | (ml << 3) | (mq_nl << 2) | (mq_sh << 3);
                if s.h_lo >= s.k + 4 { highs |= (ms << 4) | (mq_nl << 4); }
                let v_lo = (opp_lo & ((opp_lo << 1) | rows_mask(s.h_lo, 1, s.w))) | loose_k;
                let n_lo = opp_lo | highs;
                for d in [s.h_lo + 1, s.h_lo + 2, s.h_lo] {
                    let ls = lines_in(d, n_lo) & lines_at(d, v_lo);
                    if ls != 0 {
                        let b = ls.trailing_zeros();
                        let stride = s.h_lo + 1;
                        extra.push_str(&format!(" hit(d={}):", d));
                        for j in 0..4 {
                            let bi = b + j * d;
                            extra.push_str(&format!(" ({},{})[{}]", bi / stride, bi % stride, if ((opp_lo >> bi) & 1) != 0 { 'Q' } else { 'H' }));
                        }
                        break;
                    }
                }
                if extra.is_empty() && hit(1, opp_lo | loose_k) { extra.push_str(" vert_loose_k"); }
                "OVERAPPROX_LO"
            }
        } else if !qtop {
            if four(s.t + 3, opp_top) { st.real_top_4 += 1; "REAL_TOP_4" }
            else { st.overapprox_top += 1; "OVERAPPROX_TOP" }
        } else {
            st.no_reply += 1;
            "NO_REPLY"
        };
        if shifted != 0 { st.had_shifted += 1; }
        if loose != 0 || (0..s.w as usize).any(|c| cols[c] == ColBand2::MidLoose) { st.had_loose += 1; }
        if (0..s.w as usize).any(|c| cols[c] == ColBand2::MidUsed) { st.had_mid_used += 1; }
        let desc = format!("depth={} cause={}{} ({})\n{}", depth, cause, extra, tag, fmt_b(s, mine_lo, opp_lo, mine_top, opp_top, shifted, loose, cols));
        st.shallowest.push((depth, desc));
        st.shallowest.sort_by_key(|x| x.0);
        if st.shallowest.len() > 5 { st.shallowest.truncate(5); }
    }

    fn walk_a(s: &BandDfpnSolver, key: &BandKey2, depth: usize, seen: &mut std::collections::HashSet<BandKey2>, st: &mut SGStats) {
        if st.leaves >= 400 || depth > 28 { return; }
        let ck = canon_key(s.w, s.h_lo, s.t, key);
        if s.eval_and_terminal(&ck) == Some((0, INF)) {
            cls(s, depth, "AND_TERM", ck.mine_lo, ck.opp_lo, ck.mine_top, ck.opp_top, ck.shifted, ck.loose, &ck.cols, st);
            return;
        }
        if !seen.insert(ck.clone()) { return; }
        for c in 0..s.w {
            let ci = c as usize;
            match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < s.t => {
                    let ot = ck.opp_top | (1u128 << bit(s.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(tt + 1);
                    let nxt = AfterOppKey { opp_top: ot, cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&nxt).1 == 0 { walk_o(s, &nxt, depth + 1, seen, st); return; }
                }
                ColBand2::Low(r) if (r as u32) + 1 < s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Low(r + 1);
                    let nxt = AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&nxt).1 == 0 { walk_o(s, &nxt, depth + 1, seen, st); return; }
                }
                ColBand2::Low(r) if (r as u32) + 1 == s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidLoose;
                    let nxt = AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&nxt).1 == 0 { walk_o(s, &nxt, depth + 1, seen, st); return; }
                    if s.allow_loose_fr {
                        let mut cols2 = ck.cols; cols2[ci] = ColBand2::MidOdd;
                        let k2 = BandKey2 { opp_lo: ol, cols: cols2, ..ck.clone() };
                        if s.lookup_and(&k2).0 == 0 { walk_a(s, &k2, depth + 1, seen, st); return; }
                    }
                }
                ColBand2::MidLoose => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidUsed;
                    let k1 = BandKey2 { cols: cols1, ..ck.clone() };
                    if s.lookup_and(&k1).0 == 0 { walk_a(s, &k1, depth + 1, seen, st); return; }
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                    let k1 = BandKey2 { cols: cols1, ..ck.clone() };
                    if s.lookup_and(&k1).0 == 0 { walk_a(s, &k1, depth + 1, seen, st); return; }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                    let nxt = AfterOppKey { cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose };
                    if s.lookup_or(&nxt).1 == 0 { walk_o(s, &nxt, depth + 1, seen, st); return; }
                }
                _ => {}
            }
        }
    }

    fn walk_o(s: &BandDfpnSolver, a: &AfterOppKey, depth: usize, seen: &mut std::collections::HashSet<BandKey2>, st: &mut SGStats) {
        if st.leaves >= 400 || depth > 28 { return; }
        if s.eval_or_terminal(a) == Some((INF, 0)) {
            cls(s, depth, "OR_TERM", a.mine_lo, a.opp_lo, a.mine_top, a.opp_top, a.shifted, a.loose, &a.cols, st);
            return;
        }
        let replies = s.gen_def_replies(a);
        if replies.is_empty() {
            cls(s, depth, "OR_NO_REPLY", a.mine_lo, a.opp_lo, a.mine_top, a.opp_top, a.shifted, a.loose, &a.cols, st);
            return;
        }
        for (k1, k2_opt) in replies {
            if st.leaves >= 400 { break; }
            if let Some(k2) = k2_opt {
                if s.lookup_and(&k1).0 == 0 { walk_a(s, &k1, depth + 1, seen, st); }
                else if s.lookup_and(&k2).0 == 0 { walk_a(s, &k2, depth + 1, seen, st); }
            } else if s.lookup_and(&k1).0 == 0 {
                walk_a(s, &k1, depth + 1, seen, st);
            }
        }
    }

    let mut st = SGStats::default();
    let mut seen = std::collections::HashSet::new();
    walk_o(&s, &st0, 0, &mut seen, &mut st);
    let nf = st.leaves.max(1) as f64;
    println!(
        "  Disproof leaves={} | REAL_LO_4={} ({:.0}%) | OVERAPPROX_LO={} ({:.0}%) | REAL_TOP_4={} ({:.0}%) | OVERAPPROX_TOP={} ({:.0}%) | NO_REPLY={} ({:.0}%)",
        st.leaves,
        st.real_lo_4, 100.0 * st.real_lo_4 as f64 / nf,
        st.overapprox_lo, 100.0 * st.overapprox_lo as f64 / nf,
        st.real_top_4, 100.0 * st.real_top_4 as f64 / nf,
        st.overapprox_top, 100.0 * st.overapprox_top as f64 / nf,
        st.no_reply, 100.0 * st.no_reply as f64 / nf,
    );
    println!(
        "  Context: had_shifted={} ({:.0}%), had_loose={} ({:.0}%), had_mid_used={} ({:.0}%)",
        st.had_shifted, 100.0 * st.had_shifted as f64 / nf,
        st.had_loose, 100.0 * st.had_loose as f64 / nf,
        st.had_mid_used, 100.0 * st.had_mid_used as f64 / nf,
    );
    // Exact minimax longest-defense distance-to-disproof PV (follows Defender's BEST reply, NOT dumb replies!).
    fn opp_children(s: &BandDfpnSolver, ck: &BandKey2) -> Vec<(String, Option<AfterOppKey>, Option<BandKey2>)> {
        let mut out = Vec::new();
        for c in 0..s.w {
            let ci = c as usize;
            match ck.cols[ci] {
                ColBand2::Top(tt) if (tt as u32) < s.t => {
                    let ot = ck.opp_top | (1u128 << bit(s.t + 3, c, 3 + tt as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(tt + 1);
                    out.push((format!("Q:T{}", c), Some(AfterOppKey { opp_top: ot, cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, shifted: ck.shifted, loose: ck.loose }), None));
                }
                ColBand2::Low(r) if (r as u32) + 1 < s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Low(r + 1);
                    out.push((format!("Q:L{}", c), Some(AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose }), None));
                }
                ColBand2::Low(r) if (r as u32) + 1 == s.k => {
                    let ol = ck.opp_lo | (1u128 << bit(s.h_lo, c, r as u32));
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidLoose;
                    out.push((format!("Q:L{}->ML", c), Some(AfterOppKey { opp_lo: ol, cols: cols1, mine_lo: ck.mine_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose }), None));
                    if s.allow_loose_fr {
                        let mut cols2 = ck.cols; cols2[ci] = ColBand2::MidOdd;
                        out.push((format!("Q:L{}->MO", c), None, Some(BandKey2 { opp_lo: ol, cols: cols2, ..ck.clone() })));
                    }
                }
                ColBand2::MidLoose => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::MidUsed;
                    out.push((format!("Q:ML{}->MU", c), None, Some(BandKey2 { cols: cols1, ..ck.clone() })));
                }
                ColBand2::MidEven | ColBand2::MidUsed => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                    out.push((format!("Q:M{}->T0", c), None, Some(BandKey2 { cols: cols1, ..ck.clone() })));
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut cols1 = ck.cols; cols1[ci] = ColBand2::Top(0);
                    out.push((format!("Q:MS{}->T0", c), Some(AfterOppKey { cols: cols1, mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top, shifted: ck.shifted, loose: ck.loose }), None));
                }
                _ => {}
            }
        }
        out
    }

    fn dist_and(s: &BandDfpnSolver, k: &BandKey2, rem: usize, memo: &mut FxHashMap<BandKey2, usize>) -> usize {
        let ck = canon_key(s.w, s.h_lo, s.t, k);
        if s.eval_and_terminal(&ck) == Some((0, INF)) { return 0; }
        if rem == 0 { return 1000; }
        if let Some(&v) = memo.get(&ck) { return v; }
        if s.lookup_and(&ck).1 != 0 { return 1000; }
        memo.insert(ck.clone(), 999);
        let mut best = 1000usize;
        for (_, oo, aa) in opp_children(s, &ck) {
            let d = if let Some(a) = oo { dist_or(s, &a, rem - 1, memo) }
                    else if let Some(a) = aa { dist_and(s, &a, rem - 1, memo) }
                    else { 1000 };
            if d + 1 < best { best = d + 1; }
        }
        memo.insert(ck, best);
        best
    }

    fn dist_or(s: &BandDfpnSolver, a: &AfterOppKey, rem: usize, memo: &mut FxHashMap<BandKey2, usize>) -> usize {
        if s.eval_or_terminal(a) == Some((INF, 0)) { return 0; }
        if rem == 0 { return 1000; }
        let replies = s.gen_def_replies(a);
        if replies.is_empty() { return 0; }
        let mut worst = 0usize;
        for (k1, k2_opt) in replies {
            let d1 = dist_and(s, &k1, rem - 1, memo);
            let d = if let Some(k2) = k2_opt { d1.min(dist_and(s, &k2, rem - 1, memo)) } else { d1 };
            if d >= 999 { return 1000; }
            if d + 1 > worst { worst = d + 1; }
        }
        worst
    }

    println!("  --- Root Defender Replies (open={}) ---", open_col);
    let mut memo: FxHashMap<BandKey2, usize> = FxHashMap::default();
    let mut best_root: Option<(usize, BandKey2)> = None;
    for (idx, (k1, k2_opt)) in s.gen_def_replies(&st0).into_iter().enumerate() {
        let d1 = dist_and(&s, &k1, 22, &mut memo);
        let (lbl, dm, chosen) = if let Some(k2) = k2_opt {
            let d2 = dist_and(&s, &k2, 22, &mut memo);
            if d1 <= d2 { (format!("k1({},{})", s.lookup_and(&k1).0, s.lookup_and(&k1).1), d1, k1) }
            else { (format!("k2({},{})", s.lookup_and(&k2).0, s.lookup_and(&k2).1), d2, k2) }
        } else {
            (format!("({},{})", s.lookup_and(&k1).0, s.lookup_and(&k1).1), d1, k1)
        };
        println!("    reply#{}: {} cols={:?} dist={}", idx, lbl, &chosen.cols[..w as usize], dm);
        if best_root.as_ref().map(|x| dm > x.0).unwrap_or(true) {
            best_root = Some((dm, chosen));
        }
    }
    if let Some((dm, mut cur_a)) = best_root {
        println!("  === BEST-DEFENSE PV (dist={}) ===", dm);
        let mut step = 0usize;
        while step < 24 {
            let ck = canon_key(s.w, s.h_lo, s.t, &cur_a);
            if s.eval_and_terminal(&ck) == Some((0, INF)) {
                println!("    [PV LEAF step={} AND_TERM]\n{}", step, fmt_b(&s, ck.mine_lo, ck.opp_lo, ck.mine_top, ck.opp_top, ck.shifted, ck.loose, &ck.cols));
                let mut sg = SGStats::default();
                cls(&s, step, "PV_AND", ck.mine_lo, ck.opp_lo, ck.mine_top, ck.opp_top, ck.shifted, ck.loose, &ck.cols, &mut sg);
                if let Some((_, d)) = sg.shallowest.first() { println!("{}", d); }
                break;
            }
            let mut best_q: Option<(usize, String, Option<AfterOppKey>, Option<BandKey2>)> = None;
            for (qlbl, oo, aa) in opp_children(&s, &ck) {
                let d = if let Some(ref a) = oo { dist_or(&s, a, 22, &mut memo) }
                        else if let Some(ref a) = aa { dist_and(&s, a, 22, &mut memo) }
                        else { 1000 };
                if best_q.as_ref().map(|x| d < x.0).unwrap_or(true) {
                    best_q = Some((d, qlbl, oo, aa));
                }
            }
            let Some((dq, qlbl, oo, aa)) = best_q else { break; };
            if let Some(a_next) = aa {
                println!("    step {} {} (dist={}) cols={:?}", step, qlbl, dq, &a_next.cols[..w as usize]);
                cur_a = a_next;
            } else if let Some(o_next) = oo {
                println!("    step {} {} (dist={}) cols={:?} shifted={:#x} loose={:#x}", step, qlbl, dq, &o_next.cols[..w as usize], o_next.shifted, o_next.loose);
                if s.eval_or_terminal(&o_next) == Some((INF, 0)) {
                    let mut sg = SGStats::default();
                    cls(&s, step + 1, "PV_OR", o_next.mine_lo, o_next.opp_lo, o_next.mine_top, o_next.opp_top, o_next.shifted, o_next.loose, &o_next.cols, &mut sg);
                    if let Some((_, d)) = sg.shallowest.first() { println!("{}", d); }
                    break;
                }
                let mut best_p: Option<(usize, BandKey2)> = None;
                for (k1, k2_opt) in s.gen_def_replies(&o_next) {
                    let d1 = dist_and(&s, &k1, 22, &mut memo);
                    let (dm2, ch) = if let Some(k2) = k2_opt {
                        let d2 = dist_and(&s, &k2, 22, &mut memo);
                        if d1 <= d2 { (d1, k1) } else { (d2, k2) }
                    } else { (d1, k1) };
                    if best_p.as_ref().map(|x| dm2 > x.0).unwrap_or(true) {
                        best_p = Some((dm2, ch));
                    }
                }
                let Some((dp, p_next)) = best_p else { break; };
                println!("      -> P best (dist={}) cols={:?} shifted={:#x} loose={:#x}", dp, &p_next.cols[..w as usize], p_next.shifted, p_next.loose);
                cur_a = p_next;
            }
            step += 1;
        }
    }
}

// =========================================================================
// BandV3 (`+BandAftereven`, `win = false | true`) Export & Self-Verifier
// =========================================================================

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum BandLeaf3Out {
    Branch,
    PSureWin,
    TopQuietAll,
    BaseInverse(Vec<(u32, u32)>),
    Aftereven {
        pairs: Vec<(u32, u32)>,
        stops: Vec<(u32, u32)>,
        ae_lines: Vec<(u32, u32)>,
    },
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct BandState3Out {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub shifted: u16,
    pub loose: u16,
    pub cols: Vec<ColBand2>,
    pub leaf: BandLeaf3Out,
    pub replies: Vec<(u32, BandReply2Out)>,
}

/// Unbounded-witness `BandAftereven` planner matching `LeanC4PL/BandV3.lean`'s `checkAftereven3`
/// bit-for-bit (supports both `win = false` and `win = true`, no 16-line cap on `ae_lines`).
pub fn band_aftereven_export_witness(
    w: u32,
    h_lo: u32,
    k: u32,
    t: u32,
    key: &BandKey2,
    win: bool,
) -> Option<(Vec<(u32, u32)>, Vec<(u32, u32)>, Vec<(u32, u32)>)> {
    if (t & 1) != 0 || h_lo != k + 4 {
        return None;
    }
    let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) = p_sure_basic_raw(w, h_lo, k, t, key);
    let win_sq = winning_squares(h_lo, p_sure_lo);

    let mut mine_lo_all = key.mine_lo;
    let mut opp_lo_all = key.opp_lo;
    let mut opp_top_all = key.opp_top;
    let mut shifted_all = key.shifted;
    let mut loose_all = key.loose;
    let mut def_ce_lo = 0u128;
    let mut plo_win = p_sure_lo;
    let mut ptop_win = p_sure_top;
    let even_cols_win = p_even_cols;
    let mut odd_cols_win = p_odd_cols;
    let mut stopped_cols = 0u16;
    let mut stops_out: Vec<(u32, u32)> = Vec::new();
    let mut odds = [OddBandCol { col: 0, lo_bit: 255, top_bit: 255 }; MAX_BAND_W];
    let mut od_n = 0usize;

    for c in 0..w {
        let ci = c as usize;
        match key.cols[ci] {
            ColBand2::Low(r) => {
                let ru = r as u32;
                let rem = k - ru;
                if (rem & 1) == 0 {
                    let mut rr = ru;
                    let mut stopped = false;
                    while rr + 1 < k {
                        opp_lo_all |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        mine_lo_all |= mb;
                        def_ce_lo |= mb;
                        if win {
                            plo_win |= mb;
                        }
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            stopped_cols |= 1u16 << c;
                            stops_out.push((c, rr + 1));
                            stopped = true;
                            break;
                        }
                        rr += 2;
                    }
                    if !stopped {
                        if win {
                            plo_win |= 1u128 << bit(h_lo, c, k + 1);
                            if k + 3 < h_lo {
                                plo_win |= 1u128 << bit(h_lo, c, k + 3);
                            }
                            ptop_win |= 1u128 << bit(t + 3, c, 0);
                            ptop_win |= 1u128 << bit(t + 3, c, 2);
                            odd_cols_win |= 1u16 << c;
                        }
                        let mut tr = 0u32;
                        while tr < t {
                            opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                            if win {
                                ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                            }
                            tr += 2;
                        }
                    }
                } else {
                    let mut trial_opp = 0u128;
                    let mut trial_mine = 0u128;
                    let mut trial_stop = None;
                    let mut rr = ru;
                    while rr + 1 < k {
                        trial_opp |= 1u128 << bit(h_lo, c, rr);
                        let mb_idx = bit(h_lo, c, rr + 1);
                        let mb = 1u128 << mb_idx;
                        trial_mine |= mb;
                        if ((win_sq >> mb_idx) & 1) != 0 {
                            trial_stop = Some(rr + 1);
                            break;
                        }
                        rr += 2;
                    }
                    if let Some(sr) = trial_stop {
                        opp_lo_all |= trial_opp;
                        mine_lo_all |= trial_mine;
                        def_ce_lo |= trial_mine;
                        if win {
                            plo_win |= trial_mine;
                        }
                        stopped_cols |= 1u16 << c;
                        stops_out.push((c, sr));
                    } else {
                        let lb = bit(h_lo, c, ru) as u8;
                        odds[od_n] = OddBandCol { col: c as u8, lo_bit: lb, top_bit: 255 };
                        od_n += 1;
                        opp_lo_all |= 1u128 << (lb as u32);
                        let mut stopped_above = false;
                        if ru + 1 == k {
                            loose_all |= 1u16 << c;
                        } else {
                            let mut rr2 = ru + 1;
                            while rr2 + 1 < k {
                                opp_lo_all |= 1u128 << bit(h_lo, c, rr2);
                                let mb_idx = bit(h_lo, c, rr2 + 1);
                                let mb = 1u128 << mb_idx;
                                mine_lo_all |= mb;
                                def_ce_lo |= mb;
                                if win {
                                    plo_win |= mb;
                                }
                                if ((win_sq >> mb_idx) & 1) != 0 {
                                    stopped_cols |= 1u16 << c;
                                    stops_out.push((c, rr2 + 1));
                                    stopped_above = true;
                                    break;
                                }
                                rr2 += 2;
                            }
                        }
                        if !stopped_above {
                            if win {
                                plo_win |= 1u128 << bit(h_lo, c, k + 1);
                                if k + 3 < h_lo {
                                    plo_win |= 1u128 << bit(h_lo, c, k + 3);
                                }
                                ptop_win |= 1u128 << bit(t + 3, c, 0);
                                ptop_win |= 1u128 << bit(t + 3, c, 2);
                                odd_cols_win |= 1u16 << c;
                            }
                            let mut tr = 0u32;
                            while tr < t {
                                opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                                if win {
                                    ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                                }
                                tr += 2;
                            }
                        }
                    }
                }
            }
            ColBand2::MidLoose => {
                loose_all |= 1u16 << c;
                if win {
                    plo_win |= 1u128 << bit(h_lo, c, k + 1);
                    if k + 3 < h_lo {
                        plo_win |= 1u128 << bit(h_lo, c, k + 3);
                    }
                    ptop_win |= 1u128 << bit(t + 3, c, 0);
                    ptop_win |= 1u128 << bit(t + 3, c, 2);
                    odd_cols_win |= 1u16 << c;
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidEven => {
                if win {
                    let has_p_k1 = ((key.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                    let is_sh = ((key.shifted >> c) & 1) != 0;
                    if has_p_k1 && !is_sh {
                        plo_win |= 1u128 << bit(h_lo, c, k + 1);
                        if k + 3 < h_lo {
                            plo_win |= 1u128 << bit(h_lo, c, k + 3);
                        }
                        ptop_win |= 1u128 << bit(t + 3, c, 0);
                        ptop_win |= 1u128 << bit(t + 3, c, 2);
                        odd_cols_win |= 1u16 << c;
                    } else {
                        ptop_win |= 1u128 << bit(t + 3, c, 2);
                    }
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidUsed => {
                if win {
                    ptop_win |= 1u128 << bit(t + 3, c, 2);
                }
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                if ((key.loose >> c) & 1) != 0 {
                    return None;
                }
                let tb = bit(t + 3, c, 2) as u8;
                odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                od_n += 1;
                shifted_all |= 1u16 << c;
                let mut tr = 0u32;
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
            ColBand2::Top(tt) => {
                let ttu = tt as u32;
                let rem = t - ttu;
                let mut tr = if (rem & 1) == 0 {
                    ttu
                } else {
                    let tb = bit(t + 3, c, 3 + ttu) as u8;
                    odds[od_n] = OddBandCol { col: c as u8, lo_bit: 255, top_bit: tb };
                    od_n += 1;
                    opp_top_all |= 1u128 << (tb as u32);
                    ttu + 1
                };
                while tr < t {
                    opp_top_all |= 1u128 << bit(t + 3, c, 3 + tr);
                    if win {
                        ptop_win |= 1u128 << bit(t + 3, c, 3 + tr + 1);
                    }
                    tr += 2;
                }
            }
        }
    }

    if (od_n & 1) != 0 {
        return None;
    }
    if win && stops_out.is_empty() {
        let base_win = four(h_lo, plo_win)
            || four(t + 3, ptop_win)
            || hit(1, even_cols_win as u128)
            || hit(1, odd_cols_win as u128);
        if !base_win {
            return None;
        }
    }

    let ours = p_sure_lo | def_ce_lo;
    let stopped_k1 = col_row_k1_lo(w, h_lo, k, stopped_cols);
    let rm = row_mask_lo(w, h_lo, k) & !stopped_k1;
    let mp = mine_lo_all & rm;
    let mq = opp_lo_all & rm;
    let ms = mp & col_row_k1_lo(w, h_lo, k, shifted_all);
    let ml = mq & col_row_k1_lo(w, h_lo, k, loose_all & !stopped_cols);
    let mq_non_loose = mq & !ml;
    let mq_sh = mq_non_loose & col_row_k1_lo(w, h_lo, k, shifted_all);
    let loose_k = ml << 1;
    if hit(1, opp_lo_all | loose_k) {
        return None;
    }
    let highs = (mp << 1)
        | (mp << 3)
        | (ms << 2)
        | (ms << 4)
        | loose_k
        | (ml << 3)
        | (mq_non_loose << 2)
        | (mq_non_loose << 4)
        | (mq_sh << 3);
    let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
    let n_lo = opp_lo_all | highs;
    let mut lo_lines = [
        lines_in(h_lo + 1, n_lo) & lines_at(h_lo + 1, v_lo),
        lines_in(h_lo + 2, n_lo) & lines_at(h_lo + 2, v_lo),
        lines_in(h_lo, n_lo) & lines_at(h_lo, v_lo),
    ];

    let h_top = t + 3;
    let mut top_lines = if opp_top_all == 0 {
        [0u128; 3]
    } else {
        let fp = project_row_k1(w, h_lo, k, t, mine_lo_all & !stopped_k1);
        let fq = project_row_k1(w, h_lo, k, t, opp_lo_all & !stopped_k1);
        let fs = fp & project_shifted_top(w, t, shifted_all);
        let fl = fq & project_shifted_top(w, t, loose_all & !stopped_cols);
        let fq_non_loose = fq & !fl;
        let fq_sh = fq_non_loose & project_shifted_top(w, t, shifted_all);
        let f_odd_top = fq_non_loose | fs;
        if hit(1, opp_top_all | (f_odd_top << 2)) {
            return None;
        }
        let f_mid_even_q = fp | fs | fl | fq_sh;
        let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
        let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
        let n_top = opp_top_all | lows_top;
        [
            lines_in(h_top + 1, n_top) & lines_at(h_top + 1, v_top),
            lines_in(h_top + 2, n_top) & lines_at(h_top + 2, v_top),
            lines_in(h_top, n_top) & lines_at(h_top, v_top),
        ]
    };

    let mut ae_lines_out: Vec<(u32, u32)> = Vec::new();
    if def_ce_lo != 0
        && ((lo_lines[0] | lo_lines[1] | lo_lines[2] | top_lines[0] | top_lines[1] | top_lines[2]) != 0)
    {
        let stride_lo = h_lo + 1;
        let stride_top = h_top + 1;
        let col_top_mask = (1u128 << h_top) - 1;
        let col_above_lo = |bi: u32| -> u128 {
            let c = bi / stride_lo;
            let r = bi % stride_lo;
            let mut m = 0u128;
            for rr in (r + 1)..h_lo {
                m |= 1u128 << (c * stride_lo + rr);
            }
            m
        };
        let dirs = [1u32, stride_lo, stride_lo + 1, h_lo];
        for &d in &dirs {
            let mut ls = lines_in(d, ours);
            while ls != 0 {
                let b = ls & ls.wrapping_neg();
                ls ^= b;
                let line = b | (b << d) | (b << (2 * d)) | (b << (3 * d));
                let mut l_emp = line & def_ce_lo;
                if l_emp == 0 {
                    // Instant win in `p_sure_lo`; let `.pSureWin` handle it cleanly.
                    return None;
                }
                let mut kl = [!0u128; 3];
                let mut kt = [!0u128; 3];
                let mut ok_lo = true;
                let mut ok_top = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;
                while l_emp != 0 {
                    let eb = l_emp & l_emp.wrapping_neg();
                    l_emp ^= eb;
                    let bi = eb.trailing_zeros();
                    if ok_lo {
                        let ab = col_above_lo(bi);
                        if ab == 0 {
                            ok_lo = false;
                        } else {
                            kl[0] &= lines_at(h_lo + 1, ab);
                            kl[1] &= lines_at(h_lo + 2, ab);
                            kl[2] &= lines_at(h_lo, ab);
                            if (kl[0] | kl[1] | kl[2]) == 0 {
                                ok_lo = false;
                            }
                        }
                    }
                    if ok_top {
                        let c = bi / stride_lo;
                        let at = col_top_mask << (c * stride_top);
                        kt[0] &= lines_at(h_top + 1, at);
                        kt[1] &= lines_at(h_top + 2, at);
                        kt[2] &= lines_at(h_top, at);
                        if (kt[0] | kt[1] | kt[2]) == 0 {
                            ok_top = false;
                        }
                    }
                    if !ok_lo && !ok_top {
                        break;
                    }
                }
                let mut killed_any = false;
                if ok_lo {
                    for s in 0..3 {
                        let killed = lo_lines[s] & kl[s];
                        if killed != 0 {
                            lo_lines[s] &= !killed;
                            killed_any = true;
                        }
                    }
                }
                if ok_top {
                    for s in 0..3 {
                        let killed = top_lines[s] & kt[s];
                        if killed != 0 {
                            top_lines[s] &= !killed;
                            killed_any = true;
                        }
                    }
                }
                if killed_any {
                    ae_lines_out.push((b.trailing_zeros(), d));
                }
            }
        }
    }

    let lo_dirty = (lo_lines[0] | lo_lines[1] | lo_lines[2]) != 0;
    let top_dirty = (top_lines[0] | top_lines[1] | top_lines[2]) != 0;

    let build_pairs = |chosen: &[(u8, u8)], used_init: u16| -> Vec<(u32, u32)> {
        let mut pairs: Vec<(u32, u32)> = Vec::with_capacity(od_n / 2);
        for &(ia, ib) in chosen {
            let ca = odds[ia as usize].col as u32;
            let cb = odds[ib as usize].col as u32;
            pairs.push(if ca < cb { (ca, cb) } else { (cb, ca) });
        }
        let mut prev: Option<usize> = None;
        for i in 0..od_n {
            if ((used_init >> i) & 1) == 0 {
                if let Some(a) = prev.take() {
                    let ca = odds[a].col as u32;
                    let cb = odds[i].col as u32;
                    pairs.push(if ca < cb { (ca, cb) } else { (cb, ca) });
                } else {
                    prev = Some(i);
                }
            }
        }
        pairs.sort();
        pairs
    };

    if !lo_dirty && !top_dirty {
        return Some((build_pairs(&[], 0), stops_out, ae_lines_out));
    }
    if od_n == 0 {
        return None;
    }

    #[derive(Clone, Copy)]
    struct KPAeExp { ia: u8, ib: u8, kl: [u128; 3], kt: [u128; 3] }
    let mut useful = [KPAeExp { ia: 0, ib: 0, kl: [0; 3], kt: [0; 3] }; 66];
    let mut n_useful = 0usize;
    let mut u_lo = [0u128; 3];
    let mut u_top = [0u128; 3];
    for ia in 0..od_n {
        let a = odds[ia];
        let (al0, al1, al2) = if lo_dirty && a.lo_bit < 128 {
            let ma = 1u128 << (a.lo_bit as u32);
            (
                if lo_lines[0] != 0 { lines_at(h_lo + 1, ma) & lo_lines[0] } else { 0 },
                if lo_lines[1] != 0 { lines_at(h_lo + 2, ma) & lo_lines[1] } else { 0 },
                if lo_lines[2] != 0 { lines_at(h_lo, ma) & lo_lines[2] } else { 0 },
            )
        } else { (0, 0, 0) };
        let (at0, at1, at2) = if top_dirty && a.top_bit < 128 {
            let ma = 1u128 << (a.top_bit as u32);
            (
                if top_lines[0] != 0 { lines_at(h_top + 1, ma) & top_lines[0] } else { 0 },
                if top_lines[1] != 0 { lines_at(h_top + 2, ma) & top_lines[1] } else { 0 },
                if top_lines[2] != 0 { lines_at(h_top, ma) & top_lines[2] } else { 0 },
            )
        } else { (0, 0, 0) };
        if (al0 | al1 | al2 | at0 | at1 | at2) == 0 { continue; }
        for ib in (ia + 1)..od_n {
            let b = odds[ib];
            let mut kl = [0u128; 3];
            if (al0 | al1 | al2) != 0 && b.lo_bit < 128 {
                let mb = 1u128 << (b.lo_bit as u32);
                if al0 != 0 { kl[0] = al0 & lines_at(h_lo + 1, mb); }
                if al1 != 0 { kl[1] = al1 & lines_at(h_lo + 2, mb); }
                if al2 != 0 { kl[2] = al2 & lines_at(h_lo, mb); }
            }
            let mut kt = [0u128; 3];
            if (at0 | at1 | at2) != 0 && b.top_bit < 128 {
                let mb = 1u128 << (b.top_bit as u32);
                if at0 != 0 { kt[0] = at0 & lines_at(h_top + 1, mb); }
                if at1 != 0 { kt[1] = at1 & lines_at(h_top + 2, mb); }
                if at2 != 0 { kt[2] = at2 & lines_at(h_top, mb); }
            }
            if (kl[0] | kl[1] | kl[2] | kt[0] | kt[1] | kt[2]) != 0 {
                u_lo[0] |= kl[0]; u_lo[1] |= kl[1]; u_lo[2] |= kl[2];
                u_top[0] |= kt[0]; u_top[1] |= kt[1]; u_top[2] |= kt[2];
                useful[n_useful] = KPAeExp { ia: ia as u8, ib: ib as u8, kl, kt };
                n_useful += 1;
            }
        }
    }
    if ((lo_lines[0] & !u_lo[0]) | (lo_lines[1] & !u_lo[1]) | (lo_lines[2] & !u_lo[2])
        | (top_lines[0] & !u_top[0]) | (top_lines[1] & !u_top[1]) | (top_lines[2] & !u_top[2])) != 0
    {
        return None;
    }
    fn dfs_exp(
        useful: &[KPAeExp], used: u16, rem_lo: [u128; 3], rem_top: [u128; 3],
        chosen: &mut [(u8, u8); 6], n_chosen: &mut usize,
    ) -> bool {
        let (slot, tb) = if rem_lo[0] != 0 { (0usize, 1u128 << rem_lo[0].trailing_zeros()) }
            else if rem_lo[1] != 0 { (1, 1u128 << rem_lo[1].trailing_zeros()) }
            else if rem_lo[2] != 0 { (2, 1u128 << rem_lo[2].trailing_zeros()) }
            else if rem_top[0] != 0 { (3, 1u128 << rem_top[0].trailing_zeros()) }
            else if rem_top[1] != 0 { (4, 1u128 << rem_top[1].trailing_zeros()) }
            else if rem_top[2] != 0 { (5, 1u128 << rem_top[2].trailing_zeros()) }
            else { return true; };
        for p in useful {
            let bit_ab = (1u16 << p.ia) | (1u16 << p.ib);
            if (used & bit_ab) != 0 { continue; }
            let ok = match slot {
                0 => (p.kl[0] & tb) != 0,
                1 => (p.kl[1] & tb) != 0,
                2 => (p.kl[2] & tb) != 0,
                3 => (p.kt[0] & tb) != 0,
                4 => (p.kt[1] & tb) != 0,
                _ => (p.kt[2] & tb) != 0,
            };
            if !ok { continue; }
            chosen[*n_chosen] = (p.ia, p.ib);
            *n_chosen += 1;
            let nl = [rem_lo[0] & !p.kl[0], rem_lo[1] & !p.kl[1], rem_lo[2] & !p.kl[2]];
            let nt = [rem_top[0] & !p.kt[0], rem_top[1] & !p.kt[1], rem_top[2] & !p.kt[2]];
            if dfs_exp(useful, used | bit_ab, nl, nt, chosen, n_chosen) { return true; }
            *n_chosen -= 1;
        }
        false
    }
    let mut chosen = [(0u8, 0u8); 6];
    let mut n_chosen = 0usize;
    if !dfs_exp(&useful[..n_useful], 0, lo_lines, top_lines, &mut chosen, &mut n_chosen) {
        return None;
    }
    let mut used = 0u16;
    for &(ia, ib) in &chosen[..n_chosen] {
        used |= (1u16 << ia) | (1u16 << ib);
    }
    Some((build_pairs(&chosen[..n_chosen], used), stops_out, ae_lines_out))
}

impl BandDfpnSolver {
    /// Extract a complete, mirror-deduplicated `BandTable3` certificate (`+BandAftereven`, `win = false | true`).
    pub fn extract_lean_v3_table_with<F: Fn(&BandKey2) -> bool>(
        &self,
        open_col: Option<u32>,
        is_and_proved: F,
    ) -> Vec<BandState3Out> {
        use std::collections::VecDeque;

        assert_eq!(self.h_lo, self.k + 4, "BandV3 requires unified H_lo = K + 4");
        assert!(self.allow_even_free, "BandV3 requires allow_even_free = true");
        assert!(self.allow_loose_fr, "BandV3 requires allow_loose_fr = true");
        assert!(!self.allow_tqa_low, "BandV3 requires allow_tqa_low = false");

        enum RawReply3 {
            WinLow(u32),
            WinTop(u32),
            WinMidLoose(u32),
            WinMidEven(u32),
            WinMidOdd(u32),
            WinPSure,
            PlayLow(u32, BandKey2),
            PlayTop(u32, BandKey2),
            PlayMidLoose(u32, BandKey2),
            PlayMidEven(u32, BandKey2),
            PlayMidOdd(u32, BandKey2, BandKey2),
            MidLooseStep(BandKey2),
            MidEvenStep(BandKey2),
            DrawEnd,
        }

        let is_proved_leaf = |k: &BandKey2| -> bool {
            if !self.is_quiet_lo(k.mine_lo, k.opp_lo, k.shifted, k.loose)
                || !self.is_quiet_top(k.mine_lo, k.opp_lo, k.opp_top, k.shifted, k.loose)
            {
                return false;
            }
            let (plo, ptop, _, _) =
                self.p_sure_basic(k.mine_lo, k.opp_lo, k.mine_top, k.shifted, k.loose, &k.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                return true;
            }
            if !self.win
                && (self.all_full(&k.cols)
                    || self.fast_top_claim_even_nu(k)
                    || self.fast_band_base_inverse_nu(k)
                    || self.fast_top_quiet_all_nu(k))
            {
                return true;
            }
            if self.win && self.all_full(&k.cols) {
                return false;
            }
            band_aftereven_export_witness(self.w, self.h_lo, self.k, self.t, k, self.win).is_some()
        };

        let pick_raw = |st: &AfterOppKey, id_of: &HashMap<BandKey2, usize>| -> RawReply3 {
            let (plo, ptop, even_cols, odd_cols) =
                self.p_sure_basic(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                return RawReply3::WinPSure;
            }
            for d in 0..self.w {
                match st.cols[d as usize] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, r as u32))) {
                            return RawReply3::WinLow(d);
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        if four(self.t + 3, ptop | (1u128 << bit(self.t + 3, d, 3 + tt as u32))) {
                            return RawReply3::WinTop(d);
                        }
                    }
                    ColBand2::MidLoose => {
                        if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, self.k))) {
                            return RawReply3::WinMidLoose(d);
                        }
                    }
                    ColBand2::MidEven => {
                        if hit(1, (even_cols | (1u16 << d)) as u128) {
                            return RawReply3::WinMidEven(d);
                        }
                    }
                    ColBand2::MidOdd => {
                        if hit(1, (odd_cols | (1u16 << d)) as u128) {
                            return RawReply3::WinMidOdd(d);
                        }
                    }
                    _ => {}
                }
            }
            if !self.win && self.all_full(&st.cols) {
                return RawReply3::DrawEnd;
            }
            let mut all_loose = st.loose;
            for c in 0..self.w {
                if st.cols[c as usize] == ColBand2::MidLoose {
                    all_loose |= 1u16 << c;
                }
            }
            let mut proved: Vec<RawReply3> = Vec::new();
            for &d in &self.center_order[..self.w as usize] {
                let di = d as usize;
                match st.cols[di] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
                        let mut cols2 = st.cols;
                        cols2[di] = if (r as u32) + 1 < self.k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                        let k1 = BandKey2 {
                            mine_lo: ml, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: st.shifted, loose: all_loose, cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply3::PlayLow(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::Top(tt + 1);
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: mt, opp_top: st.opp_top,
                            shifted: st.shifted, loose: all_loose, cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply3::PlayTop(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    ColBand2::MidLoose => {
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::MidOdd;
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: st.shifted, loose: all_loose & !(1u16 << d), cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply3::PlayMidLoose(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols_stay = st.cols;
                        cols_stay[di] = ColBand2::MidUsed;
                        let mut cols_exit = st.cols;
                        cols_exit[di] = ColBand2::Top(0);
                        let sh2 = st.shifted | (1u16 << d);
                        let k_stay = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: sh2, loose: all_loose, cols: cols_stay,
                        };
                        let k_exit = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: sh2, loose: all_loose, cols: cols_exit,
                        };
                        if is_and_proved(&k_stay) && is_and_proved(&k_exit) {
                            proved.push(RawReply3::PlayMidOdd(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k_stay),
                                canon_key(self.w, self.h_lo, self.t, &k_exit),
                            ));
                        }
                    }
                    ColBand2::MidEven => {
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::MidEvenShifted;
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: st.shifted | (1u16 << d), loose: all_loose, cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply3::PlayMidEven(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    _ => {}
                }
            }
            assert!(!proved.is_empty(), "BandV3 extraction: no proved reply for AfterOppKey");
            let score_k = |k: &BandKey2| -> u8 {
                if id_of.contains_key(k) { 0 } else if is_proved_leaf(k) { 1 } else { 3 }
            };
            let score = |r: &RawReply3| -> u8 {
                match r {
                    RawReply3::PlayLow(_, k) | RawReply3::PlayTop(_, k) | RawReply3::PlayMidLoose(_, k) => score_k(k) * 2,
                    RawReply3::PlayMidEven(_, k) => score_k(k) * 2 + 1,
                    RawReply3::PlayMidOdd(_, ks, ke) => (score_k(ks) + score_k(ke)) * 2,
                    _ => 0,
                }
            };
            let best_i = proved.iter().enumerate().min_by_key(|(_, r)| score(r)).unwrap().0;
            proved.swap_remove(best_i)
        };

        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let mut mine_lo = 0u128;
        if let Some(oc) = open_col {
            cols[oc as usize] = ColBand2::Low(1);
            mine_lo = 1u128 << bit(self.h_lo, oc, 0);
        }
        let root = BandKey2 { mine_lo, opp_lo: 0, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
        let root_c = canon_key(self.w, self.h_lo, self.t, &root);

        let mut id_of: HashMap<BandKey2, usize> = HashMap::new();
        let mut order: Vec<BandKey2> = Vec::new();
        let mut leaves: Vec<BandLeaf3Out> = Vec::new();
        let mut raw_replies: Vec<Vec<(u32, RawReply3)>> = Vec::new();
        let mut q: VecDeque<usize> = VecDeque::new();
        id_of.insert(root_c, 0);
        order.push(root);
        leaves.push(BandLeaf3Out::Branch);
        raw_replies.push(Vec::new());
        q.push_back(0);

        let enqueue = |nk: &BandKey2,
                       id_of: &mut HashMap<BandKey2, usize>,
                       order: &mut Vec<BandKey2>,
                       leaves: &mut Vec<BandLeaf3Out>,
                       raw_replies: &mut Vec<Vec<(u32, RawReply3)>>,
                       q: &mut VecDeque<usize>| {
            if !id_of.contains_key(nk) {
                let nid = order.len();
                id_of.insert(nk.clone(), nid);
                order.push(nk.clone());
                leaves.push(BandLeaf3Out::Branch);
                raw_replies.push(Vec::new());
                q.push_back(nid);
            }
        };

        while let Some(idx) = q.pop_front() {
            let ck = order[idx].clone();
            let (plo, ptop, _, _) =
                self.p_sure_basic(ck.mine_lo, ck.opp_lo, ck.mine_top, ck.shifted, ck.loose, &ck.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                leaves[idx] = BandLeaf3Out::PSureWin;
                continue;
            }
            if !self.win && self.all_full(&ck.cols) {
                leaves[idx] = BandLeaf3Out::Branch;
                continue;
            }
            if !self.win && self.fast_top_claim_even_nu(&ck) {
                leaves[idx] = BandLeaf3Out::BaseInverse(Vec::new());
                continue;
            }
            if !self.win {
                if let Some(mate) = self.fast_band_base_inverse_mate(&ck) {
                    let mut pairs = Vec::new();
                    for a in 0..self.w {
                        let b = mate[a as usize] as u32;
                        if b < self.w && a < b {
                            pairs.push((a, b));
                        }
                    }
                    leaves[idx] = BandLeaf3Out::BaseInverse(pairs);
                    continue;
                }
            }
            if !self.win && self.fast_top_quiet_all_nu(&ck) {
                leaves[idx] = BandLeaf3Out::TopQuietAll;
                continue;
            }
            if let Some((pairs, stops, ae_lines)) =
                band_aftereven_export_witness(self.w, self.h_lo, self.k, self.t, &ck, self.win)
            {
                leaves[idx] = BandLeaf3Out::Aftereven { pairs, stops, ae_lines };
                continue;
            }

            let mut reps: Vec<(u32, RawReply3)> = Vec::new();
            for c in 0..self.w {
                let ci = c as usize;
                match ck.cols[ci] {
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(tt + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ot,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let r = pick_raw(&st, &id_of);
                        match &r {
                            RawReply3::PlayLow(_, k) | RawReply3::PlayTop(_, k) | RawReply3::PlayMidLoose(_, k) | RawReply3::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply3::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, r));
                    }
                    ColBand2::Top(_) => {}
                    ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Low(r + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply3::PlayLow(_, k) | RawReply3::PlayTop(_, k) | RawReply3::PlayMidLoose(_, k) | RawReply3::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply3::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidLoose;
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply3::PlayLow(_, k) | RawReply3::PlayTop(_, k) | RawReply3::PlayMidLoose(_, k) | RawReply3::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply3::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::MidLoose => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidUsed;
                        let nk = canon_key(self.w, self.h_lo, self.t, &BandKey2 {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        });
                        enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                        reps.push((c, RawReply3::MidLooseStep(nk)));
                    }
                    ColBand2::MidEven | ColBand2::MidUsed => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let nk = canon_key(self.w, self.h_lo, self.t, &BandKey2 {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        });
                        enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                        reps.push((c, RawReply3::MidEvenStep(nk)));
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply3::PlayLow(_, k) | RawReply3::PlayTop(_, k) | RawReply3::PlayMidLoose(_, k) | RawReply3::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply3::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(_) => unreachable!(),
                }
            }
            raw_replies[idx] = reps;
        }

        let mut out = Vec::with_capacity(order.len());
        for (idx, k) in order.into_iter().enumerate() {
            let replies = raw_replies[idx]
                .iter()
                .map(|(c, rr)| {
                    let r = match rr {
                        RawReply3::WinLow(d) => BandReply2Out::WinLow(*d),
                        RawReply3::WinTop(d) => BandReply2Out::WinTop(*d),
                        RawReply3::WinMidLoose(d) => BandReply2Out::WinMidLoose(*d),
                        RawReply3::WinMidEven(d) => BandReply2Out::WinMidEven(*d),
                        RawReply3::WinMidOdd(d) => BandReply2Out::WinMidOdd(*d),
                        RawReply3::WinPSure => BandReply2Out::WinPSure,
                        RawReply3::PlayLow(d, nk) => BandReply2Out::PlayLow(*d, id_of[nk]),
                        RawReply3::PlayTop(d, nk) => BandReply2Out::PlayTop(*d, id_of[nk]),
                        RawReply3::PlayMidLoose(d, nk) => BandReply2Out::PlayMidLoose(*d, id_of[nk]),
                        RawReply3::PlayMidEven(d, nk) => BandReply2Out::PlayMidEven(*d, id_of[nk]),
                        RawReply3::PlayMidOdd(d, ks, ke) => BandReply2Out::PlayMidOdd(*d, id_of[ks], id_of[ke]),
                        RawReply3::MidLooseStep(nk) => BandReply2Out::MidLooseStep(id_of[nk]),
                        RawReply3::MidEvenStep(nk) => BandReply2Out::MidEvenStep(id_of[nk]),
                        RawReply3::DrawEnd => BandReply2Out::DrawEnd,
                    };
                    (*c, r)
                })
                .collect();
            out.push(BandState3Out {
                mine_lo: k.mine_lo,
                opp_lo: k.opp_lo,
                mine_top: k.mine_top,
                opp_top: k.opp_top,
                shifted: k.shifted,
                loose: k.loose,
                cols: k.cols[..self.w as usize].to_vec(),
                leaf: leaves[idx].clone(),
                replies,
            });
        }
        out
    }
}

/// Bit-for-bit Rust mirror of `LeanC4PL/BandV3.lean`'s `checkBandFirst3` / `checkBandSecond3`.
pub fn verify_lean_v3_table(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    tbl: &[BandState3Out],
) -> Result<(), String> {
    let h_lo = k + 4;
    let h_top = t + 3;
    if tbl.is_empty() {
        return Err("empty BandV3 table".into());
    }
    {
        let st0 = &tbl[0];
        let mut exp_cols = vec![ColBand2::Low(0); w as usize];
        let exp_ml = if let Some(oc) = open_col {
            if oc >= w { return Err(format!("open_col {} >= w {}", oc, w)); }
            exp_cols[oc as usize] = ColBand2::Low(1);
            1u128 << bit(h_lo, oc, 0)
        } else { 0u128 };
        if st0.mine_lo != exp_ml || st0.opp_lo != 0 || st0.mine_top != 0 || st0.opp_top != 0
            || st0.shifted != 0 || st0.loose != 0 || st0.cols != exp_cols
        {
            return Err("root state 0 does not match initial board".into());
        }
    }
    let mirror_col_mask = |mask: u16| -> u16 {
        let mut acc = 0u16;
        for c in 0..w {
            if ((mask >> c) & 1) != 0 { acc |= 1u16 << (w - 1 - c); }
        }
        acc
    };
    let check_match = |j: usize, mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128,
                       shifted: u16, loose: u16, cols: &[ColBand2]| -> bool {
        let Some(st) = tbl.get(j) else { return false; };
        if st.mine_lo == mine_lo && st.opp_lo == opp_lo && st.mine_top == mine_top && st.opp_top == opp_top
            && st.shifted == shifted && st.loose == loose && st.cols.as_slice() == cols
        {
            return true;
        }
        let rev_cols: Vec<ColBand2> = cols.iter().rev().copied().collect();
        st.mine_lo == mirror_bits(w, h_lo, mine_lo)
            && st.opp_lo == mirror_bits(w, h_lo, opp_lo)
            && st.mine_top == mirror_bits(w, h_top, mine_top)
            && st.opp_top == mirror_bits(w, h_top, opp_top)
            && st.shifted == mirror_col_mask(shifted)
            && st.loose == mirror_col_mask(loose)
            && st.cols == rev_cols
    };
    let p_sure_v3 = |mine_lo: u128, opp_lo: u128, mine_top: u128, shifted: u16, loose: u16, cols: &[ColBand2]|
        -> (u128, u128, u16, u16)
    {
        let mut key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top: 0, shifted, loose, cols: [ColBand2::Top(0); MAX_BAND_W] };
        key.cols[..w as usize].copy_from_slice(&cols[..w as usize]);
        p_sure_basic_raw(w, h_lo, k, t, &key)
    };
    let check_reply_after = |mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128,
                             shifted: u16, loose: u16, cols: &[ColBand2], rep: BandReply2Out| -> bool {
        let mut all_loose = loose;
        for c in 0..w {
            if cols[c as usize] == ColBand2::MidLoose { all_loose |= 1u16 << c; }
        }
        let (plo, ptop, ev, od) = p_sure_v3(mine_lo, opp_lo, mine_top, shifted, loose, cols);
        match rep {
            BandReply2Out::WinPSure => four(h_lo, plo) || four(h_top, ptop),
            BandReply2Out::WinLow(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::Low(r)) if (r as u32) < k && four(h_lo, plo | (1u128 << bit(h_lo, d, r as u32)))),
            BandReply2Out::WinTop(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::Top(tt)) if (tt as u32) < t && four(h_top, ptop | (1u128 << bit(h_top, d, 3 + tt as u32)))),
            BandReply2Out::WinMidLoose(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::MidLoose) if four(h_lo, plo | (1u128 << bit(h_lo, d, k)))),
            BandReply2Out::WinMidEven(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::MidEven) if hit(1, (ev | (1u16 << d)) as u128)),
            BandReply2Out::WinMidOdd(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::MidOdd) if hit(1, (od | (1u16 << d)) as u128)),
            BandReply2Out::PlayLow(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::Low(r)) if (r as u32) < k => {
                    let ml = mine_lo | (1u128 << bit(h_lo, d, r as u32));
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = if (r as u32) + 1 < k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                    check_match(j, ml, opp_lo, mine_top, opp_top, shifted, all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayTop(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::Top(tt)) if (tt as u32) < t => {
                    let mt = mine_top | (1u128 << bit(h_top, d, 3 + tt as u32));
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::Top(tt + 1);
                    check_match(j, mine_lo, opp_lo, mt, opp_top, shifted, all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidLoose(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidLoose) => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::MidOdd;
                    check_match(j, mine_lo, opp_lo, mine_top, opp_top, shifted, all_loose & !(1u16 << d), &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidEven(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidEven) => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::MidEvenShifted;
                    check_match(j, mine_lo, opp_lo, mine_top, opp_top, shifted | (1u16 << d), all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidOdd(d, js, je) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidOdd | ColBand2::MidEvenShifted) => {
                    let sh2 = shifted | (1u16 << d);
                    let mut cs = cols.to_vec(); cs[d as usize] = ColBand2::MidUsed;
                    let mut ce = cols.to_vec(); ce[d as usize] = ColBand2::Top(0);
                    check_match(js, mine_lo, opp_lo, mine_top, opp_top, sh2, all_loose, &cs)
                        && check_match(je, mine_lo, opp_lo, mine_top, opp_top, sh2, all_loose, &ce)
                }
                _ => false,
            },
            BandReply2Out::DrawEnd => !win && cols.iter().all(|&cb| cb == ColBand2::Top(t as u8)),
            _ => false,
        }
    };
    let col_range_bits = |h: u32, c: u32, start: u32, hi: u32| -> u128 {
        let mut m = 0u128;
        for rr in start..hi { m |= 1u128 << bit(h, c, rr); }
        m
    };
    let verify_aftereven = |idx: usize, st: &BandState3Out, pairs: &[(u32, u32)], stops: &[(u32, u32)], ae_lines: &[(u32, u32)]| -> Result<(), String> {
        if (t & 1) != 0 { return Err(format!("state {}: aftereven odd T={}", idx, t)); }
        let is_odd = |c: u32, cb: ColBand2| match cb {
            ColBand2::Low(r) => (r as u32) < k && ((k - r as u32) & 1) == 1,
            ColBand2::MidOdd | ColBand2::MidEvenShifted => ((st.loose >> c) & 1) == 0,
            ColBand2::Top(tt) => (tt as u32) < t && ((t - tt as u32) & 1) == 1,
            _ => false,
        };
        let is_even = |cb: ColBand2| match cb {
            ColBand2::Low(r) => (r as u32) < k && ((k - r as u32) & 1) == 0,
            ColBand2::MidLoose | ColBand2::MidEven | ColBand2::MidUsed => true,
            ColBand2::Top(tt) => (tt as u32) <= t && ((t - tt as u32) & 1) == 0,
            _ => false,
        };
        let mut pmask = 0u16;
        for &(a, b) in pairs {
            if a >= w || b >= w || a == b || ((pmask >> a) & 1) != 0 || ((pmask >> b) & 1) != 0
                || !is_odd(a, st.cols[a as usize]) || !is_odd(b, st.cols[b as usize])
            {
                return Err(format!("state {}: aftereven bad pair ({},{})", idx, a, b));
            }
            pmask |= (1u16 << a) | (1u16 << b);
        }
        let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) =
            p_sure_v3(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
        let mut smask = 0u16;
        for &(c, sr) in stops {
            if c >= w || ((smask >> c) & 1) != 0 || sr >= k {
                return Err(format!("state {}: aftereven bad stop ({},{})", idx, c, sr));
            }
            let ColBand2::Low(r) = st.cols[c as usize] else {
                return Err(format!("state {}: aftereven stop on non-Low col {}", idx, c));
            };
            let ru = r as u32;
            let par_ok = if ((pmask >> c) & 1) != 0 {
                ((k - ru) & 1) == 1 && ru + 1 < sr && ((sr - ru) & 1) == 0
            } else {
                ru < sr && ((sr - ru) & 1) == 1
            };
            if !par_ok || !four(h_lo, p_sure_lo | (1u128 << bit(h_lo, c, sr))) {
                return Err(format!("state {}: aftereven invalid stop ({},{}) ru={}", idx, c, sr, ru));
            }
            smask |= 1u16 << c;
        }
        for c in 0..w {
            if ((pmask >> c) & 1) == 0 && ((smask >> c) & 1) == 0 && !is_even(st.cols[c as usize]) {
                return Err(format!("state {}: aftereven unpaired unstopped odd col {}", idx, c));
            }
        }
        let lookup_stop = |c: u32| stops.iter().find(|&&(cc, _)| cc == c).map(|&(_, sr)| sr);
        let mut def_ce_lo = 0u128;
        let mut opp_lo_fill = 0u128;
        let mut opp_top_fill = 0u128;
        let mut sh_fill = 0u16;
        let mut lo_fill = 0u16;
        let mut plo_add = 0u128;
        let mut ptop_add = 0u128;
        let mut od_add = 0u16;
        for c in 0..w {
            let cb = st.cols[c as usize];
            if matches!(cb, ColBand2::MidOdd | ColBand2::MidEvenShifted) { sh_fill |= 1u16 << c; }
            if matches!(cb, ColBand2::MidLoose) || matches!(cb, ColBand2::Low(r) if (r as u32) + 1 == k) { lo_fill |= 1u16 << c; }
            if let ColBand2::Low(r) = cb {
                let ru = r as u32;
                if let Some(sr) = lookup_stop(c) {
                    if ((pmask >> c) & 1) != 0 {
                        opp_lo_fill |= 1u128 << bit(h_lo, c, ru);
                        let mut rr = ru + 1; while rr <= sr - 1 { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                        let mut rr = ru + 2; while rr <= sr { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    } else {
                        let mut rr = ru; while rr <= sr - 1 { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                        let mut rr = ru + 1; while rr <= sr { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    }
                } else if ((k - ru) & 1) == 0 {
                    let mut rr = ru; while rr < k { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    let mut rr = ru + 1; while rr < k { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                } else {
                    opp_lo_fill |= 1u128 << bit(h_lo, c, ru);
                    if ru + 1 < k {
                        let mut rr = ru + 1; while rr < k { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                        let mut rr = ru + 2; while rr < k { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    }
                }
            }
            if ((smask >> c) & 1) == 0 {
                match cb {
                    ColBand2::Top(tt) => {
                        let ttu = tt as u32;
                        if ((t - ttu) & 1) == 0 {
                            let mut tr = ttu; while tr < t { opp_top_fill |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                        } else {
                            opp_top_fill |= 1u128 << bit(h_top, c, 3 + ttu);
                            let mut tr = ttu + 1; while tr < t { opp_top_fill |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                        }
                    }
                    _ => {
                        let mut tr = 0u32; while tr < t { opp_top_fill |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                    }
                }
            }
            match cb {
                ColBand2::Low(_) | ColBand2::MidLoose => {
                    plo_add |= (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                    ptop_add |= (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                    od_add |= 1u16 << c;
                }
                ColBand2::MidEven => {
                    if ((st.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0 && ((st.shifted >> c) & 1) == 0 {
                        plo_add |= (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                        ptop_add |= (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                        od_add |= 1u16 << c;
                    } else {
                        ptop_add |= 1u128 << bit(h_top, c, 2);
                    }
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
                ColBand2::MidUsed => {
                    ptop_add |= 1u128 << bit(h_top, c, 2);
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    let mut tr = if ((t - ttu) & 1) == 0 { ttu + 1 } else { ttu + 2 };
                    while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
            }
        }
        let mine_lo_all = st.mine_lo | def_ce_lo;
        let opp_lo_all = st.opp_lo | opp_lo_fill;
        let opp_top_all = st.opp_top | opp_top_fill;
        let shifted_all = st.shifted | sh_fill;
        let loose_all = (st.loose | lo_fill) & !smask;
        let ours = p_sure_lo | def_ce_lo;
        if win && smask == 0 {
            let plo_win = ours | plo_add;
            let ptop_win = p_sure_top | ptop_add;
            let od_win = p_odd_cols | od_add;
            if !(four(h_lo, plo_win) || four(h_top, ptop_win) || hit(1, p_even_cols as u128) || hit(1, od_win as u128)) {
                return Err(format!("state {}: aftereven win=true smask=0 base_win failed", idx));
            }
        }
        let odd_lo_bit = |c: u32| match st.cols[c as usize] {
            ColBand2::Low(r) if (r as u32) < k && ((k - r as u32) & 1) == 1 => Some(bit(h_lo, c, r as u32)),
            _ => None,
        };
        let odd_top_bit = |c: u32| match st.cols[c as usize] {
            ColBand2::MidOdd | ColBand2::MidEvenShifted => Some(bit(h_top, c, 2)),
            ColBand2::Top(tt) if (tt as u32) < t && ((t - tt as u32) & 1) == 1 => Some(bit(h_top, c, 3 + tt as u32)),
            _ => None,
        };
        let ae_killed = |d: u32, is_top: bool| -> u128 {
            let mut acc = 0u128;
            for &(sb, dl) in ae_lines {
                if !((dl == 1 || dl == k + 4 || dl == k + 5 || dl == k + 6) && ((lines_in(dl, ours) >> sb) & 1) != 0) {
                    continue;
                }
                let mut cur: Option<u128> = None;
                for j in 0..4u32 {
                    let bi = sb + j * dl;
                    if ((def_ce_lo >> bi) & 1) != 0 {
                        let c = bi / (h_lo + 1);
                        let r = bi % (h_lo + 1);
                        let here = if is_top {
                            lines_at(d, col_range_bits(h_top, c, 0, h_top))
                        } else {
                            lines_at(d, col_range_bits(h_lo, c, r + 1, h_lo))
                        };
                        cur = Some(match cur { None => here, Some(m) => m & here });
                    }
                }
                if let Some(m) = cur { acc |= m; }
            }
            acc
        };
        let stopped_k1 = col_row_k1_lo(w, h_lo, k, smask);
        let rm = row_mask_lo(w, h_lo, k) & !stopped_k1;
        let mp = mine_lo_all & rm;
        let mq = opp_lo_all & rm;
        let sh_lo = col_row_k1_lo(w, h_lo, k, shifted_all);
        let lo_lo = col_row_k1_lo(w, h_lo, k, loose_all);
        let ms = mp & sh_lo;
        let ml = mq & lo_lo;
        let mq_nl = mq ^ ml;
        let mq_sh = mq_nl & sh_lo;
        let loose_k = ml << 1;
        let highs = (mp << 1) | (mp << 3) | (ms << 2) | (ms << 4) | loose_k | (ml << 3) | (mq_nl << 2) | (mq_nl << 4) | (mq_sh << 3);
        let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
        let n_lo = opp_lo_all | highs;
        if hit(1, opp_lo_all | loose_k) {
            return Err(format!("state {}: aftereven quietLo3 vertical hit", idx));
        }
        for &d in &[h_lo + 1, h_lo + 2, h_lo] {
            let lines = lines_in(d, n_lo) & lines_at(d, v_lo);
            let mut killed = ae_killed(d, false);
            for &(a, b) in pairs {
                if let (Some(ba), Some(bb)) = (odd_lo_bit(a), odd_lo_bit(b)) {
                    killed |= lines_at(d, 1u128 << ba) & lines_at(d, 1u128 << bb);
                }
            }
            if (lines & killed) != lines {
                return Err(format!("state {}: aftereven quietLo3Killed d={} failed", idx, d));
            }
        }
        if opp_top_all != 0 {
            let fp = project_row_k1(w, h_lo, k, t, mine_lo_all & !stopped_k1);
            let fq = project_row_k1(w, h_lo, k, t, opp_lo_all & !stopped_k1);
            let sh_top = project_shifted_top(w, t, shifted_all);
            let lo_top = project_shifted_top(w, t, loose_all);
            let fs = fp & sh_top;
            let fl = fq & lo_top;
            let fq_nl = fq ^ fl;
            let fq_sh = fq_nl & sh_top;
            let f_odd_top = fq_nl | fs;
            let f_mid_even_q = fp | fs | fl | fq_sh;
            let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
            let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
            let n_top = opp_top_all | lows_top;
            if hit(1, opp_top_all | (f_odd_top << 2)) {
                return Err(format!("state {}: aftereven quietTop3 vertical hit", idx));
            }
            for &d in &[h_top + 1, h_top + 2, h_top] {
                let lines = lines_in(d, n_top) & lines_at(d, v_top);
                let mut killed = ae_killed(d, true);
                for &(a, b) in pairs {
                    if let (Some(ba), Some(bb)) = (odd_top_bit(a), odd_top_bit(b)) {
                        killed |= lines_at(d, 1u128 << ba) & lines_at(d, 1u128 << bb);
                    }
                }
                if (lines & killed) != lines {
                    return Err(format!("state {}: aftereven quietTop3Killed d={} failed", idx, d));
                }
            }
        }
        Ok(())
    };

    for (idx, st) in tbl.iter().enumerate() {
        if st.cols.len() != w as usize {
            return Err(format!("state {}: cols.len {} != w {}", idx, st.cols.len(), w));
        }
        if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, st.opp_lo, st.shifted, st.loose) {
            return Err(format!("state {}: quietLo2 failed", idx));
        }
        if !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, st.opp_lo, st.opp_top, st.shifted, st.loose) {
            return Err(format!("state {}: quietTop2 failed", idx));
        }
        match &st.leaf {
            BandLeaf3Out::PSureWin => {
                let (plo, ptop, _, _) = p_sure_v3(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
                if !(four(h_lo, plo) || four(h_top, ptop)) {
                    return Err(format!("state {}: pSureWin failed", idx));
                }
            }
            BandLeaf3Out::TopQuietAll => {
                if win { return Err(format!("state {}: topQuietAll not allowed for win=true", idx)); }
                let mut top_fill = 0u128;
                for c in 0..w {
                    match st.cols[c as usize] {
                        ColBand2::MidEven | ColBand2::MidEvenShifted | ColBand2::MidOdd | ColBand2::MidUsed => {
                            for r in 0..t { top_fill |= 1u128 << bit(h_top, c, 3 + r); }
                        }
                        ColBand2::Top(tt) if (tt as u32) <= t => {
                            for r in (tt as u32)..t { top_fill |= 1u128 << bit(h_top, c, 3 + r); }
                        }
                        _ => return Err(format!("state {}: topQuietAll bad col {}", idx, c)),
                    }
                }
                let shifted_all = (1u16 << w) - 1;
                if !quiet_lo2(w, h_lo, k, st.mine_lo, st.opp_lo, shifted_all, st.loose)
                    || !quiet_top2(w, h_lo, k, t, st.mine_lo, st.opp_lo, st.opp_top | top_fill, shifted_all)
                {
                    return Err(format!("state {}: topQuietAll quiet check failed", idx));
                }
            }
            BandLeaf3Out::BaseInverse(pairs) => {
                if win { return Err(format!("state {}: baseInverse not allowed for win=true", idx)); }
                verify_aftereven(idx, st, pairs, &[], &[])?;
            }
            BandLeaf3Out::Aftereven { pairs, stops, ae_lines } => {
                verify_aftereven(idx, st, pairs, stops, ae_lines)?;
            }
            BandLeaf3Out::Branch => {
                if win && !st.cols.iter().any(|&cb| cb != ColBand2::Top(t as u8)) {
                    return Err(format!("state {}: win=true with no playable col", idx));
                }
                for c in 0..w {
                    let lookup = || st.replies.iter().find(|&&(cc, _)| cc == c).map(|&(_, r)| r);
                    match st.cols[c as usize] {
                        ColBand2::Top(tt) if (tt as u32) < t => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing reply", idx, c))?;
                            let ot = st.opp_top | (1u128 << bit(h_top, c, 3 + tt as u32));
                            if !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, st.opp_lo, ot, st.shifted, st.loose) {
                                return Err(format!("state {} col {}: Top quietTop2 failed", idx, c));
                            }
                            let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Top(tt + 1);
                            if !check_reply_after(st.mine_lo, st.opp_lo, st.mine_top, ot, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: Top reply {:?} failed", idx, c, rep));
                            }
                        }
                        ColBand2::Top(tt) => if (tt as u32) != t { return Err(format!("state {} col {}: Top({}) > T={}", idx, c, tt, t)); },
                        ColBand2::Low(r) if (r as u32) + 1 < k => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing Low reply", idx, c))?;
                            let ol = st.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                            if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, ol, st.shifted, st.loose)
                                || !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, ol, st.opp_top, st.shifted, st.loose)
                            {
                                return Err(format!("state {} col {}: Low quiet failed", idx, c));
                            }
                            let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Low(r + 1);
                            if !check_reply_after(st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: Low reply {:?} failed", idx, c, rep));
                            }
                        }
                        ColBand2::Low(r) if (r as u32) + 1 == k => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing Low(K-1) reply", idx, c))?;
                            let ol = st.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                            if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, ol, st.shifted, st.loose)
                                || !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, ol, st.opp_top, st.shifted, st.loose)
                            {
                                return Err(format!("state {} col {}: Low(K-1) quiet failed", idx, c));
                            }
                            match rep {
                                BandReply2Out::EnterMidOdd(j) => {
                                    let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::MidOdd;
                                    if !check_match(j, st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                        return Err(format!("state {} col {}: EnterMidOdd({}) mismatch", idx, c, j));
                                    }
                                }
                                other => {
                                    let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::MidLoose;
                                    if !check_reply_after(st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, other) {
                                        return Err(format!("state {} col {}: Low(K-1) reply {:?} failed", idx, c, other));
                                    }
                                }
                            }
                        }
                        ColBand2::Low(r) => return Err(format!("state {} col {}: Low({}) >= K={}", idx, c, r, k)),
                        ColBand2::MidLoose => match lookup() {
                            Some(BandReply2Out::MidLooseStep(j)) => {
                                let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::MidUsed;
                                if !check_match(j, st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                    return Err(format!("state {} col {}: MidLooseStep({}) mismatch", idx, c, j));
                                }
                            }
                            other => return Err(format!("state {} col {}: MidLoose bad reply {:?}", idx, c, other)),
                        },
                        ColBand2::MidEven | ColBand2::MidUsed => match lookup() {
                            Some(BandReply2Out::MidEvenStep(j)) => {
                                let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Top(0);
                                if !check_match(j, st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                    return Err(format!("state {} col {}: MidEvenStep({}) mismatch", idx, c, j));
                                }
                            }
                            other => return Err(format!("state {} col {}: MidEven/Used bad reply {:?}", idx, c, other)),
                        },
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing MidOdd reply", idx, c))?;
                            let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Top(0);
                            if !check_reply_after(st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: MidOdd reply {:?} failed", idx, c, rep));
                            }
                        }
                    }
                }
            }
        }
    }
    Ok(())
}

/// Emit a sharded parallel Lean 4 `BandV3` proof (`Def0..S-1.lean`, `Tree.lean`, `Chk0..S-1.lean`, `<Stem>Cert.lean`).
pub fn emit_band_v3_sharded(
    exports_dir: &std::path::Path,
    stem: &str,
    thm_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    shard_bits: u32,
    max_sub_d: u32,
    tbl: &[BandState3Out],
) {
    use std::fmt::Write as _;
    let fmt_col = |cb: ColBand2| match cb {
        ColBand2::Low(r) => format!(".low {}", r),
        ColBand2::MidLoose => ".midLoose".to_string(),
        ColBand2::MidEven => ".midEven".to_string(),
        ColBand2::MidEvenShifted => ".midEvenShifted".to_string(),
        ColBand2::MidOdd => ".midOdd".to_string(),
        ColBand2::MidUsed => ".midUsed".to_string(),
        ColBand2::Top(tt) => format!(".top {}", tt),
    };
    let fmt_rep = |r: BandReply2Out| match r {
        BandReply2Out::WinLow(d) => format!(".winLow {}", d),
        BandReply2Out::WinTop(d) => format!(".winTop {}", d),
        BandReply2Out::WinMidLoose(d) => format!(".winMidLoose {}", d),
        BandReply2Out::WinMidEven(d) => format!(".winMidEven {}", d),
        BandReply2Out::WinMidOdd(d) => format!(".winMidOdd {}", d),
        BandReply2Out::WinPSure => ".winPSure".to_string(),
        BandReply2Out::PlayLow(d, j) => format!(".playLow {} {}", d, j),
        BandReply2Out::PlayTop(d, j) => format!(".playTop {} {}", d, j),
        BandReply2Out::PlayMidLoose(d, j) => format!(".playMidLoose {} {}", d, j),
        BandReply2Out::PlayMidEven(d, j) => format!(".playMidEven {} {}", d, j),
        BandReply2Out::PlayMidOdd(d, js, je) => format!(".playMidOdd {} {} {}", d, js, je),
        BandReply2Out::EnterMidOdd(j) => format!(".enterMidOdd {}", j),
        BandReply2Out::MidLooseStep(j) => format!(".midLooseStep {}", j),
        BandReply2Out::MidEvenStep(j) => format!(".midEvenStep {}", j),
        BandReply2Out::DrawEnd => ".drawEnd".to_string(),
    };
    let fmt_pairs = |xs: &[(u32, u32)]| -> String {
        let ps: Vec<String> = xs.iter().map(|&(a, b)| format!("({}, {})", a, b)).collect();
        format!("[{}]", ps.join(", "))
    };
    let fmt_leaf = |lf: &BandLeaf3Out| match lf {
        BandLeaf3Out::Branch => ".branch".to_string(),
        BandLeaf3Out::PSureWin => ".pSureWin".to_string(),
        BandLeaf3Out::TopQuietAll => ".topQuietAll".to_string(),
        BandLeaf3Out::BaseInverse(pairs) => format!(".baseInverse {}", fmt_pairs(pairs)),
        BandLeaf3Out::Aftereven { pairs, stops, ae_lines } => {
            format!(".aftereven {} {} {}", fmt_pairs(pairs), fmt_pairs(stops), fmt_pairs(ae_lines))
        }
    };
    let fmt_state = |st: &BandState3Out| {
        let cs: Vec<String> = st.cols.iter().map(|&c| fmt_col(c)).collect();
        let rs: Vec<String> = st.replies.iter().map(|&(c, r)| format!("({}, {})", c, fmt_rep(r))).collect();
        format!(
            "⟨{}, {}, {}, {}, {}, {}, #[{}], {}, [{}]⟩",
            st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose,
            cs.join(", "), fmt_leaf(&st.leaf), rs.join(", ")
        )
    };
    fn emit_sub(tbl: &[BandState3Out], lo: usize, d: u32, fmt_state: &dyn Fn(&BandState3Out) -> String) -> String {
        if lo >= tbl.len() { return ".empty".to_string(); }
        if d == 0 { return format!("(.leaf {})", fmt_state(&tbl[lo])); }
        let mid = lo + (1usize << (d - 1));
        format!("(.node {} {})", emit_sub(tbl, lo, d - 1, fmt_state), emit_sub(tbl, mid, d - 1, fmt_state))
    }
    fn build_tree_expr(names: &[Option<String>], lo: usize, d: u32) -> String {
        if d == 0 { return names[lo].clone().unwrap_or_else(|| ".empty".to_string()); }
        let half = 1usize << (d - 1);
        let l = build_tree_expr(names, lo, d - 1);
        let r = build_tree_expr(names, lo + half, d - 1);
        if l == ".empty" && r == ".empty" { ".empty".to_string() } else { format!("(.node {} {})", l, r) }
    }
    fn build_chk_expr(names: &[Option<String>], lo: usize, d: u32) -> String {
        if d == 0 { return names[lo].clone().unwrap_or_else(|| "rfl".to_string()); }
        let half = 1usize << (d - 1);
        let l = build_chk_expr(names, lo, d - 1);
        let r = build_chk_expr(names, lo + half, d - 1);
        if l == "rfl" && r == "rfl" { "rfl".to_string() } else { format!("(checkBandTree3_node {} {})", l, r) }
    }

    let n = tbl.len();
    let mut depth: u32 = shard_bits;
    while (1usize << depth) < n.max(1) { depth += 1; }
    let num_shards = 1usize << shard_bits;
    let shard_d = depth - shard_bits;
    let sub_d = shard_d.min(max_sub_d);
    let chunks_per_shard_d = shard_d - sub_d;
    let chunks_per_shard = 1usize << chunks_per_shard_d;
    let chunk_stride = 1usize << sub_d;
    let shard_stride = 1usize << shard_d;
    let win_s = if win { "true" } else { "false" };

    let sub_dir = exports_dir.join(stem);
    std::fs::create_dir_all(&sub_dir).unwrap();

    for p in 0..num_shards {
        let shard_lo = p * shard_stride;
        let mut def_src = String::new();
        writeln!(def_src, "import LeanC4PL.BandV3\n").unwrap();
        writeln!(def_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(def_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3\n").unwrap();

        let mut chk_src = String::new();
        writeln!(chk_src, "import LeanC4PL.Exports.{}.Tree\n", stem).unwrap();
        writeln!(chk_src, "set_option maxRecDepth 200000\n").unwrap();
        writeln!(chk_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(chk_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3\n").unwrap();

        let mut def_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);
        let mut chk_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);
        for c in 0..chunks_per_shard {
            let lo = shard_lo + c * chunk_stride;
            if lo >= n {
                def_names.push(None);
                chk_names.push(None);
            } else {
                let sname = format!("p{}_s{}", p, c);
                let cname = format!("p{}_c{}", p, c);
                writeln!(def_src, "def {} : BandTree3 := {}", sname, emit_sub(tbl, lo, sub_d, &fmt_state)).unwrap();
                writeln!(
                    chk_src,
                    "private theorem {} : checkBandTree3 {} {} {} {} rootTable {} = true := Eq.refl true",
                    cname, w, k, t, win_s, sname
                ).unwrap();
                def_names.push(Some(sname));
                chk_names.push(Some(cname));
            }
        }
        let part_expr = build_tree_expr(&def_names, 0, chunks_per_shard_d);
        writeln!(def_src, "\ndef part_{} : BandTree3 := {}", p, part_expr).unwrap();
        writeln!(def_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Def{}.lean", p)), def_src).unwrap();

        let part_chk_expr = build_chk_expr(&chk_names, 0, chunks_per_shard_d);
        writeln!(
            chk_src,
            "\ntheorem chk_part_{} : checkBandTree3 {} {} {} {} rootTable part_{} = true :=\n  {}",
            p, w, k, t, win_s, p, part_chk_expr
        ).unwrap();
        writeln!(chk_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Chk{}.lean", p)), chk_src).unwrap();
    }

    let mut tree_src = String::new();
    for p in 0..num_shards { writeln!(tree_src, "import LeanC4PL.Exports.{}.Def{}", stem, p).unwrap(); }
    writeln!(tree_src, "\nnamespace LeanC4PL.Exports.{}", stem).unwrap();
    writeln!(tree_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3\n").unwrap();
    let part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("part_{}", p))).collect();
    writeln!(tree_src, "def rootTree : BandTree3 := {}", build_tree_expr(&part_names, 0, shard_bits)).unwrap();
    writeln!(tree_src, "def rootTable : BandTable3 := {{ depth := {}, tree := rootTree }}", depth).unwrap();
    writeln!(tree_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
    std::fs::write(sub_dir.join("Tree.lean"), tree_src).unwrap();

    let mut cert_src = String::new();
    writeln!(cert_src, "import LeanC4PL.BandV3Sound").unwrap();
    for p in 0..num_shards { writeln!(cert_src, "import LeanC4PL.Exports.{}.Chk{}", stem, p).unwrap(); }
    writeln!(cert_src, "\nnamespace LeanC4PL.Exports.{}Cert", stem).unwrap();
    writeln!(cert_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.Exports.{}\n", stem).unwrap();
    let chk_part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("chk_part_{}", p))).collect();
    writeln!(
        cert_src,
        "private theorem chk_root : checkBandTree3 {} {} {} {} rootTable rootTable.tree = true :=\n  {}",
        w, k, t, win_s, build_chk_expr(&chk_part_names, 0, shard_bits)
    ).unwrap();
    if let Some(oc) = open_col {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch3 rootTable 0 (2 ^ bit ({} + 4) {} 0) 0 0 0 0 0 ((initCols2 {}).set {} (.low 1) (by decide)) = true := by rfl\n",
            k, oc, w, oc
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("FirstWins {} ({} + 2 * m + {})", w, k, t), "band3_firstWins_all")
        } else {
            (format!("¬SecondWins {} ({} + 2 * m + {})", w, k, t), "band3_not_secondWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandFirst3 {} {} {} {} {} rootTable = true :=\n  checkBandFirst3_intro (by decide) chk_root chk_init\n",
            w, k, t, win_s, oc
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (c := {}) (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s, oc
        ).unwrap();
    } else {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch3 rootTable 0 0 0 0 0 0 0 (initCols2 {}) = true := by rfl\n",
            w
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("SecondWins {} ({} + 2 * m + {})", w, k, t), "band3_secondWins_all")
        } else {
            (format!("¬FirstWins {} ({} + 2 * m + {})", w, k, t), "band3_not_firstWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandSecond3 {} {} {} {} rootTable = true :=\n  checkBandSecond3_intro chk_root chk_init\n",
            w, k, t, win_s
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s
        ).unwrap();
    }
    writeln!(cert_src, "end LeanC4PL.Exports.{}Cert", stem).unwrap();
    std::fs::write(exports_dir.join(format!("{}Cert.lean", stem)), cert_src).unwrap();
    println!(
        "Emitted sharded BandV3 proof {} ({} states, depth={}, {} shards, sub_d={}) -> {}/",
        thm_name, n, depth, num_shards, sub_d, sub_dir.display()
    );
}

fn summarize_and_emit_v3(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
    tt_and: &SharedBandTT,
) {
    let h_lo = k + 4;
    let te = Instant::now();
    let extractor = BandDfpnSolver::new(w, k, t, win, true, true, 0)
        .with_bi(true)
        .with_aftereven(true)
        .with_lean_v2_mode();
    let tbl = extractor.extract_lean_v3_table_with(open_col, |key| {
        if let Some(v) = extractor.eval_and_terminal(key) {
            v.1 == 0
        } else {
            let ck = canon_key(w, h_lo, t, key);
            tt_and.get(&ck).1 == 0
        }
    });
    verify_lean_v3_table(w, k, t, win, open_col, &tbl)
        .unwrap_or_else(|e| panic!("BandV3 Rust self-check failed for {}: {}", stem, e));
    let (mut n_ps, mut n_tqa, mut n_bi0, mut n_bip, mut n_ae, mut n_br) = (0usize, 0, 0, 0, 0, 0);
    for st in &tbl {
        match &st.leaf {
            BandLeaf3Out::PSureWin => n_ps += 1,
            BandLeaf3Out::TopQuietAll => n_tqa += 1,
            BandLeaf3Out::BaseInverse(ps) if ps.is_empty() => n_bi0 += 1,
            BandLeaf3Out::BaseInverse(_) => n_bip += 1,
            BandLeaf3Out::Aftereven { .. } => n_ae += 1,
            BandLeaf3Out::Branch => n_br += 1,
        }
    }
    println!(
        "[VERIFIED IN RUST BandV3] {} (win={}, open={:?}): {} states (branch={} pSure={} tqa={} tce={} bi={} ae={}) extracted+verified in {:.2}s!",
        stem, win, open_col, tbl.len(), n_br, n_ps, n_tqa, n_bi0, n_bip, n_ae, te.elapsed().as_secs_f64()
    );
    emit_band_v3_sharded(
        std::path::Path::new(exports_dir), stem, thm_name, w, k, t, win, open_col, shard_bits, 4, &tbl,
    );
}

/// Multi-threaded SharedBandTT First-player solver & `BandV3` (`+BandAftereven`) exporter.
pub fn run_band_first_export_v3(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    num_threads: usize,
    win: bool,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let threads = if num_threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else { num_threads };
    let h_lo = k + 4;
    let sym_center = (w & 1) == 1 && open_col == w / 2;
    let n_resp = if sym_center { ((w + 1) / 2) as usize } else { w as usize };
    println!(
        "=== {}-CORE BandV3 FIRST EXPORT: {}x({}+2m+{}) {} open={} +BandAftereven (H_lo={}, budget={}M) ===",
        threads, w, k, t, if win { "FirstWins" } else { "~SecondWins" }, open_col, h_lo, max_total_nodes / 1_000_000
    );
    let t0 = Instant::now();
    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let disproved = AtomicBool::new(false);
    let finished = AtomicBool::new(false);
    let done_flags: Vec<AtomicBool> = (0..n_resp).map(|_| AtomicBool::new(false)).collect();
    let results: Vec<std::sync::Mutex<(u32, u32)>> = (0..n_resp).map(|_| std::sync::Mutex::new((1, 1))).collect();
    let mut ord: Vec<u32> = (0..w).collect();
    ord.sort_by_key(|&c| (2 * c).abs_diff(w - 1));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() { center_order[i] = c; }
    let make_resp_or = |opp_c: u32| -> AfterOppKey {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize { cols[c] = ColBand2::Low(0); }
        cols[open_col as usize] = ColBand2::Low(1);
        let mine_lo = 1u128 << bit(h_lo, open_col, 0);
        let opp_r = if opp_c == open_col { 1u32 } else { 0u32 };
        cols[opp_c as usize] = ColBand2::Low((opp_r + 1) as u8);
        AfterOppKey { mine_lo, opp_lo: 1u128 << bit(h_lo, opp_c, opp_r), mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols }
    };
    let eval_resp_live = |tt_ref: &SharedBandTT, nodes_ref: &AtomicU64, opp_c: u32| -> (u32, u32) {
        let probe = SharedBandWorker {
            w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
            use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: false, tid: 0, center_order,
            tt_and: tt_ref, tt_or: FxHashMap::default(), total_nodes: nodes_ref, abort: None, max_total_nodes, local_nodes: 0,
        };
        probe.eval_or_from_tt(&make_resp_or(opp_c))
    };
    std::thread::scope(|sc| {
        let (tt_mon, nodes_mon, fin_mon) = (&tt_and, &total_nodes, &finished);
        sc.spawn(move || {
            let mut next_tick = 30.0f64;
            while !fin_mon.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_millis(500));
                let el = t0.elapsed().as_secs_f64();
                if el >= next_tick && !fin_mon.load(Ordering::Relaxed) {
                    let tn = nodes_mon.load(Ordering::Relaxed);
                    let mut pndn = String::new();
                    for c in 0..n_resp {
                        let (p, d) = eval_resp_live(tt_mon, nodes_mon, c as u32);
                        pndn.push_str(&format!(" r{}:{}/{}", c, p, d));
                    }
                    println!("  [heartbeat t={:6.1}s] nodes={:.2}M ({:.0} n/s) | unique_and={} | RSS={:.0} MB |{}",
                        el, tn as f64 / 1e6, tn as f64 / el.max(1e-6), tt_mon.total_len(), read_rss_mb(), pndn);
                    next_tick += 30.0;
                }
            }
        });
        let mut resp_order: Vec<usize> = (0..n_resp).collect();
        resp_order.sort_by_key(|&c| ((c as u32).abs_diff(open_col), (2 * c as u32).abs_diff(w - 1)));
        std::thread::scope(|wsc| {
            for tid in 0..threads {
                let (tt_ref, nodes_ref, disp_ref, done_ref, res_ref, ro_ref) =
                    (&tt_and, &total_nodes, &disproved, &done_flags, &results, &resp_order);
                wsc.spawn(move || {
                    let mut worker = SharedBandWorker {
                        w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
                        use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: false, tid, center_order, tt_and: tt_ref,
                        tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                        total_nodes: nodes_ref, abort: Some(disp_ref), max_total_nodes, local_nodes: 0,
                    };
                    for pass in 0..n_resp {
                        let c_idx = ro_ref[(tid + pass) % n_resp];
                        if done_ref[c_idx].load(Ordering::Relaxed) || disp_ref.load(Ordering::Relaxed) { continue; }
                        let st0 = make_resp_or(c_idx as u32);
                        worker.mid_or(&st0, INF, INF);
                        let (pn, dn) = worker.eval_or_from_tt(&st0);
                        {
                            let mut g = res_ref[c_idx].lock().unwrap();
                            if pn == 0 || dn == 0 || (g.0 != 0 && g.1 != 0 && (dn > g.1 || pn < g.0)) { *g = (pn, dn); }
                        }
                        if pn == 0 || dn == 0 {
                            if !done_ref[c_idx].swap(true, Ordering::Relaxed) {
                                println!("  [t={:6.2}s | tid={}] opp reply col {}: {} (pn={}, dn={}, total_nodes={}, shared_and={}, RSS={:.0}MB)",
                                    t0.elapsed().as_secs_f64(), tid, c_idx, if pn == 0 { "PROVED!!" } else { "DISPROVED!" },
                                    pn, dn, nodes_ref.load(Ordering::Relaxed), tt_ref.total_len(), read_rss_mb());
                            }
                            if dn == 0 { disp_ref.store(true, Ordering::Relaxed); }
                        }
                    }
                    let rem = worker.local_nodes & 1023;
                    if rem > 0 { nodes_ref.fetch_add(rem, Ordering::Relaxed); }
                });
            }
        });
        finished.store(true, Ordering::Relaxed);
    });
    let elapsed = t0.elapsed().as_secs_f64();
    let nodes = total_nodes.load(Ordering::Relaxed);
    println!("--- Summary ({:.2}s, {} threads, {} nodes, {:.0} n/s, {} unique AND, RSS={:.0} MB) ---",
        elapsed, threads, nodes, nodes as f64 / elapsed.max(1e-6), tt_and.total_len(), read_rss_mb());
    let mut sum_pn = 0u64;
    let mut min_dn = INF;
    for c_idx in 0..n_resp {
        let (p0, d0) = *results[c_idx].lock().unwrap();
        let (p1, d1) = eval_resp_live(&tt_and, &total_nodes, c_idx as u32);
        let (pn, dn) = if p0 == 0 || d0 == 0 { (p0, d0) } else { (p1, d1) };
        println!("  opp reply col {}: {:9} | pn={:<8} dn={:<8}", c_idx,
            if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" }, pn, dn);
        sum_pn = (sum_pn + pn as u64).min(INF as u64);
        min_dn = min_dn.min(dn);
    }
    let overall = if sum_pn == 0 { "ALL PROVED!!" } else if min_dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!("OVERALL {}x({}+2m+{}) open={}: {} (root pn={}, dn={})", w, k, t, open_col, overall, sum_pn, min_dn);
    if sum_pn == 0 {
        summarize_and_emit_v3(w, k, t, win, Some(open_col), shard_bits, stem, thm_name, exports_dir, &tt_and);
    }
}

/// Multi-threaded SharedBandTT Second-player solver & `BandV3` (`+BandAftereven`) exporter.
pub fn run_band_second_export_v3(
    w: u32,
    k: u32,
    t: u32,
    max_total_nodes: u64,
    num_threads: usize,
    win: bool,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let threads = if num_threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else { num_threads };
    let h_lo = k + 4;
    let half = ((w + 1) / 2) as usize;
    println!(
        "=== {}-CORE BandV3 SECOND EXPORT: {}x({}+2m+{}) {} +BandAftereven (H_lo={}, budget={}M) ===",
        threads, w, k, t, if win { "SecondWins" } else { "~FirstWins" }, h_lo, max_total_nodes / 1_000_000
    );
    let t0 = Instant::now();
    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let disproved = AtomicBool::new(false);
    let finished = AtomicBool::new(false);
    let done_flags: Vec<AtomicBool> = (0..half).map(|_| AtomicBool::new(false)).collect();
    let results: Vec<std::sync::Mutex<(u32, u32)>> = (0..half).map(|_| std::sync::Mutex::new((1, 1))).collect();
    let mut ord: Vec<u32> = (0..w).collect();
    ord.sort_by_key(|&c| (2 * c).abs_diff(w - 1));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() { center_order[i] = c; }
    let make_open_or = |oc: u32| -> AfterOppKey {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize { cols[c] = ColBand2::Low(0); }
        cols[oc as usize] = ColBand2::Low(1);
        AfterOppKey { mine_lo: 0, opp_lo: 1u128 << bit(h_lo, oc, 0), mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols }
    };
    let eval_open_live = |tt_ref: &SharedBandTT, nodes_ref: &AtomicU64, oc: u32| -> (u32, u32) {
        let probe = SharedBandWorker {
            w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
            use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: false, tid: 0, center_order,
            tt_and: tt_ref, tt_or: FxHashMap::default(), total_nodes: nodes_ref, abort: None, max_total_nodes, local_nodes: 0,
        };
        probe.eval_or_from_tt(&make_open_or(oc))
    };
    std::thread::scope(|sc| {
        let (tt_mon, nodes_mon, fin_mon) = (&tt_and, &total_nodes, &finished);
        sc.spawn(move || {
            let mut next_tick = 30.0f64;
            while !fin_mon.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_millis(500));
                let el = t0.elapsed().as_secs_f64();
                if el >= next_tick && !fin_mon.load(Ordering::Relaxed) {
                    let tn = nodes_mon.load(Ordering::Relaxed);
                    let mut pndn = String::new();
                    for c in 0..half {
                        let (p, d) = eval_open_live(tt_mon, nodes_mon, c as u32);
                        pndn.push_str(&format!(" c{}:{}/{}", c, p, d));
                    }
                    println!("  [heartbeat t={:6.1}s] nodes={:.2}M ({:.0} n/s) | unique_and={} | RSS={:.0} MB |{}",
                        el, tn as f64 / 1e6, tn as f64 / el.max(1e-6), tt_mon.total_len(), read_rss_mb(), pndn);
                    next_tick += 30.0;
                }
            }
        });
        std::thread::scope(|wsc| {
            for tid in 0..threads {
                let (tt_ref, nodes_ref, disp_ref, done_ref, res_ref) =
                    (&tt_and, &total_nodes, &disproved, &done_flags, &results);
                wsc.spawn(move || {
                    let mut worker = SharedBandWorker {
                        w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
                        use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: false, tid, center_order, tt_and: tt_ref,
                        tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                        total_nodes: nodes_ref, abort: Some(disp_ref), max_total_nodes, local_nodes: 0,
                    };
                    for pass in 0..half {
                        let c_idx = (tid + pass) % half;
                        if done_ref[c_idx].load(Ordering::Relaxed) || disp_ref.load(Ordering::Relaxed) { continue; }
                        let st0 = make_open_or(c_idx as u32);
                        worker.mid_or(&st0, INF, INF);
                        let (pn, dn) = worker.eval_or_from_tt(&st0);
                        {
                            let mut g = res_ref[c_idx].lock().unwrap();
                            if pn == 0 || dn == 0 || (g.0 != 0 && g.1 != 0 && (dn > g.1 || pn < g.0)) { *g = (pn, dn); }
                        }
                        if pn == 0 || dn == 0 {
                            if !done_ref[c_idx].swap(true, Ordering::Relaxed) {
                                println!("  [t={:6.2}s | tid={}] opening col {}: {} (pn={}, dn={}, total_nodes={}, shared_and={}, RSS={:.0}MB)",
                                    t0.elapsed().as_secs_f64(), tid, c_idx, if pn == 0 { "PROVED!!" } else { "DISPROVED!" },
                                    pn, dn, nodes_ref.load(Ordering::Relaxed), tt_ref.total_len(), read_rss_mb());
                            }
                            if dn == 0 { disp_ref.store(true, Ordering::Relaxed); }
                        }
                    }
                    let rem = worker.local_nodes & 1023;
                    if rem > 0 { nodes_ref.fetch_add(rem, Ordering::Relaxed); }
                });
            }
        });
        finished.store(true, Ordering::Relaxed);
    });
    let elapsed = t0.elapsed().as_secs_f64();
    let nodes = total_nodes.load(Ordering::Relaxed);
    println!("--- Summary ({:.2}s, {} threads, {} nodes, {:.0} n/s, {} unique AND, RSS={:.0} MB) ---",
        elapsed, threads, nodes, nodes as f64 / elapsed.max(1e-6), tt_and.total_len(), read_rss_mb());
    let mut sum_pn = 0u64;
    let mut min_dn = INF;
    for c_idx in 0..half {
        let (p0, d0) = *results[c_idx].lock().unwrap();
        let (p1, d1) = eval_open_live(&tt_and, &total_nodes, c_idx as u32);
        let (pn, dn) = if p0 == 0 || d0 == 0 { (p0, d0) } else { (p1, d1) };
        println!("  opening col {}: {:9} | pn={:<8} dn={:<8}", c_idx,
            if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" }, pn, dn);
        sum_pn = (sum_pn + pn as u64).min(INF as u64);
        min_dn = min_dn.min(dn);
    }
    let overall = if sum_pn == 0 { "ALL PROVED!!" } else if min_dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!("OVERALL {}x({}+2m+{}): {} (root pn={}, dn={})", w, k, t, overall, sum_pn, min_dn);
    if sum_pn == 0 {
        summarize_and_emit_v3(w, k, t, win, None, shard_bits, stem, thm_name, exports_dir, &tt_and);
    }
}

// =========================================================================
// BandV4 (`+BandAftereven +BandClaimOdd`, `win = false | true`) Export & Self-Verifier
// =========================================================================

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum BandLeaf4Out {
    Branch,
    PSureWin,
    TopQuietAll,
    BaseInverse(Vec<(u32, u32)>),
    Aftereven {
        pairs: Vec<(u32, u32)>,
        stops: Vec<(u32, u32)>,
        ae_lines: Vec<(u32, u32)>,
    },
    ClaimOdd(u32),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct BandState4Out {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub shifted: u16,
    pub loose: u16,
    pub cols: Vec<ColBand2>,
    pub leaf: BandLeaf4Out,
    pub replies: Vec<(u32, BandReply2Out)>,
}

impl BandDfpnSolver {
    /// Extract a complete, mirror-deduplicated `BandTable4` certificate (`+BandAftereven +BandClaimOdd`, `win = false | true`).
    pub fn extract_lean_v4_table_with<F: Fn(&BandKey2) -> bool>(
        &self,
        open_col: Option<u32>,
        is_and_proved: F,
    ) -> Vec<BandState4Out> {
        use std::collections::VecDeque;

        assert_eq!(self.h_lo, self.k + 4, "BandV4 requires unified H_lo = K + 4");
        assert!(self.allow_even_free, "BandV4 requires allow_even_free = true");
        assert!(self.allow_loose_fr, "BandV4 requires allow_loose_fr = true");
        assert!(!self.allow_tqa_low, "BandV4 requires allow_tqa_low = false");

        enum RawReply4 {
            WinLow(u32),
            WinTop(u32),
            WinMidLoose(u32),
            WinMidEven(u32),
            WinMidOdd(u32),
            WinPSure,
            PlayLow(u32, BandKey2),
            PlayTop(u32, BandKey2),
            PlayMidLoose(u32, BandKey2),
            PlayMidEven(u32, BandKey2),
            PlayMidOdd(u32, BandKey2, BandKey2),
            MidLooseStep(BandKey2),
            MidEvenStep(BandKey2),
            DrawEnd,
        }

        let is_proved_leaf = |k: &BandKey2| -> bool {
            if !self.is_quiet_lo(k.mine_lo, k.opp_lo, k.shifted, k.loose)
                || !self.is_quiet_top(k.mine_lo, k.opp_lo, k.opp_top, k.shifted, k.loose)
            {
                return false;
            }
            let (plo, ptop, _, _) =
                self.p_sure_basic(k.mine_lo, k.opp_lo, k.mine_top, k.shifted, k.loose, &k.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                return true;
            }
            if !self.win
                && (self.all_full(&k.cols)
                    || self.fast_top_claim_even_nu(k)
                    || self.fast_band_base_inverse_nu(k)
                    || self.fast_top_quiet_all_nu(k))
            {
                return true;
            }
            if self.win && self.all_full(&k.cols) {
                return false;
            }
            band_claim_odd_plan(self.w, self.h_lo, self.k, self.t, k, self.win, None).is_some()
                || band_aftereven_export_witness(self.w, self.h_lo, self.k, self.t, k, self.win).is_some()
        };

        let pick_raw = |st: &AfterOppKey, id_of: &HashMap<BandKey2, usize>| -> RawReply4 {
            let (plo, ptop, even_cols, odd_cols) =
                self.p_sure_basic(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                return RawReply4::WinPSure;
            }
            for d in 0..self.w {
                match st.cols[d as usize] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, r as u32))) {
                            return RawReply4::WinLow(d);
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        if four(self.t + 3, ptop | (1u128 << bit(self.t + 3, d, 3 + tt as u32))) {
                            return RawReply4::WinTop(d);
                        }
                    }
                    ColBand2::MidLoose => {
                        if four(self.h_lo, plo | (1u128 << bit(self.h_lo, d, self.k))) {
                            return RawReply4::WinMidLoose(d);
                        }
                    }
                    ColBand2::MidEven => {
                        if hit(1, (even_cols | (1u16 << d)) as u128) {
                            return RawReply4::WinMidEven(d);
                        }
                    }
                    ColBand2::MidOdd => {
                        if hit(1, (odd_cols | (1u16 << d)) as u128) {
                            return RawReply4::WinMidOdd(d);
                        }
                    }
                    _ => {}
                }
            }
            if !self.win && self.all_full(&st.cols) {
                return RawReply4::DrawEnd;
            }
            let mut all_loose = st.loose;
            for c in 0..self.w {
                if st.cols[c as usize] == ColBand2::MidLoose {
                    all_loose |= 1u16 << c;
                }
            }
            let mut proved: Vec<RawReply4> = Vec::new();
            for &d in &self.center_order[..self.w as usize] {
                let di = d as usize;
                match st.cols[di] {
                    ColBand2::Low(r) if (r as u32) < self.k => {
                        let ml = st.mine_lo | (1u128 << bit(self.h_lo, d, r as u32));
                        let mut cols2 = st.cols;
                        cols2[di] = if (r as u32) + 1 < self.k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                        let k1 = BandKey2 {
                            mine_lo: ml, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: st.shifted, loose: all_loose, cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply4::PlayLow(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let mt = st.mine_top | (1u128 << bit(self.t + 3, d, 3 + tt as u32));
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::Top(tt + 1);
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: mt, opp_top: st.opp_top,
                            shifted: st.shifted, loose: all_loose, cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply4::PlayTop(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    ColBand2::MidLoose => {
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::MidOdd;
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: st.shifted, loose: all_loose & !(1u16 << d), cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply4::PlayMidLoose(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols_stay = st.cols;
                        cols_stay[di] = ColBand2::MidUsed;
                        let mut cols_exit = st.cols;
                        cols_exit[di] = ColBand2::Top(0);
                        let sh2 = st.shifted | (1u16 << d);
                        let k_stay = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: sh2, loose: all_loose, cols: cols_stay,
                        };
                        let k_exit = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: sh2, loose: all_loose, cols: cols_exit,
                        };
                        if is_and_proved(&k_stay) && is_and_proved(&k_exit) {
                            proved.push(RawReply4::PlayMidOdd(
                                d,
                                canon_key(self.w, self.h_lo, self.t, &k_stay),
                                canon_key(self.w, self.h_lo, self.t, &k_exit),
                            ));
                        }
                    }
                    ColBand2::MidEven => {
                        let mut cols2 = st.cols;
                        cols2[di] = ColBand2::MidEvenShifted;
                        let k1 = BandKey2 {
                            mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                            shifted: st.shifted | (1u16 << d), loose: all_loose, cols: cols2,
                        };
                        if is_and_proved(&k1) {
                            proved.push(RawReply4::PlayMidEven(d, canon_key(self.w, self.h_lo, self.t, &k1)));
                        }
                    }
                    _ => {}
                }
            }
            assert!(!proved.is_empty(), "BandV4 extraction: no proved reply for AfterOppKey");
            let score_k = |k: &BandKey2| -> u8 {
                if id_of.contains_key(k) { 0 } else if is_proved_leaf(k) { 1 } else { 3 }
            };
            let score = |r: &RawReply4| -> u8 {
                match r {
                    RawReply4::PlayLow(_, k) | RawReply4::PlayTop(_, k) | RawReply4::PlayMidLoose(_, k) => score_k(k) * 2,
                    RawReply4::PlayMidEven(_, k) => score_k(k) * 2 + 1,
                    RawReply4::PlayMidOdd(_, ks, ke) => (score_k(ks) + score_k(ke)) * 2,
                    _ => 0,
                }
            };
            let best_i = proved.iter().enumerate().min_by_key(|(_, r)| score(r)).unwrap().0;
            proved.swap_remove(best_i)
        };

        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..self.w as usize {
            cols[c] = ColBand2::Low(0);
        }
        let mut mine_lo = 0u128;
        if let Some(oc) = open_col {
            cols[oc as usize] = ColBand2::Low(1);
            mine_lo = 1u128 << bit(self.h_lo, oc, 0);
        }
        let root = BandKey2 { mine_lo, opp_lo: 0, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
        let root_c = canon_key(self.w, self.h_lo, self.t, &root);

        let mut id_of: HashMap<BandKey2, usize> = HashMap::new();
        let mut order: Vec<BandKey2> = Vec::new();
        let mut leaves: Vec<BandLeaf4Out> = Vec::new();
        let mut raw_replies: Vec<Vec<(u32, RawReply4)>> = Vec::new();
        let mut q: VecDeque<usize> = VecDeque::new();
        id_of.insert(root_c, 0);
        order.push(root);
        leaves.push(BandLeaf4Out::Branch);
        raw_replies.push(Vec::new());
        q.push_back(0);

        let enqueue = |nk: &BandKey2,
                       id_of: &mut HashMap<BandKey2, usize>,
                       order: &mut Vec<BandKey2>,
                       leaves: &mut Vec<BandLeaf4Out>,
                       raw_replies: &mut Vec<Vec<(u32, RawReply4)>>,
                       q: &mut VecDeque<usize>| {
            if !id_of.contains_key(nk) {
                let nid = order.len();
                id_of.insert(nk.clone(), nid);
                order.push(nk.clone());
                leaves.push(BandLeaf4Out::Branch);
                raw_replies.push(Vec::new());
                q.push_back(nid);
            }
        };

        while let Some(idx) = q.pop_front() {
            let ck = order[idx].clone();
            let (plo, ptop, _, _) =
                self.p_sure_basic(ck.mine_lo, ck.opp_lo, ck.mine_top, ck.shifted, ck.loose, &ck.cols);
            if four(self.h_lo, plo) || four(self.t + 3, ptop) {
                leaves[idx] = BandLeaf4Out::PSureWin;
                continue;
            }
            if !self.win && self.all_full(&ck.cols) {
                leaves[idx] = BandLeaf4Out::Branch;
                continue;
            }
            if !self.win && self.fast_top_claim_even_nu(&ck) {
                leaves[idx] = BandLeaf4Out::BaseInverse(Vec::new());
                continue;
            }
            if !self.win {
                if let Some(mate) = self.fast_band_base_inverse_mate(&ck) {
                    let mut pairs = Vec::new();
                    for a in 0..self.w {
                        let b = mate[a as usize] as u32;
                        if b < self.w && a < b {
                            pairs.push((a, b));
                        }
                    }
                    leaves[idx] = BandLeaf4Out::BaseInverse(pairs);
                    continue;
                }
            }
            if !self.win && self.fast_top_quiet_all_nu(&ck) {
                leaves[idx] = BandLeaf4Out::TopQuietAll;
                continue;
            }
            if let Some(cs) =
                band_claim_odd_plan(self.w, self.h_lo, self.k, self.t, &ck, self.win, None)
            {
                leaves[idx] = BandLeaf4Out::ClaimOdd(cs as u32);
                continue;
            }
            if let Some((pairs, stops, ae_lines)) =
                band_aftereven_export_witness(self.w, self.h_lo, self.k, self.t, &ck, self.win)
            {
                leaves[idx] = BandLeaf4Out::Aftereven { pairs, stops, ae_lines };
                continue;
            }

            let mut reps: Vec<(u32, RawReply4)> = Vec::new();
            for c in 0..self.w {
                let ci = c as usize;
                match ck.cols[ci] {
                    ColBand2::Top(tt) if (tt as u32) < self.t => {
                        let ot = ck.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(tt + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ot,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let r = pick_raw(&st, &id_of);
                        match &r {
                            RawReply4::PlayLow(_, k) | RawReply4::PlayTop(_, k) | RawReply4::PlayMidLoose(_, k) | RawReply4::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply4::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, r));
                    }
                    ColBand2::Top(_) => {}
                    ColBand2::Low(r) if (r as u32) + 1 < self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Low(r + 1);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply4::PlayLow(_, k) | RawReply4::PlayTop(_, k) | RawReply4::PlayMidLoose(_, k) | RawReply4::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply4::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(r) if (r as u32) + 1 == self.k => {
                        let ol = ck.opp_lo | (1u128 << bit(self.h_lo, c, r as u32));
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidLoose;
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ol, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply4::PlayLow(_, k) | RawReply4::PlayTop(_, k) | RawReply4::PlayMidLoose(_, k) | RawReply4::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply4::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::MidLoose => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::MidUsed;
                        let nk = canon_key(self.w, self.h_lo, self.t, &BandKey2 {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        });
                        enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                        reps.push((c, RawReply4::MidLooseStep(nk)));
                    }
                    ColBand2::MidEven | ColBand2::MidUsed => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let nk = canon_key(self.w, self.h_lo, self.t, &BandKey2 {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        });
                        enqueue(&nk, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                        reps.push((c, RawReply4::MidEvenStep(nk)));
                    }
                    ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                        let mut cols1 = ck.cols;
                        cols1[ci] = ColBand2::Top(0);
                        let st = AfterOppKey {
                            mine_lo: ck.mine_lo, opp_lo: ck.opp_lo, mine_top: ck.mine_top, opp_top: ck.opp_top,
                            shifted: ck.shifted, loose: ck.loose, cols: cols1,
                        };
                        let rep = pick_raw(&st, &id_of);
                        match &rep {
                            RawReply4::PlayLow(_, k) | RawReply4::PlayTop(_, k) | RawReply4::PlayMidLoose(_, k) | RawReply4::PlayMidEven(_, k) => {
                                enqueue(k, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            RawReply4::PlayMidOdd(_, ks, ke) => {
                                enqueue(ks, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                                enqueue(ke, &mut id_of, &mut order, &mut leaves, &mut raw_replies, &mut q);
                            }
                            _ => {}
                        }
                        reps.push((c, rep));
                    }
                    ColBand2::Low(_) => unreachable!(),
                }
            }
            raw_replies[idx] = reps;
        }

        let mut out = Vec::with_capacity(order.len());
        for (idx, k) in order.into_iter().enumerate() {
            let replies = raw_replies[idx]
                .iter()
                .map(|(c, rr)| {
                    let r = match rr {
                        RawReply4::WinLow(d) => BandReply2Out::WinLow(*d),
                        RawReply4::WinTop(d) => BandReply2Out::WinTop(*d),
                        RawReply4::WinMidLoose(d) => BandReply2Out::WinMidLoose(*d),
                        RawReply4::WinMidEven(d) => BandReply2Out::WinMidEven(*d),
                        RawReply4::WinMidOdd(d) => BandReply2Out::WinMidOdd(*d),
                        RawReply4::WinPSure => BandReply2Out::WinPSure,
                        RawReply4::PlayLow(d, nk) => BandReply2Out::PlayLow(*d, id_of[nk]),
                        RawReply4::PlayTop(d, nk) => BandReply2Out::PlayTop(*d, id_of[nk]),
                        RawReply4::PlayMidLoose(d, nk) => BandReply2Out::PlayMidLoose(*d, id_of[nk]),
                        RawReply4::PlayMidEven(d, nk) => BandReply2Out::PlayMidEven(*d, id_of[nk]),
                        RawReply4::PlayMidOdd(d, ks, ke) => BandReply2Out::PlayMidOdd(*d, id_of[ks], id_of[ke]),
                        RawReply4::MidLooseStep(nk) => BandReply2Out::MidLooseStep(id_of[nk]),
                        RawReply4::MidEvenStep(nk) => BandReply2Out::MidEvenStep(id_of[nk]),
                        RawReply4::DrawEnd => BandReply2Out::DrawEnd,
                    };
                    (*c, r)
                })
                .collect();
            out.push(BandState4Out {
                mine_lo: k.mine_lo,
                opp_lo: k.opp_lo,
                mine_top: k.mine_top,
                opp_top: k.opp_top,
                shifted: k.shifted,
                loose: k.loose,
                cols: k.cols[..self.w as usize].to_vec(),
                leaf: leaves[idx].clone(),
                replies,
            });
        }
        out
    }
}

/// Bit-for-bit Rust mirror of `LeanC4PL/BandV4.lean`'s `checkBandFirst4` / `checkBandSecond4`.
pub fn verify_lean_v4_table(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    tbl: &[BandState4Out],
) -> Result<(), String> {
    let h_lo = k + 4;
    let h_top = t + 3;
    if tbl.is_empty() {
        return Err("empty BandV4 table".into());
    }
    {
        let st0 = &tbl[0];
        let mut exp_cols = vec![ColBand2::Low(0); w as usize];
        let exp_ml = if let Some(oc) = open_col {
            if oc >= w { return Err(format!("open_col {} >= w {}", oc, w)); }
            exp_cols[oc as usize] = ColBand2::Low(1);
            1u128 << bit(h_lo, oc, 0)
        } else { 0u128 };
        if st0.mine_lo != exp_ml || st0.opp_lo != 0 || st0.mine_top != 0 || st0.opp_top != 0
            || st0.shifted != 0 || st0.loose != 0 || st0.cols != exp_cols
        {
            return Err("root state 0 does not match initial board".into());
        }
    }
    let mirror_col_mask = |mask: u16| -> u16 {
        let mut acc = 0u16;
        for c in 0..w {
            if ((mask >> c) & 1) != 0 { acc |= 1u16 << (w - 1 - c); }
        }
        acc
    };
    let check_match = |j: usize, mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128,
                       shifted: u16, loose: u16, cols: &[ColBand2]| -> bool {
        let Some(st) = tbl.get(j) else { return false; };
        if st.mine_lo == mine_lo && st.opp_lo == opp_lo && st.mine_top == mine_top && st.opp_top == opp_top
            && st.shifted == shifted && st.loose == loose && st.cols.as_slice() == cols
        {
            return true;
        }
        let rev_cols: Vec<ColBand2> = cols.iter().rev().copied().collect();
        st.mine_lo == mirror_bits(w, h_lo, mine_lo)
            && st.opp_lo == mirror_bits(w, h_lo, opp_lo)
            && st.mine_top == mirror_bits(w, h_top, mine_top)
            && st.opp_top == mirror_bits(w, h_top, opp_top)
            && st.shifted == mirror_col_mask(shifted)
            && st.loose == mirror_col_mask(loose)
            && st.cols == rev_cols
    };
    let p_sure_v4 = |mine_lo: u128, opp_lo: u128, mine_top: u128, shifted: u16, loose: u16, cols: &[ColBand2]|
        -> (u128, u128, u16, u16)
    {
        let mut key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top: 0, shifted, loose, cols: [ColBand2::Top(0); MAX_BAND_W] };
        key.cols[..w as usize].copy_from_slice(&cols[..w as usize]);
        p_sure_basic_raw(w, h_lo, k, t, &key)
    };
    let check_reply_after = |mine_lo: u128, opp_lo: u128, mine_top: u128, opp_top: u128,
                             shifted: u16, loose: u16, cols: &[ColBand2], rep: BandReply2Out| -> bool {
        let mut all_loose = loose;
        for c in 0..w {
            if cols[c as usize] == ColBand2::MidLoose { all_loose |= 1u16 << c; }
        }
        let (plo, ptop, ev, od) = p_sure_v4(mine_lo, opp_lo, mine_top, shifted, loose, cols);
        match rep {
            BandReply2Out::WinPSure => four(h_lo, plo) || four(h_top, ptop),
            BandReply2Out::WinLow(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::Low(r)) if (r as u32) < k && four(h_lo, plo | (1u128 << bit(h_lo, d, r as u32)))),
            BandReply2Out::WinTop(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::Top(tt)) if (tt as u32) < t && four(h_top, ptop | (1u128 << bit(h_top, d, 3 + tt as u32)))),
            BandReply2Out::WinMidLoose(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::MidLoose) if four(h_lo, plo | (1u128 << bit(h_lo, d, k)))),
            BandReply2Out::WinMidEven(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::MidEven) if hit(1, (ev | (1u16 << d)) as u128)),
            BandReply2Out::WinMidOdd(d) => matches!(cols.get(d as usize).copied(), Some(ColBand2::MidOdd) if hit(1, (od | (1u16 << d)) as u128)),
            BandReply2Out::PlayLow(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::Low(r)) if (r as u32) < k => {
                    let ml = mine_lo | (1u128 << bit(h_lo, d, r as u32));
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = if (r as u32) + 1 < k { ColBand2::Low(r + 1) } else { ColBand2::MidEven };
                    check_match(j, ml, opp_lo, mine_top, opp_top, shifted, all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayTop(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::Top(tt)) if (tt as u32) < t => {
                    let mt = mine_top | (1u128 << bit(h_top, d, 3 + tt as u32));
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::Top(tt + 1);
                    check_match(j, mine_lo, opp_lo, mt, opp_top, shifted, all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidLoose(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidLoose) => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::MidOdd;
                    check_match(j, mine_lo, opp_lo, mine_top, opp_top, shifted, all_loose & !(1u16 << d), &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidEven(d, j) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidEven) => {
                    let mut c2 = cols.to_vec();
                    c2[d as usize] = ColBand2::MidEvenShifted;
                    check_match(j, mine_lo, opp_lo, mine_top, opp_top, shifted | (1u16 << d), all_loose, &c2)
                }
                _ => false,
            },
            BandReply2Out::PlayMidOdd(d, js, je) => match cols.get(d as usize).copied() {
                Some(ColBand2::MidOdd | ColBand2::MidEvenShifted) => {
                    let sh2 = shifted | (1u16 << d);
                    let mut cs = cols.to_vec(); cs[d as usize] = ColBand2::MidUsed;
                    let mut ce = cols.to_vec(); ce[d as usize] = ColBand2::Top(0);
                    check_match(js, mine_lo, opp_lo, mine_top, opp_top, sh2, all_loose, &cs)
                        && check_match(je, mine_lo, opp_lo, mine_top, opp_top, sh2, all_loose, &ce)
                }
                _ => false,
            },
            BandReply2Out::DrawEnd => !win && cols.iter().all(|&cb| cb == ColBand2::Top(t as u8)),
            _ => false,
        }
    };
    let col_range_bits = |h: u32, c: u32, start: u32, hi: u32| -> u128 {
        let mut m = 0u128;
        for rr in start..hi { m |= 1u128 << bit(h, c, rr); }
        m
    };
    let verify_aftereven = |idx: usize, st: &BandState4Out, pairs: &[(u32, u32)], stops: &[(u32, u32)], ae_lines: &[(u32, u32)]| -> Result<(), String> {
        if (t & 1) != 0 { return Err(format!("state {}: aftereven odd T={}", idx, t)); }
        let is_odd = |c: u32, cb: ColBand2| match cb {
            ColBand2::Low(r) => (r as u32) < k && ((k - r as u32) & 1) == 1,
            ColBand2::MidOdd | ColBand2::MidEvenShifted => ((st.loose >> c) & 1) == 0,
            ColBand2::Top(tt) => (tt as u32) < t && ((t - tt as u32) & 1) == 1,
            _ => false,
        };
        let is_even = |cb: ColBand2| match cb {
            ColBand2::Low(r) => (r as u32) < k && ((k - r as u32) & 1) == 0,
            ColBand2::MidLoose | ColBand2::MidEven | ColBand2::MidUsed => true,
            ColBand2::Top(tt) => (tt as u32) <= t && ((t - tt as u32) & 1) == 0,
            _ => false,
        };
        let mut pmask = 0u16;
        for &(a, b) in pairs {
            if a >= w || b >= w || a == b || ((pmask >> a) & 1) != 0 || ((pmask >> b) & 1) != 0
                || !is_odd(a, st.cols[a as usize]) || !is_odd(b, st.cols[b as usize])
            {
                return Err(format!("state {}: aftereven bad pair ({},{})", idx, a, b));
            }
            pmask |= (1u16 << a) | (1u16 << b);
        }
        let (p_sure_lo, p_sure_top, p_even_cols, p_odd_cols) =
            p_sure_v4(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
        let mut smask = 0u16;
        for &(c, sr) in stops {
            if c >= w || ((smask >> c) & 1) != 0 || sr >= k {
                return Err(format!("state {}: aftereven bad stop ({},{})", idx, c, sr));
            }
            let ColBand2::Low(r) = st.cols[c as usize] else {
                return Err(format!("state {}: aftereven stop on non-Low col {}", idx, c));
            };
            let ru = r as u32;
            let par_ok = if ((pmask >> c) & 1) != 0 {
                ((k - ru) & 1) == 1 && ru + 1 < sr && ((sr - ru) & 1) == 0
            } else {
                ru < sr && ((sr - ru) & 1) == 1
            };
            if !par_ok || !four(h_lo, p_sure_lo | (1u128 << bit(h_lo, c, sr))) {
                return Err(format!("state {}: aftereven invalid stop ({},{}) ru={}", idx, c, sr, ru));
            }
            smask |= 1u16 << c;
        }
        for c in 0..w {
            if ((pmask >> c) & 1) == 0 && ((smask >> c) & 1) == 0 && !is_even(st.cols[c as usize]) {
                return Err(format!("state {}: aftereven unpaired unstopped odd col {}", idx, c));
            }
        }
        let lookup_stop = |c: u32| stops.iter().find(|&&(cc, _)| cc == c).map(|&(_, sr)| sr);
        let mut def_ce_lo = 0u128;
        let mut opp_lo_fill = 0u128;
        let mut opp_top_fill = 0u128;
        let mut sh_fill = 0u16;
        let mut lo_fill = 0u16;
        let mut plo_add = 0u128;
        let mut ptop_add = 0u128;
        let mut od_add = 0u16;
        for c in 0..w {
            let cb = st.cols[c as usize];
            if matches!(cb, ColBand2::MidOdd | ColBand2::MidEvenShifted) { sh_fill |= 1u16 << c; }
            if matches!(cb, ColBand2::MidLoose) || matches!(cb, ColBand2::Low(r) if (r as u32) + 1 == k) { lo_fill |= 1u16 << c; }
            if let ColBand2::Low(r) = cb {
                let ru = r as u32;
                if let Some(sr) = lookup_stop(c) {
                    if ((pmask >> c) & 1) != 0 {
                        opp_lo_fill |= 1u128 << bit(h_lo, c, ru);
                        let mut rr = ru + 1; while rr <= sr - 1 { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                        let mut rr = ru + 2; while rr <= sr { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    } else {
                        let mut rr = ru; while rr <= sr - 1 { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                        let mut rr = ru + 1; while rr <= sr { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    }
                } else if ((k - ru) & 1) == 0 {
                    let mut rr = ru; while rr < k { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    let mut rr = ru + 1; while rr < k { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                } else {
                    opp_lo_fill |= 1u128 << bit(h_lo, c, ru);
                    if ru + 1 < k {
                        let mut rr = ru + 1; while rr < k { opp_lo_fill |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                        let mut rr = ru + 2; while rr < k { def_ce_lo |= 1u128 << bit(h_lo, c, rr); rr += 2; }
                    }
                }
            }
            if ((smask >> c) & 1) == 0 {
                match cb {
                    ColBand2::Top(tt) => {
                        let ttu = tt as u32;
                        if ((t - ttu) & 1) == 0 {
                            let mut tr = ttu; while tr < t { opp_top_fill |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                        } else {
                            opp_top_fill |= 1u128 << bit(h_top, c, 3 + ttu);
                            let mut tr = ttu + 1; while tr < t { opp_top_fill |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                        }
                    }
                    _ => {
                        let mut tr = 0u32; while tr < t { opp_top_fill |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                    }
                }
            }
            match cb {
                ColBand2::Low(_) | ColBand2::MidLoose => {
                    plo_add |= (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                    ptop_add |= (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                    od_add |= 1u16 << c;
                }
                ColBand2::MidEven => {
                    if ((st.mine_lo >> bit(h_lo, c, k - 1)) & 1) != 0 && ((st.shifted >> c) & 1) == 0 {
                        plo_add |= (1u128 << bit(h_lo, c, k + 1)) | (1u128 << bit(h_lo, c, k + 3));
                        ptop_add |= (1u128 << bit(h_top, c, 0)) | (1u128 << bit(h_top, c, 2));
                        od_add |= 1u16 << c;
                    } else {
                        ptop_add |= 1u128 << bit(h_top, c, 2);
                    }
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
                ColBand2::MidUsed => {
                    ptop_add |= 1u128 << bit(h_top, c, 2);
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
                ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                    let mut tr = 1u32; while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
                ColBand2::Top(tt) => {
                    let ttu = tt as u32;
                    let mut tr = if ((t - ttu) & 1) == 0 { ttu + 1 } else { ttu + 2 };
                    while tr < t { ptop_add |= 1u128 << bit(h_top, c, 3 + tr); tr += 2; }
                }
            }
        }
        let mine_lo_all = st.mine_lo | def_ce_lo;
        let opp_lo_all = st.opp_lo | opp_lo_fill;
        let opp_top_all = st.opp_top | opp_top_fill;
        let shifted_all = st.shifted | sh_fill;
        let loose_all = (st.loose | lo_fill) & !smask;
        let ours = p_sure_lo | def_ce_lo;
        if win && smask == 0 {
            let plo_win = ours | plo_add;
            let ptop_win = p_sure_top | ptop_add;
            let od_win = p_odd_cols | od_add;
            if !(four(h_lo, plo_win) || four(h_top, ptop_win) || hit(1, p_even_cols as u128) || hit(1, od_win as u128)) {
                return Err(format!("state {}: aftereven win=true smask=0 base_win failed", idx));
            }
        }
        let odd_lo_bit = |c: u32| match st.cols[c as usize] {
            ColBand2::Low(r) if (r as u32) < k && ((k - r as u32) & 1) == 1 => Some(bit(h_lo, c, r as u32)),
            _ => None,
        };
        let odd_top_bit = |c: u32| match st.cols[c as usize] {
            ColBand2::MidOdd | ColBand2::MidEvenShifted => Some(bit(h_top, c, 2)),
            ColBand2::Top(tt) if (tt as u32) < t && ((t - tt as u32) & 1) == 1 => Some(bit(h_top, c, 3 + tt as u32)),
            _ => None,
        };
        let ae_killed = |d: u32, is_top: bool| -> u128 {
            let mut acc = 0u128;
            for &(sb, dl) in ae_lines {
                if !((dl == 1 || dl == k + 4 || dl == k + 5 || dl == k + 6) && ((lines_in(dl, ours) >> sb) & 1) != 0) {
                    continue;
                }
                let mut cur: Option<u128> = None;
                for j in 0..4u32 {
                    let bi = sb + j * dl;
                    if ((def_ce_lo >> bi) & 1) != 0 {
                        let c = bi / (h_lo + 1);
                        let r = bi % (h_lo + 1);
                        let here = if is_top {
                            lines_at(d, col_range_bits(h_top, c, 0, h_top))
                        } else {
                            lines_at(d, col_range_bits(h_lo, c, r + 1, h_lo))
                        };
                        cur = Some(match cur { None => here, Some(m) => m & here });
                    }
                }
                if let Some(m) = cur { acc |= m; }
            }
            acc
        };
        let stopped_k1 = col_row_k1_lo(w, h_lo, k, smask);
        let rm = row_mask_lo(w, h_lo, k) & !stopped_k1;
        let mp = mine_lo_all & rm;
        let mq = opp_lo_all & rm;
        let sh_lo = col_row_k1_lo(w, h_lo, k, shifted_all);
        let lo_lo = col_row_k1_lo(w, h_lo, k, loose_all);
        let ms = mp & sh_lo;
        let ml = mq & lo_lo;
        let mq_nl = mq ^ ml;
        let mq_sh = mq_nl & sh_lo;
        let loose_k = ml << 1;
        let highs = (mp << 1) | (mp << 3) | (ms << 2) | (ms << 4) | loose_k | (ml << 3) | (mq_nl << 2) | (mq_nl << 4) | (mq_sh << 3);
        let v_lo = (opp_lo_all & ((opp_lo_all << 1) | rows_mask(h_lo, 1, w))) | loose_k;
        let n_lo = opp_lo_all | highs;
        if hit(1, opp_lo_all | loose_k) {
            return Err(format!("state {}: aftereven quietLo3 vertical hit", idx));
        }
        for &d in &[h_lo + 1, h_lo + 2, h_lo] {
            let lines = lines_in(d, n_lo) & lines_at(d, v_lo);
            let mut killed = ae_killed(d, false);
            for &(a, b) in pairs {
                if let (Some(ba), Some(bb)) = (odd_lo_bit(a), odd_lo_bit(b)) {
                    killed |= lines_at(d, 1u128 << ba) & lines_at(d, 1u128 << bb);
                }
            }
            if (lines & killed) != lines {
                return Err(format!("state {}: aftereven quietLo3Killed d={} failed", idx, d));
            }
        }
        if opp_top_all != 0 {
            let fp = project_row_k1(w, h_lo, k, t, mine_lo_all & !stopped_k1);
            let fq = project_row_k1(w, h_lo, k, t, opp_lo_all & !stopped_k1);
            let sh_top = project_shifted_top(w, t, shifted_all);
            let lo_top = project_shifted_top(w, t, loose_all);
            let fs = fp & sh_top;
            let fl = fq & lo_top;
            let fq_nl = fq ^ fl;
            let fq_sh = fq_nl & sh_top;
            let f_odd_top = fq_nl | fs;
            let f_mid_even_q = fp | fs | fl | fq_sh;
            let lows_top = (f_mid_even_q << 1) | f_odd_top | (f_odd_top << 2);
            let v_top = opp_top_all & ((opp_top_all << 1) | (f_odd_top << 3));
            let n_top = opp_top_all | lows_top;
            if hit(1, opp_top_all | (f_odd_top << 2)) {
                return Err(format!("state {}: aftereven quietTop3 vertical hit", idx));
            }
            for &d in &[h_top + 1, h_top + 2, h_top] {
                let lines = lines_in(d, n_top) & lines_at(d, v_top);
                let mut killed = ae_killed(d, true);
                for &(a, b) in pairs {
                    if let (Some(ba), Some(bb)) = (odd_top_bit(a), odd_top_bit(b)) {
                        killed |= lines_at(d, 1u128 << ba) & lines_at(d, 1u128 << bb);
                    }
                }
                if (lines & killed) != lines {
                    return Err(format!("state {}: aftereven quietTop3Killed d={} failed", idx, d));
                }
            }
        }
        Ok(())
    };

    for (idx, st) in tbl.iter().enumerate() {
        if st.cols.len() != w as usize {
            return Err(format!("state {}: cols.len {} != w {}", idx, st.cols.len(), w));
        }
        if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, st.opp_lo, st.shifted, st.loose) {
            return Err(format!("state {}: quietLo2 failed", idx));
        }
        if !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, st.opp_lo, st.opp_top, st.shifted, st.loose) {
            return Err(format!("state {}: quietTop2 failed", idx));
        }
        match &st.leaf {
            BandLeaf4Out::PSureWin => {
                let (plo, ptop, _, _) = p_sure_v4(st.mine_lo, st.opp_lo, st.mine_top, st.shifted, st.loose, &st.cols);
                if !(four(h_lo, plo) || four(h_top, ptop)) {
                    return Err(format!("state {}: pSureWin failed", idx));
                }
            }
            BandLeaf4Out::TopQuietAll => {
                if win { return Err(format!("state {}: topQuietAll not allowed for win=true", idx)); }
                let mut top_fill = 0u128;
                for c in 0..w {
                    match st.cols[c as usize] {
                        ColBand2::MidEven | ColBand2::MidEvenShifted | ColBand2::MidOdd | ColBand2::MidUsed => {
                            for r in 0..t { top_fill |= 1u128 << bit(h_top, c, 3 + r); }
                        }
                        ColBand2::Top(tt) if (tt as u32) <= t => {
                            for r in (tt as u32)..t { top_fill |= 1u128 << bit(h_top, c, 3 + r); }
                        }
                        _ => return Err(format!("state {}: topQuietAll bad col {}", idx, c)),
                    }
                }
                let shifted_all = (1u16 << w) - 1;
                if !quiet_lo2(w, h_lo, k, st.mine_lo, st.opp_lo, shifted_all, st.loose)
                    || !quiet_top2(w, h_lo, k, t, st.mine_lo, st.opp_lo, st.opp_top | top_fill, shifted_all)
                {
                    return Err(format!("state {}: topQuietAll quiet check failed", idx));
                }
            }
            BandLeaf4Out::BaseInverse(pairs) => {
                if win { return Err(format!("state {}: baseInverse not allowed for win=true", idx)); }
                verify_aftereven(idx, st, pairs, &[], &[])?;
            }
            BandLeaf4Out::Aftereven { pairs, stops, ae_lines } => {
                verify_aftereven(idx, st, pairs, stops, ae_lines)?;
            }
            BandLeaf4Out::ClaimOdd(cs) => {
                if *cs >= w {
                    return Err(format!("state {}: claimOdd cs {} >= w {}", idx, cs, w));
                }
                let mut key = BandKey2 {
                    mine_lo: st.mine_lo, opp_lo: st.opp_lo, mine_top: st.mine_top, opp_top: st.opp_top,
                    shifted: st.shifted, loose: st.loose, cols: [ColBand2::Top(0); MAX_BAND_W],
                };
                key.cols[..w as usize].copy_from_slice(&st.cols[..w as usize]);
                if band_claim_odd_plan(w, h_lo, k, t, &key, win, None) != Some(*cs as u8) {
                    return Err(format!("state {}: claimOdd({}) verification failed", idx, cs));
                }
            }
            BandLeaf4Out::Branch => {
                if win && !st.cols.iter().any(|&cb| cb != ColBand2::Top(t as u8)) {
                    return Err(format!("state {}: win=true with no playable col", idx));
                }
                for c in 0..w {
                    let lookup = || st.replies.iter().find(|&&(cc, _)| cc == c).map(|&(_, r)| r);
                    match st.cols[c as usize] {
                        ColBand2::Top(tt) if (tt as u32) < t => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing reply", idx, c))?;
                            let ot = st.opp_top | (1u128 << bit(h_top, c, 3 + tt as u32));
                            if !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, st.opp_lo, ot, st.shifted, st.loose) {
                                return Err(format!("state {} col {}: Top quietTop2 failed", idx, c));
                            }
                            let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Top(tt + 1);
                            if !check_reply_after(st.mine_lo, st.opp_lo, st.mine_top, ot, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: Top reply {:?} failed", idx, c, rep));
                            }
                        }
                        ColBand2::Top(tt) => if (tt as u32) != t { return Err(format!("state {} col {}: Top({}) > T={}", idx, c, tt, t)); },
                        ColBand2::Low(r) if (r as u32) + 1 < k => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing Low reply", idx, c))?;
                            let ol = st.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                            if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, ol, st.shifted, st.loose)
                                || !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, ol, st.opp_top, st.shifted, st.loose)
                            {
                                return Err(format!("state {} col {}: Low quiet failed", idx, c));
                            }
                            let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Low(r + 1);
                            if !check_reply_after(st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: Low reply {:?} failed", idx, c, rep));
                            }
                        }
                        ColBand2::Low(r) if (r as u32) + 1 == k => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing Low(K-1) reply", idx, c))?;
                            let ol = st.opp_lo | (1u128 << bit(h_lo, c, r as u32));
                            if !quiet_lo2_exact(w, h_lo, k, st.mine_lo, ol, st.shifted, st.loose)
                                || !quiet_top2_exact(w, h_lo, k, t, st.mine_lo, ol, st.opp_top, st.shifted, st.loose)
                            {
                                return Err(format!("state {} col {}: Low(K-1) quiet failed", idx, c));
                            }
                            match rep {
                                BandReply2Out::EnterMidOdd(j) => {
                                    let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::MidOdd;
                                    if !check_match(j, st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                        return Err(format!("state {} col {}: EnterMidOdd({}) mismatch", idx, c, j));
                                    }
                                }
                                other => {
                                    let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::MidLoose;
                                    if !check_reply_after(st.mine_lo, ol, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, other) {
                                        return Err(format!("state {} col {}: Low(K-1) reply {:?} failed", idx, c, other));
                                    }
                                }
                            }
                        }
                        ColBand2::Low(r) => return Err(format!("state {} col {}: Low({}) >= K={}", idx, c, r, k)),
                        ColBand2::MidLoose => match lookup() {
                            Some(BandReply2Out::MidLooseStep(j)) => {
                                let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::MidUsed;
                                if !check_match(j, st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                    return Err(format!("state {} col {}: MidLooseStep({}) mismatch", idx, c, j));
                                }
                            }
                            other => return Err(format!("state {} col {}: MidLoose bad reply {:?}", idx, c, other)),
                        },
                        ColBand2::MidEven | ColBand2::MidUsed => match lookup() {
                            Some(BandReply2Out::MidEvenStep(j)) => {
                                let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Top(0);
                                if !check_match(j, st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1) {
                                    return Err(format!("state {} col {}: MidEvenStep({}) mismatch", idx, c, j));
                                }
                            }
                            other => return Err(format!("state {} col {}: MidEven/Used bad reply {:?}", idx, c, other)),
                        },
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                            let rep = lookup().ok_or_else(|| format!("state {} col {}: missing MidOdd reply", idx, c))?;
                            let mut c1 = st.cols.clone(); c1[c as usize] = ColBand2::Top(0);
                            if !check_reply_after(st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose, &c1, rep) {
                                return Err(format!("state {} col {}: MidOdd reply {:?} failed", idx, c, rep));
                            }
                        }
                    }
                }
            }
        }
    }
    Ok(())
}

/// Emit a sharded parallel Lean 4 `BandV4` proof (`Def0..S-1.lean`, `Tree.lean`, `Chk0..S-1.lean`, `<Stem>Cert.lean`).
pub fn emit_band_v4_sharded(
    exports_dir: &std::path::Path,
    stem: &str,
    thm_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    shard_bits: u32,
    max_sub_d: u32,
    tbl: &[BandState4Out],
) {
    use std::fmt::Write as _;
    let fmt_col = |cb: ColBand2| match cb {
        ColBand2::Low(r) => format!(".low {}", r),
        ColBand2::MidLoose => ".midLoose".to_string(),
        ColBand2::MidEven => ".midEven".to_string(),
        ColBand2::MidEvenShifted => ".midEvenShifted".to_string(),
        ColBand2::MidOdd => ".midOdd".to_string(),
        ColBand2::MidUsed => ".midUsed".to_string(),
        ColBand2::Top(tt) => format!(".top {}", tt),
    };
    let fmt_rep = |r: BandReply2Out| match r {
        BandReply2Out::WinLow(d) => format!(".winLow {}", d),
        BandReply2Out::WinTop(d) => format!(".winTop {}", d),
        BandReply2Out::WinMidLoose(d) => format!(".winMidLoose {}", d),
        BandReply2Out::WinMidEven(d) => format!(".winMidEven {}", d),
        BandReply2Out::WinMidOdd(d) => format!(".winMidOdd {}", d),
        BandReply2Out::WinPSure => ".winPSure".to_string(),
        BandReply2Out::PlayLow(d, j) => format!(".playLow {} {}", d, j),
        BandReply2Out::PlayTop(d, j) => format!(".playTop {} {}", d, j),
        BandReply2Out::PlayMidLoose(d, j) => format!(".playMidLoose {} {}", d, j),
        BandReply2Out::PlayMidEven(d, j) => format!(".playMidEven {} {}", d, j),
        BandReply2Out::PlayMidOdd(d, js, je) => format!(".playMidOdd {} {} {}", d, js, je),
        BandReply2Out::EnterMidOdd(j) => format!(".enterMidOdd {}", j),
        BandReply2Out::MidLooseStep(j) => format!(".midLooseStep {}", j),
        BandReply2Out::MidEvenStep(j) => format!(".midEvenStep {}", j),
        BandReply2Out::DrawEnd => ".drawEnd".to_string(),
    };
    let fmt_pairs = |xs: &[(u32, u32)]| -> String {
        let ps: Vec<String> = xs.iter().map(|&(a, b)| format!("({}, {})", a, b)).collect();
        format!("[{}]", ps.join(", "))
    };
    let fmt_leaf = |lf: &BandLeaf4Out| match lf {
        BandLeaf4Out::Branch => ".branch".to_string(),
        BandLeaf4Out::PSureWin => ".pSureWin".to_string(),
        BandLeaf4Out::TopQuietAll => ".topQuietAll".to_string(),
        BandLeaf4Out::BaseInverse(pairs) => format!(".baseInverse {}", fmt_pairs(pairs)),
        BandLeaf4Out::Aftereven { pairs, stops, ae_lines } => {
            format!(".aftereven {} {} {}", fmt_pairs(pairs), fmt_pairs(stops), fmt_pairs(ae_lines))
        }
        BandLeaf4Out::ClaimOdd(cs) => format!(".claimOdd {}", cs),
    };
    let fmt_state = |st: &BandState4Out| {
        let cs: Vec<String> = st.cols.iter().map(|&c| fmt_col(c)).collect();
        let rs: Vec<String> = st.replies.iter().map(|&(c, r)| format!("({}, {})", c, fmt_rep(r))).collect();
        format!(
            "⟨{}, {}, {}, {}, {}, {}, #[{}], {}, [{}]⟩",
            st.mine_lo, st.opp_lo, st.mine_top, st.opp_top, st.shifted, st.loose,
            cs.join(", "), fmt_leaf(&st.leaf), rs.join(", ")
        )
    };
    fn emit_sub(tbl: &[BandState4Out], lo: usize, d: u32, fmt_state: &dyn Fn(&BandState4Out) -> String) -> String {
        if lo >= tbl.len() { return ".empty".to_string(); }
        if d == 0 { return format!("(.leaf {})", fmt_state(&tbl[lo])); }
        let mid = lo + (1usize << (d - 1));
        format!("(.node {} {})", emit_sub(tbl, lo, d - 1, fmt_state), emit_sub(tbl, mid, d - 1, fmt_state))
    }
    fn build_tree_expr(names: &[Option<String>], lo: usize, d: u32) -> String {
        if d == 0 { return names[lo].clone().unwrap_or_else(|| ".empty".to_string()); }
        let half = 1usize << (d - 1);
        let l = build_tree_expr(names, lo, d - 1);
        let r = build_tree_expr(names, lo + half, d - 1);
        if l == ".empty" && r == ".empty" { ".empty".to_string() } else { format!("(.node {} {})", l, r) }
    }
    fn build_chk_expr(names: &[Option<String>], lo: usize, d: u32) -> String {
        if d == 0 { return names[lo].clone().unwrap_or_else(|| "rfl".to_string()); }
        let half = 1usize << (d - 1);
        let l = build_chk_expr(names, lo, d - 1);
        let r = build_chk_expr(names, lo + half, d - 1);
        if l == "rfl" && r == "rfl" { "rfl".to_string() } else { format!("(checkBandTree4_node {} {})", l, r) }
    }

    let n = tbl.len();
    let mut depth: u32 = shard_bits;
    while (1usize << depth) < n.max(1) { depth += 1; }
    let num_shards = 1usize << shard_bits;
    let shard_d = depth - shard_bits;
    let sub_d = shard_d.min(max_sub_d);
    let chunks_per_shard_d = shard_d - sub_d;
    let chunks_per_shard = 1usize << chunks_per_shard_d;
    let chunk_stride = 1usize << sub_d;
    let shard_stride = 1usize << shard_d;
    let win_s = if win { "true" } else { "false" };

    let sub_dir = exports_dir.join(stem);
    std::fs::create_dir_all(&sub_dir).unwrap();

    for p in 0..num_shards {
        let shard_lo = p * shard_stride;
        let mut def_src = String::new();
        writeln!(def_src, "import LeanC4PL.BandV4\n").unwrap();
        writeln!(def_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(def_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.BandV4\n").unwrap();

        let mut chk_src = String::new();
        writeln!(chk_src, "import LeanC4PL.Exports.{}.Tree\n", stem).unwrap();
        writeln!(chk_src, "set_option maxRecDepth 200000\n").unwrap();
        writeln!(chk_src, "namespace LeanC4PL.Exports.{}", stem).unwrap();
        writeln!(chk_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.BandV4\n").unwrap();

        let mut def_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);
        let mut chk_names: Vec<Option<String>> = Vec::with_capacity(chunks_per_shard);
        for c in 0..chunks_per_shard {
            let lo = shard_lo + c * chunk_stride;
            if lo >= n {
                def_names.push(None);
                chk_names.push(None);
            } else {
                let sname = format!("p{}_s{}", p, c);
                let cname = format!("p{}_c{}", p, c);
                writeln!(def_src, "def {} : BandTree4 := {}", sname, emit_sub(tbl, lo, sub_d, &fmt_state)).unwrap();
                writeln!(
                    chk_src,
                    "private theorem {} : checkBandTree4 {} {} {} {} rootTable {} = true := Eq.refl true",
                    cname, w, k, t, win_s, sname
                ).unwrap();
                def_names.push(Some(sname));
                chk_names.push(Some(cname));
            }
        }
        let part_expr = build_tree_expr(&def_names, 0, chunks_per_shard_d);
        writeln!(def_src, "\ndef part_{} : BandTree4 := {}", p, part_expr).unwrap();
        writeln!(def_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Def{}.lean", p)), def_src).unwrap();

        let part_chk_expr = build_chk_expr(&chk_names, 0, chunks_per_shard_d);
        writeln!(
            chk_src,
            "\ntheorem chk_part_{} : checkBandTree4 {} {} {} {} rootTable part_{} = true :=\n  {}",
            p, w, k, t, win_s, p, part_chk_expr
        ).unwrap();
        writeln!(chk_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
        std::fs::write(sub_dir.join(format!("Chk{}.lean", p)), chk_src).unwrap();
    }

    let mut tree_src = String::new();
    for p in 0..num_shards { writeln!(tree_src, "import LeanC4PL.Exports.{}.Def{}", stem, p).unwrap(); }
    writeln!(tree_src, "\nnamespace LeanC4PL.Exports.{}", stem).unwrap();
    writeln!(tree_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.BandV4\n").unwrap();
    let part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("part_{}", p))).collect();
    writeln!(tree_src, "def rootTree : BandTree4 := {}", build_tree_expr(&part_names, 0, shard_bits)).unwrap();
    writeln!(tree_src, "def rootTable : BandTable4 := {{ depth := {}, tree := rootTree }}", depth).unwrap();
    writeln!(tree_src, "\nend LeanC4PL.Exports.{}", stem).unwrap();
    std::fs::write(sub_dir.join("Tree.lean"), tree_src).unwrap();

    let mut cert_src = String::new();
    writeln!(cert_src, "import LeanC4PL.BandV4Sound").unwrap();
    for p in 0..num_shards { writeln!(cert_src, "import LeanC4PL.Exports.{}.Chk{}", stem, p).unwrap(); }
    writeln!(cert_src, "\nnamespace LeanC4PL.Exports.{}Cert", stem).unwrap();
    writeln!(cert_src, "open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.BandV4 LeanC4PL.Exports.{}\n", stem).unwrap();
    let chk_part_names: Vec<Option<String>> = (0..num_shards).map(|p| Some(format!("chk_part_{}", p))).collect();
    writeln!(
        cert_src,
        "private theorem chk_root : checkBandTree4 {} {} {} {} rootTable rootTable.tree = true :=\n  {}",
        w, k, t, win_s, build_chk_expr(&chk_part_names, 0, shard_bits)
    ).unwrap();
    if let Some(oc) = open_col {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch4 rootTable 0 (2 ^ bit ({} + 4) {} 0) 0 0 0 0 0 ((initCols2 {}).set {} (.low 1) (by decide)) = true := by rfl\n",
            k, oc, w, oc
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("FirstWins {} ({} + 2 * m + {})", w, k, t), "band4_firstWins_all")
        } else {
            (format!("¬SecondWins {} ({} + 2 * m + {})", w, k, t), "band4_not_secondWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandFirst4 {} {} {} {} {} rootTable = true :=\n  checkBandFirst4_intro (by decide) chk_root chk_init\n",
            w, k, t, win_s, oc
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (c := {}) (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s, oc
        ).unwrap();
    } else {
        writeln!(
            cert_src,
            "private theorem chk_init : checkStateMatch4 rootTable 0 0 0 0 0 0 0 (initCols2 {}) = true := by rfl\n",
            w
        ).unwrap();
        let (prop_s, lemma_s) = if win {
            (format!("SecondWins {} ({} + 2 * m + {})", w, k, t), "band4_secondWins_all")
        } else {
            (format!("¬FirstWins {} ({} + 2 * m + {})", w, k, t), "band4_not_firstWins_all")
        };
        writeln!(
            cert_src,
            "theorem check_ok : checkBandSecond4 {} {} {} {} rootTable = true :=\n  checkBandSecond4_intro chk_root chk_init\n",
            w, k, t, win_s
        ).unwrap();
        writeln!(
            cert_src,
            "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (tbl := rootTable) (by decide) check_ok\n",
            thm_name, prop_s, lemma_s
        ).unwrap();
    }
    writeln!(cert_src, "end LeanC4PL.Exports.{}Cert", stem).unwrap();
    std::fs::write(exports_dir.join(format!("{}Cert.lean", stem)), cert_src).unwrap();
    println!(
        "Emitted sharded BandV4 proof {} ({} states, depth={}, {} shards, sub_d={}) -> {}/",
        thm_name, n, depth, num_shards, sub_d, sub_dir.display()
    );
}

fn summarize_and_emit_v4(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: Option<u32>,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
    tt_and: &SharedBandTT,
) {
    let h_lo = k + 4;
    let te = Instant::now();
    let extractor = BandDfpnSolver::new(w, k, t, win, true, true, 0)
        .with_bi(true)
        .with_aftereven(true)
        .with_claim_odd(true)
        .with_lean_v2_mode();
    let tbl = extractor.extract_lean_v4_table_with(open_col, |key| {
        if let Some(v) = extractor.eval_and_terminal(key) {
            v.1 == 0
        } else {
            let ck = canon_key(w, h_lo, t, key);
            tt_and.get(&ck).1 == 0
        }
    });
    verify_lean_v4_table(w, k, t, win, open_col, &tbl)
        .unwrap_or_else(|e| panic!("BandV4 Rust self-check failed for {}: {}", stem, e));
    let (mut n_ps, mut n_tqa, mut n_bi0, mut n_bip, mut n_ae, mut n_co, mut n_br) = (0usize, 0, 0, 0, 0, 0, 0);
    for st in &tbl {
        match &st.leaf {
            BandLeaf4Out::PSureWin => n_ps += 1,
            BandLeaf4Out::TopQuietAll => n_tqa += 1,
            BandLeaf4Out::BaseInverse(ps) if ps.is_empty() => n_bi0 += 1,
            BandLeaf4Out::BaseInverse(_) => n_bip += 1,
            BandLeaf4Out::Aftereven { .. } => n_ae += 1,
            BandLeaf4Out::ClaimOdd(_) => n_co += 1,
            BandLeaf4Out::Branch => n_br += 1,
        }
    }
    println!(
        "[VERIFIED IN RUST BandV4] {} (win={}, open={:?}): {} states (branch={} pSure={} tqa={} tce={} bi={} ae={} co={}) extracted+verified in {:.2}s!",
        stem, win, open_col, tbl.len(), n_br, n_ps, n_tqa, n_bi0, n_bip, n_ae, n_co, te.elapsed().as_secs_f64()
    );
    emit_band_v4_sharded(
        std::path::Path::new(exports_dir), stem, thm_name, w, k, t, win, open_col, shard_bits, 4, &tbl,
    );
}

/// Multi-threaded SharedBandTT First-player solver & `BandV4` (`+BandAftereven +BandClaimOdd`) exporter.
pub fn run_band_first_export_v4(
    w: u32,
    k: u32,
    t: u32,
    open_col: u32,
    max_total_nodes: u64,
    num_threads: usize,
    win: bool,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let threads = if num_threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else { num_threads };
    let h_lo = k + 4;
    let sym_center = (w & 1) == 1 && open_col == w / 2;
    let n_resp = if sym_center { ((w + 1) / 2) as usize } else { w as usize };
    println!(
        "=== {}-CORE BandV4 FIRST EXPORT: {}x({}+2m+{}) {} open={} +BandAftereven +BandClaimOdd (H_lo={}, budget={}M) ===",
        threads, w, k, t, if win { "FirstWins" } else { "~SecondWins" }, open_col, h_lo, max_total_nodes / 1_000_000
    );
    let t0 = Instant::now();
    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let disproved = AtomicBool::new(false);
    let finished = AtomicBool::new(false);
    let done_flags: Vec<AtomicBool> = (0..n_resp).map(|_| AtomicBool::new(false)).collect();
    let results: Vec<std::sync::Mutex<(u32, u32)>> = (0..n_resp).map(|_| std::sync::Mutex::new((1, 1))).collect();
    let mut ord: Vec<u32> = (0..w).collect();
    ord.sort_by_key(|&c| (2 * c).abs_diff(w - 1));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() { center_order[i] = c; }
    let make_resp_or = |opp_c: u32| -> AfterOppKey {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize { cols[c] = ColBand2::Low(0); }
        cols[open_col as usize] = ColBand2::Low(1);
        let mine_lo = 1u128 << bit(h_lo, open_col, 0);
        let opp_r = if opp_c == open_col { 1u32 } else { 0u32 };
        cols[opp_c as usize] = ColBand2::Low((opp_r + 1) as u8);
        AfterOppKey { mine_lo, opp_lo: 1u128 << bit(h_lo, opp_c, opp_r), mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols }
    };
    let eval_resp_live = |tt_ref: &SharedBandTT, nodes_ref: &AtomicU64, opp_c: u32| -> (u32, u32) {
        let probe = SharedBandWorker {
            w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
            use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: true, tid: 0, center_order,
            tt_and: tt_ref, tt_or: FxHashMap::default(), total_nodes: nodes_ref, abort: None, max_total_nodes, local_nodes: 0,
        };
        probe.eval_or_from_tt(&make_resp_or(opp_c))
    };
    std::thread::scope(|sc| {
        let (tt_mon, nodes_mon, fin_mon) = (&tt_and, &total_nodes, &finished);
        sc.spawn(move || {
            let mut next_tick = 30.0f64;
            while !fin_mon.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_millis(500));
                let el = t0.elapsed().as_secs_f64();
                if el >= next_tick && !fin_mon.load(Ordering::Relaxed) {
                    let tn = nodes_mon.load(Ordering::Relaxed);
                    let mut pndn = String::new();
                    for c in 0..n_resp {
                        let (p, d) = eval_resp_live(tt_mon, nodes_mon, c as u32);
                        pndn.push_str(&format!(" r{}:{}/{}", c, p, d));
                    }
                    println!("  [heartbeat t={:6.1}s] nodes={:.2}M ({:.0} n/s) | unique_and={} | RSS={:.0} MB |{}",
                        el, tn as f64 / 1e6, tn as f64 / el.max(1e-6), tt_mon.total_len(), read_rss_mb(), pndn);
                    next_tick += 30.0;
                }
            }
        });
        let mut resp_order: Vec<usize> = (0..n_resp).collect();
        resp_order.sort_by_key(|&c| ((c as u32).abs_diff(open_col), (2 * c as u32).abs_diff(w - 1)));
        std::thread::scope(|wsc| {
            for tid in 0..threads {
                let (tt_ref, nodes_ref, disp_ref, done_ref, res_ref, ro_ref) =
                    (&tt_and, &total_nodes, &disproved, &done_flags, &results, &resp_order);
                wsc.spawn(move || {
                    let mut worker = SharedBandWorker {
                        w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
                        use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: true, tid, center_order, tt_and: tt_ref,
                        tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                        total_nodes: nodes_ref, abort: Some(disp_ref), max_total_nodes, local_nodes: 0,
                    };
                    for pass in 0..n_resp {
                        let c_idx = ro_ref[(tid + pass) % n_resp];
                        if done_ref[c_idx].load(Ordering::Relaxed) || disp_ref.load(Ordering::Relaxed) { continue; }
                        let st0 = make_resp_or(c_idx as u32);
                        worker.mid_or(&st0, INF, INF);
                        let (pn, dn) = worker.eval_or_from_tt(&st0);
                        {
                            let mut g = res_ref[c_idx].lock().unwrap();
                            if pn == 0 || dn == 0 || (g.0 != 0 && g.1 != 0 && (dn > g.1 || pn < g.0)) { *g = (pn, dn); }
                        }
                        if pn == 0 || dn == 0 {
                            if !done_ref[c_idx].swap(true, Ordering::Relaxed) {
                                println!("  [t={:6.2}s | tid={}] opp reply col {}: {} (pn={}, dn={}, total_nodes={}, shared_and={}, RSS={:.0}MB)",
                                    t0.elapsed().as_secs_f64(), tid, c_idx, if pn == 0 { "PROVED!!" } else { "DISPROVED!" },
                                    pn, dn, nodes_ref.load(Ordering::Relaxed), tt_ref.total_len(), read_rss_mb());
                            }
                            if dn == 0 { disp_ref.store(true, Ordering::Relaxed); }
                        }
                    }
                    let rem = worker.local_nodes & 1023;
                    if rem > 0 { nodes_ref.fetch_add(rem, Ordering::Relaxed); }
                });
            }
        });
        finished.store(true, Ordering::Relaxed);
    });
    let elapsed = t0.elapsed().as_secs_f64();
    let nodes = total_nodes.load(Ordering::Relaxed);
    println!("--- Summary ({:.2}s, {} threads, {} nodes, {:.0} n/s, {} unique AND, RSS={:.0} MB) ---",
        elapsed, threads, nodes, nodes as f64 / elapsed.max(1e-6), tt_and.total_len(), read_rss_mb());
    let mut sum_pn = 0u64;
    let mut min_dn = INF;
    for c_idx in 0..n_resp {
        let (p0, d0) = *results[c_idx].lock().unwrap();
        let (p1, d1) = eval_resp_live(&tt_and, &total_nodes, c_idx as u32);
        let (pn, dn) = if p0 == 0 || d0 == 0 { (p0, d0) } else { (p1, d1) };
        println!("  opp reply col {}: {:9} | pn={:<8} dn={:<8}", c_idx,
            if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" }, pn, dn);
        sum_pn = (sum_pn + pn as u64).min(INF as u64);
        min_dn = min_dn.min(dn);
    }
    let overall = if sum_pn == 0 { "ALL PROVED!!" } else if min_dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!("OVERALL {}x({}+2m+{}) open={}: {} (root pn={}, dn={})", w, k, t, open_col, overall, sum_pn, min_dn);
    if sum_pn == 0 {
        summarize_and_emit_v4(w, k, t, win, Some(open_col), shard_bits, stem, thm_name, exports_dir, &tt_and);
    }
}

/// Multi-threaded SharedBandTT Second-player solver & `BandV4` (`+BandAftereven +BandClaimOdd`) exporter.
pub fn run_band_second_export_v4(
    w: u32,
    k: u32,
    t: u32,
    max_total_nodes: u64,
    num_threads: usize,
    win: bool,
    shard_bits: u32,
    stem: &str,
    thm_name: &str,
    exports_dir: &str,
) {
    use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
    let threads = if num_threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else { num_threads };
    let h_lo = k + 4;
    let half = ((w + 1) / 2) as usize;
    println!(
        "=== {}-CORE BandV4 SECOND EXPORT: {}x({}+2m+{}) {} +BandAftereven +BandClaimOdd (H_lo={}, budget={}M) ===",
        threads, w, k, t, if win { "SecondWins" } else { "~FirstWins" }, h_lo, max_total_nodes / 1_000_000
    );
    let t0 = Instant::now();
    let tt_and = SharedBandTT::new();
    let total_nodes = AtomicU64::new(0);
    let disproved = AtomicBool::new(false);
    let finished = AtomicBool::new(false);
    let done_flags: Vec<AtomicBool> = (0..half).map(|_| AtomicBool::new(false)).collect();
    let results: Vec<std::sync::Mutex<(u32, u32)>> = (0..half).map(|_| std::sync::Mutex::new((1, 1))).collect();
    let mut ord: Vec<u32> = (0..w).collect();
    ord.sort_by_key(|&c| (2 * c).abs_diff(w - 1));
    let mut center_order = [0u32; MAX_BAND_W];
    for (i, &c) in ord.iter().enumerate() { center_order[i] = c; }
    let make_open_or = |oc: u32| -> AfterOppKey {
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        for c in 0..w as usize { cols[c] = ColBand2::Low(0); }
        cols[oc as usize] = ColBand2::Low(1);
        AfterOppKey { mine_lo: 0, opp_lo: 1u128 << bit(h_lo, oc, 0), mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols }
    };
    let eval_open_live = |tt_ref: &SharedBandTT, nodes_ref: &AtomicU64, oc: u32| -> (u32, u32) {
        let probe = SharedBandWorker {
            w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
            use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: true, tid: 0, center_order,
            tt_and: tt_ref, tt_or: FxHashMap::default(), total_nodes: nodes_ref, abort: None, max_total_nodes, local_nodes: 0,
        };
        probe.eval_or_from_tt(&make_open_or(oc))
    };
    std::thread::scope(|sc| {
        let (tt_mon, nodes_mon, fin_mon) = (&tt_and, &total_nodes, &finished);
        sc.spawn(move || {
            let mut next_tick = 30.0f64;
            while !fin_mon.load(Ordering::Relaxed) {
                std::thread::sleep(std::time::Duration::from_millis(500));
                let el = t0.elapsed().as_secs_f64();
                if el >= next_tick && !fin_mon.load(Ordering::Relaxed) {
                    let tn = nodes_mon.load(Ordering::Relaxed);
                    let mut pndn = String::new();
                    for c in 0..half {
                        let (p, d) = eval_open_live(tt_mon, nodes_mon, c as u32);
                        pndn.push_str(&format!(" c{}:{}/{}", c, p, d));
                    }
                    println!("  [heartbeat t={:6.1}s] nodes={:.2}M ({:.0} n/s) | unique_and={} | RSS={:.0} MB |{}",
                        el, tn as f64 / 1e6, tn as f64 / el.max(1e-6), tt_mon.total_len(), read_rss_mb(), pndn);
                    next_tick += 30.0;
                }
            }
        });
        std::thread::scope(|wsc| {
            for tid in 0..threads {
                let (tt_ref, nodes_ref, disp_ref, done_ref, res_ref) =
                    (&tt_and, &total_nodes, &disproved, &done_flags, &results);
                wsc.spawn(move || {
                    let mut worker = SharedBandWorker {
                        w, k, h_lo, t, win, allow_even_free: true, allow_loose_fr: true, allow_tqa_low: false,
                        use_cross: false, use_aftereven: true, use_aftereven_ext: false, use_claim_odd: true, tid, center_order, tt_and: tt_ref,
                        tt_or: FxHashMap::with_capacity_and_hasher(1 << 16, Default::default()),
                        total_nodes: nodes_ref, abort: Some(disp_ref), max_total_nodes, local_nodes: 0,
                    };
                    for pass in 0..half {
                        let c_idx = (tid + pass) % half;
                        if done_ref[c_idx].load(Ordering::Relaxed) || disp_ref.load(Ordering::Relaxed) { continue; }
                        let st0 = make_open_or(c_idx as u32);
                        worker.mid_or(&st0, INF, INF);
                        let (pn, dn) = worker.eval_or_from_tt(&st0);
                        {
                            let mut g = res_ref[c_idx].lock().unwrap();
                            if pn == 0 || dn == 0 || (g.0 != 0 && g.1 != 0 && (dn > g.1 || pn < g.0)) { *g = (pn, dn); }
                        }
                        if pn == 0 || dn == 0 {
                            if !done_ref[c_idx].swap(true, Ordering::Relaxed) {
                                println!("  [t={:6.2}s | tid={}] opening col {}: {} (pn={}, dn={}, total_nodes={}, shared_and={}, RSS={:.0}MB)",
                                    t0.elapsed().as_secs_f64(), tid, c_idx, if pn == 0 { "PROVED!!" } else { "DISPROVED!" },
                                    pn, dn, nodes_ref.load(Ordering::Relaxed), tt_ref.total_len(), read_rss_mb());
                            }
                            if dn == 0 { disp_ref.store(true, Ordering::Relaxed); }
                        }
                    }
                    let rem = worker.local_nodes & 1023;
                    if rem > 0 { nodes_ref.fetch_add(rem, Ordering::Relaxed); }
                });
            }
        });
        finished.store(true, Ordering::Relaxed);
    });
    let elapsed = t0.elapsed().as_secs_f64();
    let nodes = total_nodes.load(Ordering::Relaxed);
    println!("--- Summary ({:.2}s, {} threads, {} nodes, {:.0} n/s, {} unique AND, RSS={:.0} MB) ---",
        elapsed, threads, nodes, nodes as f64 / elapsed.max(1e-6), tt_and.total_len(), read_rss_mb());
    let mut sum_pn = 0u64;
    let mut min_dn = INF;
    for c_idx in 0..half {
        let (p0, d0) = *results[c_idx].lock().unwrap();
        let (p1, d1) = eval_open_live(&tt_and, &total_nodes, c_idx as u32);
        let (pn, dn) = if p0 == 0 || d0 == 0 { (p0, d0) } else { (p1, d1) };
        println!("  opening col {}: {:9} | pn={:<8} dn={:<8}", c_idx,
            if pn == 0 { "PROVED!!" } else if dn == 0 { "DISPROVED" } else { "BUDGET" }, pn, dn);
        sum_pn = (sum_pn + pn as u64).min(INF as u64);
        min_dn = min_dn.min(dn);
    }
    let overall = if sum_pn == 0 { "ALL PROVED!!" } else if min_dn == 0 { "DISPROVED" } else { "BUDGET" };
    println!("OVERALL {}x({}+2m+{}): {} (root pn={}, dn={})", w, k, t, overall, sum_pn, min_dn);
    if sum_pn == 0 {
        summarize_and_emit_v4(w, k, t, win, None, shard_bits, stem, thm_name, exports_dir, &tt_and);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn h_lo_k_plus_4_catches_fr1_loose_diagonal_reaching_k_plus_3() {
        // Regression test for the FR=1 (MidLoose) soundness bug:
        // With K = 2, Opponent `q` has a disc at row K-1 = 1 in columns 0, 1, 2, 3.
        // Column 0 is `loose` (`FR=1`), so `(0, 2)` (= row K) is an UNSUPPORTED `q` cell (`loose_k` in `v`).
        // In columns 1, 2, 3, `q` can reach rows `K+1 = 3`, `K+2 = 4`, `K+3 = 5`, completing the
        // diagonal `(0, 2) -> (1, 3) -> (2, 4) -> (3, 5)`!
        // With `h_lo = K + 4 = 6`, row 5 is represented and `quiet_lo2` MUST return `false`.
        let w = 4u32;
        let k = 2u32;
        let h_lo = k + 4; // 6
        let mut opp_lo = 0u128;
        for c in 0..4 {
            opp_lo |= 1u128 << bit(h_lo, c, k - 1);
        }
        let loose = 1u16 << 0; // col 0 has unsupported cell at row K=2
        assert!(
            !quiet_lo2(w, h_lo, k, 0, opp_lo, 0, loose),
            "H_lo = K + 4 must detect diagonal (0,K)-(1,K+1)-(2,K+2)-(3,K+3) through loose_k!"
        );
    }

    #[test]
    fn mirror_key_is_involution() {
        let w = 7u32;
        let k = 3u32;
        let h_lo = k + 4;
        let t = 2u32;
        let key = BandKey2 {
            mine_lo: (1u128 << bit(h_lo, 0, 1)) | (1u128 << bit(h_lo, 2, 0)),
            opp_lo: (1u128 << bit(h_lo, 1, 2)) | (1u128 << bit(h_lo, 5, 0)),
            mine_top: 1u128 << bit(t + 3, 2, 3),
            opp_top: 1u128 << bit(t + 3, 6, 4),
            shifted: 0b0010101,
            loose: 0b0001000,
            cols: [
                ColBand2::Low(2),
                ColBand2::MidOdd,
                ColBand2::MidEvenShifted,
                ColBand2::MidLoose,
                ColBand2::Top(1),
                ColBand2::MidUsed,
                ColBand2::Low(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
            ],
        };
        let m1 = mirror_key(w, h_lo, t, &key);
        let m2 = mirror_key(w, h_lo, t, &m1);
        assert_eq!(key.mine_lo, m2.mine_lo);
        assert_eq!(key.opp_lo, m2.opp_lo);
        assert_eq!(key.mine_top, m2.mine_top);
        assert_eq!(key.opp_top, m2.opp_top);
        assert_eq!(key.shifted, m2.shifted);
        assert_eq!(key.loose, m2.loose);
        for c in 0..w as usize {
            assert_eq!(key.cols[c], m2.cols[c]);
        }
    }

    #[test]
    fn band_valid_certificates_and_invalid_rejections() {
        // 1. Solve and verify valid even-height 4x(2+2m+2) and odd-height 4x(3+2m+2) certificates
        for &(w, k, t, m) in &[(4u32, 2u32, 2u32, 2u32), (4u32, 3u32, 2u32, 2u32)] {
            let mut s = BandDfpnSolver::new(w, k, t, false, false, false, 1_000_000);
            let (pn, _dn) = s.solve_second();
            assert_eq!(pn, 0, "expected {}x({}+2m+{}) to prove", w, k, t);
            let tbl = s.extract_lean_table();
            verify_lean_band_table(w, k, t, false, &tbl)
                .expect("valid extracted Band table must pass verification");
            verify_band2_concrete(&s, m, false)
                .expect("valid Band strategy must pass exhaustive concrete replay");

            // Negative test A: drop an opponent reply branch from root -> MUST REJECT
            let mut bad_missing = tbl.clone();
            bad_missing[0].replies.pop();
            assert!(
                verify_lean_band_table(w, k, t, false, &bad_missing).is_err(),
                "Band verifier must reject table with missing opponent move"
            );

            // Negative test B: corrupt a reply target index to out-of-bounds -> MUST REJECT
            let mut bad_oob = tbl.clone();
            bad_oob[0].replies[0].1 = crate::band::BandReply::PlayLow(0, tbl.len() + 99);
            assert!(
                verify_lean_band_table(w, k, t, false, &bad_oob).is_err(),
                "Band verifier must reject out-of-bounds target state index"
            );

            // Negative test C: claim DrawEnd on non-full initial state -> MUST REJECT
            let mut bad_draw = tbl.clone();
            bad_draw[0].replies[0].1 = crate::band::BandReply::DrawEnd;
            assert!(
                verify_lean_band_table(w, k, t, false, &bad_draw).is_err(),
                "Band verifier must reject DrawEnd on non-full board"
            );
        }
    }

    #[test]
    fn packed_band_key_cache_line_size() {
        assert_eq!(std::mem::size_of::<PackedBandKey>(), 64);
        let k1 = BandKey2 {
            mine_lo: 0x0123_4567_89ab_cdef_fedc_ba98_7654_3210,
            opp_lo: 0x1111_2222_3333_4444_5555_6666_7777_8888,
            mine_top: 0x0000_0000_0000_ffff_1234_5678,
            opp_top: 0x0000_0000_0000_abcd_0001_0002,
            shifted: 0b1010_0101_1100,
            loose: 0b0101_1010_0011,
            cols: [
                ColBand2::Low(0),
                ColBand2::Low(5),
                ColBand2::MidLoose,
                ColBand2::MidEven,
                ColBand2::MidEvenShifted,
                ColBand2::MidOdd,
                ColBand2::MidUsed,
                ColBand2::Top(2),
                ColBand2::Low(3),
                ColBand2::MidLoose,
                ColBand2::MidOdd,
                ColBand2::Top(1),
            ],
        };
        let mut k2 = k1.clone();
        k2.cols[11] = ColBand2::Top(2);
        assert_ne!(PackedBandKey::pack(&k1), PackedBandKey::pack(&k2));
    }

    #[test]
    fn generalized_band_base_inverse_and_mu_exhaustive_replay() {
        // 1. Killed-line BandBaseInverse (win=false)
        let w = 4u32;
        let k = 3u32;
        let t = 2u32;
        let s_nu = BandDfpnSolver::new(w, k, t, false, true, true, 100_000);
        let h_lo = s_nu.h_lo;
        // col 0: Q at 0, P at 1, P at 2 (MidEven); col 1: Q at 0, P at 1, P at 2 (MidEven); cols 2,3: Low(0) (odd rem=3)
        let mine_lo = (1u128 << bit(h_lo, 0, 1))
            | (1u128 << bit(h_lo, 0, 2))
            | (1u128 << bit(h_lo, 1, 1))
            | (1u128 << bit(h_lo, 1, 2));
        let opp_lo = (1u128 << bit(h_lo, 0, 0)) | (1u128 << bit(h_lo, 1, 0));
        let key_killed = BandKey2 {
            mine_lo,
            opp_lo,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols: [
                ColBand2::MidEven,
                ColBand2::MidEven,
                ColBand2::Low(0),
                ColBand2::Low(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
            ],
        };
        let mate = s_nu
            .fast_band_base_inverse_mate(&key_killed)
            .expect("killed-line BaseInverse must certify (2,0)-(3,0) pair!");
        assert_eq!(mate[2], 3);
        assert_eq!(mate[3], 2);

        // Exhaustively replay on concrete m=2 (4x9) and m=3 (4x11)!
        for &m in &[2u32, 3u32] {
            let h = k + 2 * m + t;
            let cm = (1u128 << bit(h, 0, 1))
                | (1u128 << bit(h, 0, 2))
                | (1u128 << bit(h, 1, 1))
                | (1u128 << bit(h, 1, 2));
            let co = (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 1, 0));
            let heights = [3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
            let trig_h = [255, 255, 0, 0, 255, 255, 255, 255, 255, 255, 255, 255];
            let mut seen = Default::default();
            let mut stats = ReplayStats::default();
            verify_band_bi_concrete(w, h, false, cm, co, heights, mate, trig_h, 0b1100, &mut seen, &mut stats)
                .expect("killed-line BandBaseInverse concrete replay must pass!");
            assert!(stats.tce_nodes > 10);
        }

        // 2. SecondWins (`win=true`) BandBaseInverseMu exhaustive replay (`require_win=true`):
        let k2 = 4u32;
        let s_mu = BandDfpnSolver::new(w, k2, t, true, true, true, 100_000);
        let h_lo2 = s_mu.h_lo;
        let mine_lo2 = (1u128 << bit(h_lo2, 0, 1))
            | (1u128 << bit(h_lo2, 0, 2))
            | (1u128 << bit(h_lo2, 0, 3))
            | (1u128 << bit(h_lo2, 1, 1))
            | (1u128 << bit(h_lo2, 1, 2))
            | (1u128 << bit(h_lo2, 1, 3))
            | (1u128 << bit(h_lo2, 2, 0))
            | (1u128 << bit(h_lo2, 3, 0));
        let opp_lo2 = (1u128 << bit(h_lo2, 0, 0)) | (1u128 << bit(h_lo2, 1, 0));
        let key_mu = BandKey2 {
            mine_lo: mine_lo2,
            opp_lo: opp_lo2,
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols: [
                ColBand2::MidEven,
                ColBand2::MidEven,
                ColBand2::Low(1),
                ColBand2::Low(1),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
            ],
        };
        let mate_mu = s_mu
            .fast_band_base_inverse_mate(&key_mu)
            .expect("BandBaseInverseMu must certify guaranteed 4-in-a-row win!");
        assert_eq!(mate_mu[2], 3);
        assert_eq!(mate_mu[3], 2);
        for &m in &[2u32, 3u32] {
            let h = k2 + 2 * m + t;
            let cm = (1u128 << bit(h, 0, 1))
                | (1u128 << bit(h, 0, 2))
                | (1u128 << bit(h, 0, 3))
                | (1u128 << bit(h, 1, 1))
                | (1u128 << bit(h, 1, 2))
                | (1u128 << bit(h, 1, 3))
                | (1u128 << bit(h, 2, 0))
                | (1u128 << bit(h, 3, 0));
            let co = (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 1, 0));
            let heights = [4, 4, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0];
            let trig_h = [255, 255, 1, 1, 255, 255, 255, 255, 255, 255, 255, 255];
            let mut seen = Default::default();
            let mut stats = ReplayStats::default();
            verify_band_bi_concrete(w, h, true, cm, co, heights, mate_mu, trig_h, 0b1100, &mut seen, &mut stats)
                .expect("BandBaseInverseMu require_win=true replay must force Defender win on ALL paths!");
            assert!(stats.def_wins > 0);
        }

        // 3. TopClaimEvenMu (`require_win=true`):
        let s_mu2 = BandDfpnSolver::new(w, 2, t, true, true, true, 100_000);
        let h_lo3 = s_mu2.h_lo;
        let key_tce_mu = BandKey2 {
            mine_lo: (1u128 << bit(h_lo3, 0, 1))
                | (1u128 << bit(h_lo3, 1, 1))
                | (1u128 << bit(h_lo3, 2, 0))
                | (1u128 << bit(h_lo3, 2, 1))
                | (1u128 << bit(h_lo3, 3, 0))
                | (1u128 << bit(h_lo3, 3, 1)),
            opp_lo: (1u128 << bit(h_lo3, 0, 0)) | (1u128 << bit(h_lo3, 1, 0)),
            mine_top: 0,
            opp_top: 0,
            shifted: 0,
            loose: 0,
            cols: [
                ColBand2::MidEven,
                ColBand2::MidEven,
                ColBand2::MidEven,
                ColBand2::MidEven,
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
                ColBand2::Top(0),
            ],
        };
        assert!(
            s_mu2.fast_top_claim_even_mu(&key_tce_mu),
            "TopClaimEvenMu must certify guaranteed INNER win!"
        );
        for &m in &[2u32, 3u32] {
            let h = 2 + 2 * m + t;
            let cm = (1u128 << bit(h, 0, 1))
                | (1u128 << bit(h, 1, 1))
                | (1u128 << bit(h, 2, 0))
                | (1u128 << bit(h, 2, 1))
                | (1u128 << bit(h, 3, 0))
                | (1u128 << bit(h, 3, 1));
            let co = (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 1, 0));
            let heights = [2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0];
            let mut seen = Default::default();
            let mut stats = ReplayStats::default();
            verify_tce_concrete(w, h, true, cm, co, heights, &mut seen, &mut stats)
                .expect("TopClaimEvenMu require_win=true replay must force Defender win!");
            assert!(stats.def_wins > 0);
        }
    }

    #[test]
    fn exact_base_inverse_finds_non_adjacent_n_odd_6_matching() {
        // 6 odd columns on w=6, k=3, t=0:
        //   col 0: Low(0) -> odds[0], lo trigger (0,0)
        //   col 1: MidOdd (Q at 0, P at 1, Q at 2, loose=0) -> odds[1], top trigger only
        //   col 2: MidOdd (Q at 0, P at 1, Q at 2, loose=0) -> odds[2], top trigger only
        //   col 3: Low(0) -> odds[3], lo trigger (3,0)
        //   col 4: MidOdd (P at 0, P at 1, Q at 2, loose=0) -> odds[4], top trigger only
        //   col 5: MidOdd (P at 0, P at 1, Q at 2, loose=0) -> odds[5], top trigger only
        // Row 0 has Q at (1,0),(2,0) and lo triggers ONLY at (0,0) & (3,0) -> line (0,0)-(1,0)-(2,0)-(3,0)
        // can ONLY be killed by pairing odds[0]=col 0 with odds[3]=col 3!
        // None of the old hardcoded 3 matchings for n_odd=6 paired (0, 3).
        let w = 6u32;
        let k = 3u32;
        let t = 0u32;
        let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000);
        let h_lo = s.h_lo;
        let mine_lo = (1u128 << bit(h_lo, 1, 1))
            | (1u128 << bit(h_lo, 2, 1))
            | (1u128 << bit(h_lo, 4, 0))
            | (1u128 << bit(h_lo, 4, 1))
            | (1u128 << bit(h_lo, 5, 0))
            | (1u128 << bit(h_lo, 5, 1));
        let opp_lo = (1u128 << bit(h_lo, 1, 0))
            | (1u128 << bit(h_lo, 1, 2))
            | (1u128 << bit(h_lo, 2, 0))
            | (1u128 << bit(h_lo, 2, 2))
            | (1u128 << bit(h_lo, 4, 2))
            | (1u128 << bit(h_lo, 5, 2));
        let mut cols = [ColBand2::Top(0); MAX_BAND_W];
        cols[0] = ColBand2::Low(0);
        cols[1] = ColBand2::MidOdd;
        cols[2] = ColBand2::MidOdd;
        cols[3] = ColBand2::Low(0);
        cols[4] = ColBand2::MidOdd;
        cols[5] = ColBand2::MidOdd;
        let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
        let mate = s
            .fast_band_base_inverse_mate(&key)
            .expect("exact n_odd=6 BaseInverse must discover non-adjacent pair (0, 3)!");
        assert_eq!(mate[0], 3);
        assert_eq!(mate[3], 0);
    }

    #[test]
    fn band_v2_valid_and_invalid_certificates() {
        let mut s = BandDfpnSolver::new(5, 3, 0, false, true, false, 1_000_000)
            .with_bi(true)
            .with_lean_v2_mode();
        let (pn, _dn) = s.solve_first(0);
        assert_eq!(pn, 0, "5x(3+2m+0) open=0 must prove in BandV2 mode");
        let tbl = s.extract_lean_v2_table(Some(0));
        assert!(tbl.len() > 100 && tbl.len() < 3000);
        verify_lean_v2_table(5, 3, 0, false, Some(0), &tbl)
            .expect("valid extracted BandV2 table must pass bit-for-bit verification");

        // Negative A: drop a branch reply from root
        let mut bad1 = tbl.clone();
        bad1[0].replies.pop();
        assert!(verify_lean_v2_table(5, 3, 0, false, Some(0), &bad1).is_err());

        // Negative B: falsely mark root as pSureWin
        let mut bad2 = tbl.clone();
        bad2[0].leaf = BandLeaf2Out::PSureWin;
        assert!(verify_lean_v2_table(5, 3, 0, false, Some(0), &bad2).is_err());

        // Negative C: falsely mark root as BaseInverse([])
        let mut bad3 = tbl.clone();
        bad3[0].leaf = BandLeaf2Out::BaseInverse(vec![]);
        assert!(verify_lean_v2_table(5, 3, 0, false, Some(0), &bad3).is_err());
    }

    fn verify_band_cross2x2_concrete(
        w: u32,
        h: u32,
        mine: u128,
        opp: u128,
        heights: [u8; MAX_BAND_W],
        bi_mate: [u8; MAX_BAND_W],
        bi_trig_h: [u8; MAX_BAND_W],
        bi_active: u16,
        cross_pairs: &[(u8, u8, u8, u8)],
        cross_phase: [u8; 4],
        seen: &mut std::collections::HashSet<(u128, u128, u16, [u8; 4]), std::hash::BuildHasherDefault<FxHasher>>,
        stats: &mut ReplayStats,
    ) -> Result<(), String> {
        if !seen.insert((mine, opp, bi_active, cross_phase)) {
            return Ok(());
        }
        stats.tce_nodes += 1;
        for c in 0..w {
            let ci = c as usize;
            let hc = heights[ci] as u32;
            if hc >= h {
                continue;
            }
            let opp1 = opp | (1u128 << bit(h, c, hc));
            if four(h, opp1) {
                return Err(format!("SOUNDNESS BUG in BandCross2x2: opp wins at col {} row {}!", c, hc));
            }
            let mut h1 = heights;
            h1[ci] += 1;
            let mut next_bi = bi_active;
            let mut next_cp = cross_phase;
            let mut dc = ci;
            let mut matched_cross = false;
            for (idx, &(a, b, ra, rb)) in cross_pairs.iter().enumerate() {
                if cross_phase[idx] < 2 && (c as u8 == a || c as u8 == b) {
                    let off = cross_phase[idx] as u32;
                    let (my_r, mate_c, mate_r) = if c as u8 == a { (ra, b, rb) } else { (rb, a, ra) };
                    if hc != my_r as u32 + off {
                        return Err(format!(
                            "SOUNDNESS BUG in BandCross2x2: col {} height {} != expected {} (phase {})",
                            c, hc, my_r as u32 + off, off
                        ));
                    }
                    if h1[mate_c as usize] as u32 != mate_r as u32 + off {
                        return Err(format!(
                            "SOUNDNESS BUG in BandCross2x2: mate col {} height {} != expected {} (phase {})",
                            mate_c, h1[mate_c as usize], mate_r as u32 + off, off
                        ));
                    }
                    dc = mate_c as usize;
                    next_cp[idx] += 1;
                    matched_cross = true;
                    break;
                }
            }
            if !matched_cross && ((bi_active >> ci) & 1) != 0 && hc == bi_trig_h[ci] as u32 {
                let m = bi_mate[ci] as usize;
                dc = m;
                next_bi &= !((1u16 << ci) | (1u16 << m));
            }
            let hdc = h1[dc] as u32;
            if hdc >= h {
                return Err(format!(
                    "SOUNDNESS BUG in BandCross2x2: reply col {} full ({}/{}, opp col {} row {})!",
                    dc, hdc, h, c, hc
                ));
            }
            let mine2 = mine | (1u128 << bit(h, dc as u32, hdc));
            if four(h, mine2) {
                stats.def_wins += 1;
                continue;
            }
            h1[dc] += 1;
            verify_band_cross2x2_concrete(
                w, h, mine2, opp1, h1, bi_mate, bi_trig_h, next_bi, cross_pairs, next_cp, seen, stats,
            )?;
        }
        Ok(())
    }

    #[test]
    fn band_cross2x2_exhaustive_concrete_replay() {
        // Case 1: 4x(4+2m+0) with 2 Low(0) cols + 2 MidEven cols where Q already owns (0,0),(1,0)
        // and P owns (0,1..3),(1,1..3). Row 0 has Q at 0,1 and empty Low(0) at 2,3!
        // TopClaimEven fails (Q gets (2,0)&(3,0) -> horizontal 4 on row 0!), BaseInverse fails (n_odd=0),
        // BandCross2x2 pairs (2, 3) on row 0 & row 1 -> PROVES for all m >= 2!
        {
            let (w, k, t) = (4u32, 4u32, 0u32);
            let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000).with_cross(true);
            let h_lo = s.h_lo;
            let mine_lo = (1u128 << bit(h_lo, 0, 1))
                | (1u128 << bit(h_lo, 0, 2))
                | (1u128 << bit(h_lo, 0, 3))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 1, 3));
            let opp_lo = (1u128 << bit(h_lo, 0, 0)) | (1u128 << bit(h_lo, 1, 0));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidEven;
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::Low(0);
            cols[3] = ColBand2::Low(0);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!s.fast_top_claim_even_nu(&key), "TopClaimEven must fail on row 0 threat");
            assert!(!s.fast_band_base_inverse_nu(&key), "BaseInverse must fail (0 odd cols)");
            let plan = band_cross2x2_plan(w, h_lo, k, t, &key, 2)
                .expect("BandCross2x2 must certify 4x(4+2m+0) by pairing (2, 3)!");
            assert_eq!(plan.cross_pairs, vec![(2, 3)]);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let cm = (1u128 << bit(h, 0, 1))
                    | (1u128 << bit(h, 0, 2))
                    | (1u128 << bit(h, 0, 3))
                    | (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 1, 3));
                let co = (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 1, 0));
                let heights = [4, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                verify_band_cross2x2_concrete(
                    w, h, cm, co, heights, plan.bi_mate, [255; MAX_BAND_W], 0,
                    &[(2, 3, 0, 0)], [0; 4], &mut seen, &mut stats,
                ).expect("Case 1 BandCross2x2 concrete replay must pass!");
                assert!(stats.tce_nodes > 5);
            }
        }

        // Case 2: 5x(4+2m+0) combining 1 Cross2x2 pair (cols 2,3 Low(0)) + 2 BaseInverse odd cols (col 0 MidOdd, col 4 Low(1))!
        {
            let (w, k, t) = (5u32, 4u32, 0u32);
            let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000).with_cross(true);
            let h_lo = s.h_lo;
            // col 0: P at 0,1,2, Q at 3 (MidOdd, loose=0 -> odd BI trigger at K+2m-1)
            // col 1: Q at 0, P at 1,2,3 (MidEven)
            // col 2: Low(0) (even rem=4 -> Cross2x2(2,3))
            // col 3: Low(0) (even rem=4 -> Cross2x2(2,3))
            // col 4: Q at 0, Low(1) (odd rem=3 -> odd BI trigger at row 1)
            let mine_lo = (1u128 << bit(h_lo, 0, 0))
                | (1u128 << bit(h_lo, 0, 1))
                | (1u128 << bit(h_lo, 0, 2))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 1, 3));
            let opp_lo = (1u128 << bit(h_lo, 0, 3))
                | (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 4, 0));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidOdd;
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::Low(0);
            cols[3] = ColBand2::Low(0);
            cols[4] = ColBand2::Low(1);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!s.fast_band_base_inverse_nu(&key), "BaseInverse alone cannot kill row 0 threat (1..4)!");
            let plan = band_cross2x2_plan(w, h_lo, k, t, &key, 2)
                .expect("Unified BandCross2x2 + BaseInverse must certify!");
            assert_eq!(plan.cross_pairs, vec![(2, 3)]);
            assert_eq!(plan.bi_mate[0], 4);
            assert_eq!(plan.bi_mate[4], 0);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                // MidOdd concrete state: col 0 has P at row k=4 (height 5, odd remaining height 2m-1 to h!)
                let cm = (1u128 << bit(h, 0, 0))
                    | (1u128 << bit(h, 0, 1))
                    | (1u128 << bit(h, 0, 2))
                    | (1u128 << bit(h, 0, 4))
                    | (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 1, 3));
                let co = (1u128 << bit(h, 0, 3))
                    | (1u128 << bit(h, 1, 0))
                    | (1u128 << bit(h, 4, 0));
                let heights = [5, 4, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0];
                let mut trig_h = [255u8; MAX_BAND_W];
                trig_h[0] = (k + 2 * m - 1) as u8;
                trig_h[4] = 1;
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                verify_band_cross2x2_concrete(
                    w, h, cm, co, heights, plan.bi_mate, trig_h, (1u16 << 0) | (1u16 << 4),
                    &[(2, 3, 0, 0)], [0; 4], &mut seen, &mut stats,
                ).expect("Case 2 unified Cross2x2+BI concrete replay must pass!");
                assert!(stats.tce_nodes > 10);
            }
        }

        // Case 3: 4x(3+2m+0) testing the `r + 2 == k` (MidLoose boundary!) on Low(1) pair (0, 3)!
        // col 0: P at 0, Low(1) (even rem=2, r+2 == k!)
        // col 1: Q at 0, Q at 1, Q at 2 (MidOdd, P owns row 3 -> odd BI)
        // col 2: P at 0, Q at 1, Q at 2 (MidOdd, P owns row 3 -> odd BI)
        // col 3: P at 0, Low(1) (even rem=2, r+2 == k!)
        // Row 1 has unsupported (0,1)-(1,1)-(2,1)-(3,1) (killed by Cross Phase 0!)
        // Row 2 has unsupported (0,2)-(1,2)-(2,2)-(3,2) (killed by Cross Phase 1!)
        {
            let (w, k, t) = (4u32, 3u32, 0u32);
            let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000).with_cross(true);
            let h_lo = s.h_lo;
            let mine_lo = (1u128 << bit(h_lo, 0, 0))
                | (1u128 << bit(h_lo, 2, 0))
                | (1u128 << bit(h_lo, 3, 0));
            let opp_lo = (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 2, 1))
                | (1u128 << bit(h_lo, 2, 2));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(1);
            cols[1] = ColBand2::MidOdd;
            cols[2] = ColBand2::MidOdd;
            cols[3] = ColBand2::Low(1);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!s.fast_band_base_inverse_nu(&key), "BaseInverse alone cannot kill row 1 threat!");
            let plan = band_cross2x2_plan(w, h_lo, k, t, &key, 2)
                .expect("BandCross2x2 must certify r+2==k MidLoose boundary when row 0 has P!");
            assert_eq!(plan.cross_pairs, vec![(0, 3)]);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                // MidOdd concrete state: cols 1,2 already have P at row k=3 (height 4, odd rem 2m-1 to h!)
                let cm = (1u128 << bit(h, 0, 0))
                    | (1u128 << bit(h, 1, 3))
                    | (1u128 << bit(h, 2, 0))
                    | (1u128 << bit(h, 2, 3))
                    | (1u128 << bit(h, 3, 0));
                let co = (1u128 << bit(h, 1, 0))
                    | (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 2, 1))
                    | (1u128 << bit(h, 2, 2));
                let heights = [1, 4, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut trig_h = [255u8; MAX_BAND_W];
                trig_h[1] = (k + 2 * m - 1) as u8;
                trig_h[2] = (k + 2 * m - 1) as u8;
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                verify_band_cross2x2_concrete(
                    w, h, cm, co, heights, plan.bi_mate, trig_h, (1u16 << 1) | (1u16 << 2),
                    &[(0, 3, 1, 1)], [0; 4], &mut seen, &mut stats,
                ).expect("Case 3 MidLoose boundary concrete replay must pass!");
                assert!(stats.tce_nodes > 5);
            }

            // Negative soundness check: flip (0, 0) from P to Q -> now Q can get vertical (0,0),(0,1),(0,2),(0,3)!
            // `band_cross2x2_plan` MUST REJECT via `hit(1, opp_lo_all | loose_k)`!
            let bad_mine = mine_lo & !(1u128 << bit(h_lo, 0, 0));
            let bad_opp = opp_lo | (1u128 << bit(h_lo, 0, 0));
            let bad_key = BandKey2 { mine_lo: bad_mine, opp_lo: bad_opp, ..key };
            assert!(
                band_cross2x2_plan(w, h_lo, k, t, &bad_key, 2).is_none(),
                "BandCross2x2 MUST reject vertical 4-in-a-row through loose_k!"
            );
        }
    }

    fn verify_band_aftereven_concrete(
        w: u32,
        h: u32,
        mine: u128,
        opp: u128,
        heights: [u8; MAX_BAND_W],
        plan: &AfterevenPlan,
        bi_active: u16,
        seen: &mut std::collections::HashSet<(u128, u128, u16), std::hash::BuildHasherDefault<FxHasher>>,
        stats: &mut ReplayStats,
        draws: &mut u64,
    ) -> Result<(), String> {
        if !seen.insert((mine, opp, bi_active)) {
            return Ok(());
        }
        stats.tce_nodes += 1;
        let mut moved = false;
        for c in 0..w {
            let ci = c as usize;
            let hc = heights[ci] as u32;
            if hc >= h {
                continue;
            }
            moved = true;
            let opp1 = opp | (1u128 << bit(h, c, hc));
            if four(h, opp1) {
                return Err(format!("SOUNDNESS BUG in BandAftereven: opp wins at col {} row {}!", c, hc));
            }
            let mut h1 = heights;
            h1[ci] += 1;
            let (dc, next_bi) = if ((plan.ce_stop_mask >> ci) & 1) == 0
                && ((bi_active >> ci) & 1) != 0
                && hc == plan.bi_trig_h[ci] as u32
            {
                let m = plan.bi_mate[ci] as usize;
                (m, active_clr(bi_active, ci, m))
            } else {
                (ci, bi_active)
            };
            let hdc = h1[dc] as u32;
            if hdc >= h {
                return Err(format!(
                    "SOUNDNESS BUG in BandAftereven: reply col {} full ({}/{}, opp col {} row {}, bi_active={:#x})!",
                    dc, hdc, h, c, hc, bi_active
                ));
            }
            let mine2 = mine | (1u128 << bit(h, dc as u32, hdc));
            if four(h, mine2) {
                stats.def_wins += 1;
                continue;
            }
            h1[dc] += 1;
            verify_band_aftereven_concrete(w, h, mine2, opp1, h1, plan, next_bi, seen, stats, draws)?;
        }
        if !moved {
            *draws += 1;
        }
        Ok(())
    }

    #[inline]
    fn active_clr(mask: u16, a: usize, b: usize) -> u16 {
        mask & !((1u16 << a) | (1u16 << b))
    }

    #[test]
    fn band_aftereven_exhaustive_concrete_replay() {
        // Case 1: Odd-column `def_win` early stop on 4x(3+2m+0) (`n_odd == 1`, BaseInverse MUST fail!).
        // col 0: Low(0) (odd rem=3); cols 1..3: MidEven with P at row 1 (col 0 `(0,1)` completes horizontal 4!).
        // Rule A stops col 0 at `(0, 1)`, turning it even (`n_odd: 1 -> 0`) and certifying for ALL m >= 2 (even win=true!).
        {
            let (w, k, t) = (4u32, 3u32, 0u32);
            let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000).with_aftereven(true);
            let h_lo = s.h_lo;
            let mine_lo = (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 2, 0))
                | (1u128 << bit(h_lo, 2, 1))
                | (1u128 << bit(h_lo, 2, 2))
                | (1u128 << bit(h_lo, 3, 1))
                | (1u128 << bit(h_lo, 3, 2));
            let opp_lo = (1u128 << bit(h_lo, 1, 0)) | (1u128 << bit(h_lo, 3, 0));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(0);
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::MidEven;
            cols[3] = ColBand2::MidEven;
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!s.fast_top_claim_even_nu(&key), "TopClaimEven must fail (n_odd=1)");
            assert!(!s.fast_band_base_inverse_nu(&key), "BaseInverse must fail (n_odd=1)");
            let plan = band_aftereven_plan(w, h_lo, k, t, &key, false, false, None)
                .expect("BandAftereven Rule A must stop odd col 0 at row 1 and certify!");
            let plan_win = band_aftereven_plan(w, h_lo, k, t, &key, true, false, None)
                .expect("BandAftereven Rule A with n_stops>=1 must certify win=true!");
            assert_eq!(plan.n_stops, 1);
            assert_eq!(plan.stop_row[0], 1);
            assert_eq!(plan.ce_stop_mask & 1, 1);
            assert_eq!(plan_win.n_stops, 1);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let cm = (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 2, 0))
                    | (1u128 << bit(h, 2, 1))
                    | (1u128 << bit(h, 2, 2))
                    | (1u128 << bit(h, 3, 1))
                    | (1u128 << bit(h, 3, 2));
                let co = (1u128 << bit(h, 1, 0)) | (1u128 << bit(h, 3, 0));
                let heights = [0, 3, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_concrete(w, h, cm, co, heights, &plan_win, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 1 odd-col Rule A concrete replay must pass!");
                assert_eq!(draws, 0, "win=true with n_stops>=1 must have ZERO draws!");
                assert!(stats.def_wins > 0);
            }

            // Negative soundness check (Case 4): flip (2, 0) from P to Q so Q wins at (0, 0) BEFORE Defender answers (0, 1)!
            let bad_mine = mine_lo & !(1u128 << bit(h_lo, 2, 0));
            let bad_opp = opp_lo | (1u128 << bit(h_lo, 2, 0));
            let bad_key = BandKey2 { mine_lo: bad_mine, opp_lo: bad_opp, ..key };
            assert!(
                band_aftereven_plan(w, h_lo, k, t, &bad_key, false, false, None).is_none(),
                "BandAftereven MUST reject when Opponent wins at (0, 0) before Defender's stop at (0, 1)!"
            );
        }

        // Case 2: Even-column `def_win` early stop on 4x(6+2m+0) killing an unsupported diagonal Q threat `(0,4)-(1,3)-(2,2)-(3,1)`!
        // col 0: Low(0) (even rem=6); P wins at `(0, 1)` via diagonal `(0,1)-(1,2)-(2,3)-(3,4)`.
        // Without Rule A, Q plays `(0, 0), (0, 2), (0, 4)` and completes unsupported `(0,4)-(1,3)-(2,2)-(3,1)` (since (2,1)=Q).
        {
            let (w, k, t) = (4u32, 6u32, 0u32);
            let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000).with_aftereven(true);
            let h_lo = s.h_lo;
            let mine_lo = (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 1, 5))
                | (1u128 << bit(h_lo, 2, 0))
                | (1u128 << bit(h_lo, 2, 3))
                | (1u128 << bit(h_lo, 2, 5))
                | (1u128 << bit(h_lo, 3, 0))
                | (1u128 << bit(h_lo, 3, 2))
                | (1u128 << bit(h_lo, 3, 4))
                | (1u128 << bit(h_lo, 3, 5));
            let opp_lo = (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 1, 3))
                | (1u128 << bit(h_lo, 1, 4))
                | (1u128 << bit(h_lo, 2, 1))
                | (1u128 << bit(h_lo, 2, 2))
                | (1u128 << bit(h_lo, 2, 4))
                | (1u128 << bit(h_lo, 3, 1))
                | (1u128 << bit(h_lo, 3, 3));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(0);
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::MidEven;
            cols[3] = ColBand2::MidEven;
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!s.fast_top_claim_even_nu(&key), "TopClaimEven must fail on unsupported diagonal Q threat");
            let plan = band_aftereven_plan(w, h_lo, k, t, &key, false, false, None)
                .expect("BandAftereven Rule A must stop even col 0 at row 1 and kill unsupported diagonal threat!");
            assert_eq!(plan.n_stops, 1);
            assert_eq!(plan.stop_row[0], 1);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let cm = (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 1, 5))
                    | (1u128 << bit(h, 2, 0))
                    | (1u128 << bit(h, 2, 3))
                    | (1u128 << bit(h, 2, 5))
                    | (1u128 << bit(h, 3, 0))
                    | (1u128 << bit(h, 3, 2))
                    | (1u128 << bit(h, 3, 4))
                    | (1u128 << bit(h, 3, 5));
                let co = (1u128 << bit(h, 1, 0))
                    | (1u128 << bit(h, 1, 3))
                    | (1u128 << bit(h, 1, 4))
                    | (1u128 << bit(h, 2, 1))
                    | (1u128 << bit(h, 2, 2))
                    | (1u128 << bit(h, 2, 4))
                    | (1u128 << bit(h, 3, 1))
                    | (1u128 << bit(h, 3, 3));
                let heights = [0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_concrete(w, h, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 2 even-col Rule A concrete replay must pass!");
                assert!(stats.def_wins > 0);
            }
        }

        // Case 3: Multi-cell `BandAftereven` Rule B (|L_emp| = 2) on 4x(6+2m+0) killing an unsupported row-4 Q threat!
        // cols 0,1: MidEven with `(0,1)=(1,1)=P`, `(0,3)=(0,4)=Q` (unsupported `(0,4)`!), `(1,4)=Q`.
        // cols 2,3: Low(0) (even rem=6). L = row 1 `(0,1)-(1,1)-(2,1)-(3,1)` has L_emp = {(2,1), (3,1)},
        // killing unsupported row-4 Q threat `(0,4)-(1,4)-(2,4)-(3,4)`!
        {
            let (w, k, t) = (4u32, 6u32, 0u32);
            let s = BandDfpnSolver::new(w, k, t, false, true, true, 100_000).with_aftereven(true);
            let h_lo = s.h_lo;
            let mine_lo = (1u128 << bit(h_lo, 0, 1))
                | (1u128 << bit(h_lo, 0, 5))
                | (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 3))
                | (1u128 << bit(h_lo, 1, 5));
            let opp_lo = (1u128 << bit(h_lo, 0, 0))
                | (1u128 << bit(h_lo, 0, 2))
                | (1u128 << bit(h_lo, 0, 3))
                | (1u128 << bit(h_lo, 0, 4))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 1, 4));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidEven;
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::Low(0);
            cols[3] = ColBand2::Low(0);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!s.fast_top_claim_even_nu(&key), "TopClaimEven must fail on unsupported row-4 Q threat");
            assert!(!s.fast_band_base_inverse_nu(&key), "BaseInverse must fail (0 odd cols)");
            let plan = band_aftereven_plan(w, h_lo, k, t, &key, false, false, None)
                .expect("BandAftereven Rule B must kill row-4 Q threat via L_emp={(2,1),(3,1)}!");
            assert_eq!(plan.n_stops, 0);
            assert!(plan.n_ae_killed > 0);
            assert!(plan.n_ae_lines >= 1, "ae_lines must record witness lines for Rule B kills!");
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let cm = (1u128 << bit(h, 0, 1))
                    | (1u128 << bit(h, 0, 5))
                    | (1u128 << bit(h, 1, 0))
                    | (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 3))
                    | (1u128 << bit(h, 1, 5));
                let co = (1u128 << bit(h, 0, 0))
                    | (1u128 << bit(h, 0, 2))
                    | (1u128 << bit(h, 0, 3))
                    | (1u128 << bit(h, 0, 4))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 1, 4));
                let heights = [6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_concrete(w, h, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 3 multi-cell Rule B concrete replay must pass!");
                assert!(stats.def_wins > 0);
            }
        }

        // Case 3b: Multi-cell Rule B combined with BaseInverse on 6x(6+2m+0)!
        {
            let (w, k, t) = (6u32, 6u32, 0u32);
            let h_lo = k + 4;
            let mine_lo = (1u128 << bit(h_lo, 0, 1))
                | (1u128 << bit(h_lo, 0, 5))
                | (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 3))
                | (1u128 << bit(h_lo, 1, 5))
                | (1u128 << bit(h_lo, 4, 0));
            let opp_lo = (1u128 << bit(h_lo, 0, 0))
                | (1u128 << bit(h_lo, 0, 2))
                | (1u128 << bit(h_lo, 0, 3))
                | (1u128 << bit(h_lo, 0, 4))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 1, 4))
                | (1u128 << bit(h_lo, 5, 0));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidEven;
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::Low(0);
            cols[3] = ColBand2::Low(0);
            cols[4] = ColBand2::Low(1);
            cols[5] = ColBand2::Low(1);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plan(w, h_lo, k, t, &key, false, false, None)
                .expect("BandAftereven Rule B + BaseInverse must certify 6x(6+2m+0)!");
            assert!(plan.n_ae_killed > 0);
            assert_eq!(plan.bi_mate[4], 5);
            assert_eq!(plan.bi_mate[5], 4);
        }

        // Case 5: Exhaustive randomized equivalence check of `winning_squares(h_lo, m)` vs `four(h_lo, m | bit)`.
        {
            let mut rng = 0x9E37_79B9_7F4A_7C15u64;
            let mut next_u64 = || {
                rng ^= rng << 13;
                rng ^= rng >> 7;
                rng ^= rng << 17;
                rng
            };
            for &(w, h_lo) in &[(4u32, 7u32), (5, 8), (6, 8), (7, 7), (8, 9)] {
                let valid = rows_mask(h_lo, h_lo, w);
                for _ in 0..400 {
                    let raw = (next_u64() as u128) | ((next_u64() as u128) << 64);
                    // Randomly mask density so ~25-50% of cells are set (plenty of 3-in-a-rows).
                    let mask2 = (next_u64() as u128) | ((next_u64() as u128) << 64);
                    let m = raw & mask2 & valid;
                    if four(h_lo, m) {
                        continue;
                    }
                    let wsq = winning_squares(h_lo, m);
                    for c in 0..w {
                        for r in 0..h_lo {
                            let bi = bit(h_lo, c, r);
                            let b = 1u128 << bi;
                            if (m & b) != 0 {
                                continue;
                            }
                            let got = ((wsq >> bi) & 1) != 0;
                            let exp = four(h_lo, m | b);
                            assert_eq!(
                                got, exp,
                                "winning_squares mismatch on w={} h_lo={} c={} r={} m={:#x}",
                                w, h_lo, c, r, m
                            );
                        }
                    }
                }
            }
        }

        // Case 6: `p_sure_lo` Rule A stop on odd col 0 + `win = true` zero-draw concrete replay!
        // On 4x(4+2m+0): col 0 is Low(1) (odd rem=3, Q at (0,0)); col 1 is MidEven with P at (1,3);
        // col 2 is Top(0) with Q at (2,3) -> p_sure_lo adds (2,4); col 3 is Top(0) with P at (3,3) -> p_sure_lo adds (3,5).
        // `key.mine_lo` alone cannot stop col 0 at (0,2), but `p_sure_lo` completes diagonal (0,2)-(1,3)-(2,4)-(3,5)!
        {
            let (w, k, t) = (4u32, 4u32, 0u32);
            let h_lo = k + 4;
            let mine_lo = (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 1, 3))
                | (1u128 << bit(h_lo, 2, 0))
                | (1u128 << bit(h_lo, 3, 1))
                | (1u128 << bit(h_lo, 3, 3));
            let opp_lo = (1u128 << bit(h_lo, 0, 0))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 2, 1))
                | (1u128 << bit(h_lo, 2, 2))
                | (1u128 << bit(h_lo, 2, 3))
                | (1u128 << bit(h_lo, 3, 0))
                | (1u128 << bit(h_lo, 3, 2));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(1);
            cols[1] = ColBand2::MidEven;
            cols[2] = ColBand2::Top(0);
            cols[3] = ColBand2::Top(0);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(!four(h_lo, mine_lo | (1u128 << bit(h_lo, 0, 2))), "raw mine_lo alone must NOT stop (0,2)");
            let plan = band_aftereven_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("p_sure_lo Rule A must stop odd col 0 at (0,2) and certify win=true even with skip_if_plain=true!");
            assert_eq!(plan.n_stops, 1);
            assert_eq!(plan.stop_row[0], 2);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let mut cm = (1u128 << bit(h, 1, 0))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 1, 3))
                    | (1u128 << bit(h, 2, 0))
                    | (1u128 << bit(h, 3, 1))
                    | (1u128 << bit(h, 3, 3));
                let mut co = (1u128 << bit(h, 0, 0))
                    | (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 2, 1))
                    | (1u128 << bit(h, 2, 2))
                    | (1u128 << bit(h, 2, 3))
                    | (1u128 << bit(h, 3, 0))
                    | (1u128 << bit(h, 3, 2));
                for r in k..h {
                    if (r - k) % 2 == 0 {
                        cm |= 1u128 << bit(h, 2, r);
                        co |= 1u128 << bit(h, 3, r);
                    } else {
                        co |= 1u128 << bit(h, 2, r);
                        cm |= 1u128 << bit(h, 3, r);
                    }
                }
                assert!(!four(h, cm) && !four(h, co), "initial concrete board must be non-terminal");
                let heights = [1, 4, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_concrete(w, h, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 6 p_sure_lo Rule A + win=true concrete replay must pass!");
                assert_eq!(draws, 0, "win=true with n_stops>=1 must have ZERO draws!");
                assert!(stats.def_wins > 0);
            }
        }
        // Case 7: `win = true`, `n_odd = 2` (NO `Low` cols — `Top(1)` pair `(1, 2)`!), `n_stops = 0`,
        // winning via `ptop_win` (`K + 2m - 1`, row 2 in `Top`), with `skip_if_plain = true`.
        {
            let (w, k, t) = (4u32, 4u32, 2u32);
            let h_lo = k + 4;
            // cols = [MidUsed (Q at 3, shifted=1), Top(1), Top(1), MidEven]
            let mine_lo = (1u128 << bit(h_lo, 0, 0))
                | (1u128 << bit(h_lo, 0, 2))
                | (1u128 << bit(h_lo, 1, 1))
                | (1u128 << bit(h_lo, 1, 3))
                | (1u128 << bit(h_lo, 2, 1))
                | (1u128 << bit(h_lo, 2, 3))
                | (1u128 << bit(h_lo, 3, 0))
                | (1u128 << bit(h_lo, 3, 1))
                | (1u128 << bit(h_lo, 3, 3));
            let opp_lo = (1u128 << bit(h_lo, 0, 1))
                | (1u128 << bit(h_lo, 0, 3))
                | (1u128 << bit(h_lo, 1, 0))
                | (1u128 << bit(h_lo, 1, 2))
                | (1u128 << bit(h_lo, 2, 0))
                | (1u128 << bit(h_lo, 2, 2))
                | (1u128 << bit(h_lo, 3, 2));
            let mine_top = (1u128 << bit(t + 3, 1, 3)) | (1u128 << bit(t + 3, 2, 3));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidUsed;
            cols[1] = ColBand2::Top(1);
            cols[2] = ColBand2::Top(1);
            cols[3] = ColBand2::MidEven;
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top: 0, shifted: 0b0001, loose: 0, cols };
            let (ps_lo, ps_top, _, _) = p_sure_basic_raw(w, h_lo, k, t, &key);
            assert!(!four(h_lo, ps_lo) && !four(t + 3, ps_top), "raw p_sure must not already win on Case 7");
            let plan = band_aftereven_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("Case 7 win=true BaseInverse (n_odd=2, n_stops=0, no Low cols) must succeed with skip_if_plain=true!");
            assert_eq!(plan.n_stops, 0);
            assert_eq!(plan.bi_mate[1], 2);
            assert_eq!(plan.bi_mate[2], 1);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let mut cm = (1u128 << bit(h, 0, 0))
                    | (1u128 << bit(h, 0, 2))
                    | (1u128 << bit(h, 1, 1))
                    | (1u128 << bit(h, 1, 3))
                    | (1u128 << bit(h, 2, 1))
                    | (1u128 << bit(h, 2, 3))
                    | (1u128 << bit(h, 3, 0))
                    | (1u128 << bit(h, 3, 1))
                    | (1u128 << bit(h, 3, 3));
                let mut co = (1u128 << bit(h, 0, 1))
                    | (1u128 << bit(h, 0, 3))
                    | (1u128 << bit(h, 1, 0))
                    | (1u128 << bit(h, 1, 2))
                    | (1u128 << bit(h, 2, 0))
                    | (1u128 << bit(h, 2, 2))
                    | (1u128 << bit(h, 3, 2));
                for r in k..(k + 2 * m) {
                    if (r - k) % 2 == 0 {
                        co |= (1u128 << bit(h, 1, r)) | (1u128 << bit(h, 2, r));
                    } else {
                        cm |= (1u128 << bit(h, 1, r)) | (1u128 << bit(h, 2, r));
                    }
                }
                cm |= (1u128 << bit(h, 1, k + 2 * m)) | (1u128 << bit(h, 2, k + 2 * m));
                // `MidUsed` at height K+2: col 0 has `P` at K=4 and `P` at K+1=5 (from MidOdd shifted).
                cm |= 1u128 << bit(h, 0, k);
                cm |= 1u128 << bit(h, 0, k + 1);
                assert!(!four(h, cm) && !four(h, co), "Case 7 initial concrete board must be non-terminal");
                let heights = [(k + 2) as u8, (k + 2 * m + 1) as u8, (k + 2 * m + 1) as u8, k as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut plan_r = plan.clone();
                plan_r.bi_trig_h[1] = (k + 2 * m + 1) as u8;
                plan_r.bi_trig_h[2] = (k + 2 * m + 1) as u8;
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_concrete(w, h, cm, co, heights, &plan_r, 0b0110, &mut seen, &mut stats, &mut draws)
                    .expect("Case 7 win=true BaseInverse concrete replay must pass!");
                assert_eq!(draws, 0, "Case 7 win=true BaseInverse must have ZERO draws!");
                assert!(stats.def_wins > 0);
            }
        }
    }

    fn verify_band_aftereven_plus_concrete(
        w: u32,
        h: u32,
        k: u32,
        m_val: u32,
        mine: u128,
        opp: u128,
        heights: [u8; MAX_BAND_W],
        plan: &AfterevenPlusPlan,
        bi_active: u16,
        seen: &mut std::collections::HashSet<(u128, u128, u16), std::hash::BuildHasherDefault<FxHasher>>,
        stats: &mut ReplayStats,
        draws: &mut u64,
    ) -> Result<(), String> {
        if !seen.insert((mine, opp, bi_active)) {
            return Ok(());
        }
        stats.tce_nodes += 1;
        let mut moved = false;
        for c in 0..w {
            let ci = c as usize;
            let hc = heights[ci] as u32;
            if hc >= h {
                continue;
            }
            moved = true;
            let opp1 = opp | (1u128 << bit(h, c, hc));
            if four(h, opp1) {
                return Err(format!(
                    "SOUNDNESS BUG in BandAftereven+: opp wins at col {} row {} (h={}, m={})!",
                    c, hc, h, m_val
                ));
            }
            let mut h1 = heights;
            h1[ci] += 1;
            let trig_r = if plan.bi_trig_h[ci] != 255 {
                plan.bi_trig_h[ci] as u32
            } else if plan.bi_trig_h_top[ci] != 255 {
                k + 2 * m_val + plan.bi_trig_h_top[ci] as u32
            } else {
                u32::MAX
            };
            let (dc, next_bi) = if ((plan.ce_stop_mask >> ci) & 1) == 0
                && ((bi_active >> ci) & 1) != 0
                && hc == trig_r
            {
                let mate = plan.bi_mate[ci] as usize;
                (mate, active_clr(bi_active, ci, mate))
            } else {
                (ci, bi_active)
            };
            let hdc = h1[dc] as u32;
            if hdc >= h {
                return Err(format!(
                    "SOUNDNESS BUG in BandAftereven+: reply col {} full ({}/{}, opp col {} row {}, bi_active={:#x})!",
                    dc, hdc, h, c, hc, bi_active
                ));
            }
            let mine2 = mine | (1u128 << bit(h, dc as u32, hdc));
            if four(h, mine2) {
                stats.def_wins += 1;
                continue;
            }
            h1[dc] += 1;
            verify_band_aftereven_plus_concrete(
                w, h, k, m_val, mine2, opp1, h1, plan, next_bi, seen, stats, draws,
            )?;
        }
        if !moved {
            *draws += 1;
        }
        Ok(())
    }

    #[test]
    fn band_aftereven_plus_exhaustive_concrete_replay() {
        let fill_alt_top = |h: u32, to: u32, c: u32, from: u32, start_p: bool, cm: &mut u128, co: &mut u128| {
            for r in from..to {
                if ((r - from) % 2 == 0) == start_p {
                    *cm |= 1u128 << bit(h, c, r);
                } else {
                    *co |= 1u128 << bit(h, c, r);
                }
            }
        };

        // Case 1: `Low(K - 1)` odd col stopped at `sr = K = 4` (downward diagonal `(0,4)-(1,3)-(2,2)-(3,1)`).
        // Tests both `win = false` and `win = true` with zero draws across m = 2, 3, 4.
        {
            let (w, k, t) = (4u32, 4u32, 0u32);
            let h_lo = k + 4;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            // col 0: Low(3) [P, Q, P]
            mine_lo |= (1u128 << bit(h_lo, 0, 0)) | (1u128 << bit(h_lo, 0, 2));
            opp_lo |= 1u128 << bit(h_lo, 0, 1);
            // col 1: Top(0) [Q, P, Q, P] (r3=P)
            opp_lo |= (1u128 << bit(h_lo, 1, 0)) | (1u128 << bit(h_lo, 1, 2));
            mine_lo |= (1u128 << bit(h_lo, 1, 1)) | (1u128 << bit(h_lo, 1, 3));
            // col 2: Top(0) [P, Q, P, Q] (r3=Q)
            mine_lo |= (1u128 << bit(h_lo, 2, 0)) | (1u128 << bit(h_lo, 2, 2));
            opp_lo |= (1u128 << bit(h_lo, 2, 1)) | (1u128 << bit(h_lo, 2, 3));
            // col 3: Top(0) [P, P, Q, Q] (r3=Q)
            mine_lo |= (1u128 << bit(h_lo, 3, 0)) | (1u128 << bit(h_lo, 3, 1));
            opp_lo |= (1u128 << bit(h_lo, 3, 2)) | (1u128 << bit(h_lo, 3, 3));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(3);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(band_aftereven_plan(w, h_lo, k, t, &key, true, false, None).is_none(), "V3 AE must fail (sr=K)");
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 1 must stop Low(K-1) at sr=K!");
            assert_eq!(plan.n_stops, 1);
            assert_eq!(plan.stop_row[0], 4);
            assert_eq!(plan.ce_stop_mask & 1, 1);
            let plan_draw = band_aftereven_plus_plan(w, h_lo, k, t, &key, false, true, None)
                .expect("AE+ Case 1 draw mode must succeed!");
            assert_eq!(plan_draw.stop_row[0], 4);
            for &m in &[2u32, 3u32, 4u32] {
                let h = k + 2 * m + t;
                let mut cm = 0u128;
                let mut co = 0u128;
                cm |= (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 0, 2));
                co |= 1u128 << bit(h, 0, 1);
                co |= (1u128 << bit(h, 1, 0)) | (1u128 << bit(h, 1, 2));
                cm |= (1u128 << bit(h, 1, 1)) | (1u128 << bit(h, 1, 3));
                fill_alt_top(h, h, 1, k, false, &mut cm, &mut co);
                cm |= (1u128 << bit(h, 2, 0)) | (1u128 << bit(h, 2, 2));
                co |= (1u128 << bit(h, 2, 1)) | (1u128 << bit(h, 2, 3));
                fill_alt_top(h, h, 2, k, true, &mut cm, &mut co);
                cm |= (1u128 << bit(h, 3, 0)) | (1u128 << bit(h, 3, 1));
                co |= (1u128 << bit(h, 3, 2)) | (1u128 << bit(h, 3, 3));
                fill_alt_top(h, h, 3, k, true, &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "Case 1 initial board must be non-terminal");
                let heights = [3, h as u8, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 1 Low(K-1)->K concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Case 2: Even `Low(2)` stopped at `sr = K + 1 = 5` (diagonal `(0,5)-(1,4)-(2,3)-(3,2)`, `win = true`).
        {
            let (w, k, t) = (4u32, 4u32, 0u32);
            let h_lo = k + 4;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            // col 0: Low(2) [P, Q]
            mine_lo |= 1u128 << bit(h_lo, 0, 0);
            opp_lo |= 1u128 << bit(h_lo, 0, 1);
            // col 1: Top(0) [P, Q, P, Q] (P at 4,6)
            mine_lo |= (1u128 << bit(h_lo, 1, 0)) | (1u128 << bit(h_lo, 1, 2));
            opp_lo |= (1u128 << bit(h_lo, 1, 1)) | (1u128 << bit(h_lo, 1, 3));
            // col 2: Top(0) [Q, P, Q, P] (P at 5,7)
            opp_lo |= (1u128 << bit(h_lo, 2, 0)) | (1u128 << bit(h_lo, 2, 2));
            mine_lo |= (1u128 << bit(h_lo, 2, 1)) | (1u128 << bit(h_lo, 2, 3));
            // col 3: Top(0) [Q, P, P, P] (P at 2, 5, 7)
            opp_lo |= 1u128 << bit(h_lo, 3, 0);
            mine_lo |= (1u128 << bit(h_lo, 3, 1)) | (1u128 << bit(h_lo, 3, 2)) | (1u128 << bit(h_lo, 3, 3));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(2);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 2 (sr=K+1) must stop Low(2)!");
            assert_eq!(plan.stop_row[0], 5);
            assert_eq!(plan.ce_stop_mask & 1, 1);
            for &m in &[2u32, 3u32, 4u32] {
                let h = k + 2 * m + t;
                let mut cm = 0u128;
                let mut co = 0u128;
                cm |= 1u128 << bit(h, 0, 0);
                co |= 1u128 << bit(h, 0, 1);
                cm |= (1u128 << bit(h, 1, 0)) | (1u128 << bit(h, 1, 2));
                co |= (1u128 << bit(h, 1, 1)) | (1u128 << bit(h, 1, 3));
                fill_alt_top(h, h, 1, k, true, &mut cm, &mut co);
                co |= (1u128 << bit(h, 2, 0)) | (1u128 << bit(h, 2, 2));
                cm |= (1u128 << bit(h, 2, 1)) | (1u128 << bit(h, 2, 3));
                fill_alt_top(h, h, 2, k, false, &mut cm, &mut co);
                co |= 1u128 << bit(h, 3, 0);
                cm |= (1u128 << bit(h, 3, 1)) | (1u128 << bit(h, 3, 2)) | (1u128 << bit(h, 3, 3));
                fill_alt_top(h, h, 3, k, false, &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "Case 2 initial board must be non-terminal");
                let heights = [2, h as u8, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 2 (sr=K+1) failed!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Case 3: `Low(K - 1)` odd col NOT stopped at K (paired in BI with col 4 `Low(3)`),
        // post-trigger stopped at `sr = K + 1 = 5`. Plus negative test when Q wins at `(0, K = 4)`.
        {
            let (w, k, t) = (5u32, 4u32, 0u32);
            let h_lo = k + 4;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            // col 0: Low(3) [Q, P, Q]
            opp_lo |= (1u128 << bit(h_lo, 0, 0)) | (1u128 << bit(h_lo, 0, 2));
            mine_lo |= 1u128 << bit(h_lo, 0, 1);
            // col 4: Low(3) [P, Q, P]
            mine_lo |= (1u128 << bit(h_lo, 4, 0)) | (1u128 << bit(h_lo, 4, 2));
            opp_lo |= 1u128 << bit(h_lo, 4, 1);
            // Diagonal (0,5)-(1,4)-(2,3)-(3,2): cols 1..3 are Top(0)
            mine_lo |= (1u128 << bit(h_lo, 1, 0)) | (1u128 << bit(h_lo, 1, 2));
            opp_lo |= (1u128 << bit(h_lo, 1, 1)) | (1u128 << bit(h_lo, 1, 3));
            opp_lo |= (1u128 << bit(h_lo, 2, 0)) | (1u128 << bit(h_lo, 2, 2));
            mine_lo |= (1u128 << bit(h_lo, 2, 1)) | (1u128 << bit(h_lo, 2, 3));
            opp_lo |= 1u128 << bit(h_lo, 3, 0);
            mine_lo |= (1u128 << bit(h_lo, 3, 1)) | (1u128 << bit(h_lo, 3, 2)) | (1u128 << bit(h_lo, 3, 3));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Low(3);
            cols[4] = ColBand2::Low(3);
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 3 must pair (0,4) in BI and post-trigger stop col 0 at K+1!");
            assert_eq!(plan.bi_mate[0], 4);
            assert_eq!(plan.bi_mate[4], 0);
            assert_eq!(plan.ce_stop_mask & 1, 0, "col 0 must remain BI-active!");
            assert_eq!(plan.stop_row[0], 5);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let mut cm = 0u128;
                let mut co = 0u128;
                co |= (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 0, 2));
                cm |= 1u128 << bit(h, 0, 1);
                cm |= (1u128 << bit(h, 4, 0)) | (1u128 << bit(h, 4, 2));
                co |= 1u128 << bit(h, 4, 1);
                cm |= (1u128 << bit(h, 1, 0)) | (1u128 << bit(h, 1, 2));
                co |= (1u128 << bit(h, 1, 1)) | (1u128 << bit(h, 1, 3));
                fill_alt_top(h, h, 1, k, true, &mut cm, &mut co);
                co |= (1u128 << bit(h, 2, 0)) | (1u128 << bit(h, 2, 2));
                cm |= (1u128 << bit(h, 2, 1)) | (1u128 << bit(h, 2, 3));
                fill_alt_top(h, h, 2, k, false, &mut cm, &mut co);
                co |= 1u128 << bit(h, 3, 0);
                cm |= (1u128 << bit(h, 3, 1)) | (1u128 << bit(h, 3, 2)) | (1u128 << bit(h, 3, 3));
                fill_alt_top(h, h, 3, k, false, &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "Case 3 initial board must be non-terminal");
                let heights = [3, h as u8, h as u8, h as u8, 3, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(
                    w, h, k, m, cm, co, heights, &plan, (1u16 << 0) | (1u16 << 4), &mut seen, &mut stats, &mut draws,
                ).expect("Case 3 Low(K-1) BI + post-trigger stop K+1 must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
            // Negative test: diagonal Q win at (0, 4) via (1,3)=Q, (2,2)=Q, (3,1)=Q.
            let bad_m = mine_lo & !(1u128 << bit(h_lo, 3, 1));
            let bad_o = opp_lo | (1u128 << bit(h_lo, 3, 1));
            let bad_key = BandKey2 { mine_lo: bad_m, opp_lo: bad_o, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            assert!(
                band_aftereven_plus_plan(w, h_lo, k, t, &bad_key, false, false, None).is_none(),
                "Case 3 negative: v_lo MUST catch Q diagonal win at (0, K=4)!"
            );
        }

        // Case 4: `MidLoose` stopped at `sr = K + 1 = 5`, plus negative test when Q wins at `(0, K = 4)`.
        {
            let (w, k, t) = (4u32, 4u32, 0u32);
            let h_lo = k + 4;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            // col 0: MidLoose [P, Q, P, Q]
            mine_lo |= (1u128 << bit(h_lo, 0, 0)) | (1u128 << bit(h_lo, 0, 2));
            opp_lo |= (1u128 << bit(h_lo, 0, 1)) | (1u128 << bit(h_lo, 0, 3));
            // Diagonal (0,5)-(1,4)-(2,3)-(3,2)
            mine_lo |= (1u128 << bit(h_lo, 1, 0)) | (1u128 << bit(h_lo, 1, 2));
            opp_lo |= (1u128 << bit(h_lo, 1, 1)) | (1u128 << bit(h_lo, 1, 3));
            opp_lo |= (1u128 << bit(h_lo, 2, 0)) | (1u128 << bit(h_lo, 2, 2));
            mine_lo |= (1u128 << bit(h_lo, 2, 1)) | (1u128 << bit(h_lo, 2, 3));
            opp_lo |= 1u128 << bit(h_lo, 3, 0);
            mine_lo |= (1u128 << bit(h_lo, 3, 1)) | (1u128 << bit(h_lo, 3, 2)) | (1u128 << bit(h_lo, 3, 3));
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidLoose;
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 1, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 4 must stop MidLoose at K+1!");
            assert_eq!(plan.stop_row[0], 5);
            assert_eq!(plan.ce_stop_mask & 1, 1);
            for &m in &[2u32, 3u32, 4u32] {
                let h = k + 2 * m + t;
                let mut cm = 0u128;
                let mut co = 0u128;
                cm |= (1u128 << bit(h, 0, 0)) | (1u128 << bit(h, 0, 2));
                co |= (1u128 << bit(h, 0, 1)) | (1u128 << bit(h, 0, 3));
                cm |= (1u128 << bit(h, 1, 0)) | (1u128 << bit(h, 1, 2));
                co |= (1u128 << bit(h, 1, 1)) | (1u128 << bit(h, 1, 3));
                fill_alt_top(h, h, 1, k, true, &mut cm, &mut co);
                co |= (1u128 << bit(h, 2, 0)) | (1u128 << bit(h, 2, 2));
                cm |= (1u128 << bit(h, 2, 1)) | (1u128 << bit(h, 2, 3));
                fill_alt_top(h, h, 2, k, false, &mut cm, &mut co);
                co |= 1u128 << bit(h, 3, 0);
                cm |= (1u128 << bit(h, 3, 1)) | (1u128 << bit(h, 3, 2)) | (1u128 << bit(h, 3, 3));
                fill_alt_top(h, h, 3, k, false, &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "Case 4 initial board must be non-terminal");
                let heights = [4, h as u8, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 4 MidLoose->K+1 concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
            // Negative test: diagonal Q win at (0, 4) via (1,3)=Q, (2,2)=Q, (3,1)=Q.
            let bad_m = mine_lo & !(1u128 << bit(h_lo, 3, 1));
            let bad_o = opp_lo | (1u128 << bit(h_lo, 3, 1));
            let bad_key = BandKey2 { mine_lo: bad_m, opp_lo: bad_o, mine_top: 0, opp_top: 0, shifted: 0, loose: 1, cols };
            assert!(
                band_aftereven_plus_plan(w, h_lo, k, t, &bad_key, false, false, None).is_none(),
                "Case 4 negative: v_lo MUST catch Q win at MidLoose (0, K=4)!"
            );
        }

        let set_str = |h: u32, c: u32, s: &str, cm: &mut u128, co: &mut u128| {
            for (r, b) in s.bytes().enumerate() {
                if b == b'P' {
                    *cm |= 1u128 << bit(h, c, r as u32);
                } else {
                    *co |= 1u128 << bit(h, c, r as u32);
                }
            }
        };

        // Case 5: `def_ce_mid` Rule B diagonal line `(0,4)-(1,5)-(2,6)-(3,7)` killing Q horizontal threat at `Top` row `3 + 0`.
        // `w = 4, k = 4, t = 2`, `cols = [Top(2), MidEven, Top(2), MidEven]` (tests both `r=K+1` and `r=K+3` in `ok_top`!).
        {
            let (w, k, t) = (4u32, 4u32, 2u32);
            let h_lo = k + 4;
            let h_top = t + 3;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            let mut mine_top = 0u128;
            let mut opp_top = 0u128;
            set_str(h_lo, 0, "PPPQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 1, "PPQP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 2, "PPQQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 3, "QQPP", &mut mine_lo, &mut opp_lo);
            for &c in &[0u32, 2u32] {
                opp_top |= 1u128 << bit(h_top, c, 3);
                mine_top |= 1u128 << bit(h_top, c, 4);
            }
            let mut cols = [ColBand2::Top(2); MAX_BAND_W];
            cols[1] = ColBand2::MidEven;
            cols[3] = ColBand2::MidEven;
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted: 0, loose: 0, cols };
            assert!(
                band_aftereven_plan(w, h_lo, k, t, &key, true, false, None).is_none(),
                "V3 AE must fail Case 5 (needs def_ce_mid at (1,5) and (3,7))!"
            );
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 5 def_ce_mid Rule B must kill Top 3+0 horizontal threat!");
            assert!(plan.n_ae_killed > 0, "Case 5 must kill threat lines via def_ce_mid Rule B!");
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let base = k + 2 * m;
                let mut cm = 0u128;
                let mut co = 0u128;
                set_str(h, 0, "PPPQ", &mut cm, &mut co);
                fill_alt_top(h, base, 0, k, true, &mut cm, &mut co);
                co |= 1u128 << bit(h, 0, base);
                cm |= 1u128 << bit(h, 0, base + 1);
                set_str(h, 1, "PPQP", &mut cm, &mut co);
                set_str(h, 2, "PPQQ", &mut cm, &mut co);
                fill_alt_top(h, base, 2, k, true, &mut cm, &mut co);
                co |= 1u128 << bit(h, 2, base);
                cm |= 1u128 << bit(h, 2, base + 1);
                set_str(h, 3, "QQPP", &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "Case 5 initial board must be non-terminal");
                let heights = [h as u8, 4, h as u8, 4, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 5 def_ce_mid Rule B concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Case 6: `Top(tt)` odd-rem Rule A trial stop (`T = 4, tt = 1 -> top_stop_row = 2`, removing odd col!).
        {
            let (w, k, t) = (4u32, 4u32, 4u32);
            let h_lo = k + 4;
            let h_top = t + 3;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            let mut mine_top = 0u128;
            let mut opp_top = 0u128;
            set_str(h_lo, 0, "PQPQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 1, "PQPQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 2, "QPQP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 3, "QPQP", &mut mine_lo, &mut opp_lo);
            // col 0: Top(1) "Q"
            opp_top |= 1u128 << bit(h_top, 0, 3);
            // col 1: Top(4) "QQPQ", col 2: "QPPQ", col 3: "PQPP"
            opp_top |= (1u128 << bit(h_top, 1, 3)) | (1u128 << bit(h_top, 1, 4)) | (1u128 << bit(h_top, 1, 6));
            mine_top |= 1u128 << bit(h_top, 1, 5);
            opp_top |= (1u128 << bit(h_top, 2, 3)) | (1u128 << bit(h_top, 2, 6));
            mine_top |= (1u128 << bit(h_top, 2, 4)) | (1u128 << bit(h_top, 2, 5));
            mine_top |= (1u128 << bit(h_top, 3, 3)) | (1u128 << bit(h_top, 3, 5)) | (1u128 << bit(h_top, 3, 6));
            opp_top |= 1u128 << bit(h_top, 3, 4);
            let mut cols = [ColBand2::Top(4); MAX_BAND_W];
            cols[0] = ColBand2::Top(1);
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 6 must stop odd Top(1) at top_stop_row=2!");
            assert_eq!(plan.top_stop_mask & 1, 1);
            assert_eq!(plan.top_stop_row[0], 2);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let base = k + 2 * m;
                let mut cm = 0u128;
                let mut co = 0u128;
                set_str(h, 0, "PQPQ", &mut cm, &mut co);
                fill_alt_top(h, base, 0, k, true, &mut cm, &mut co);
                set_str(h, 1, "PQPQ", &mut cm, &mut co);
                fill_alt_top(h, base, 1, k, true, &mut cm, &mut co);
                set_str(h, 2, "QPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 2, k, false, &mut cm, &mut co);
                set_str(h, 3, "QPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 3, k, false, &mut cm, &mut co);
                co |= 1u128 << bit(h, 0, base);
                co |= (1u128 << bit(h, 1, base)) | (1u128 << bit(h, 1, base + 1)) | (1u128 << bit(h, 1, base + 3));
                cm |= 1u128 << bit(h, 1, base + 2);
                co |= (1u128 << bit(h, 2, base)) | (1u128 << bit(h, 2, base + 3));
                cm |= (1u128 << bit(h, 2, base + 1)) | (1u128 << bit(h, 2, base + 2));
                cm |= (1u128 << bit(h, 3, base)) | (1u128 << bit(h, 3, base + 2)) | (1u128 << bit(h, 3, base + 3));
                co |= 1u128 << bit(h, 3, base + 1);
                assert!(!four(h, cm) && !four(h, co), "Case 6 initial board must be non-terminal");
                let heights = [(base + 1) as u8, h as u8, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 6 Top(1) odd-rem stop concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Case 7: `MidUsed(has_q_k1 && is_lo)` winning via `ptop_win` at `Top` row `2 = K + 2m - 1` (`T = 4`).
        {
            let (w, k, t) = (4u32, 4u32, 4u32);
            let h_lo = k + 4;
            let h_top = t + 3;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            // PPQQ/QQPP low zone (col 0 has Q@3 -> MidUsed, loose=1!)
            set_str(h_lo, 0, "PQPQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 1, "PQPQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 2, "QPQP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 3, "QPQP", &mut mine_lo, &mut opp_lo);
            // Top diagonal (0,2)-(1,3)-(2,4)-(3,5): col 1 "PQQP", col 2 "PPQP", col 3 "QQPQ"
            let mut mine_top = 0u128;
            let mut opp_top = 0u128;
            mine_top |= (1u128 << bit(h_top, 1, 3)) | (1u128 << bit(h_top, 1, 6));
            opp_top |= (1u128 << bit(h_top, 1, 4)) | (1u128 << bit(h_top, 1, 5));
            opp_top |= 1u128 << bit(h_top, 2, 5);
            mine_top |= (1u128 << bit(h_top, 2, 3)) | (1u128 << bit(h_top, 2, 4)) | (1u128 << bit(h_top, 2, 6));
            opp_top |= (1u128 << bit(h_top, 3, 3)) | (1u128 << bit(h_top, 3, 4)) | (1u128 << bit(h_top, 3, 6));
            mine_top |= 1u128 << bit(h_top, 3, 5);
            let mut cols = [ColBand2::Top(4); MAX_BAND_W];
            cols[0] = ColBand2::MidUsed;
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted: 0, loose: 1, cols };
            let (ps_lo, ps_top, _, _) = p_sure_basic_raw(w, h_lo, k, t, &key);
            assert!(!four(h_lo, ps_lo) && !four(t + 3, ps_top), "raw p_sure must NOT already win Case 7!");
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 7 MidUsed(q,lo) win at Top row 2 must succeed!");
            assert_eq!(plan.n_stops, 0);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let base = k + 2 * m;
                let mut cm = 0u128;
                let mut co = 0u128;
                set_str(h, 0, "PQPQQP", &mut cm, &mut co);
                set_str(h, 1, "PQPQ", &mut cm, &mut co);
                fill_alt_top(h, base, 1, k, true, &mut cm, &mut co);
                set_str(h, 2, "QPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 2, k, false, &mut cm, &mut co);
                set_str(h, 3, "QPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 3, k, false, &mut cm, &mut co);
                cm |= (1u128 << bit(h, 1, base)) | (1u128 << bit(h, 1, base + 3));
                co |= (1u128 << bit(h, 1, base + 1)) | (1u128 << bit(h, 1, base + 2));
                co |= 1u128 << bit(h, 2, base + 2);
                cm |= (1u128 << bit(h, 2, base)) | (1u128 << bit(h, 2, base + 1)) | (1u128 << bit(h, 2, base + 3));
                co |= (1u128 << bit(h, 3, base)) | (1u128 << bit(h, 3, base + 1)) | (1u128 << bit(h, 3, base + 3));
                cm |= 1u128 << bit(h, 3, base + 2);
                assert!(!four(h, cm) && !four(h, co), "Case 7 initial board must be non-terminal");
                let heights = [(k + 2) as u8, h as u8, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 7 MidUsed(q,lo) win at Top row 2 concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Case 8: Deterministic PRNG concrete-replay soundness fuzzer across `w = 4, k = 4, t in {0, 2, 4}`,
        // testing both `win = false` and `win = true` with `Low`, `MidLoose`, `MidEven`, `MidUsed`, `Top`.
        {
            let mut rng: u64 = 0x9E37_79B9_7F4A_7C15;
            let mut next_u64 = || -> u64 {
                rng ^= rng << 13;
                rng ^= rng >> 7;
                rng ^= rng << 17;
                rng
            };
            let (w, k) = (4u32, 4u32);
            let h_lo = k + 4;
            let mut tested_plans = 0usize;
            let mut tested_t = [0usize; 3];
            let mut tested_win = [0usize; 2];
            let mut tested_stops = 0usize;
            let mut tested_top_stops = 0usize;
            let mut tested_ae_killed = 0usize;
            let mut tested_m3 = 0usize;
            for iter in 0..80_000usize {
                if tested_plans >= 120 && tested_t[0] >= 10 && tested_t[1] >= 10 && tested_t[2] >= 10
                    && tested_win[0] >= 20 && tested_win[1] >= 20
                {
                    break;
                }
                let t_idx = iter % 3;
                let t = (t_idx as u32) * 2;
                let h_top = t + 3;
                let win = ((iter / 3) & 1) != 0;
                let mut mine_lo = 0u128;
                let mut opp_lo = 0u128;
                let mut mine_top = 0u128;
                let mut opp_top = 0u128;
                let mut loose = 0u16;
                let mut cols = [ColBand2::Top(0); MAX_BAND_W];
                let mut col_lo_h = [0u32; 4];
                let mut col_top_tt = [0u32; 4];
                let mut est_empty = 0u32;
                for c in 0..w {
                    let ci = c as usize;
                    let kind = (next_u64() % 10) as u32;
                    let lo_h;
                    let mut tt_val = 0u32;
                    match kind {
                        0..=2 => {
                            let r = 1 + ((next_u64() % 3) as u32); // Low(1..=3)
                            cols[ci] = ColBand2::Low(r as u8);
                            lo_h = r;
                            est_empty += (k - r) + 2 + t;
                        }
                        3 => {
                            cols[ci] = ColBand2::MidLoose;
                            lo_h = k;
                            loose |= 1u16 << c;
                            est_empty += 2 + t;
                        }
                        4 => {
                            cols[ci] = ColBand2::MidEven;
                            lo_h = k;
                            est_empty += t;
                        }
                        5 => {
                            cols[ci] = ColBand2::MidUsed;
                            lo_h = k;
                            loose |= 1u16 << c;
                            est_empty += 2 + t;
                        }
                        _ => {
                            let min_tt = t.saturating_sub(2);
                            let span = t - min_tt + 1;
                            tt_val = min_tt + ((next_u64() % (span as u64)) as u32);
                            cols[ci] = ColBand2::Top(tt_val as u8);
                            lo_h = k;
                            est_empty += t - tt_val;
                        }
                    }
                    col_lo_h[ci] = lo_h;
                    col_top_tt[ci] = tt_val;
                    for r in 0..lo_h {
                        let is_p = if r == k - 1 && matches!(cols[ci], ColBand2::MidLoose | ColBand2::MidUsed) {
                            false
                        } else if r == k - 1 && matches!(cols[ci], ColBand2::MidEven) {
                            true
                        } else {
                            (next_u64() & 1) != 0
                        };
                        if is_p {
                            mine_lo |= 1u128 << bit(h_lo, c, r);
                        } else {
                            opp_lo |= 1u128 << bit(h_lo, c, r);
                        }
                    }
                    if matches!(cols[ci], ColBand2::Top(_)) {
                        for tr in 0..tt_val {
                            if (next_u64() & 1) != 0 {
                                mine_top |= 1u128 << bit(h_top, c, 3 + tr);
                            } else {
                                opp_top |= 1u128 << bit(h_top, c, 3 + tr);
                            }
                        }
                    }
                }
                if est_empty > 9 {
                    continue;
                }
                if four(h_lo, mine_lo) || four(h_lo, opp_lo)
                    || (t >= 2 && (four(h_top, mine_top) || four(h_top, opp_top)))
                {
                    continue;
                }
                let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted: 0, loose, cols };
                let Some(plan) = band_aftereven_plus_plan(w, h_lo, k, t, &key, win, true, None) else {
                    continue;
                };
                // Verify concrete board at m = 2 (and m = 3 for first 30 hits).
                let max_m = if tested_m3 < 30 { 3u32 } else { 2u32 };
                let mut skipped_init_four = false;
                for m in 2..=max_m {
                    let h = k + 2 * m + t;
                    let base = k + 2 * m;
                    let mut cm = 0u128;
                    let mut co = 0u128;
                    let mut heights = [0u8; MAX_BAND_W];
                    for c in 0..w {
                        let ci = c as usize;
                        for r in 0..col_lo_h[ci] {
                            let b_lo = bit(h_lo, c, r);
                            if ((mine_lo >> b_lo) & 1) != 0 {
                                cm |= 1u128 << bit(h, c, r);
                            } else {
                                co |= 1u128 << bit(h, c, r);
                            }
                        }
                        let has_q_k1 = ((opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                        let is_lo = ((loose >> c) & 1) != 0;
                        match cols[ci] {
                            ColBand2::Low(r) => heights[ci] = r,
                            ColBand2::MidLoose => heights[ci] = k as u8,
                            ColBand2::MidEven => {
                                fill_alt_top(h, base, c, k, has_q_k1, &mut cm, &mut co);
                                heights[ci] = base as u8;
                            }
                            ColBand2::MidUsed => {
                                if is_lo {
                                    // Q@k, P@k+1 (matches Case 7)
                                    co |= 1u128 << bit(h, c, k);
                                    cm |= 1u128 << bit(h, c, k + 1);
                                } else {
                                    // P@k, Q@k+1
                                    cm |= 1u128 << bit(h, c, k);
                                    co |= 1u128 << bit(h, c, k + 1);
                                }
                                heights[ci] = (k + 2) as u8;
                            }
                            ColBand2::Top(tt) => {
                                fill_alt_top(h, base, c, k, has_q_k1, &mut cm, &mut co);
                                for tr in 0..(tt as u32) {
                                    let b_t = bit(h_top, c, 3 + tr);
                                    if ((mine_top >> b_t) & 1) != 0 {
                                        cm |= 1u128 << bit(h, c, base + tr);
                                    } else {
                                        co |= 1u128 << bit(h, c, base + tr);
                                    }
                                }
                                heights[ci] = (base + col_top_tt[ci]) as u8;
                            }
                            _ => unreachable!(),
                        }
                    }
                    if four(h, cm) || four(h, co) {
                        skipped_init_four = true;
                        break;
                    }
                    let mut bi_active = 0u16;
                    for c in 0..w as usize {
                        if plan.bi_mate[c] != 255 && ((plan.ce_stop_mask >> c) & 1) == 0 && ((plan.top_stop_mask >> c) & 1) == 0 {
                            bi_active |= 1u16 << c;
                        }
                    }
                    let mut seen = Default::default();
                    let mut stats = ReplayStats::default();
                    let mut draws = 0u64;
                    verify_band_aftereven_plus_concrete(
                        w, h, k, m, cm, co, heights, &plan, bi_active, &mut seen, &mut stats, &mut draws,
                    )
                    .unwrap_or_else(|e| {
                        panic!(
                            "AE+ fuzzer FAILED (iter={}, t={}, win={}, m={}, key={:?}, plan={:?}): {}",
                            iter, t, win, m, key, plan, e
                        )
                    });
                    if win {
                        assert_eq!(draws, 0, "AE+ fuzzer win=true had draw (iter={}, t={}, m={})", iter, t, m);
                        assert!(stats.def_wins > 0, "AE+ fuzzer win=true had 0 def_wins (iter={}, t={}, m={})", iter, t, m);
                    }
                }
                if !skipped_init_four {
                    tested_plans += 1;
                    tested_t[t_idx] += 1;
                    tested_win[win as usize] += 1;
                    if plan.n_stops > 0 { tested_stops += 1; }
                    if plan.top_stop_mask != 0 { tested_top_stops += 1; }
                    if plan.n_ae_killed > 0 { tested_ae_killed += 1; }
                    if max_m == 3 { tested_m3 += 1; }
                }
            }
            assert!(
                tested_plans >= 40,
                "AE+ fuzzer tested too few plans: {} (t={:?}, win={:?}, stops={}, top_stops={}, ae_killed={}, m3={})",
                tested_plans, tested_t, tested_win, tested_stops, tested_top_stops, tested_ae_killed, tested_m3
            );
            eprintln!(
                "AE+ Case 8 fuzzer OK: plans={} t={:?} win={:?} stops={} top_stops={} ae_killed={} m3={}",
                tested_plans, tested_t, tested_win, tested_stops, tested_top_stops, tested_ae_killed, tested_m3
            );
        }

        // Case 9 (positive `def_ce_top` Rule B test):
        // `w = 4, k = 4, t = 6`, `col 0 = Top(6)` (`Q@3`, `Top = "PPQQQP"` -> `v_top` at `3+4`),
        // `cols 1..3 = Top(0)` (`P@3`). Horizontal `def_ce_top` at `3+1` kills Q horizontal threat at `3+4`.
        {
            let (w, k, t) = (4u32, 4u32, 6u32);
            let h_lo = k + 4;
            let h_top = t + 3;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            let mut mine_top = 0u128;
            let mut opp_top = 0u128;
            set_str(h_lo, 0, "PPQQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 1, "PPQP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 2, "PPQP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 3, "QQPP", &mut mine_lo, &mut opp_lo);
            // col 0 Top(6) rows 3..8 = "PPQQQP"
            for (i, b) in "PPQQQP".bytes().enumerate() {
                if b == b'P' {
                    mine_top |= 1u128 << bit(h_top, 0, 3 + i as u32);
                } else {
                    opp_top |= 1u128 << bit(h_top, 0, 3 + i as u32);
                }
            }
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::Top(6);
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("AE+ Case 9 def_ce_top Rule B must succeed!");
            assert!(plan.n_ae_killed > 0, "Case 9 must kill Top threats via def_ce_top Rule B!");
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let base = k + 2 * m;
                let mut cm = 0u128;
                let mut co = 0u128;
                set_str(h, 0, "PPQQ", &mut cm, &mut co);
                fill_alt_top(h, base, 0, k, true, &mut cm, &mut co);
                for (i, b) in "PPQQQP".bytes().enumerate() {
                    if b == b'P' {
                        cm |= 1u128 << bit(h, 0, base + i as u32);
                    } else {
                        co |= 1u128 << bit(h, 0, base + i as u32);
                    }
                }
                set_str(h, 1, "PPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 1, k, false, &mut cm, &mut co);
                set_str(h, 2, "PPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 2, k, false, &mut cm, &mut co);
                set_str(h, 3, "QQPP", &mut cm, &mut co);
                fill_alt_top(h, base, 3, k, false, &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "Case 9 initial board must be non-terminal");
                let heights = [h as u8, base as u8, base as u8, base as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("Case 9 def_ce_top Rule B concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }
    }

    #[test]
    fn band_claim_odd_exhaustive_concrete_replay() {
        let fill_alt_top = |h: u32, to: u32, c: u32, from: u32, start_p: bool, cm: &mut u128, co: &mut u128| {
            let mut r = from;
            let mut p_turn = start_p;
            while r < to {
                if p_turn {
                    *cm |= 1u128 << bit(h, c, r);
                } else {
                    *co |= 1u128 << bit(h, c, r);
                }
                p_turn = !p_turn;
                r += 1;
            }
        };
        let set_str = |h: u32, c: u32, s: &str, cm: &mut u128, co: &mut u128| {
            for (r, b) in s.bytes().enumerate() {
                if b == b'P' {
                    *cm |= 1u128 << bit(h, c, r as u32);
                } else {
                    *co |= 1u128 << bit(h, c, r as u32);
                }
            }
        };

        // Explicit MidOdd Rule A stop test at sr = K + 2 = 6 (w=4, k=4, t=0):
        // col 0 = MidOdd (Q@3, P@4 -> stops at (0,6)!), col 3 = MidEven (len=4, def_ce_mid at (3,5) kills Q diag (0,3)-(3,6)!).
        {
            let (w, k, t) = (4u32, 4u32, 0u32);
            let h_lo = k + 4;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            set_str(h_lo, 0, "QPPQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 1, "QQPP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 2, "PQQQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 3, "QQPP", &mut mine_lo, &mut opp_lo);
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            cols[0] = ColBand2::MidOdd;
            cols[3] = ColBand2::MidEven;
            let key = BandKey2 { mine_lo, opp_lo, mine_top: 0, opp_top: 0, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("MidOdd Rule A stop at K+2 must succeed!");
            assert_eq!(plan.ce_stop_mask & 1, 1);
            assert_eq!(plan.stop_row[0], (k + 2) as u8);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let mut cm = 0u128;
                let mut co = 0u128;
                set_str(h, 0, "QPPQP", &mut cm, &mut co);
                set_str(h, 1, "QQPP", &mut cm, &mut co);
                fill_alt_top(h, h, 1, k, false, &mut cm, &mut co);
                set_str(h, 2, "PQQQ", &mut cm, &mut co);
                fill_alt_top(h, h, 2, k, true, &mut cm, &mut co);
                set_str(h, 3, "QQPP", &mut cm, &mut co);
                assert!(!four(h, cm) && !four(h, co), "MidOdd stop initial board must be non-terminal");
                let heights = [(k + 1) as u8, h as u8, h as u8, k as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("MidOdd stop K+2 concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Explicit MidOdd Rule A stop test at Top row 1 (w=4, k=4, t=2):
        // col 0 = MidOdd (Q@3 -> P@4, Q@5, ... -> wins via Top row 1 diagonal (0,1)-(1,2)-(2,3)-(3,4)!).
        {
            let (w, k, t) = (4u32, 4u32, 2u32);
            let h_lo = k + 4;
            let h_top = t + 3;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            let mut mine_top = 0u128;
            let mut opp_top = 0u128;
            set_str(h_lo, 0, "PQQQ", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 1, "QPPP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 2, "PPQP", &mut mine_lo, &mut opp_lo);
            set_str(h_lo, 3, "QQPQ", &mut mine_lo, &mut opp_lo);
            // col 1 Top(2): "QQ"
            opp_top |= (1u128 << bit(h_top, 1, 3)) | (1u128 << bit(h_top, 1, 4));
            // col 2 Top(2): "PQ"
            mine_top |= 1u128 << bit(h_top, 2, 3);
            opp_top |= 1u128 << bit(h_top, 2, 4);
            // col 3 Top(2): "QP"
            opp_top |= 1u128 << bit(h_top, 3, 3);
            mine_top |= 1u128 << bit(h_top, 3, 4);
            let mut cols = [ColBand2::Top(2); MAX_BAND_W];
            cols[0] = ColBand2::MidOdd;
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted: 0, loose: 0, cols };
            let plan = band_aftereven_plus_plan(w, h_lo, k, t, &key, true, true, None)
                .expect("MidOdd Rule A stop at Top row 1 must succeed!");
            assert_eq!(plan.ce_stop_mask & 1, 1);
            assert_eq!(plan.stop_row[0], 254);
            for &m in &[2u32, 3u32] {
                let h = k + 2 * m + t;
                let base = k + 2 * m;
                let mut cm = 0u128;
                let mut co = 0u128;
                set_str(h, 0, "PQQQP", &mut cm, &mut co);
                set_str(h, 1, "QPPP", &mut cm, &mut co);
                fill_alt_top(h, base, 1, k, false, &mut cm, &mut co);
                co |= (1u128 << bit(h, 1, base)) | (1u128 << bit(h, 1, base + 1));
                set_str(h, 2, "PPQP", &mut cm, &mut co);
                fill_alt_top(h, base, 2, k, false, &mut cm, &mut co);
                cm |= 1u128 << bit(h, 2, base);
                co |= 1u128 << bit(h, 2, base + 1);
                set_str(h, 3, "QQPQ", &mut cm, &mut co);
                fill_alt_top(h, base, 3, k, true, &mut cm, &mut co);
                co |= 1u128 << bit(h, 3, base);
                cm |= 1u128 << bit(h, 3, base + 1);
                assert!(!four(h, cm) && !four(h, co), "MidOdd Top1 initial board must be non-terminal");
                let heights = [(k + 1) as u8, h as u8, h as u8, h as u8, 0, 0, 0, 0, 0, 0, 0, 0];
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_band_aftereven_plus_concrete(w, h, k, m, cm, co, heights, &plan, 0, &mut seen, &mut stats, &mut draws)
                    .expect("MidOdd stop Top row 1 concrete replay must pass!");
                assert_eq!(draws, 0);
                assert!(stats.def_wins > 0);
            }
        }

        // Concrete cascade simulator for `band_claim_odd_plan`:
        fn verify_claim_odd_concrete(
            w: u32,
            h: u32,
            mine: u128,
            opp: u128,
            heights: [u8; MAX_BAND_W],
            active_odd: u32,
            seen: &mut std::collections::HashSet<(u128, u128, u32), std::hash::BuildHasherDefault<FxHasher>>,
            stats: &mut ReplayStats,
            draws: &mut u64,
        ) -> Result<(), String> {
            if !seen.insert((mine, opp, active_odd)) {
                return Ok(());
            }
            stats.tce_nodes += 1;
            let mut moved = false;
            for c in 0..w {
                let ci = c as usize;
                let hc = heights[ci] as u32;
                if hc >= h {
                    continue;
                }
                moved = true;
                let opp1 = opp | (1u128 << bit(h, c, hc));
                if four(h, opp1) {
                    return Err(format!("SOUNDNESS BUG in BandClaimOdd: opp wins at c={} r={} (h={}, active_odd={})", c, hc, h, active_odd));
                }
                let mut h1 = heights;
                h1[ci] += 1;
                if c == active_odd && hc + 1 == h {
                    // Cascade: Defender plays lowest empty cell of first non-full col `d`, switching `active_odd = d`.
                    if let Some(d) = (0..w).find(|&cc| (h1[cc as usize] as u32) < h) {
                        let hd = h1[d as usize] as u32;
                        let mine2 = mine | (1u128 << bit(h, d, hd));
                        if four(h, mine2) {
                            stats.def_wins += 1;
                            continue;
                        }
                        h1[d as usize] += 1;
                        verify_claim_odd_concrete(w, h, mine2, opp1, h1, d, seen, stats, draws)?;
                    } else {
                        *draws += 1;
                    }
                } else {
                    let hdc = h1[ci] as u32;
                    if hdc >= h {
                        return Err(format!("SOUNDNESS BUG in BandClaimOdd: reply col {} full (active_odd={})", c, active_odd));
                    }
                    let mine2 = mine | (1u128 << bit(h, c, hdc));
                    if four(h, mine2) {
                        stats.def_wins += 1;
                        continue;
                    }
                    h1[ci] += 1;
                    verify_claim_odd_concrete(w, h, mine2, opp1, h1, active_odd, seen, stats, draws)?;
                }
            }
            if !moved {
                *draws += 1;
            }
            Ok(())
        }

        // Deterministic PRNG concrete-replay fuzzer (>= 150 plans) across w={4,5}, k={4,5}, t={0,2}, m={2,3}, win={false,true}.
        let mut rng: u64 = 0xD1B5_4A32_D192_ED03;
        let mut next_u64 = || -> u64 {
            rng ^= rng << 13;
            rng ^= rng >> 7;
            rng ^= rng << 17;
            rng
        };
        let mut tested = 0usize;
        let mut tested_win = [0usize; 2];
        let mut tested_t = [0usize; 2];
        let mut tested_kinds = [0usize; 4]; // Low, MidOdd, MidEvenShifted, Top
        let mut tested_m3 = 0usize;

        for iter in 0..250_000usize {
            if tested >= 200 && tested_win[0] >= 40 && tested_win[1] >= 40 && tested_t[0] >= 40 && tested_t[1] >= 40 {
                break;
            }
            let w = if (iter & 1) == 0 { 4u32 } else { 5u32 };
            let k = if ((iter >> 1) & 1) == 0 { 4u32 } else { 5u32 };
            let t = if ((iter >> 2) & 1) == 0 { 0u32 } else { 2u32 };
            let win = ((iter >> 3) & 1) != 0;
            let h_lo = k + 4;
            let h_top = t + 3;
            let cs = (next_u64() % (w as u64)) as u32;
            let mut mine_lo = 0u128;
            let mut opp_lo = 0u128;
            let mut mine_top = 0u128;
            let mut opp_top = 0u128;
            let mut shifted = 0u16;
            let mut loose = 0u16;
            let mut cols = [ColBand2::Top(0); MAX_BAND_W];
            let mut col_lo_h = [0u32; MAX_BAND_W];
            let mut col_top_tt = [0u32; MAX_BAND_W];
            let mut est_empty = 0u32;
            let mut cs_kind = 0usize;

            for c in 0..w {
                let ci = c as usize;
                let lo_h;
                let mut tt_val = 0u32;
                if c == cs {
                    let pick = (next_u64() % (if t >= 2 { 4 } else { 3 })) as usize;
                    cs_kind = pick;
                    match pick {
                        0 => {
                            // Low(r) with odd rem
                            let r = k - 1;
                            cols[ci] = ColBand2::Low(r as u8);
                            lo_h = r;
                            est_empty += 1 + 4 + t;
                        }
                        1 => {
                            cols[ci] = ColBand2::MidOdd;
                            lo_h = k;
                            est_empty += 3 + t;
                        }
                        2 => {
                            cols[ci] = ColBand2::MidEvenShifted;
                            lo_h = k;
                            shifted |= 1u16 << c;
                            est_empty += 3 + t;
                        }
                        _ => {
                            tt_val = t - 1; // odd rem
                            cols[ci] = ColBand2::Top(tt_val as u8);
                            lo_h = k;
                            est_empty += 1;
                        }
                    }
                } else {
                    let pick = (next_u64() % 10) as u32;
                    match pick {
                        0 => {
                            let r = k - 2; // even rem
                            cols[ci] = ColBand2::Low(r as u8);
                            lo_h = r;
                            est_empty += 2 + 4 + t;
                        }
                        1 => {
                            cols[ci] = ColBand2::MidLoose;
                            lo_h = k;
                            loose |= 1u16 << c;
                            est_empty += 4 + t;
                        }
                        2 => {
                            cols[ci] = ColBand2::MidEven;
                            lo_h = k;
                            est_empty += t;
                        }
                        3 => {
                            cols[ci] = ColBand2::MidUsed;
                            lo_h = k;
                            loose |= 1u16 << c;
                            est_empty += 2 + t;
                        }
                        4 if t >= 2 => {
                            tt_val = 0; // even rem, non-full Top(0)
                            cols[ci] = ColBand2::Top(0);
                            lo_h = k;
                            est_empty += t;
                        }
                        _ => {
                            tt_val = t; // frozen Top(T)
                            cols[ci] = ColBand2::Top(t as u8);
                            lo_h = k;
                        }
                    }
                }
                col_lo_h[ci] = lo_h;
                col_top_tt[ci] = tt_val;
                for r in 0..lo_h {
                    let is_p = if r == k - 1 && matches!(cols[ci], ColBand2::MidLoose | ColBand2::MidUsed | ColBand2::MidOdd) {
                        false
                    } else if r == k - 1 && matches!(cols[ci], ColBand2::MidEven | ColBand2::MidEvenShifted) {
                        true
                    } else {
                        (next_u64() & 1) != 0
                    };
                    if is_p {
                        mine_lo |= 1u128 << bit(h_lo, c, r);
                    } else {
                        opp_lo |= 1u128 << bit(h_lo, c, r);
                    }
                }
                if matches!(cols[ci], ColBand2::Top(_)) {
                    for tr in 0..tt_val {
                        if (next_u64() & 1) != 0 {
                            mine_top |= 1u128 << bit(h_top, c, 3 + tr);
                        } else {
                            opp_top |= 1u128 << bit(h_top, c, 3 + tr);
                        }
                    }
                }
            }
            if est_empty > 8 {
                continue;
            }
            if four(h_lo, mine_lo) || four(h_lo, opp_lo) || (t >= 2 && (four(h_top, mine_top) || four(h_top, opp_top))) {
                continue;
            }
            let key = BandKey2 { mine_lo, opp_lo, mine_top, opp_top, shifted, loose, cols };
            if !quiet_lo2_exact(w, h_lo, k, mine_lo, opp_lo, shifted, loose)
                || !quiet_top2_exact(w, h_lo, k, t, mine_lo, opp_lo, opp_top, shifted, loose)
            {
                continue;
            }
            let Some(got_cs) = band_claim_odd_plan(w, h_lo, k, t, &key, win, None) else {
                continue;
            };
            assert_eq!(got_cs as u32, cs);
            let max_m = if tested_m3 < 30 { 3u32 } else { 2u32 };
            let mut skip = false;
            for m in 2..=max_m {
                let h = k + 2 * m + t;
                let base = k + 2 * m;
                let mut cm = 0u128;
                let mut co = 0u128;
                let mut heights = [0u8; MAX_BAND_W];
                for c in 0..w {
                    let ci = c as usize;
                    for r in 0..col_lo_h[ci] {
                        let b_lo = bit(h_lo, c, r);
                        if ((mine_lo >> b_lo) & 1) != 0 {
                            cm |= 1u128 << bit(h, c, r);
                        } else {
                            co |= 1u128 << bit(h, c, r);
                        }
                    }
                    let has_q_k1 = ((opp_lo >> bit(h_lo, c, k - 1)) & 1) != 0;
                    match cols[ci] {
                        ColBand2::Low(r) => heights[ci] = r,
                        ColBand2::MidLoose => heights[ci] = k as u8,
                        ColBand2::MidEven => {
                            fill_alt_top(h, base, c, k, false, &mut cm, &mut co);
                            heights[ci] = base as u8;
                        }
                        ColBand2::MidUsed => {
                            co |= 1u128 << bit(h, c, k);
                            cm |= 1u128 << bit(h, c, k + 1);
                            heights[ci] = (k + 2) as u8;
                        }
                        ColBand2::MidOdd | ColBand2::MidEvenShifted => {
                            cm |= 1u128 << bit(h, c, k);
                            heights[ci] = (k + 1) as u8;
                        }
                        ColBand2::Top(tt) => {
                            fill_alt_top(h, base, c, k, has_q_k1, &mut cm, &mut co);
                            for tr in 0..(tt as u32) {
                                let b_t = bit(h_top, c, 3 + tr);
                                if ((mine_top >> b_t) & 1) != 0 {
                                    cm |= 1u128 << bit(h, c, base + tr);
                                } else {
                                    co |= 1u128 << bit(h, c, base + tr);
                                }
                            }
                            heights[ci] = (base + col_top_tt[ci]) as u8;
                        }
                    }
                }
                if four(h, cm) || four(h, co) {
                    skip = true;
                    break;
                }
                let mut seen = Default::default();
                let mut stats = ReplayStats::default();
                let mut draws = 0u64;
                verify_claim_odd_concrete(w, h, cm, co, heights, cs, &mut seen, &mut stats, &mut draws)
                    .unwrap_or_else(|e| {
                        panic!("BandClaimOdd fuzzer FAILED (iter={}, w={}, k={}, t={}, win={}, m={}, cs={}, key={:?}): {}", iter, w, k, t, win, m, cs, key, e)
                    });
                if win {
                    assert_eq!(draws, 0, "BandClaimOdd win=true had draw (iter={}, m={})", iter, m);
                    assert!(stats.def_wins > 0, "BandClaimOdd win=true had 0 def_wins (iter={}, m={})", iter, m);
                }
            }
            if !skip {
                tested += 1;
                tested_win[win as usize] += 1;
                tested_t[(t / 2) as usize] += 1;
                tested_kinds[cs_kind] += 1;
                if max_m == 3 { tested_m3 += 1; }
            }
        }
        assert!(
            tested >= 150,
            "BandClaimOdd fuzzer tested too few plans: {} (win={:?}, t={:?}, kinds={:?})",
            tested, tested_win, tested_t, tested_kinds
        );
        eprintln!(
            "BandClaimOdd fuzzer OK: plans={} win={:?} t={:?} kinds={:?} m3={}",
            tested, tested_win, tested_t, tested_kinds, tested_m3
        );
    }
}
