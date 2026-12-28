//! Bit-for-bit mirror of `LeanC4PL/Bits.lean` (stride `h + 1` per column, `u128` masks).
//! Covers all boards with `w * (h + 1) <= 128` (e.g. 7x6=49, 8x7=64, 8x8=72, 10x4=50, 12x5=72, 13x4=65).

pub type Mask = u128;

#[inline]
pub fn bit(h: u32, c: u32, r: u32) -> u32 {
    c * (h + 1) + r
}

#[inline]
pub fn pow2(i: u32) -> Mask {
    if i < 128 { 1u128 << i } else { 0 }
}

#[inline]
pub fn log2(x: Mask) -> u32 {
    if x == 0 { 0 } else { 127 - x.leading_zeros() }
}

/// Column `c` bits `0 .. k-1` (matches `LeanC4PL.column h k c`).
#[inline]
pub fn column(h: u32, k: u32, c: u32) -> Mask {
    let shift = c * (h + 1);
    if shift >= 128 || k == 0 {
        return 0;
    }
    let ones = if k >= 128 { u128::MAX } else { (1u128 << k) - 1 };
    ones << shift
}

/// Bottom `k` rows across columns `0 .. w-1` (matches `LeanC4PL.rows h k w`).
pub fn rows(h: u32, k: u32, w: u32) -> Mask {
    let mut acc = 0u128;
    for c in 0..w {
        acc |= column(h, k, c);
    }
    acc
}

/// Bottom row across columns `0 .. w-1` (`rows(h, 1, w)`).
#[inline]
pub fn bottom(h: u32, w: u32) -> Mask {
    rows(h, 1, w)
}

/// Column bitmask of all `w` columns (`2^w - 1`).
#[inline]
pub fn all_cols(w: u32) -> Mask {
    if w >= 128 { u128::MAX } else { (1u128 << w) - 1 }
}

/// Board cells belonging to columns in bitmask `f` (matches `LeanC4PL.colCells h F w`).
pub fn col_cells(h: u32, f: Mask, w: u32) -> Mask {
    let mut acc = 0u128;
    for c in 0..w {
        if ((f >> c) & 1) != 0 {
            acc |= column(h, h, c);
        }
    }
    acc
}

/// Cells strictly below bit `i` in its column (matches `LeanC4PL.under h i`).
#[inline]
pub fn under(h: u32, i: u32) -> Mask {
    let stride = h + 1;
    column(h, i % stride, i / stride)
}

#[inline]
pub fn lines_in(d: u32, x: Mask) -> Mask {
    let y = x & (x >> d);
    y & (y >> (2 * d))
}

#[inline]
pub fn lines_at(d: u32, x: Mask) -> Mask {
    let y = x | (x >> d);
    y | (y >> (2 * d))
}

#[inline]
pub fn hit(d: u32, x: Mask) -> bool {
    lines_in(d, x) != 0
}

#[inline]
pub fn four(h: u32, x: Mask) -> bool {
    hit(1, x) || hit(h + 1, x) || hit(h + 2, x) || hit(h, x)
}

#[inline]
pub fn completes(d: u32, x: Mask) -> Mask {
    let r = x >> d;
    let l = x << d;
    let a = (r & (x >> (2 * d))) & ((x >> (3 * d)) | l);
    let b = (l & (x << (2 * d))) & ((x << (3 * d)) | r);
    a | b
}

#[inline]
pub fn winning(h: u32, x: Mask) -> Mask {
    completes(1, x) | completes(h + 1, x) | completes(h + 2, x) | completes(h, x)
}

pub fn lowers(go: Mask, n: u32, x: Mask) -> Mask {
    let mut cur = x;
    let mut acc = x;
    for _ in 0..n {
        cur = (cur & go) << 2;
        acc |= cur;
    }
    acc
}

pub fn on_top(w: u32, h: u32, win_mask: Mask, nx: Mask) -> Mask {
    let go = rows(h, h.saturating_sub(2), w);
    let go_stop = go ^ (go & (win_mask >> 1));
    lowers(go_stop, h.saturating_sub(1) / 2, nx)
}

#[inline]
pub fn after(nx: Mask, m: Mask) -> Mask {
    (nx ^ m) ^ (m << 1)
}

#[inline]
pub fn landing(h: u32, nx: Mask, c: u32) -> Mask {
    nx & column(h, h, c)
}

#[inline]
pub fn next_in_col(h: u32, nx: Mask, m: Mask, c: u32) -> Mask {
    (nx ^ m) | ((m << 1) & column(h, h, c))
}

pub fn stripes(h: u32, w: u32) -> Mask {
    let mut acc = 0u128;
    let mut r = h;
    let mut step = 0u32;
    while step < h {
        r -= 1;
        if (h - 1 - r) % 2 == 0 {
            acc |= rows(h, 1, w) << r;
        }
        step += 1;
    }
    acc
}

/// Exact mirror of `LeanC4PL.stripes` (even distance from top row `h-1`).
pub fn stripes_exact(h: u32, w: u32) -> Mask {
    let mut acc = 0u128;
    let mut k = 0u32;
    let n = (h + 1) / 2;
    let r1 = rows(h, 1, w);
    while k < n {
        let row = h.saturating_sub(1 + 2 * k);
        acc |= r1 << row;
        k += 1;
    }
    acc
}

/// Cells at rows `r < h` in column `c` with `(h - 1 - r) % 2 == 0` (exact mirror of `LeanC4PL.odds`).
pub fn odds(h: u32, c: u32) -> Mask {
    column(h, h, c) & stripes_exact(h, c + 1)
}

pub fn mirror_mask(h: u32, w: u32, x: Mask) -> Mask {
    let stride = h + 1;
    let col_mask = (1u128 << stride) - 1;
    let mut cur = x;
    let mut y = 0u128;
    for _ in 0..w {
        y = (y << stride) | (cur & col_mask);
        cur >>= stride;
    }
    y
}

pub fn mirror_cols(w: u32, f: Mask) -> Mask {
    let mut acc = 0u128;
    for c in 0..w {
        if ((f >> c) & 1) != 0 {
            acc |= 1u128 << (w - 1 - c);
        }
    }
    acc
}

#[inline]
pub fn mask_sub(a: Mask, b: Mask) -> bool {
    (a & b) == a
}

pub fn every<F: Fn(u32) -> bool>(f: F, n: u32, mut s: Mask) -> bool {
    for _ in 0..n {
        if s == 0 {
            return true;
        }
        let i = log2(s);
        if !f(i) {
            return false;
        }
        s ^= 1u128 << i;
    }
    s == 0
}

pub fn cols_mask(cols: &[u32]) -> Mask {
    let mut acc = 0u128;
    for &c in cols {
        acc |= pow2(c);
    }
    acc
}

pub fn cols_distinct_in_bounds(w: u32, cols: &[u32]) -> bool {
    for (i, &c) in cols.iter().enumerate() {
        if c >= w {
            return false;
        }
        if cols[i + 1..].contains(&c) {
            return false;
        }
    }
    true
}

/// Build `(mine, opp, next)` for initial `firstGoal w h c`.
pub fn first_start(w: u32, h: u32, c: u32) -> (Mask, Mask, Mask) {
    let r1 = rows(h, 1, w);
    let m = landing(h, r1, c);
    let nx = after(r1, m);
    (m, 0, nx)
}

/// Build `(mine, opp, next)` for initial `secondGoal w h`.
pub fn second_start(w: u32, h: u32) -> (Mask, Mask, Mask) {
    (0, 0, rows(h, 1, w))
}
