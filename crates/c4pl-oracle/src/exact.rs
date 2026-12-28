//! Exact full-board Connect Four solver for small/midgame ground-truth validation (SPEC-001 §4.1.2).

use c4pl_core::bits::*;
use std::collections::HashMap;

/// Exact game-theoretic value from the perspective of the player to move (`cur`):
/// `1` = current player wins, `0` = draw, `-1` = current player loses.
pub struct ExactSolver {
    pub w: u32,
    pub h: u32,
    board: Mask,
    tt: HashMap<(Mask, Mask), (i8, i8)>,
    pub nodes: u64,
    pub node_limit: u64,
    pub aborted: bool,
}

impl ExactSolver {
    pub fn new(w: u32, h: u32, node_limit: u64) -> Self {
        Self {
            w,
            h,
            board: rows(h, h, w),
            tt: HashMap::new(),
            nodes: 0,
            node_limit,
            aborted: false,
        }
    }

    /// Evaluate a position where `cur` is about to move (`opp` just moved, neither has 4-in-a-row yet).
    pub fn solve(&mut self, cur: Mask, opp: Mask, next: Mask) -> Option<i8> {
        self.aborted = false;
        let v = self.negamax(cur, opp, next, -1, 1);
        if self.aborted { None } else { Some(v) }
    }

    fn negamax(&mut self, cur: Mask, opp: Mask, next: Mask, mut alpha: i8, mut beta: i8) -> i8 {
        if self.aborted {
            return 0;
        }
        self.nodes += 1;
        if self.nodes > self.node_limit {
            self.aborted = true;
            return 0;
        }
        let legal = next & self.board;
        if legal == 0 {
            return 0; // draw
        }
        let my_wins = winning(self.h, cur) & legal;
        if my_wins != 0 {
            return 1;
        }
        // Forced blocks: if opponent has immediate winning cells in `legal`, we MUST play one of them.
        let opp_wins = winning(self.h, opp) & legal;
        if opp_wins != 0 {
            if opp_wins & (opp_wins - 1) != 0 {
                return -1; // double threat
            }
            let m = opp_wins;
            let nx2 = after(next, m);
            return -self.negamax(opp, cur | m, nx2, -beta, -alpha);
        }

        let orig_alpha = alpha;
        let orig_beta = beta;

        // Canonical key modulo horizontal mirror
        let key = {
            let k1 = (cur, cur | opp);
            let mc = mirror_mask(self.h, self.w, cur);
            let mo = mirror_mask(self.h, self.w, cur | opp);
            let k2 = (mc, mo);
            if k2 < k1 { k2 } else { k1 }
        };
        if let Some(&(lo, hi)) = self.tt.get(&key) {
            if lo >= beta {
                return lo;
            }
            if hi <= alpha {
                return hi;
            }
            if lo > alpha {
                alpha = lo;
            }
            if hi < beta {
                beta = hi;
            }
            if alpha >= beta {
                return alpha;
            }
        }

        // Center-first move ordering
        let mut cols = [0u32; 16];
        let mut n = 0usize;
        let mid = self.w / 2;
        for delta in 0..self.w {
            let c = if delta % 2 == 0 {
                mid + delta / 2
            } else {
                mid.wrapping_sub(delta / 2 + 1)
            };
            if c < self.w && landing(self.h, next, c) != 0 {
                cols[n] = c;
                n += 1;
            }
        }

        let mut best = -1i8;
        for &c in &cols[..n] {
            let m = landing(self.h, next, c);
            let nx2 = after(next, m);
            let sc = -self.negamax(opp, cur | m, nx2, -beta, -alpha);
            if self.aborted {
                return 0;
            }
            if sc > best {
                best = sc;
            }
            if best > alpha {
                alpha = best;
            }
            if alpha >= beta {
                break;
            }
        }
        if self.tt.len() < 2_000_000 {
            let entry = self.tt.entry(key).or_insert((-1, 1));
            if best <= orig_alpha {
                if best < entry.1 {
                    entry.1 = best;
                }
            } else if best >= orig_beta {
                if best > entry.0 {
                    entry.0 = best;
                }
            } else {
                entry.0 = best;
                entry.1 = best;
            }
        }
        best
    }
}
