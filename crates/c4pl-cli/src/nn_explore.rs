//! Board-Size-Generic Fully Convolutional AlphaZero Explorer & Pattern Miner (`GenericC4ConvNet`).
//!
//! Designed to play Connect Four on **ANY** board size `(W, H)` (including tall `W × (K + 2m)`
//! infinite-family proxies and wide frontier boards like `8×8`, `9×9`, `12×5`, `12×12`) with the
//! **exact same translation-invariant weights**, then mine recurring parity, pairing, threat-ladder,
//! and seam-wall motifs from near-optimal self-play games to inspire new formal PL combinators.

use std::fs::File;
use std::io::{BufReader, BufWriter, Read, Write};
use std::path::Path;
use std::time::Instant;

pub const MAX_W: usize = 16;
pub const MAX_H: usize = 20;
pub const MAX_CELLS: usize = MAX_W * MAX_H; // 320 >= 12*20
pub const F_IN: usize = 12;
pub const CH: usize = 24;
pub const V_HID: usize = 32;
pub const POL_IN: usize = 2 * CH + 2;
pub const VAL_IN: usize = 2 * CH + 5;

// ============================================================================
// 1. Generic Arbitrary-Size Connect Four Board (`W <= 16, H <= 20`)
// ============================================================================

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct GenBoard {
    pub w: usize,
    pub h: usize,
    pub cells: [u8; MAX_CELLS], // 0 = empty, 1 = First, 2 = Second; index = c * h + r
    pub heights: [u8; MAX_W],
    pub ply: u16,
    pub winner: u8, // 0 = ongoing/draw, 1 = First won, 2 = Second won
}

impl GenBoard {
    pub fn new(w: usize, h: usize) -> Self {
        assert!(w >= 4 && w <= MAX_W && h >= 4 && h <= MAX_H && w * h <= MAX_CELLS);
        Self {
            w,
            h,
            cells: [0; MAX_CELLS],
            heights: [0; MAX_W],
            ply: 0,
            winner: 0,
        }
    }

    #[inline]
    pub fn cur_player(&self) -> u8 {
        if (self.ply & 1) == 0 { 1 } else { 2 }
    }

    #[inline]
    pub fn opp_player(&self) -> u8 {
        if (self.ply & 1) == 0 { 2 } else { 1 }
    }

    #[inline]
    pub fn is_full(&self) -> bool {
        (self.ply as usize) >= self.w * self.h
    }

    #[inline]
    pub fn is_terminal(&self) -> bool {
        self.winner != 0 || self.is_full()
    }

    #[inline]
    pub fn can_play(&self, c: usize) -> bool {
        c < self.w && (self.heights[c] as usize) < self.h
    }

    #[inline]
    pub fn get(&self, c: usize, r: usize) -> u8 {
        self.cells[c * self.h + r]
    }

    /// Checks whether placing `p` at `(c, r)` forms a 4-in-a-row.
    #[inline]
    pub fn forms_four_at(&self, c: usize, r: usize, p: u8) -> bool {
        const DIRS: [(i32, i32); 4] = [(0, 1), (1, 0), (1, 1), (1, -1)];
        let wi = self.w as i32;
        let hi = self.h as i32;
        for &(dc, dr) in &DIRS {
            let mut cnt = 1i32;
            for sgn in [-1i32, 1i32] {
                let mut cc = c as i32 + sgn * dc;
                let mut rr = r as i32 + sgn * dr;
                while cc >= 0 && cc < wi && rr >= 0 && rr < hi && self.cells[(cc as usize) * self.h + (rr as usize)] == p {
                    cnt += 1;
                    if cnt >= 4 {
                        return true;
                    }
                    cc += sgn * dc;
                    rr += sgn * dr;
                }
            }
        }
        false
    }

    /// Returns winning direction (`0=V, 1=H, 2=D/, 3=D\`) if `(c, r)` wins for `p`.
    pub fn win_dir_at(&self, c: usize, r: usize, p: u8) -> Option<usize> {
        const DIRS: [(i32, i32); 4] = [(0, 1), (1, 0), (1, 1), (1, -1)];
        let wi = self.w as i32;
        let hi = self.h as i32;
        for (di, &(dc, dr)) in DIRS.iter().enumerate() {
            let mut cnt = 1i32;
            for sgn in [-1i32, 1i32] {
                let mut cc = c as i32 + sgn * dc;
                let mut rr = r as i32 + sgn * dr;
                while cc >= 0 && cc < wi && rr >= 0 && rr < hi && self.cells[(cc as usize) * self.h + (rr as usize)] == p {
                    cnt += 1;
                    if cnt >= 4 {
                        return Some(di);
                    }
                    cc += sgn * dc;
                    rr += sgn * dr;
                }
            }
        }
        None
    }

    pub fn play(&self, c: usize) -> Self {
        let mut next = self.clone();
        let r = next.heights[c] as usize;
        debug_assert!(r < next.h && next.winner == 0);
        let p = next.cur_player();
        next.cells[c * next.h + r] = p;
        next.heights[c] += 1;
        next.ply += 1;
        if next.forms_four_at(c, r, p) {
            next.winner = p;
        }
        next
    }

    pub fn mirror(&self) -> Self {
        let mut m = Self::new(self.w, self.h);
        m.ply = self.ply;
        m.winner = self.winner;
        for c in 0..self.w {
            let mc = self.w - 1 - c;
            m.heights[mc] = self.heights[c];
            for r in 0..self.h {
                m.cells[mc * self.h + r] = self.cells[c * self.h + r];
            }
        }
        m
    }

    /// Returns immediate 1-ply winning column for `p` if any exists.
    pub fn immediate_win_col(&self, p: u8) -> Option<usize> {
        for c in 0..self.w {
            let r = self.heights[c] as usize;
            if r < self.h && self.forms_four_at(c, r, p) {
                return Some(c);
            }
        }
        None
    }

    /// Counts distinct immediate 1-ply winning columns for `p`, returning `(count, first_col)`.
    pub fn count_immediate_wins(&self, p: u8) -> (usize, usize) {
        let mut cnt = 0usize;
        let mut first = 0usize;
        for c in 0..self.w {
            let r = self.heights[c] as usize;
            if r < self.h && self.forms_four_at(c, r, p) {
                if cnt == 0 {
                    first = c;
                }
                cnt += 1;
            }
        }
        (cnt, first)
    }

    /// Extracts board-size-generic 12-channel spatial tensor `[w * h * F_IN]` + 5 global scalars.
    pub fn extract_features(&self, feat: &mut [f32], glob: &mut [f32; 5]) {
        let w = self.w;
        let h = self.h;
        let cur = self.cur_player();
        let opp = self.opp_player();
        let turn_first = if (self.ply & 1) == 0 { 1.0f32 } else { 0.0f32 };
        let mut n_odd_cols = 0usize;
        for c in 0..w {
            let hc = self.heights[c] as usize;
            let col_rem_odd = if ((h - hc) & 1) == 1 {
                n_odd_cols += 1;
                1.0f32
            } else {
                0.0f32
            };
            for r in 0..h {
                let idx = c * h + r;
                let v = self.cells[idx];
                let base = idx * F_IN;
                feat[base] = if v == cur { 1.0 } else { 0.0 };
                feat[base + 1] = if v == opp { 1.0 } else { 0.0 };
                feat[base + 2] = if v == 0 { 1.0 } else { 0.0 };
                feat[base + 3] = if r == hc { 1.0 } else { 0.0 };
                feat[base + 4] = if (r & 1) == 1 { 1.0 } else { 0.0 };
                feat[base + 5] = if ((h - 1 - r) & 1) == 1 { 1.0 } else { 0.0 };
                feat[base + 6] = col_rem_odd;
                feat[base + 7] = if r == 0 { 1.0 } else { 0.0 };
                feat[base + 8] = if r + 1 == h { 1.0 } else { 0.0 };
                if v == 0 {
                    feat[base + 9] = if self.forms_four_at(c, r, cur) { 1.0 } else { 0.0 };
                    feat[base + 10] = if self.forms_four_at(c, r, opp) { 1.0 } else { 0.0 };
                } else {
                    feat[base + 9] = 0.0;
                    feat[base + 10] = 0.0;
                }
                feat[base + 11] = turn_first;
            }
        }
        let tot = (w * h) as f32;
        glob[0] = w as f32 / 12.0;
        glob[1] = h as f32 / 12.0;
        glob[2] = ((w * h) & 1) as f32;
        glob[3] = (w * h - self.ply as usize) as f32 / tot;
        glob[4] = (n_odd_cols & 1) as f32;
    }

    pub fn format_ascii(&self) -> String {
        let mut s = String::new();
        for r in (0..self.h).rev() {
            s.push_str(&format!("  r{:02} |", r));
            for c in 0..self.w {
                let v = self.get(c, r);
                let ch = if v == 1 {
                    'X'
                } else if v == 2 {
                    'O'
                } else {
                    let w1 = self.forms_four_at(c, r, 1);
                    let w2 = self.forms_four_at(c, r, 2);
                    match (w1, w2) {
                        (true, true) => '#',
                        (true, false) => 'x',
                        (false, true) => 'o',
                        (false, false) => '.',
                    }
                };
                s.push(' ');
                s.push(ch);
            }
            s.push_str(" |\n");
        }
        s.push_str("      +");
        for _ in 0..self.w {
            s.push_str("--");
        }
        s.push_str("-+\n       ");
        for c in 0..self.w {
            s.push_str(&format!("{:2}", c));
        }
        s.push_str("\n  par: ");
        for c in 0..self.w {
            let rem = self.h - self.heights[c] as usize;
            let ch = if rem == 0 { '-' } else if (rem & 1) == 1 { 'O' } else { 'E' };
            s.push(' ');
            s.push(ch);
        }
        s
    }
}

// ============================================================================
// 2. Translation-Invariant Residual ConvNet (`GenericC4ConvNet`) + Exact Backprop
// ============================================================================

#[derive(Clone)]
pub struct ConvLayer {
    pub in_c: usize,
    pub out_c: usize,
    /// Layout: `w[((ky * 3 + kx) * in_c + ic) * out_c + oc]` for contiguous `oc` SIMD vectorization!
    pub w: Vec<f32>,
    pub b: Vec<f32>,
}

impl ConvLayer {
    fn new(in_c: usize, out_c: usize, scale: f32, rng: &mut u64) -> Self {
        let n = 9 * in_c * out_c;
        let std = scale * (2.0f32 / (9 * in_c) as f32).sqrt();
        let mut w = Vec::with_capacity(n);
        for _ in 0..n {
            w.push(rand_normal(rng) * std);
        }
        Self { in_c, out_c, w, b: vec![0.0; out_c] }
    }

    fn forward(&self, w_sz: usize, h_sz: usize, inp: &[f32], out: &mut [f32]) {
        let ic_n = self.in_c;
        let oc_n = self.out_c;
        let n_cells = w_sz * h_sz;
        for cell in 0..n_cells {
            let dst = &mut out[cell * oc_n..(cell + 1) * oc_n];
            dst.copy_from_slice(&self.b);
        }
        for c in 0..w_sz {
            for r in 0..h_sz {
                let dst_base = (c * h_sz + r) * oc_n;
                for kx in 0..3usize {
                    let nc = c as isize + kx as isize - 1;
                    if nc < 0 || nc >= w_sz as isize {
                        continue;
                    }
                    for ky in 0..3usize {
                        let nr = r as isize + ky as isize - 1;
                        if nr < 0 || nr >= h_sz as isize {
                            continue;
                        }
                        let src_base = (nc as usize * h_sz + nr as usize) * ic_n;
                        let k_off = (ky * 3 + kx) * ic_n * oc_n;
                        for ic in 0..ic_n {
                            let x = inp[src_base + ic];
                            if x == 0.0 {
                                continue;
                            }
                            let w_row = &self.w[k_off + ic * oc_n..k_off + (ic + 1) * oc_n];
                            let dst = &mut out[dst_base..dst_base + oc_n];
                            for oc in 0..oc_n {
                                dst[oc] += x * w_row[oc];
                            }
                        }
                    }
                }
            }
        }
    }

    fn backward(
        &self,
        w_sz: usize,
        h_sz: usize,
        inp: &[f32],
        d_out: &[f32],
        d_inp: Option<&mut [f32]>,
        g_w: &mut [f32],
        g_b: &mut [f32],
    ) {
        let ic_n = self.in_c;
        let oc_n = self.out_c;
        let n_cells = w_sz * h_sz;
        for cell in 0..n_cells {
            let go = &d_out[cell * oc_n..(cell + 1) * oc_n];
            for oc in 0..oc_n {
                g_b[oc] += go[oc];
            }
        }
        if let Some(di) = d_inp {
            for v in di.iter_mut() {
                *v = 0.0;
            }
            for c in 0..w_sz {
                for r in 0..h_sz {
                    let dst_base = (c * h_sz + r) * oc_n;
                    let go = &d_out[dst_base..dst_base + oc_n];
                    for kx in 0..3usize {
                        let nc = c as isize + kx as isize - 1;
                        if nc < 0 || nc >= w_sz as isize {
                            continue;
                        }
                        for ky in 0..3usize {
                            let nr = r as isize + ky as isize - 1;
                            if nr < 0 || nr >= h_sz as isize {
                                continue;
                            }
                            let src_base = (nc as usize * h_sz + nr as usize) * ic_n;
                            let k_off = (ky * 3 + kx) * ic_n * oc_n;
                            for ic in 0..ic_n {
                                let x = inp[src_base + ic];
                                let w_row = &self.w[k_off + ic * oc_n..k_off + (ic + 1) * oc_n];
                                let gw_row = &mut g_w[k_off + ic * oc_n..k_off + (ic + 1) * oc_n];
                                let mut acc = 0.0f32;
                                if x != 0.0 {
                                    for oc in 0..oc_n {
                                        let g = go[oc];
                                        gw_row[oc] += x * g;
                                        acc += w_row[oc] * g;
                                    }
                                } else {
                                    for oc in 0..oc_n {
                                        acc += w_row[oc] * go[oc];
                                    }
                                }
                                di[src_base + ic] += acc;
                            }
                        }
                    }
                }
            }
        } else {
            for c in 0..w_sz {
                for r in 0..h_sz {
                    let dst_base = (c * h_sz + r) * oc_n;
                    let go = &d_out[dst_base..dst_base + oc_n];
                    for kx in 0..3usize {
                        let nc = c as isize + kx as isize - 1;
                        if nc < 0 || nc >= w_sz as isize {
                            continue;
                        }
                        for ky in 0..3usize {
                            let nr = r as isize + ky as isize - 1;
                            if nr < 0 || nr >= h_sz as isize {
                                continue;
                            }
                            let src_base = (nc as usize * h_sz + nr as usize) * ic_n;
                            let k_off = (ky * 3 + kx) * ic_n * oc_n;
                            for ic in 0..ic_n {
                                let x = inp[src_base + ic];
                                if x == 0.0 {
                                    continue;
                                }
                                let gw_row = &mut g_w[k_off + ic * oc_n..k_off + (ic + 1) * oc_n];
                                for oc in 0..oc_n {
                                    gw_row[oc] += x * go[oc];
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

#[derive(Clone)]
pub struct GenericC4ConvNet {
    pub stem: ConvLayer,  // F_IN -> CH
    pub r1_a: ConvLayer,  // CH -> CH
    pub r1_b: ConvLayer,  // CH -> CH
    pub r2_a: ConvLayer,  // CH -> CH
    pub r2_b: ConvLayer,  // CH -> CH
    pub pol_w: [f32; POL_IN],
    pub pol_b: f32,
    pub val_w1: Vec<f32>, // V_HID * VAL_IN
    pub val_b1: [f32; V_HID],
    pub val_w2: [f32; 3 * V_HID],
    pub val_b2: [f32; 3],
}

pub struct NetGrads {
    pub stem_w: Vec<f32>,
    pub stem_b: Vec<f32>,
    pub r1_a_w: Vec<f32>,
    pub r1_a_b: Vec<f32>,
    pub r1_b_w: Vec<f32>,
    pub r1_b_b: Vec<f32>,
    pub r2_a_w: Vec<f32>,
    pub r2_a_b: Vec<f32>,
    pub r2_b_w: Vec<f32>,
    pub r2_b_b: Vec<f32>,
    pub pol_w: [f32; POL_IN],
    pub pol_b: f32,
    pub val_w1: Vec<f32>,
    pub val_b1: [f32; V_HID],
    pub val_w2: [f32; 3 * V_HID],
    pub val_b2: [f32; 3],
}

impl NetGrads {
    pub fn zeros() -> Self {
        Self {
            stem_w: vec![0.0; 9 * F_IN * CH],
            stem_b: vec![0.0; CH],
            r1_a_w: vec![0.0; 9 * CH * CH],
            r1_a_b: vec![0.0; CH],
            r1_b_w: vec![0.0; 9 * CH * CH],
            r1_b_b: vec![0.0; CH],
            r2_a_w: vec![0.0; 9 * CH * CH],
            r2_a_b: vec![0.0; CH],
            r2_b_w: vec![0.0; 9 * CH * CH],
            r2_b_b: vec![0.0; CH],
            pol_w: [0.0; POL_IN],
            pol_b: 0.0,
            val_w1: vec![0.0; V_HID * VAL_IN],
            val_b1: [0.0; V_HID],
            val_w2: [0.0; 3 * V_HID],
            val_b2: [0.0; 3],
        }
    }

    #[allow(dead_code)]
    pub fn zero_out(&mut self) {
        self.stem_w.fill(0.0);
        self.stem_b.fill(0.0);
        self.r1_a_w.fill(0.0);
        self.r1_a_b.fill(0.0);
        self.r1_b_w.fill(0.0);
        self.r1_b_b.fill(0.0);
        self.r2_a_w.fill(0.0);
        self.r2_a_b.fill(0.0);
        self.r2_b_w.fill(0.0);
        self.r2_b_b.fill(0.0);
        self.pol_w.fill(0.0);
        self.pol_b = 0.0;
        self.val_w1.fill(0.0);
        self.val_b1.fill(0.0);
        self.val_w2.fill(0.0);
        self.val_b2.fill(0.0);
    }

    pub fn scale(&mut self, s: f32) {
        for v in self.stem_w.iter_mut() { *v *= s; }
        for v in self.stem_b.iter_mut() { *v *= s; }
        for v in self.r1_a_w.iter_mut() { *v *= s; }
        for v in self.r1_a_b.iter_mut() { *v *= s; }
        for v in self.r1_b_w.iter_mut() { *v *= s; }
        for v in self.r1_b_b.iter_mut() { *v *= s; }
        for v in self.r2_a_w.iter_mut() { *v *= s; }
        for v in self.r2_a_b.iter_mut() { *v *= s; }
        for v in self.r2_b_w.iter_mut() { *v *= s; }
        for v in self.r2_b_b.iter_mut() { *v *= s; }
        for v in self.pol_w.iter_mut() { *v *= s; }
        self.pol_b *= s;
        for v in self.val_w1.iter_mut() { *v *= s; }
        for v in self.val_b1.iter_mut() { *v *= s; }
        for v in self.val_w2.iter_mut() { *v *= s; }
        for v in self.val_b2.iter_mut() { *v *= s; }
    }

    pub fn l2_norm(&self) -> f32 {
        let mut s = 0.0f32;
        let mut add = |sl: &[f32]| {
            for &x in sl {
                s += x * x;
            }
        };
        add(&self.stem_w); add(&self.stem_b);
        add(&self.r1_a_w); add(&self.r1_a_b);
        add(&self.r1_b_w); add(&self.r1_b_b);
        add(&self.r2_a_w); add(&self.r2_a_b);
        add(&self.r2_b_w); add(&self.r2_b_b);
        add(&self.pol_w); add(&[self.pol_b]);
        add(&self.val_w1); add(&self.val_b1);
        add(&self.val_w2); add(&self.val_b2);
        s.sqrt()
    }
}

/// Reusable scratch buffers for zero-alloc forward pass in MCTS.
pub struct EvalScratch {
    pub feat: Vec<f32>,
    pub h0: Vec<f32>,
    pub t1: Vec<f32>,
    pub h1: Vec<f32>,
    pub t2: Vec<f32>,
    pub h2: Vec<f32>,
}

impl EvalScratch {
    pub fn new() -> Self {
        Self {
            feat: vec![0.0; MAX_CELLS * F_IN],
            h0: vec![0.0; MAX_CELLS * CH],
            t1: vec![0.0; MAX_CELLS * CH],
            h1: vec![0.0; MAX_CELLS * CH],
            t2: vec![0.0; MAX_CELLS * CH],
            h2: vec![0.0; MAX_CELLS * CH],
        }
    }
}

#[derive(Clone, Copy, Debug)]
pub struct EvalOut {
    pub policy: [f32; MAX_W],
    pub wdl: [f32; 3], // [p_win, p_draw, p_loss] for cur_player
    pub value: f32,    // p_win - p_loss in [-1, 1]
}

const RES_SCALE: f32 = 0.5;

impl GenericC4ConvNet {
    pub fn new(seed: u64) -> Self {
        let mut rng = seed;
        let stem = ConvLayer::new(F_IN, CH, 1.0, &mut rng);
        let r1_a = ConvLayer::new(CH, CH, 1.0, &mut rng);
        let r1_b = ConvLayer::new(CH, CH, 0.5, &mut rng);
        let r2_a = ConvLayer::new(CH, CH, 1.0, &mut rng);
        let r2_b = ConvLayer::new(CH, CH, 0.5, &mut rng);
        let mut pol_w = [0.0f32; POL_IN];
        let p_std = (1.0f32 / POL_IN as f32).sqrt() * 0.5;
        for v in pol_w.iter_mut() {
            *v = rand_normal(&mut rng) * p_std;
        }
        let mut val_w1 = vec![0.0f32; V_HID * VAL_IN];
        let v1_std = (2.0f32 / VAL_IN as f32).sqrt();
        for v in val_w1.iter_mut() {
            *v = rand_normal(&mut rng) * v1_std;
        }
        let mut val_w2 = [0.0f32; 3 * V_HID];
        let v2_std = (1.0f32 / V_HID as f32).sqrt() * 0.5;
        for v in val_w2.iter_mut() {
            *v = rand_normal(&mut rng) * v2_std;
        }
        Self {
            stem,
            r1_a,
            r1_b,
            r2_a,
            r2_b,
            pol_w,
            pol_b: 0.0,
            val_w1,
            val_b1: [0.0; V_HID],
            val_w2,
            val_b2: [0.0; 3],
        }
    }

    pub fn num_params(&self) -> usize {
        self.stem.w.len() + self.stem.b.len()
            + self.r1_a.w.len() + self.r1_a.b.len()
            + self.r1_b.w.len() + self.r1_b.b.len()
            + self.r2_a.w.len() + self.r2_a.b.len()
            + self.r2_b.w.len() + self.r2_b.b.len()
            + self.pol_w.len() + 1
            + self.val_w1.len() + self.val_b1.len()
            + self.val_w2.len() + self.val_b2.len()
    }

    pub fn eval(&self, b: &GenBoard, sc: &mut EvalScratch) -> EvalOut {
        let w = b.w;
        let h = b.h;
        let n_cells = w * h;
        let mut glob = [0.0f32; 5];
        b.extract_features(&mut sc.feat[..n_cells * F_IN], &mut glob);

        // Stem + ReLU
        self.stem.forward(w, h, &sc.feat[..n_cells * F_IN], &mut sc.h0[..n_cells * CH]);
        for v in sc.h0[..n_cells * CH].iter_mut() {
            if *v < 0.0 { *v = 0.0; }
        }
        // ResBlock 1
        self.r1_a.forward(w, h, &sc.h0[..n_cells * CH], &mut sc.t1[..n_cells * CH]);
        for v in sc.t1[..n_cells * CH].iter_mut() {
            if *v < 0.0 { *v = 0.0; }
        }
        self.r1_b.forward(w, h, &sc.t1[..n_cells * CH], &mut sc.h1[..n_cells * CH]);
        for i in 0..n_cells * CH {
            let v = sc.h0[i] + RES_SCALE * sc.h1[i];
            sc.h1[i] = if v > 0.0 { v } else { 0.0 };
        }
        // ResBlock 2
        self.r2_a.forward(w, h, &sc.h1[..n_cells * CH], &mut sc.t2[..n_cells * CH]);
        for v in sc.t2[..n_cells * CH].iter_mut() {
            if *v < 0.0 { *v = 0.0; }
        }
        self.r2_b.forward(w, h, &sc.t2[..n_cells * CH], &mut sc.h2[..n_cells * CH]);
        for i in 0..n_cells * CH {
            let v = sc.h1[i] + RES_SCALE * sc.h2[i];
            sc.h2[i] = if v > 0.0 { v } else { 0.0 };
        }

        // Generic per-column policy head
        let mut logits = [-1e30f32; MAX_W];
        let inv_h = 1.0f32 / (h as f32);
        let mut max_l = -1e30f32;
        for c in 0..w {
            if !b.can_play(c) {
                continue;
            }
            let hc = b.heights[c] as usize;
            let mut sum = [0.0f32; CH];
            for r in 0..h {
                let base = (c * h + r) * CH;
                for ch in 0..CH {
                    sum[ch] += sc.h2[base + ch];
                }
            }
            let land_base = (c * h + hc) * CH;
            let mut acc = self.pol_b;
            for ch in 0..CH {
                acc += self.pol_w[ch] * (sum[ch] * inv_h);
                acc += self.pol_w[CH + ch] * sc.h2[land_base + ch];
            }
            let rem_odd = ((h - hc) & 1) as f32;
            let cdist = (2.0 * c as f32 - (w - 1) as f32).abs() / (w as f32);
            acc += self.pol_w[2 * CH] * rem_odd + self.pol_w[2 * CH + 1] * cdist;
            logits[c] = acc;
            if acc > max_l {
                max_l = acc;
            }
        }
        let mut policy = [0.0f32; MAX_W];
        let mut sum_exp = 0.0f32;
        for c in 0..w {
            if b.can_play(c) {
                let e = (logits[c] - max_l).exp();
                policy[c] = e;
                sum_exp += e;
            }
        }
        if sum_exp > 0.0 {
            let inv_s = 1.0 / sum_exp;
            for c in 0..w {
                policy[c] *= inv_s;
            }
        }

        // Global pooled WDL value head
        let mut g_mean = [0.0f32; CH];
        let mut g_max = [-1e30f32; CH];
        for cell in 0..n_cells {
            let base = cell * CH;
            for ch in 0..CH {
                let v = sc.h2[base + ch];
                g_mean[ch] += v;
                if v > g_max[ch] {
                    g_max[ch] = v;
                }
            }
        }
        let inv_n = 1.0f32 / (n_cells as f32);
        let mut vin = [0.0f32; VAL_IN];
        for ch in 0..CH {
            vin[ch] = g_mean[ch] * inv_n;
            vin[CH + ch] = g_max[ch];
        }
        for i in 0..5 {
            vin[2 * CH + i] = glob[i];
        }
        let mut vhid = [0.0f32; V_HID];
        for i in 0..V_HID {
            let mut acc = self.val_b1[i];
            let row = &self.val_w1[i * VAL_IN..(i + 1) * VAL_IN];
            for j in 0..VAL_IN {
                acc += row[j] * vin[j];
            }
            vhid[i] = if acc > 0.0 { acc } else { 0.0 };
        }
        let mut vlogits = [0.0f32; 3];
        let mut vmax = -1e30f32;
        for o in 0..3 {
            let mut acc = self.val_b2[o];
            for i in 0..V_HID {
                acc += self.val_w2[o * V_HID + i] * vhid[i];
            }
            vlogits[o] = acc;
            if acc > vmax {
                vmax = acc;
            }
        }
        let mut wdl = [0.0f32; 3];
        let mut vs = 0.0f32;
        for o in 0..3 {
            let e = (vlogits[o] - vmax).exp();
            wdl[o] = e;
            vs += e;
        }
        for o in 0..3 {
            wdl[o] /= vs;
        }
        EvalOut { policy, wdl, value: wdl[0] - wdl[2] }
    }

    /// Mirror-averaged inference for exact left–right symmetry.
    pub fn eval_sym(&self, b: &GenBoard, sc: &mut EvalScratch) -> EvalOut {
        let e1 = self.eval(b, sc);
        let bm = b.mirror();
        let e2 = self.eval(&bm, sc);
        let mut policy = [0.0f32; MAX_W];
        for c in 0..b.w {
            policy[c] = 0.5 * (e1.policy[c] + e2.policy[b.w - 1 - c]);
        }
        let wdl = [
            0.5 * (e1.wdl[0] + e2.wdl[0]),
            0.5 * (e1.wdl[1] + e2.wdl[1]),
            0.5 * (e1.wdl[2] + e2.wdl[2]),
        ];
        EvalOut { policy, wdl, value: wdl[0] - wdl[2] }
    }

    /// Exact forward + backward pass accumulating gradients for one sample `(b, target_pi, target_wdl)`.
    /// Returns `(total_loss, policy_loss, value_loss)`.
    pub fn forward_backward(
        &self,
        b: &GenBoard,
        target_pi: &[f32; MAX_W],
        target_wdl: [f32; 3],
        grads: &mut NetGrads,
    ) -> (f32, f32, f32) {
        let w = b.w;
        let h = b.h;
        let n_cells = w * h;
        let mut feat = vec![0.0f32; n_cells * F_IN];
        let mut glob = [0.0f32; 5];
        b.extract_features(&mut feat, &mut glob);

        // Forward with saved activations
        let mut h0_pre = vec![0.0f32; n_cells * CH];
        self.stem.forward(w, h, &feat, &mut h0_pre);
        let h0: Vec<f32> = h0_pre.iter().map(|&v| v.max(0.0)).collect();

        let mut t1_pre = vec![0.0f32; n_cells * CH];
        self.r1_a.forward(w, h, &h0, &mut t1_pre);
        let t1: Vec<f32> = t1_pre.iter().map(|&v| v.max(0.0)).collect();

        let mut h1_raw = vec![0.0f32; n_cells * CH];
        self.r1_b.forward(w, h, &t1, &mut h1_raw);
        let mut h1_pre = vec![0.0f32; n_cells * CH];
        let mut h1 = vec![0.0f32; n_cells * CH];
        for i in 0..n_cells * CH {
            let v = h0[i] + RES_SCALE * h1_raw[i];
            h1_pre[i] = v;
            h1[i] = v.max(0.0);
        }

        let mut t2_pre = vec![0.0f32; n_cells * CH];
        self.r2_a.forward(w, h, &h1, &mut t2_pre);
        let t2: Vec<f32> = t2_pre.iter().map(|&v| v.max(0.0)).collect();

        let mut h2_raw = vec![0.0f32; n_cells * CH];
        self.r2_b.forward(w, h, &t2, &mut h2_raw);
        let mut h2_pre = vec![0.0f32; n_cells * CH];
        let mut h2 = vec![0.0f32; n_cells * CH];
        for i in 0..n_cells * CH {
            let v = h1[i] + RES_SCALE * h2_raw[i];
            h2_pre[i] = v;
            h2[i] = v.max(0.0);
        }

        // Policy head forward
        let inv_h = 1.0f32 / (h as f32);
        let mut col_means = [[0.0f32; CH]; MAX_W];
        let mut logits = [-1e30f32; MAX_W];
        let mut max_l = -1e30f32;
        for c in 0..w {
            if !b.can_play(c) {
                continue;
            }
            let hc = b.heights[c] as usize;
            for r in 0..h {
                let base = (c * h + r) * CH;
                for ch in 0..CH {
                    col_means[c][ch] += h2[base + ch] * inv_h;
                }
            }
            let land_base = (c * h + hc) * CH;
            let mut acc = self.pol_b;
            for ch in 0..CH {
                acc += self.pol_w[ch] * col_means[c][ch] + self.pol_w[CH + ch] * h2[land_base + ch];
            }
            let rem_odd = ((h - hc) & 1) as f32;
            let cdist = (2.0 * c as f32 - (w - 1) as f32).abs() / (w as f32);
            acc += self.pol_w[2 * CH] * rem_odd + self.pol_w[2 * CH + 1] * cdist;
            logits[c] = acc;
            if acc > max_l { max_l = acc; }
        }
        let mut pi = [0.0f32; MAX_W];
        let mut sum_e = 0.0f32;
        for c in 0..w {
            if b.can_play(c) {
                let e = (logits[c] - max_l).exp();
                pi[c] = e;
                sum_e += e;
            }
        }
        let mut pol_loss = 0.0f32;
        for c in 0..w {
            if b.can_play(c) {
                pi[c] /= sum_e;
                if target_pi[c] > 0.0 {
                    pol_loss -= target_pi[c] * pi[c].max(1e-12).ln();
                }
            }
        }

        // Value head forward
        let mut g_mean = [0.0f32; CH];
        let mut g_max = [-1e30f32; CH];
        let mut g_argmax = [0usize; CH];
        for cell in 0..n_cells {
            let base = cell * CH;
            for ch in 0..CH {
                let v = h2[base + ch];
                g_mean[ch] += v;
                if v > g_max[ch] {
                    g_max[ch] = v;
                    g_argmax[ch] = cell;
                }
            }
        }
        let inv_n = 1.0f32 / (n_cells as f32);
        let mut vin = [0.0f32; VAL_IN];
        for ch in 0..CH {
            vin[ch] = g_mean[ch] * inv_n;
            vin[CH + ch] = g_max[ch];
        }
        for i in 0..5 {
            vin[2 * CH + i] = glob[i];
        }
        let mut vhid_pre = [0.0f32; V_HID];
        let mut vhid = [0.0f32; V_HID];
        for i in 0..V_HID {
            let mut acc = self.val_b1[i];
            let row = &self.val_w1[i * VAL_IN..(i + 1) * VAL_IN];
            for j in 0..VAL_IN {
                acc += row[j] * vin[j];
            }
            vhid_pre[i] = acc;
            vhid[i] = acc.max(0.0);
        }
        let mut vlogits = [0.0f32; 3];
        let mut vmax = -1e30f32;
        for o in 0..3 {
            let mut acc = self.val_b2[o];
            for i in 0..V_HID {
                acc += self.val_w2[o * V_HID + i] * vhid[i];
            }
            vlogits[o] = acc;
            if acc > vmax { vmax = acc; }
        }
        let mut wdl = [0.0f32; 3];
        let mut vs = 0.0f32;
        for o in 0..3 {
            let e = (vlogits[o] - vmax).exp();
            wdl[o] = e;
            vs += e;
        }
        let mut val_loss = 0.0f32;
        for o in 0..3 {
            wdl[o] /= vs;
            if target_wdl[o] > 0.0 {
                val_loss -= target_wdl[o] * wdl[o].max(1e-12).ln();
            }
        }

        // ---- Backward pass ----
        let mut d_h2 = vec![0.0f32; n_cells * CH];

        // Policy head backward
        for c in 0..w {
            if !b.can_play(c) {
                continue;
            }
            let dl = pi[c] - target_pi[c];
            let hc = b.heights[c] as usize;
            let land_base = (c * h + hc) * CH;
            grads.pol_b += dl;
            for ch in 0..CH {
                grads.pol_w[ch] += dl * col_means[c][ch];
                grads.pol_w[CH + ch] += dl * h2[land_base + ch];
                d_h2[land_base + ch] += dl * self.pol_w[CH + ch];
            }
            let rem_odd = ((h - hc) & 1) as f32;
            let cdist = (2.0 * c as f32 - (w - 1) as f32).abs() / (w as f32);
            grads.pol_w[2 * CH] += dl * rem_odd;
            grads.pol_w[2 * CH + 1] += dl * cdist;
            for r in 0..h {
                let base = (c * h + r) * CH;
                for ch in 0..CH {
                    d_h2[base + ch] += (dl * inv_h) * self.pol_w[ch];
                }
            }
        }

        // Value head backward
        let mut d_vhid = [0.0f32; V_HID];
        for o in 0..3 {
            let dv = wdl[o] - target_wdl[o];
            grads.val_b2[o] += dv;
            for i in 0..V_HID {
                grads.val_w2[o * V_HID + i] += dv * vhid[i];
                d_vhid[i] += dv * self.val_w2[o * V_HID + i];
            }
        }
        let mut d_vin = [0.0f32; VAL_IN];
        for i in 0..V_HID {
            if vhid_pre[i] <= 0.0 {
                continue;
            }
            let dh = d_vhid[i];
            grads.val_b1[i] += dh;
            let gw_row = &mut grads.val_w1[i * VAL_IN..(i + 1) * VAL_IN];
            let w_row = &self.val_w1[i * VAL_IN..(i + 1) * VAL_IN];
            for j in 0..VAL_IN {
                gw_row[j] += dh * vin[j];
                d_vin[j] += dh * w_row[j];
            }
        }
        for cell in 0..n_cells {
            let base = cell * CH;
            for ch in 0..CH {
                d_h2[base + ch] += d_vin[ch] * inv_n;
            }
        }
        for ch in 0..CH {
            d_h2[g_argmax[ch] * CH + ch] += d_vin[CH + ch];
        }

        // ResBlock 2 backward
        let mut d_h2_pre = vec![0.0f32; n_cells * CH];
        for i in 0..n_cells * CH {
            d_h2_pre[i] = if h2_pre[i] > 0.0 { d_h2[i] } else { 0.0 };
        }
        let d_h2_raw: Vec<f32> = d_h2_pre.iter().map(|&v| v * RES_SCALE).collect();
        let mut d_t2 = vec![0.0f32; n_cells * CH];
        self.r2_b.backward(w, h, &t2, &d_h2_raw, Some(&mut d_t2), &mut grads.r2_b_w, &mut grads.r2_b_b);
        for i in 0..n_cells * CH {
            if t2_pre[i] <= 0.0 { d_t2[i] = 0.0; }
        }
        let mut d_h1_branch = vec![0.0f32; n_cells * CH];
        self.r2_a.backward(w, h, &h1, &d_t2, Some(&mut d_h1_branch), &mut grads.r2_a_w, &mut grads.r2_a_b);

        // ResBlock 1 backward
        let mut d_h1_pre = vec![0.0f32; n_cells * CH];
        for i in 0..n_cells * CH {
            let d = d_h2_pre[i] + d_h1_branch[i];
            d_h1_pre[i] = if h1_pre[i] > 0.0 { d } else { 0.0 };
        }
        let d_h1_raw: Vec<f32> = d_h1_pre.iter().map(|&v| v * RES_SCALE).collect();
        let mut d_t1 = vec![0.0f32; n_cells * CH];
        self.r1_b.backward(w, h, &t1, &d_h1_raw, Some(&mut d_t1), &mut grads.r1_b_w, &mut grads.r1_b_b);
        for i in 0..n_cells * CH {
            if t1_pre[i] <= 0.0 { d_t1[i] = 0.0; }
        }
        let mut d_h0_branch = vec![0.0f32; n_cells * CH];
        self.r1_a.backward(w, h, &h0, &d_t1, Some(&mut d_h0_branch), &mut grads.r1_a_w, &mut grads.r1_a_b);

        // Stem backward
        let mut d_h0_pre = vec![0.0f32; n_cells * CH];
        for i in 0..n_cells * CH {
            let d = d_h1_pre[i] + d_h0_branch[i];
            d_h0_pre[i] = if h0_pre[i] > 0.0 { d } else { 0.0 };
        }
        self.stem.backward(w, h, &feat, &d_h0_pre, None, &mut grads.stem_w, &mut grads.stem_b);

        (pol_loss + val_loss, pol_loss, val_loss)
    }

    pub fn save(&self, path: &Path) -> std::io::Result<()> {
        if let Some(p) = path.parent() {
            std::fs::create_dir_all(p)?;
        }
        let mut w = BufWriter::new(File::create(path)?);
        w.write_all(b"C4GN0001")?;
        w.write_all(&(F_IN as u32).to_le_bytes())?;
        w.write_all(&(CH as u32).to_le_bytes())?;
        w.write_all(&(V_HID as u32).to_le_bytes())?;
        let mut write_slice = |sl: &[f32]| -> std::io::Result<()> {
            for &x in sl {
                w.write_all(&x.to_le_bytes())?;
            }
            Ok(())
        };
        write_slice(&self.stem.w)?; write_slice(&self.stem.b)?;
        write_slice(&self.r1_a.w)?; write_slice(&self.r1_a.b)?;
        write_slice(&self.r1_b.w)?; write_slice(&self.r1_b.b)?;
        write_slice(&self.r2_a.w)?; write_slice(&self.r2_a.b)?;
        write_slice(&self.r2_b.w)?; write_slice(&self.r2_b.b)?;
        write_slice(&self.pol_w)?; write_slice(&[self.pol_b])?;
        write_slice(&self.val_w1)?; write_slice(&self.val_b1)?;
        write_slice(&self.val_w2)?; write_slice(&self.val_b2)?;
        w.flush()
    }

    pub fn load(path: &Path) -> std::io::Result<Self> {
        let mut r = BufReader::new(File::open(path)?);
        let mut hdr = [0u8; 20];
        r.read_exact(&mut hdr)?;
        if &hdr[0..8] != b"C4GN0001" {
            return Err(std::io::Error::new(std::io::ErrorKind::InvalidData, "bad magic"));
        }
        let fi = u32::from_le_bytes(hdr[8..12].try_into().unwrap()) as usize;
        let ch = u32::from_le_bytes(hdr[12..16].try_into().unwrap()) as usize;
        let vh = u32::from_le_bytes(hdr[16..20].try_into().unwrap()) as usize;
        if fi != F_IN || ch != CH || vh != V_HID {
            return Err(std::io::Error::new(std::io::ErrorKind::InvalidData, "architecture mismatch"));
        }
        let mut net = Self::new(1);
        let mut read_slice = |sl: &mut [f32]| -> std::io::Result<()> {
            let mut buf = [0u8; 4];
            for x in sl.iter_mut() {
                r.read_exact(&mut buf)?;
                *x = f32::from_le_bytes(buf);
            }
            Ok(())
        };
        read_slice(&mut net.stem.w)?; read_slice(&mut net.stem.b)?;
        read_slice(&mut net.r1_a.w)?; read_slice(&mut net.r1_a.b)?;
        read_slice(&mut net.r1_b.w)?; read_slice(&mut net.r1_b.b)?;
        read_slice(&mut net.r2_a.w)?; read_slice(&mut net.r2_a.b)?;
        read_slice(&mut net.r2_b.w)?; read_slice(&mut net.r2_b.b)?;
        read_slice(&mut net.pol_w)?;
        let mut pb = [0.0f32; 1];
        read_slice(&mut pb)?;
        net.pol_b = pb[0];
        read_slice(&mut net.val_w1)?; read_slice(&mut net.val_b1)?;
        read_slice(&mut net.val_w2)?; read_slice(&mut net.val_b2)?;
        Ok(net)
    }
}

pub struct AdamW {
    pub m: NetGrads,
    pub v: NetGrads,
    pub step: u32,
}

impl AdamW {
    pub fn new() -> Self {
        Self { m: NetGrads::zeros(), v: NetGrads::zeros(), step: 0 }
    }

    pub fn update(&mut self, net: &mut GenericC4ConvNet, g: &NetGrads, lr: f32, wd: f32) {
        self.step += 1;
        let b1 = 0.9f32;
        let b2 = 0.999f32;
        let eps = 1e-8f32;
        let bc1 = 1.0 - b1.powi(self.step as i32);
        let bc2 = 1.0 - b2.powi(self.step as i32);
        let apply = |p: &mut [f32], gr: &[f32], m: &mut [f32], v: &mut [f32], decay: f32| {
            for i in 0..p.len() {
                let gi = gr[i];
                m[i] = b1 * m[i] + (1.0 - b1) * gi;
                v[i] = b2 * v[i] + (1.0 - b2) * gi * gi;
                let mh = m[i] / bc1;
                let vh = v[i] / bc2;
                p[i] = p[i] * (1.0 - lr * decay) - lr * mh / (vh.sqrt() + eps);
            }
        };
        apply(&mut net.stem.w, &g.stem_w, &mut self.m.stem_w, &mut self.v.stem_w, wd);
        apply(&mut net.stem.b, &g.stem_b, &mut self.m.stem_b, &mut self.v.stem_b, 0.0);
        apply(&mut net.r1_a.w, &g.r1_a_w, &mut self.m.r1_a_w, &mut self.v.r1_a_w, wd);
        apply(&mut net.r1_a.b, &g.r1_a_b, &mut self.m.r1_a_b, &mut self.v.r1_a_b, 0.0);
        apply(&mut net.r1_b.w, &g.r1_b_w, &mut self.m.r1_b_w, &mut self.v.r1_b_w, wd);
        apply(&mut net.r1_b.b, &g.r1_b_b, &mut self.m.r1_b_b, &mut self.v.r1_b_b, 0.0);
        apply(&mut net.r2_a.w, &g.r2_a_w, &mut self.m.r2_a_w, &mut self.v.r2_a_w, wd);
        apply(&mut net.r2_a.b, &g.r2_a_b, &mut self.m.r2_a_b, &mut self.v.r2_a_b, 0.0);
        apply(&mut net.r2_b.w, &g.r2_b_w, &mut self.m.r2_b_w, &mut self.v.r2_b_w, wd);
        apply(&mut net.r2_b.b, &g.r2_b_b, &mut self.m.r2_b_b, &mut self.v.r2_b_b, 0.0);
        apply(&mut net.pol_w, &g.pol_w, &mut self.m.pol_w, &mut self.v.pol_w, wd);
        let mut pb = [net.pol_b];
        let mut mp = [self.m.pol_b];
        let mut vp = [self.v.pol_b];
        apply(&mut pb, &[g.pol_b], &mut mp, &mut vp, 0.0);
        net.pol_b = pb[0]; self.m.pol_b = mp[0]; self.v.pol_b = vp[0];
        apply(&mut net.val_w1, &g.val_w1, &mut self.m.val_w1, &mut self.v.val_w1, wd);
        apply(&mut net.val_b1, &g.val_b1, &mut self.m.val_b1, &mut self.v.val_b1, 0.0);
        apply(&mut net.val_w2, &g.val_w2, &mut self.m.val_w2, &mut self.v.val_w2, wd);
        apply(&mut net.val_b2, &g.val_b2, &mut self.m.val_b2, &mut self.v.val_b2, 0.0);
    }
}

// ============================================================================
// 3. Tactical PUCT MCTS (Board-Size Generic)
// ============================================================================

struct MctsNode {
    visits: u32,
    value_sum: f32,
    prior: [f32; MAX_W],
    children: [u32; MAX_W], // 0 = unexpanded
    expanded: bool,
    terminal_val: Option<f32>, // from cur_player POV
    forced_col: Option<usize>, // if immediate win or single forced block
}

impl MctsNode {
    fn new() -> Self {
        Self {
            visits: 0,
            value_sum: 0.0,
            prior: [0.0; MAX_W],
            children: [0; MAX_W],
            expanded: false,
            terminal_val: None,
            forced_col: None,
        }
    }
}

pub struct MctsResult {
    pub best_col: usize,
    pub pi: [f32; MAX_W],
    pub root_q: f32,      // [-1, 1] for cur_player
    pub root_wdl: [f32; 3],
    pub col_q: [f32; MAX_W],
    pub col_visits: [u32; MAX_W],
}

pub fn mcts_search(
    net: &GenericC4ConvNet,
    root_board: &GenBoard,
    n_sims: u32,
    add_noise: bool,
    sym_eval: bool,
    rng: &mut u64,
    sc: &mut EvalScratch,
) -> MctsResult {
    let w = root_board.w;
    let cur = root_board.cur_player();
    let opp = root_board.opp_player();

    // Exact 1-ply tactical shortcut at root!
    if let Some(wc) = root_board.immediate_win_col(cur) {
        let mut pi = [0.0f32; MAX_W];
        pi[wc] = 1.0;
        let mut col_q = [0.0f32; MAX_W];
        col_q[wc] = 1.0;
        let mut col_visits = [0u32; MAX_W];
        col_visits[wc] = n_sims.max(1);
        return MctsResult { best_col: wc, pi, root_q: 1.0, root_wdl: [1.0, 0.0, 0.0], col_q, col_visits };
    }
    let (n_opp_w, opp_wc) = root_board.count_immediate_wins(opp);
    if n_opp_w == 1 {
        // Single forced block: still run MCTS on the resulting child to get accurate value!
        let child_b = root_board.play(opp_wc);
        let ev = if sym_eval { net.eval_sym(&child_b, sc) } else { net.eval(&child_b, sc) };
        let mut pi = [0.0f32; MAX_W];
        pi[opp_wc] = 1.0;
        let mut col_q = [0.0f32; MAX_W];
        col_q[opp_wc] = -ev.value;
        let mut col_visits = [0u32; MAX_W];
        col_visits[opp_wc] = n_sims.max(1);
        return MctsResult {
            best_col: opp_wc,
            pi,
            root_q: -ev.value,
            root_wdl: [ev.wdl[2], ev.wdl[1], ev.wdl[0]],
            col_q,
            col_visits,
        };
    }

    let mut nodes = Vec::with_capacity((n_sims as usize + 8).min(4096));
    nodes.push(MctsNode::new());

    // Expand root
    let root_ev = if sym_eval { net.eval_sym(root_board, sc) } else { net.eval(root_board, sc) };
    {
        let rn = &mut nodes[0];
        rn.expanded = true;
        rn.prior = root_ev.policy;
        if add_noise {
            let mut noise = [0.0f32; MAX_W];
            let mut ns = 0.0f32;
            for c in 0..w {
                if root_board.can_play(c) {
                    let g = rand_gamma_03(rng);
                    noise[c] = g;
                    ns += g;
                }
            }
            if ns > 0.0 {
                for c in 0..w {
                    if root_board.can_play(c) {
                        rn.prior[c] = 0.75 * rn.prior[c] + 0.25 * (noise[c] / ns);
                    }
                }
            }
        }
    }

    let c_puct = 1.5f32;
    let mut path: Vec<usize> = Vec::with_capacity(64);

    for _ in 0..n_sims {
        path.clear();
        let mut cur_idx = 0usize;
        let mut b = root_board.clone();
        path.push(0);

        let leaf_val = loop {
            if let Some(tv) = nodes[cur_idx].terminal_val {
                break tv;
            }
            if !nodes[cur_idx].expanded {
                let cp = b.cur_player();
                let op = b.opp_player();
                if b.winner != 0 {
                    // Previous player just won
                    nodes[cur_idx].terminal_val = Some(-1.0);
                    nodes[cur_idx].expanded = true;
                    break -1.0;
                }
                if b.is_full() {
                    nodes[cur_idx].terminal_val = Some(0.0);
                    nodes[cur_idx].expanded = true;
                    break 0.0;
                }
                if let Some(wc) = b.immediate_win_col(cp) {
                    nodes[cur_idx].terminal_val = Some(1.0);
                    nodes[cur_idx].forced_col = Some(wc);
                    nodes[cur_idx].expanded = true;
                    break 1.0;
                }
                let (nw, owc) = b.count_immediate_wins(op);
                if nw >= 2 {
                    nodes[cur_idx].terminal_val = Some(-1.0);
                    nodes[cur_idx].expanded = true;
                    break -1.0;
                }
                let ev = net.eval(&b, sc);
                nodes[cur_idx].prior = ev.policy;
                if nw == 1 {
                    nodes[cur_idx].forced_col = Some(owc);
                }
                nodes[cur_idx].expanded = true;
                break ev.value;
            }

            // Select best action via PUCT
            let best_c = if let Some(fc) = nodes[cur_idx].forced_col {
                fc
            } else {
                let sqrt_n = (nodes[cur_idx].visits as f32).sqrt().max(1.0);
                let mut best_sc = -1e30f32;
                let mut bc = 0usize;
                for c in 0..w {
                    if !b.can_play(c) {
                        continue;
                    }
                    let ch_idx = nodes[cur_idx].children[c] as usize;
                    let (q, nv) = if ch_idx == 0 {
                        (0.0f32, 0.0f32)
                    } else {
                        let cn = &nodes[ch_idx];
                        (-cn.value_sum / (cn.visits as f32).max(1.0), cn.visits as f32)
                    };
                    let sc_val = q + c_puct * nodes[cur_idx].prior[c] * sqrt_n / (1.0 + nv);
                    if sc_val > best_sc {
                        best_sc = sc_val;
                        bc = c;
                    }
                }
                bc
            };

            let mut next_idx = nodes[cur_idx].children[best_c] as usize;
            if next_idx == 0 {
                next_idx = nodes.len();
                nodes.push(MctsNode::new());
                nodes[cur_idx].children[best_c] = next_idx as u32;
            }
            b = b.play(best_c);
            cur_idx = next_idx;
            path.push(cur_idx);
        };

        // Backpropagate alternating sign
        let mut v = leaf_val;
        for &ni in path.iter().rev() {
            nodes[ni].visits += 1;
            nodes[ni].value_sum += v;
            v = -v;
        }
    }

    let mut pi = [0.0f32; MAX_W];
    let mut col_q = [0.0f32; MAX_W];
    let mut col_visits = [0u32; MAX_W];
    let mut total_v = 0u32;
    let mut best_c = 0usize;
    let mut best_v = 0u32;
    for c in 0..w {
        let ch = nodes[0].children[c] as usize;
        if ch != 0 {
            let cv = nodes[ch].visits;
            col_visits[c] = cv;
            col_q[c] = -nodes[ch].value_sum / (cv as f32).max(1.0);
            total_v += cv;
            if cv > best_v {
                best_v = cv;
                best_c = c;
            }
        }
    }
    if total_v > 0 {
        for c in 0..w {
            pi[c] = col_visits[c] as f32 / total_v as f32;
        }
    } else {
        best_c = (0..w).find(|&c| root_board.can_play(c)).unwrap_or(0);
        pi[best_c] = 1.0;
    }
    let root_q = nodes[0].value_sum / (nodes[0].visits as f32).max(1.0);
    MctsResult { best_col: best_c, pi, root_q, root_wdl: root_ev.wdl, col_q, col_visits }
}

// ============================================================================
// 4. Multi-Board Generic Self-Play Trainer (`nn-train`)
// ============================================================================

#[derive(Clone)]
struct Sample {
    board: GenBoard,
    pi: [f32; MAX_W],
    wdl: [f32; 3],
}

/// Known exact Connect Four ground truths for live accuracy validation during training!
const GROUND_TRUTH_ANCHORS: &[(usize, usize, i8)] = &[
    (6, 4, 0),  // 6x4 = Draw
    (6, 5, 0),  // 6x5 = Draw
    (6, 6, -1), // 6x6 = SecondWins
    (6, 7, 1),  // 6x7 = FirstWins
    (7, 5, 1),  // 7x5 = FirstWins
    (7, 6, 1),  // 7x6 = FirstWins
    (7, 7, 1),  // 7x7 = FirstWins
    (8, 4, 0),  // 8x4 = Draw
    (8, 6, 0),  // 8x6 = Draw
    (6, 8, -1), // 6x8 = SecondWins
];

/// Mixed board curriculum spanning narrow, wide, tall (infinite-family proxy), and frontier boards.
const TRAIN_CURRICULUM: &[(usize, usize)] = &[
    (6, 6), (6, 7), (6, 8), (6, 9), (6, 10),
    (7, 5), (7, 6), (7, 7), (7, 9),
    (8, 5), (8, 6), (8, 8),
    (9, 5), (9, 7),
    (10, 5), (12, 5),
    (10, 8), (12, 12),
];

fn play_selfplay_game(
    net: &GenericC4ConvNet,
    w: usize,
    h: usize,
    sims: u32,
    rng: &mut u64,
    sc: &mut EvalScratch,
) -> (Vec<Sample>, u8) {
    let mut b = GenBoard::new(w, h);
    let mut hist: Vec<(GenBoard, [f32; MAX_W], u8)> = Vec::with_capacity(w * h);
    let temp_plies = ((w + h) / 2).clamp(4, 10) as u16;

    while !b.is_terminal() {
        let res = mcts_search(net, &b, sims, true, false, rng, sc);
        let turn = b.cur_player();
        hist.push((b.clone(), res.pi, turn));

        let chosen = if b.ply < temp_plies {
            // Sample proportional to MCTS visit distribution
            let r = rand_f32(rng);
            let mut acc = 0.0f32;
            let mut pick = res.best_col;
            for c in 0..w {
                acc += res.pi[c];
                if r <= acc && b.can_play(c) {
                    pick = c;
                    break;
                }
            }
            pick
        } else {
            res.best_col
        };
        b = b.play(chosen);
    }

    let winner = b.winner;
    let mut samples = Vec::with_capacity(hist.len() * 2);
    for (sb, spi, turn) in hist {
        let wdl = if winner == 0 {
            [0.0, 1.0, 0.0]
        } else if winner == turn {
            [1.0, 0.0, 0.0]
        } else {
            [0.0, 0.0, 1.0]
        };
        // Original + left-right mirror augmentation!
        let mb = sb.mirror();
        let mut mpi = [0.0f32; MAX_W];
        for c in 0..w {
            mpi[w - 1 - c] = spi[c];
        }
        samples.push(Sample { board: sb, pi: spi, wdl });
        samples.push(Sample { board: mb, pi: mpi, wdl });
    }
    (samples, winner)
}

pub fn run_nn_train(
    iters: usize,
    games_per_iter: usize,
    mcts_sims: u32,
    threads: usize,
    save_path: &str,
) {
    let n_threads = if threads == 0 {
        std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4)
    } else {
        threads
    };
    let path = Path::new(save_path);
    let mut net = if path.exists() {
        println!("Resuming GenericC4ConvNet from {}", save_path);
        GenericC4ConvNet::load(path).unwrap_or_else(|_| GenericC4ConvNet::new(0xC4A1_2026_1234))
    } else {
        GenericC4ConvNet::new(0xC4A1_2026_1234)
    };
    let mut opt = AdamW::new();
    let mut replay: Vec<Sample> = Vec::with_capacity(60_000);
    let max_replay = 60_000usize;
    let mut rng: u64 = 0x9E37_79B9_7F4A_7C15;

    println!(
        "=== GENERIC FULLY-CONVOLUTIONAL ALPHAZERO TRAINER (CH={}, params={}, {} threads) ===",
        CH,
        net.num_params(),
        n_threads
    );
    println!(
        "  iters={}, games/iter={}, mcts_sims={}, curriculum={} boards, save={}",
        iters,
        games_per_iter,
        mcts_sims,
        TRAIN_CURRICULUM.len(),
        save_path
    );
    let t0 = Instant::now();

    for it in 1..=iters {
        let ti = Instant::now();
        let net_ref = &net;
        let per_t = (games_per_iter + n_threads - 1) / n_threads;

        let mut new_samples: Vec<Sample> = Vec::new();
        let mut wins = [0usize; 3]; // [draw, first, second]

        std::thread::scope(|sc| {
            let mut handles = Vec::with_capacity(n_threads);
            for tid in 0..n_threads {
                let seed = rng ^ ((it as u64).wrapping_mul(0xBF58_476D_1CE4_E5B9)) ^ ((tid as u64).wrapping_mul(0x94D0_49BB_1331_11EB));
                handles.push(sc.spawn(move || {
                    let mut trng = seed | 1;
                    let mut scratch = EvalScratch::new();
                    let mut local_s = Vec::new();
                    let mut local_w = [0usize; 3];
                    for g in 0..per_t {
                        let g_global = tid * per_t + g;
                        if g_global >= games_per_iter {
                            break;
                        }
                        let (bw, bh) = TRAIN_CURRICULUM[(it * games_per_iter + g_global) % TRAIN_CURRICULUM.len()];
                        let (s, win) = play_selfplay_game(net_ref, bw, bh, mcts_sims, &mut trng, &mut scratch);
                        local_w[win as usize] += 1;
                        local_s.extend(s);
                    }
                    (local_s, local_w)
                }));
            }
            for h in handles {
                let (ls, lw) = h.join().unwrap();
                new_samples.extend(ls);
                for k in 0..3 {
                    wins[k] += lw[k];
                }
            }
        });

        let sp_sec = ti.elapsed().as_secs_f64();
        let n_new = new_samples.len();
        replay.extend(new_samples);
        if replay.len() > max_replay {
            let drop_n = replay.len() - max_replay;
            replay.drain(0..drop_n);
        }

        // Mini-batch SGD with AdamW (parallel gradient accumulation across threads!)
        let batch_size = 64usize;
        let grad_steps = (n_new / batch_size).clamp(16, 80);
        let lr = if it <= iters / 2 { 2.5e-3 } else { 1.0e-3 };
        let mut tot_loss = 0.0f32;
        let mut pol_loss = 0.0f32;
        let mut val_loss = 0.0f32;
        let t_tr = Instant::now();

        for _ in 0..grad_steps {
            let mut idxs = [0usize; 64];
            for slot in idxs.iter_mut() {
                *slot = (xorshift64(&mut rng) as usize) % replay.len();
            }
            let mut g_acc = NetGrads::zeros();
            let mut b_tot = 0.0f32;
            let mut b_pol = 0.0f32;
            let mut b_val = 0.0f32;
            let net_r = &net;
            let rep_r = &replay;

            std::thread::scope(|sc| {
                let chunk = (batch_size + n_threads - 1) / n_threads;
                let mut hs = Vec::with_capacity(n_threads);
                for tid in 0..n_threads {
                    let lo = tid * chunk;
                    let hi = ((tid + 1) * chunk).min(batch_size);
                    if lo >= hi {
                        continue;
                    }
                    let slice = &idxs[lo..hi];
                    hs.push(sc.spawn(move || {
                        let mut lg = NetGrads::zeros();
                        let mut lt = 0.0f32;
                        let mut lp = 0.0f32;
                        let mut lv = 0.0f32;
                        for &idx in slice {
                            let s = &rep_r[idx];
                            let (t, p, v) = net_r.forward_backward(&s.board, &s.pi, s.wdl, &mut lg);
                            lt += t;
                            lp += p;
                            lv += v;
                        }
                        (lg, lt, lp, lv)
                    }));
                }
                for h in hs {
                    let (lg, lt, lp, lv) = h.join().unwrap();
                    add_grads(&mut g_acc, &lg);
                    b_tot += lt;
                    b_pol += lp;
                    b_val += lv;
                }
            });

            g_acc.scale(1.0 / batch_size as f32);
            let gn = g_acc.l2_norm();
            if gn > 5.0 {
                g_acc.scale(5.0 / gn);
            }
            opt.update(&mut net, &g_acc, lr, 1e-4);
            tot_loss += b_tot / batch_size as f32;
            pol_loss += b_pol / batch_size as f32;
            val_loss += b_val / batch_size as f32;
        }
        let tr_sec = t_tr.elapsed().as_secs_f64();

        // Evaluate anchor ground-truth accuracy periodically!
        let mut anchor_str = String::new();
        if it == 1 || it % 5 == 0 || it == iters {
            let mut scratch = EvalScratch::new();
            let mut ok = 0usize;
            for &(aw, ah, gt) in GROUND_TRUTH_ANCHORS {
                let b0 = GenBoard::new(aw, ah);
                let ev = net.eval_sym(&b0, &mut scratch);
                let pred = if ev.value > 0.2 { 1 } else if ev.value < -0.2 { -1 } else { 0 };
                if pred == gt {
                    ok += 1;
                }
            }
            anchor_str = format!(" | anchors={}/{}", ok, GROUND_TRUTH_ANCHORS.len());
            let _ = net.save(path);
        }

        println!(
            "  [iter {:3}/{}] sp={:.1}s ({} pos, +:{}/=:{}/-:{}) | tr={:.1}s ({} steps) | loss={:.3} (pol={:.3} val={:.3}){}",
            it,
            iters,
            sp_sec,
            n_new,
            wins[1],
            wins[0],
            wins[2],
            tr_sec,
            grad_steps,
            tot_loss / grad_steps as f32,
            pol_loss / grad_steps as f32,
            val_loss / grad_steps as f32,
            anchor_str
        );
    }

    net.save(path).expect("failed to save GenericC4ConvNet");
    println!(
        "=== Training complete in {:.1}s -> saved {} ===",
        t0.elapsed().as_secs_f64(),
        save_path
    );
}

// ============================================================================
// 5. Pattern Miner (`nn-patterns`): Read Structural Motifs From Optimal Play
// ============================================================================

pub fn run_nn_patterns(weights_path: &str, mcts_sims: u32, targets: &[(usize, usize)]) {
    let net = GenericC4ConvNet::load(Path::new(weights_path))
        .unwrap_or_else(|e| panic!("Failed to load weights '{}': {}", weights_path, e));
    let mut sc = EvalScratch::new();
    let mut rng: u64 = 0xCAFE_BABE_1337;

    println!(
        "=== GENERIC AI GROUND-TRUTH PREDICTOR & PATTERN MINER (weights={}, sims={}) ===",
        weights_path, mcts_sims
    );

    println!("\n--- 1. Ground-Truth Anchor Check (Known Exact Outcomes) ---");
    let mut a_ok = 0usize;
    for &(w, h, gt) in GROUND_TRUTH_ANCHORS {
        let b0 = GenBoard::new(w, h);
        let res = mcts_search(&net, &b0, mcts_sims.min(200), false, true, &mut rng, &mut sc);
        let gt_s = match gt { 1 => "+", -1 => "-", _ => "=" };
        let pred_s = if res.root_q > 0.25 { "+" } else if res.root_q < -0.25 { "-" } else { "=" };
        let hit = pred_s == gt_s;
        if hit { a_ok += 1; }
        println!(
            "  {:2}x{:<2} exact={} | AI={} (Q={:+.3}, raw WDL={:.0}%/{:.0}%/{:.0}%, best_open=c{}) {}",
            w, h, gt_s, pred_s, res.root_q,
            100.0 * res.root_wdl[0], 100.0 * res.root_wdl[1], 100.0 * res.root_wdl[2],
            res.best_col,
            if hit { "OK" } else { "MISS" }
        );
    }
    println!("  Anchor accuracy: {}/{}", a_ok, GROUND_TRUTH_ANCHORS.len());

    println!("\n--- 2. Unsolved / Infinite-Family Target Analysis & Pattern Mining ---");
    for &(w, h) in targets {
        let b0 = GenBoard::new(w, h);
        let root_res = mcts_search(&net, &b0, mcts_sims, false, true, &mut rng, &mut sc);
        let pred_s = if root_res.root_q > 0.25 {
            "FirstWins (+)"
        } else if root_res.root_q < -0.25 {
            "SecondWins (-)"
        } else {
            "Draw (=)"
        };
        let mut top_opens: Vec<(usize, u32, f32)> = (0..w)
            .map(|c| (c, root_res.col_visits[c], root_res.col_q[c]))
            .collect();
        top_opens.sort_by(|a, b| b.1.cmp(&a.1));
        let top_str: String = top_opens
            .iter()
            .take(3)
            .map(|(c, v, q)| format!("c{}(v={},q={:+.2})", c, v, q))
            .collect::<Vec<_>>()
            .join(" ");

        println!(
            "\n>>> BOARD {}x{} (W+H={}) | AI Verdict: {} | Q={:+.3} | raw WDL={:.0}%/{:.0}%/{:.0}% | Top opens: {}",
            w, h, w + h, pred_s, root_res.root_q,
            100.0 * root_res.root_wdl[0], 100.0 * root_res.root_wdl[1], 100.0 * root_res.root_wdl[2],
            top_str
        );

        // Play PV + forced-reply probes across `r0 .. r_{half-1}` to mine recurring tactical patterns!
        let half = (w + 1) / 2;
        let open_c = root_res.best_col;
        let mut same_col_rep = 0usize;
        let mut mirror_col_rep = 0usize;
        let mut adj_col_rep = 0usize;
        let mut other_col_rep = 0usize;
        let mut pair_matrix = [[0usize; MAX_W]; MAX_W];
        let mut win_row_parity = [0usize; 2]; // [even, odd]
        let mut win_dirs = [0usize; 4];       // [V, H, D/, D\]
        let mut win_outcomes = [0usize; 3];   // [draw, first, second]
        let mut wall_splits = 0usize;
        let mut col_activity = [0usize; MAX_W];
        let mut pv_moves = Vec::new();
        let mut pivot_board: Option<(usize, f32, GenBoard)> = None;

        for probe in 0..=half {
            let mut b = GenBoard::new(w, h);
            let mut last_c: Option<usize> = None;
            let mut moves = Vec::new();
            let mut reached_pivot = false;

            while !b.is_terminal() {
                let c = if b.ply == 0 && probe > 0 {
                    open_c
                } else if b.ply == 1 && probe > 0 {
                    probe - 1
                } else {
                    let sims_here = if probe == 0 { mcts_sims } else { (mcts_sims / 2).max(64) };
                    let r = mcts_search(&net, &b, sims_here, false, false, &mut rng, &mut sc);
                    if probe == 0 && !reached_pivot && r.root_q.abs() >= 0.70 && b.ply >= 6 {
                        reached_pivot = true;
                        pivot_board = Some((b.ply as usize, r.root_q, b.clone()));
                    }
                    r.best_col
                };
                if let Some(prev_c) = last_c {
                    pair_matrix[prev_c][c] += 1;
                    if c == prev_c {
                        same_col_rep += 1;
                    } else if c == w - 1 - prev_c {
                        mirror_col_rep += 1;
                    } else if c.abs_diff(prev_c) == 1 {
                        adj_col_rep += 1;
                    } else {
                        other_col_rep += 1;
                    }
                }
                col_activity[c] += 1;
                moves.push(c);
                let landing_r = b.heights[c] as usize;
                let p = b.cur_player();
                b = b.play(c);
                if b.winner != 0 {
                    win_row_parity[landing_r & 1] += 1;
                    if let Some(d) = b.win_dir_at(c, landing_r, p) {
                        win_dirs[d] += 1;
                    }
                }
                last_c = Some(c);
            }
            win_outcomes[b.winner as usize] += 1;
            // Check if any interior column reached height >= h - 1 (vertical seam wall!)
            if (1..w - 1).any(|c| b.heights[c] as usize >= h - 1) {
                wall_splits += 1;
            }
            if probe == 0 {
                pv_moves = moves;
            }
        }

        let tot_rep = (same_col_rep + mirror_col_rep + adj_col_rep + other_col_rep).max(1) as f32;
        println!(
            "  PV (len={}, result={}): {:?}",
            pv_moves.len(),
            match win_outcomes { _ => if pv_moves.len() == w * h { "Draw" } else if (pv_moves.len() & 1) == 1 { "First" } else { "Second" } },
            &pv_moves[..pv_moves.len().min(20)]
        );
        println!(
            "  Probes (+:{}/=:{}/-:{}) | Reply style: SameCol={:.1}% Mirror={:.1}% Adj={:.1}% Other={:.1}% | SeamWalls={}/{}",
            win_outcomes[1], win_outcomes[0], win_outcomes[2],
            100.0 * same_col_rep as f32 / tot_rep,
            100.0 * mirror_col_rep as f32 / tot_rep,
            100.0 * adj_col_rep as f32 / tot_rep,
            100.0 * other_col_rep as f32 / tot_rep,
            wall_splits, half + 1
        );
        println!(
            "  Winning 4-in-a-row: RowParity(even={}, odd={}) | Dir(V={}, H={}, D/={}, D\\={})",
            win_row_parity[0], win_row_parity[1],
            win_dirs[0], win_dirs[1], win_dirs[2], win_dirs[3]
        );
        // Top non-self column reply pairs (potential BaseInverse / Mirror / Handoff pairs!)
        let mut pairs: Vec<(usize, usize, usize)> = Vec::new();
        for a in 0..w {
            for b_c in 0..w {
                if a != b_c && pair_matrix[a][b_c] > 0 {
                    pairs.push((a, b_c, pair_matrix[a][b_c]));
                }
            }
        }
        pairs.sort_by(|x, y| y.2.cmp(&x.2));
        let top_pairs: String = pairs
            .iter()
            .take(5)
            .map(|(a, b_c, n)| format!("c{}->c{}({})", a, b_c, n))
            .collect::<Vec<_>>()
            .join(", ");
        let tot_moves: usize = col_activity[..w].iter().sum();
        let mut act_cols: Vec<(usize, usize)> = (0..w).map(|c| (c, col_activity[c])).collect();
        act_cols.sort_by(|a, b| b.1.cmp(&a.1));
        let top4_pct = 100.0 * act_cols.iter().take(4).map(|x| x.1).sum::<usize>() as f32 / tot_moves.max(1) as f32;
        println!(
            "  Top cross-col replies: [{}] | Top-4 cols share={:.1}% ({:?})",
            top_pairs,
            top4_pct,
            act_cols.iter().take(4).map(|x| x.0).collect::<Vec<_>>()
        );
        if let Some((ply, q, pb)) = pivot_board {
            println!("  Pivot position (ply={}, Q={:+.2} for {}):", ply, q, if (ply & 1) == 0 { "First(X)" } else { "Second(O)" });
            println!("{}", pb.format_ascii());
        }
    }
}

// ============================================================================
// Helpers & Exact Numerical Gradient Check Test
// ============================================================================

fn add_grads(dst: &mut NetGrads, src: &NetGrads) {
    let add = |a: &mut [f32], b: &[f32]| {
        for i in 0..a.len() {
            a[i] += b[i];
        }
    };
    add(&mut dst.stem_w, &src.stem_w); add(&mut dst.stem_b, &src.stem_b);
    add(&mut dst.r1_a_w, &src.r1_a_w); add(&mut dst.r1_a_b, &src.r1_a_b);
    add(&mut dst.r1_b_w, &src.r1_b_w); add(&mut dst.r1_b_b, &src.r1_b_b);
    add(&mut dst.r2_a_w, &src.r2_a_w); add(&mut dst.r2_a_b, &src.r2_a_b);
    add(&mut dst.r2_b_w, &src.r2_b_w); add(&mut dst.r2_b_b, &src.r2_b_b);
    add(&mut dst.pol_w, &src.pol_w); dst.pol_b += src.pol_b;
    add(&mut dst.val_w1, &src.val_w1); add(&mut dst.val_b1, &src.val_b1);
    add(&mut dst.val_w2, &src.val_w2); add(&mut dst.val_b2, &src.val_b2);
}

#[inline]
fn xorshift64(s: &mut u64) -> u64 {
    let mut x = *s;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    *s = x;
    x
}

#[inline]
fn rand_f32(s: &mut u64) -> f32 {
    ((xorshift64(s) >> 40) as f32) * (1.0 / 16777216.0)
}

fn rand_normal(s: &mut u64) -> f32 {
    let u1 = rand_f32(s).max(1e-7);
    let u2 = rand_f32(s);
    (-2.0 * u1.ln()).sqrt() * (std::f32::consts::TAU * u2).cos()
}

/// Approximate Gamma(0.3, 1.0) draw for Dirichlet exploration noise at MCTS root.
fn rand_gamma_03(s: &mut u64) -> f32 {
    // Marsaglia-Tsang for alpha = 1.3 then scale by U^(1/0.3)
    let d = 1.3f32 - 1.0 / 3.0;
    let c = (1.0 / (9.0 * d)).sqrt();
    let g13 = loop {
        let x = rand_normal(s);
        let v = (1.0 + c * x).powi(3);
        if v <= 0.0 {
            continue;
        }
        let u = rand_f32(s).max(1e-7);
        if u < 1.0 - 0.0331 * x * x * x * x || u.ln() < 0.5 * x * x + d * (1.0 - v + v.ln()) {
            break d * v;
        }
    };
    g13 * rand_f32(s).max(1e-7).powf(1.0 / 0.3)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn generic_convnet_exact_gradient_and_multi_size_check() {
        // 1. Verify exact same network runs across diverse sizes (5x4, 7x6, 6x10, 12x5, 12x12)!
        let mut net = GenericC4ConvNet::new(0x1234_5678);
        let mut sc = EvalScratch::new();
        for &(w, h) in &[(5, 4), (7, 6), (6, 10), (12, 5), (12, 12)] {
            let b = GenBoard::new(w, h).play(w / 2);
            let out = net.eval(&b, &mut sc);
            let psum: f32 = out.policy[..w].iter().sum();
            let wsum: f32 = out.wdl.iter().sum();
            assert!((psum - 1.0).abs() < 1e-5, "policy sum {} on {}x{}", psum, w, h);
            assert!((wsum - 1.0).abs() < 1e-5, "wdl sum {} on {}x{}", wsum, w, h);
        }

        // 2. Finite-difference gradient check across every layer on a nontrivial board!
        let b = GenBoard::new(7, 6).play(3).play(3).play(2).play(4).play(2);
        let mut t_pi = [0.0f32; MAX_W];
        t_pi[1] = 0.25;
        t_pi[3] = 0.55;
        t_pi[5] = 0.20;
        let t_wdl = [0.7, 0.2, 0.1];
        let mut g = NetGrads::zeros();
        let (_loss0, _, _) = net.forward_backward(&b, &t_pi, t_wdl, &mut g);

        let eps = 2e-3f32;
        let eval_loss = |n: &GenericC4ConvNet| -> f32 {
            let mut s = EvalScratch::new();
            let o = n.eval(&b, &mut s);
            let mut l = 0.0f32;
            for c in 0..b.w {
                if t_pi[c] > 0.0 {
                    l -= t_pi[c] * o.policy[c].max(1e-12).ln();
                }
            }
            for k in 0..3 {
                if t_wdl[k] > 0.0 {
                    l -= t_wdl[k] * o.wdl[k].max(1e-12).ln();
                }
            }
            l
        };

        let check_param = |name: &str, net: &mut GenericC4ConvNet, getter: fn(&mut GenericC4ConvNet) -> &mut f32, analytic: f32| {
            let orig = *getter(net);
            *getter(net) = orig + eps;
            let lp = eval_loss(net);
            *getter(net) = orig - eps;
            let lm = eval_loss(net);
            *getter(net) = orig;
            let num = (lp - lm) / (2.0 * eps);
            let rel = (num - analytic).abs() / (num.abs().max(analytic.abs()).max(1e-3));
            assert!(
                rel < 3e-2 || (num - analytic).abs() < 5e-4,
                "Grad mismatch on {}: analytic={} numeric={} rel={}",
                name, analytic, num, rel
            );
        };

        check_param("pol_w[0]", &mut net, |n| &mut n.pol_w[0], g.pol_w[0]);
        check_param("pol_w[CH+3]", &mut net, |n| &mut n.pol_w[CH + 3], g.pol_w[CH + 3]);
        check_param("pol_w[2*CH]", &mut net, |n| &mut n.pol_w[2 * CH], g.pol_w[2 * CH]);
        check_param("val_w2[5]", &mut net, |n| &mut n.val_w2[5], g.val_w2[5]);
        check_param("val_w1[17]", &mut net, |n| &mut n.val_w1[17], g.val_w1[17]);
        check_param("r2_b.w[100]", &mut net, |n| &mut n.r2_b.w[100], g.r2_b_w[100]);
        check_param("r2_a.w[200]", &mut net, |n| &mut n.r2_a.w[200], g.r2_a_w[200]);
        check_param("r1_b.w[300]", &mut net, |n| &mut n.r1_b.w[300], g.r1_b_w[300]);
        check_param("r1_a.w[400]", &mut net, |n| &mut n.r1_a.w[400], g.r1_a_w[400]);
        check_param("stem.w[50]", &mut net, |n| &mut n.stem.w[50], g.stem_w[50]);
    }
}
