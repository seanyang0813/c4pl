//! Two-ended symbolic infinite-height Connect Four solver & Lean 4 exporter (`LeanC4PL.Band`).
//! Solves `Band(w, K, T)` simultaneously for ALL heights `H(m) = K + 2*m + T` (`m >= 2`).

use std::collections::{HashMap, VecDeque};
use std::fmt::Write;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum ColBand {
    Low(u32),
    MidEven,
    MidOdd,
    MidUsed,
    Top(u32),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BandReply {
    WinLow(u32),
    WinTop(u32),
    PlayLow(u32, usize),
    PlayTop(u32, usize),
    PlayMidOdd(u32, usize, usize),
    EnterMidOdd(usize),
    MidEvenStep(usize),
    DrawEnd,
}

#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct BandKey {
    pub mine_lo: u128,
    pub opp_lo: u128,
    pub mine_top: u128,
    pub opp_top: u128,
    pub cols: Vec<ColBand>,
}

#[derive(Clone, Debug)]
pub struct BandStateOut {
    pub key: BandKey,
    pub replies: Vec<(u32, BandReply)>,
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

fn quiet_lo(w: u32, k: u32, mine_lo: u128, opp_lo: u128) -> bool {
    let h = k + 3;
    let rm = row_mask_lo(w, k);
    let mp = mine_lo & rm;
    let mq = opp_lo & rm;
    // If p at K-1: q can only get K, K+2. If q at K-1: p got K, so q can get K+1, K+2 (after PlayMidOdd).
    let highs = (mp << 1) | (mp << 3) | (mq << 2) | (mq << 3);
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

fn quiet_top(w: u32, k: u32, t: u32, mine_lo: u128, opp_lo: u128, opp_top: u128) -> bool {
    let h = t + 3;
    let fp = project_row_k1(w, k, t, mine_lo);
    let fq = project_row_k1(w, k, t, opp_lo);
    // If p at K-1: q can only get K+2m-2 (bit 1). If q at K-1: q can get bits 0, 1, 2 (after PlayMidOdd).
    let lows_top = (fp << 1) | fq | (fq << 1) | (fq << 2);
    let v = opp_top & ((opp_top << 1) | (fq << 3));
    let n = opp_top | lows_top;
    !hit(1, opp_top | (fq << 2))
        && !through(h + 1, n, v)
        && !through(h + 2, n, v)
        && !through(h, n, v)
}

fn all_top_full(t: u32, cols: &[ColBand]) -> bool {
    cols.iter().all(|&cb| cb == ColBand::Top(t))
}

fn has_playable(t: u32, cols: &[ColBand]) -> bool {
    cols.iter().any(|&cb| cb != ColBand::Top(t))
}

#[derive(Clone, Debug)]
enum RawReply {
    WinLow(u32),
    WinTop(u32),
    PlayLow(u32, BandKey),
    PlayTop(u32, BandKey),
    PlayMidOdd(u32, BandKey, BandKey),
    EnterMidOdd(BandKey),
    MidEvenStep(BandKey),
    DrawEnd,
}

struct BandSolver {
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    max_nodes: usize,
    nodes: usize,
    memo: HashMap<BandKey, Option<Vec<(u32, RawReply)>>>,
}

impl BandSolver {
    fn new(w: u32, k: u32, t: u32, win: bool, max_nodes: usize) -> Self {
        Self {
            w,
            k,
            t,
            win,
            max_nodes,
            nodes: 0,
            memo: HashMap::new(),
        }
    }

    fn reply_order(&self, opp_c: u32) -> Vec<u32> {
        let mut order = Vec::with_capacity(self.w as usize);
        // Hybrid ClaimEven + single center-pair strategy:
        // Every horizontal 4-in-a-row on widths 4, 5, 6 contains the central pair {p0, p1}.
        // Pairing {p0, p1} blocks row-0 horizontal threats while all outer columns answer on top!
        let p0 = (self.w.saturating_sub(2)) / 2;
        let p1 = p0 + 1;
        if opp_c == p0 && p1 < self.w {
            order.push(p1);
            order.push(p0);
        } else if opp_c == p1 {
            order.push(p0);
            order.push(p1);
        } else {
            order.push(opp_c);
        }
        let mirror = self.w - 1 - opp_c;
        if !order.contains(&mirror) {
            order.push(mirror);
        }
        let mut rest: Vec<u32> = (0..self.w).filter(|c| !order.contains(c)).collect();
        let center2 = self.w - 1;
        rest.sort_by_key(|&c| (2 * c).abs_diff(center2));
        order.extend(rest);
        order
    }

    fn solve_reply(
        &mut self,
        opp_c: u32,
        mine_lo: u128,
        opp_lo: u128,
        mine_top: u128,
        opp_top: u128,
        cols: &[ColBand],
    ) -> Option<RawReply> {
        // 1. Check immediate wins first
        for d in 0..self.w {
            match cols[d as usize] {
                ColBand::Low(r) if r < self.k => {
                    let ml = mine_lo | (1u128 << bit(self.k + 3, d, r));
                    if four(self.k + 3, ml) {
                        return Some(RawReply::WinLow(d));
                    }
                }
                ColBand::Top(tt) if tt < self.t => {
                    let mt = mine_top | (1u128 << bit(self.t + 3, d, 3 + tt));
                    if four(self.t + 3, mt) {
                        return Some(RawReply::WinTop(d));
                    }
                }
                _ => {}
            }
        }

        // 2. Check terminal draw
        if !self.win && all_top_full(self.t, cols) {
            return Some(RawReply::DrawEnd);
        }

        let order = self.reply_order(opp_c);

        // 2.5. Prefer a reply whose target state is ALREADY proved in memo (dramatically shrinks table!)
        for &d in &order {
            match cols[d as usize] {
                ColBand::Low(r) if r < self.k => {
                    let ml = mine_lo | (1u128 << bit(self.k + 3, d, r));
                    let mut cols2 = cols.to_vec();
                    cols2[d as usize] = if r + 1 < self.k {
                        ColBand::Low(r + 1)
                    } else {
                        ColBand::MidEven
                    };
                    let nxt = BandKey { mine_lo: ml, opp_lo, mine_top, opp_top, cols: cols2 };
                    if matches!(self.memo.get(&nxt), Some(Some(_))) {
                        return Some(RawReply::PlayLow(d, nxt));
                    }
                }
                ColBand::Top(tt) if tt < self.t => {
                    let mt = mine_top | (1u128 << bit(self.t + 3, d, 3 + tt));
                    let mut cols2 = cols.to_vec();
                    cols2[d as usize] = ColBand::Top(tt + 1);
                    let nxt = BandKey { mine_lo, opp_lo, mine_top: mt, opp_top, cols: cols2 };
                    if matches!(self.memo.get(&nxt), Some(Some(_))) {
                        return Some(RawReply::PlayTop(d, nxt));
                    }
                }
                _ => {}
            }
        }

        // 3. Try replies in heuristic order
        for d in order {
            match cols[d as usize] {
                ColBand::Low(r) if r < self.k => {
                    let ml = mine_lo | (1u128 << bit(self.k + 3, d, r));
                    let mut cols2 = cols.to_vec();
                    cols2[d as usize] = if r + 1 < self.k {
                        ColBand::Low(r + 1)
                    } else {
                        ColBand::MidEven
                    };
                    let nxt = BandKey {
                        mine_lo: ml,
                        opp_lo,
                        mine_top,
                        opp_top,
                        cols: cols2,
                    };
                    if self.solve(&nxt) {
                        return Some(RawReply::PlayLow(d, nxt));
                    }
                }
                ColBand::Top(tt) if tt < self.t => {
                    let mt = mine_top | (1u128 << bit(self.t + 3, d, 3 + tt));
                    let mut cols2 = cols.to_vec();
                    cols2[d as usize] = ColBand::Top(tt + 1);
                    let nxt = BandKey {
                        mine_lo,
                        opp_lo,
                        mine_top: mt,
                        opp_top,
                        cols: cols2,
                    };
                    if self.solve(&nxt) {
                        return Some(RawReply::PlayTop(d, nxt));
                    }
                }
                ColBand::MidOdd => {
                    let mut cols_stay = cols.to_vec();
                    cols_stay[d as usize] = ColBand::MidUsed;
                    let nxt_stay = BandKey {
                        mine_lo,
                        opp_lo,
                        mine_top,
                        opp_top,
                        cols: cols_stay,
                    };
                    let mut cols_exit = cols.to_vec();
                    cols_exit[d as usize] = ColBand::Top(0);
                    let nxt_exit = BandKey {
                        mine_lo,
                        opp_lo,
                        mine_top,
                        opp_top,
                        cols: cols_exit,
                    };
                    if self.solve(&nxt_exit) && self.solve(&nxt_stay) {
                        return Some(RawReply::PlayMidOdd(d, nxt_stay, nxt_exit));
                    }
                }
                _ => {}
            }
        }
        None
    }

    fn solve(&mut self, key: &BandKey) -> bool {
        if let Some(res) = self.memo.get(key) {
            return res.is_some();
        }
        if self.nodes >= self.max_nodes {
            return false;
        }
        self.nodes += 1;

        if !quiet_lo(self.w, self.k, key.mine_lo, key.opp_lo)
            || !quiet_top(self.w, self.k, self.t, key.mine_lo, key.opp_lo, key.opp_top)
        {
            self.memo.insert(key.clone(), None);
            return false;
        }
        if self.win && !has_playable(self.t, &key.cols) {
            self.memo.insert(key.clone(), None);
            return false;
        }

        let mut opp_cols: Vec<u32> = (0..self.w)
            .filter(|&c| key.cols[c as usize] != ColBand::Top(self.t))
            .collect();
        opp_cols.sort_by_key(|&c| match key.cols[c as usize] {
            ColBand::Low(r) if r + 1 == self.k => 0,
            ColBand::MidOdd => 1,
            ColBand::Top(_) => 2,
            ColBand::Low(_) => 3,
            ColBand::MidEven | ColBand::MidUsed => 4,
        });

        let mut replies: Vec<(u32, RawReply)> = Vec::new();
        for c in opp_cols {
            match key.cols[c as usize] {
                ColBand::Top(tt) if tt < self.t => {
                    let ot = key.opp_top | (1u128 << bit(self.t + 3, c, 3 + tt));
                    if !quiet_top(self.w, self.k, self.t, key.mine_lo, key.opp_lo, ot) {
                        self.memo.insert(key.clone(), None);
                        return false;
                    }
                    let mut cols1 = key.cols.clone();
                    cols1[c as usize] = ColBand::Top(tt + 1);
                    match self.solve_reply(c, key.mine_lo, key.opp_lo, key.mine_top, ot, &cols1) {
                        Some(rep) => replies.push((c, rep)),
                        None => {
                            self.memo.insert(key.clone(), None);
                            return false;
                        }
                    }
                }
                ColBand::Low(r) if r + 1 < self.k => {
                    let ol = key.opp_lo | (1u128 << bit(self.k + 3, c, r));
                    if !quiet_lo(self.w, self.k, key.mine_lo, ol)
                        || !quiet_top(self.w, self.k, self.t, key.mine_lo, ol, key.opp_top)
                    {
                        self.memo.insert(key.clone(), None);
                        return false;
                    }
                    let mut cols1 = key.cols.clone();
                    cols1[c as usize] = ColBand::Low(r + 1);
                    match self.solve_reply(c, key.mine_lo, ol, key.mine_top, key.opp_top, &cols1) {
                        Some(rep) => replies.push((c, rep)),
                        None => {
                            self.memo.insert(key.clone(), None);
                            return false;
                        }
                    }
                }
                ColBand::Low(r) if r + 1 == self.k => {
                    let ol = key.opp_lo | (1u128 << bit(self.k + 3, c, r));
                    if !quiet_lo(self.w, self.k, key.mine_lo, ol)
                        || !quiet_top(self.w, self.k, self.t, key.mine_lo, ol, key.opp_top)
                    {
                        self.memo.insert(key.clone(), None);
                        return false;
                    }
                    let mut cols1 = key.cols.clone();
                    cols1[c as usize] = ColBand::MidOdd;
                    let nxt = BandKey {
                        mine_lo: key.mine_lo,
                        opp_lo: ol,
                        mine_top: key.mine_top,
                        opp_top: key.opp_top,
                        cols: cols1,
                    };
                    if self.solve(&nxt) {
                        replies.push((c, RawReply::EnterMidOdd(nxt)));
                    } else {
                        self.memo.insert(key.clone(), None);
                        return false;
                    }
                }
                ColBand::MidEven | ColBand::MidUsed => {
                    let mut cols1 = key.cols.clone();
                    cols1[c as usize] = ColBand::Top(0);
                    let nxt = BandKey {
                        mine_lo: key.mine_lo,
                        opp_lo: key.opp_lo,
                        mine_top: key.mine_top,
                        opp_top: key.opp_top,
                        cols: cols1,
                    };
                    if self.solve(&nxt) {
                        replies.push((c, RawReply::MidEvenStep(nxt)));
                    } else {
                        self.memo.insert(key.clone(), None);
                        return false;
                    }
                }
                ColBand::MidOdd => {
                    let mut cols1 = key.cols.clone();
                    cols1[c as usize] = ColBand::Top(0);
                    match self.solve_reply(
                        c,
                        key.mine_lo,
                        key.opp_lo,
                        key.mine_top,
                        key.opp_top,
                        &cols1,
                    ) {
                        Some(rep) => replies.push((c, rep)),
                        None => {
                            self.memo.insert(key.clone(), None);
                            return false;
                        }
                    }
                }
                _ => {}
            }
        }

        replies.sort_by_key(|(c, _)| *c);
        self.memo.insert(key.clone(), Some(replies));
        true
    }

    fn extract_table(&self, root: &BandKey) -> Vec<BandStateOut> {
        let mut id_of: HashMap<BandKey, usize> = HashMap::new();
        let mut order: Vec<BandKey> = Vec::new();
        let mut q: VecDeque<BandKey> = VecDeque::new();
        id_of.insert(root.clone(), 0);
        order.push(root.clone());
        q.push_back(root.clone());

        while let Some(cur) = q.pop_front() {
            if let Some(Some(reps)) = self.memo.get(&cur) {
                for (_, rep) in reps {
                    let mut push_key = |nk: &BandKey| {
                        if !id_of.contains_key(nk) {
                            let idx = order.len();
                            id_of.insert(nk.clone(), idx);
                            order.push(nk.clone());
                            q.push_back(nk.clone());
                        }
                    };
                    match rep {
                        RawReply::PlayLow(_, k)
                        | RawReply::PlayTop(_, k)
                        | RawReply::EnterMidOdd(k)
                        | RawReply::MidEvenStep(k) => push_key(k),
                        RawReply::PlayMidOdd(_, k1, k2) => {
                            push_key(k1);
                            push_key(k2);
                        }
                        _ => {}
                    }
                }
            }
        }

        order
            .into_iter()
            .map(|k| {
                let raw = self.memo.get(&k).unwrap().as_ref().unwrap();
                let replies = raw
                    .iter()
                    .map(|(c, r)| {
                        let br = match r {
                            RawReply::WinLow(d) => BandReply::WinLow(*d),
                            RawReply::WinTop(d) => BandReply::WinTop(*d),
                            RawReply::PlayLow(d, nk) => BandReply::PlayLow(*d, id_of[nk]),
                            RawReply::PlayTop(d, nk) => BandReply::PlayTop(*d, id_of[nk]),
                            RawReply::PlayMidOdd(d, k1, k2) => {
                                BandReply::PlayMidOdd(*d, id_of[k1], id_of[k2])
                            }
                            RawReply::EnterMidOdd(nk) => BandReply::EnterMidOdd(id_of[nk]),
                            RawReply::MidEvenStep(nk) => BandReply::MidEvenStep(id_of[nk]),
                            RawReply::DrawEnd => BandReply::DrawEnd,
                        };
                        (*c, br)
                    })
                    .collect();
                BandStateOut { key: k, replies }
            })
            .collect()
    }
}

pub fn solve_band_second(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    max_nodes: usize,
) -> Option<(Vec<BandStateOut>, usize)> {
    let root = BandKey {
        mine_lo: 0,
        opp_lo: 0,
        mine_top: 0,
        opp_top: 0,
        cols: vec![ColBand::Low(0); w as usize],
    };
    let mut solver = BandSolver::new(w, k, t, win, max_nodes);
    if solver.solve(&root) {
        let tbl = solver.extract_table(&root);
        Some((tbl, solver.nodes))
    } else {
        None
    }
}

pub fn solve_band_first(
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: u32,
    max_nodes: usize,
) -> Option<(Vec<BandStateOut>, usize)> {
    let mut cols = vec![ColBand::Low(0); w as usize];
    cols[open_col as usize] = ColBand::Low(1);
    let root = BandKey {
        mine_lo: 1u128 << bit(k + 3, open_col, 0),
        opp_lo: 0,
        mine_top: 0,
        opp_top: 0,
        cols,
    };
    let mut solver = BandSolver::new(w, k, t, win, max_nodes);
    if solver.solve(&root) {
        let tbl = solver.extract_table(&root);
        Some((tbl, solver.nodes))
    } else {
        None
    }
}

fn emit_col_band(cb: ColBand) -> String {
    match cb {
        ColBand::Low(r) => format!(".low {}", r),
        ColBand::MidEven => ".midEven".to_string(),
        ColBand::MidOdd => ".midOdd".to_string(),
        ColBand::MidUsed => ".midUsed".to_string(),
        ColBand::Top(t) => format!(".top {}", t),
    }
}

fn emit_band_reply(r: BandReply) -> String {
    match r {
        BandReply::WinLow(d) => format!(".winLow {}", d),
        BandReply::WinTop(d) => format!(".winTop {}", d),
        BandReply::PlayLow(d, j) => format!(".playLow {} {}", d, j),
        BandReply::PlayTop(d, j) => format!(".playTop {} {}", d, j),
        BandReply::PlayMidOdd(d, j1, j2) => format!(".playMidOdd {} {} {}", d, j1, j2),
        BandReply::EnterMidOdd(j) => format!(".enterMidOdd {}", j),
        BandReply::MidEvenStep(j) => format!(".midEvenStep {}", j),
        BandReply::DrawEnd => ".drawEnd".to_string(),
    }
}

fn fmt_state(st: &BandStateOut) -> String {
    let cols_s: Vec<String> = st.key.cols.iter().map(|&c| emit_col_band(c)).collect();
    let reps_s: Vec<String> = st
        .replies
        .iter()
        .map(|(c, r)| format!("({}, {})", c, emit_band_reply(*r)))
        .collect();
    format!(
        "{{ mineLo := {}, oppLo := {}, mineTop := {}, oppTop := {}, cols := #[{}], replies := [{}] }}",
        st.key.mine_lo,
        st.key.opp_lo,
        st.key.mine_top,
        st.key.opp_top,
        cols_s.join(", "),
        reps_s.join(", "),
    )
}

fn emit_subtree_expr(tbl: &[BandStateOut], lo: usize, d: u32) -> String {
    if lo >= tbl.len() {
        return ".empty".to_string();
    }
    if d == 0 {
        return format!("(.leaf {})", fmt_state(&tbl[lo]));
    }
    let mid = lo + (1usize << (d - 1));
    let l = emit_subtree_expr(tbl, lo, d - 1);
    let r = emit_subtree_expr(tbl, mid, d - 1);
    format!("(.node {} {})", l, r)
}

/// Emit an O(log N) balanced binary `BandTree` definition + subtree-chunked `checkBandTree` proofs
/// so Lean 4 and official `leanchecker` verify each ~32-state subtree independently in seconds!
pub fn emit_band_tree_and_check(
    tbl_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    tbl: &[BandStateOut],
) -> (String, String) {
    let n = tbl.len();
    let mut depth: u32 = 0;
    while (1usize << depth) < n.max(1) {
        depth += 1;
    }
    let sub_d: u32 = depth.min(5); // <= 32 states per leaf chunk
    let top_d: u32 = depth - sub_d;
    let num_sub = 1usize << top_d;
    let stride = 1usize << sub_d;
    let win_s = if win { "true" } else { "false" };

    let mut out = String::new();

    // 1. Emit each non-empty subtree definition
    let mut sub_names: Vec<Option<String>> = Vec::with_capacity(num_sub);
    for s in 0..num_sub {
        let lo = s * stride;
        if lo >= n {
            sub_names.push(None);
        } else {
            let sname = format!("{}_s{}", tbl_name, s);
            let expr = emit_subtree_expr(tbl, lo, sub_d);
            writeln!(out, "private def {} : BandTree := {}", sname, expr).unwrap();
            sub_names.push(Some(sname));
        }
    }

    // 2. Build top tree expression referencing named subtrees
    fn build_top(sub_names: &[Option<String>], lo: usize, len: usize) -> String {
        if len == 1 {
            return sub_names[lo].clone().unwrap_or_else(|| ".empty".to_string());
        }
        let half = len / 2;
        if (lo..lo + len).all(|i| sub_names[i].is_none()) {
            return ".empty".to_string();
        }
        let l = build_top(sub_names, lo, half);
        let r = build_top(sub_names, lo + half, half);
        format!("(.node {} {})", l, r)
    }

    let tree_expr = build_top(&sub_names, 0, num_sub);
    writeln!(
        out,
        "private def {} : BandTable := {{ depth := {}, tree := {} }}\n",
        tbl_name, depth, tree_expr
    )
    .unwrap();

    // 3. Prove each non-empty subtree with `by rfl`
    let mut chk_names: Vec<Option<String>> = Vec::with_capacity(num_sub);
    for s in 0..num_sub {
        if let Some(ref sname) = sub_names[s] {
            let cname = format!("{}_c{}", tbl_name, s);
            writeln!(
                out,
                "private theorem {} : checkBandTree {} {} {} {} {} {} = true := by rfl",
                cname, w, k, t, win_s, tbl_name, sname
            )
            .unwrap();
            chk_names.push(Some(cname));
        } else {
            chk_names.push(None);
        }
    }

    // 4. Combine subtree proofs using `checkBandTree_node`
    fn combine_proofs(chk_names: &[Option<String>], lo: usize, len: usize) -> String {
        if len == 1 {
            return chk_names[lo].clone().unwrap_or_else(|| "rfl".to_string());
        }
        let half = len / 2;
        if (lo..lo + len).all(|i| chk_names[i].is_none()) {
            return "rfl".to_string();
        }
        let l = combine_proofs(chk_names, lo, half);
        let r = combine_proofs(chk_names, lo + half, half);
        format!("(checkBandTree_node {} {})", l, r)
    }

    let all_name = format!("{}_all", tbl_name);
    let comb = combine_proofs(&chk_names, 0, num_sub);
    writeln!(
        out,
        "private theorem {} : checkBandTree {} {} {} {} {} {}.tree = true :=\n  {}",
        all_name, w, k, t, win_s, tbl_name, tbl_name, comb
    )
    .unwrap();

    (out, all_name)
}

