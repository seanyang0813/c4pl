//! Exact local 2-4 column Maker-Breaker Duel solver producing DAG-compressed `DuelTable`s
//! with `onTop`/`pair`/`switch`/`win` exits and linear (`tin -> tout`) or `swap` tempo.

use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::*;
use std::collections::HashMap;

#[derive(Clone, Copy, Debug)]
pub struct DuelSolveConfig {
    pub allow_pair_exit: bool,
    pub allow_switch_exit: bool,
    pub max_nodes: usize,
    pub max_states: usize,
}

impl Default for DuelSolveConfig {
    fn default() -> Self {
        Self {
            allow_pair_exit: true,
            allow_switch_exit: true,
            max_nodes: 150_000,
            max_states: 400,
        }
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Hash)]
struct StateKey {
    ob: Mask,
    pb: Mask,
    nx: Mask,
    tempo: TempoKind,
    kappa: Polarity,
}

struct Solver<'a> {
    g: &'a Goal,
    cols: Vec<u32>,
    cells: Mask,
    outside: Mask,
    cfg: DuelSolveConfig,
    nodes: usize,
    memo: HashMap<StateKey, Option<usize>>,
    states: Vec<DuelState>,
}

impl<'a> Solver<'a> {
    fn try_leaf_exit(&self, k: StateKey) -> Option<DuelExit> {
        let mine_s = self.g.mine0 | k.pb;
        let opp_s = (self.g.opp0 & self.cells) | k.ob;
        if four(self.g.h, mine_s) {
            return Some(DuelExit::Win);
        }
        if check_on_top_core(
            self.g.w,
            self.g.h,
            mine_s,
            opp_s,
            k.nx,
            self.g.footprint,
            self.g.threats,
            k.tempo,
            k.kappa,
        ) {
            return Some(DuelExit::OnTop);
        }
        if k.tempo == TempoKind::ZERO && self.cols.len() >= 2 {
            if self.cfg.allow_pair_exit {
                for i in 0..self.cols.len() {
                    for j in (i + 1)..self.cols.len() {
                        let c1 = self.cols[i];
                        let c2 = self.cols[j];
                        if check_pair_in_f(
                            self.g.w,
                            self.g.h,
                            mine_s,
                            opp_s,
                            k.nx,
                            self.g.footprint,
                            self.g.threats,
                            k.tempo,
                            k.kappa,
                            c1,
                            c2,
                        ) {
                            return Some(DuelExit::Pair(c1, c2));
                        }
                    }
                }
            }
            if self.cfg.allow_switch_exit {
                for i in 0..self.cols.len() {
                    for j in (i + 1)..self.cols.len() {
                        let c1 = self.cols[i];
                        let c2 = self.cols[j];
                        if check_switch_in_f(
                            self.g.w,
                            self.g.h,
                            mine_s,
                            opp_s,
                            k.nx,
                            self.g.footprint,
                            self.g.threats,
                            k.tempo,
                            k.kappa,
                            c1,
                            c2,
                        ) {
                            return Some(DuelExit::Switch(c1, c2));
                        }
                    }
                }
            }
        }
        None
    }

    fn solve(&mut self, k: StateKey) -> Option<usize> {
        if let Some(&res) = self.memo.get(&k) {
            return res;
        }
        if self.nodes >= self.cfg.max_nodes {
            return None;
        }
        self.nodes += 1;

        // 1. Check immediate leaf exits first!
        if let Some(ex) = self.try_leaf_exit(k) {
            let idx = self.states.len();
            self.states.push(DuelState {
                ob: k.ob,
                pb: k.pb,
                nx: k.nx,
                tempo: k.tempo,
                kappa: k.kappa,
                exit: Some(ex),
                handoff: None,
                moves: Vec::new(),
            });
            self.memo.insert(k, Some(idx));
            return Some(idx);
        }

        let mine_s = self.g.mine0 | k.pb;
        let opp_s = (self.g.opp0 & self.cells) | k.ob;

        // 2. Must be safe right now, and non-empty if mu without spill.
        if !no_direct_threats(self.g.h, self.outside | opp_s, self.g.threats) {
            self.memo.insert(k, None);
            return None;
        }
        if k.kappa == Polarity::Mu && !k.tempo.can_spill() && (k.nx & self.cells) == 0 {
            self.memo.insert(k, None);
            return None;
        }

        let win_m = winning(self.g.h, mine_s);

        // 3. If `tempo.can_handoff()`, find a winning or valid handoff move `d`.
        let mut handoff_res: Option<(u32, Option<usize>)> = None;
        if k.tempo.can_handoff() {
            // Try immediate winning move first
            for &d in &self.cols {
                let y = landing(self.g.h, k.nx, d);
                if y != 0 && (win_m & y) != 0 {
                    handoff_res = Some((d, None));
                    break;
                }
            }
            if handoff_res.is_none() {
                // Prefer odd-parity columns first when absorbing a handoff
                let mut cand: Vec<u32> = self.cols.clone();
                let st = stripes_mask(self.g.h, self.g.w);
                cand.sort_by_key(|&d| {
                    let y = landing(self.g.h, k.nx, d);
                    if (y & st) != 0 { 0 } else { 1 }
                });
                for d in cand {
                    let y = landing(self.g.h, k.nx, d);
                    if y == 0 {
                        continue;
                    }
                    let next_k = StateKey {
                        ob: k.ob,
                        pb: k.pb | y,
                        nx: next_in_col(self.g.h, k.nx, y, d),
                        tempo: k.tempo.after_handoff(),
                        kappa: k.kappa,
                    };
                    if let Some(j) = self.solve(next_k) {
                        handoff_res = Some((d, Some(j)));
                        break;
                    }
                }
            }
            if handoff_res.is_none() {
                self.memo.insert(k, None);
                return None;
            }
        }

        // 4. For every legal opponent move `c`, check safety & find a valid reaction.
        let mut opp_moves: Vec<(u32, Mask, Mask, Mask)> = Vec::new();
        for &c in &self.cols {
            let m = landing(self.g.h, k.nx, c);
            if m == 0 {
                continue;
            }
            let ob1 = k.ob | m;
            let nx1 = next_in_col(self.g.h, k.nx, m, c);
            if !no_direct_threats(self.g.h, self.outside | (self.g.opp0 & self.cells) | ob1, self.g.threats) {
                self.memo.insert(k, None);
                return None;
            }
            opp_moves.push((c, m, ob1, nx1));
        }

        let mut branches: Vec<(u32, DuelBranch)> = Vec::with_capacity(opp_moves.len());
        for (c, m, ob1, nx1) in opp_moves {
            // Fast win-on-top check
            if (win_m & ((m << 1) & column(self.g.h, self.g.h, c))) != 0 {
                branches.push((c, DuelBranch::WinTop));
                continue;
            }
            // Fast immediate win in any column
            let mut found: Option<DuelBranch> = None;
            for &d in &self.cols {
                let y = landing(self.g.h, nx1, d);
                if y != 0 && (win_m & y) != 0 {
                    found = Some(DuelBranch::ReplyWin(d));
                    break;
                }
            }
            if let Some(br) = found {
                branches.push((c, br));
                continue;
            }

            // Try replies `d` (answer-on-top `c` first, then other columns).
            // Prioritize any reply that immediately hits a leaf exit!
            let mut order: Vec<u32> = Vec::with_capacity(self.cols.len());
            order.push(c);
            for &d in &self.cols {
                if d != c {
                    order.push(d);
                }
            }

            // Quick pass: check if any reply `d` immediately hits a leaf exit or cached winning state.
            for &d in &order {
                let y = landing(self.g.h, nx1, d);
                if y == 0 {
                    continue;
                }
                let next_k = StateKey {
                    ob: ob1,
                    pb: k.pb | y,
                    nx: next_in_col(self.g.h, nx1, y, d),
                    tempo: k.tempo,
                    kappa: k.kappa,
                };
                if let Some(Some(j)) = self.memo.get(&next_k).copied() {
                    found = Some(DuelBranch::Reply(d, j));
                    break;
                }
                if let Some(ex) = self.try_leaf_exit(next_k) {
                    let j = self.states.len();
                    self.states.push(DuelState {
                        ob: next_k.ob,
                        pb: next_k.pb,
                        nx: next_k.nx,
                        tempo: next_k.tempo,
                        kappa: next_k.kappa,
                        exit: Some(ex),
                        handoff: None,
                        moves: Vec::new(),
                    });
                    self.memo.insert(next_k, Some(j));
                    found = Some(DuelBranch::Reply(d, j));
                    break;
                }
            }

            // Quick spill check if `can_spill()` and spill immediately hits a leaf exit!
            if found.is_none() && k.tempo.can_spill() {
                let spill_k = StateKey {
                    ob: ob1,
                    pb: k.pb,
                    nx: nx1,
                    tempo: k.tempo.after_spill(),
                    kappa: k.tempo.spill_kappa(k.kappa),
                };
                if let Some(Some(j)) = self.memo.get(&spill_k).copied() {
                    found = Some(DuelBranch::Spill(j));
                } else if let Some(ex) = self.try_leaf_exit(spill_k) {
                    let j = self.states.len();
                    self.states.push(DuelState {
                        ob: spill_k.ob,
                        pb: spill_k.pb,
                        nx: spill_k.nx,
                        tempo: spill_k.tempo,
                        kappa: spill_k.kappa,
                        exit: Some(ex),
                        handoff: None,
                        moves: Vec::new(),
                    });
                    self.memo.insert(spill_k, Some(j));
                    found = Some(DuelBranch::Spill(j));
                }
            }

            // Full recursive search on replies `d`, then spill if allowed.
            if found.is_none() {
                for &d in &order {
                    let y = landing(self.g.h, nx1, d);
                    if y == 0 {
                        continue;
                    }
                    let next_k = StateKey {
                        ob: ob1,
                        pb: k.pb | y,
                        nx: next_in_col(self.g.h, nx1, y, d),
                        tempo: k.tempo,
                        kappa: k.kappa,
                    };
                    if let Some(j) = self.solve(next_k) {
                        found = Some(DuelBranch::Reply(d, j));
                        break;
                    }
                }
            }
            if found.is_none() && k.tempo.can_spill() {
                let spill_k = StateKey {
                    ob: ob1,
                    pb: k.pb,
                    nx: nx1,
                    tempo: k.tempo.after_spill(),
                    kappa: k.tempo.spill_kappa(k.kappa),
                };
                if let Some(j) = self.solve(spill_k) {
                    found = Some(DuelBranch::Spill(j));
                }
            }

            let Some(br) = found else {
                self.memo.insert(k, None);
                return None;
            };
            branches.push((c, br));
        }

        let idx = self.states.len();
        self.states.push(DuelState {
            ob: k.ob,
            pb: k.pb,
            nx: k.nx,
            tempo: k.tempo,
            kappa: k.kappa,
            exit: None,
            handoff: handoff_res,
            moves: branches,
        });
        self.memo.insert(k, Some(idx));
        Some(idx)
    }
}

/// Compact reachable states of a `DuelTable` from root `root_idx` into a minimal
/// topologically-ordered `DuelTable` with root at the final index `states.len() - 1`.
fn compact_duel(cols: Vec<u32>, states: &[DuelState], root_idx: usize) -> DuelTable {
    let mut visited = vec![false; states.len()];
    let mut order = Vec::new();
    fn dfs(idx: usize, states: &[DuelState], visited: &mut [bool], order: &mut Vec<usize>) {
        if visited[idx] {
            return;
        }
        visited[idx] = true;
        let st = &states[idx];
        if let Some((_, Some(j))) = st.handoff {
            dfs(j, states, visited, order);
        }
        for &(_, br) in &st.moves {
            match br {
                DuelBranch::Reply(_, j) | DuelBranch::Spill(j) => dfs(j, states, visited, order),
                DuelBranch::WinTop | DuelBranch::ReplyWin(_) => {}
            }
        }
        order.push(idx);
    }
    dfs(root_idx, states, &mut visited, &mut order);
    let mut remap = vec![0usize; states.len()];
    for (new_idx, &old_idx) in order.iter().enumerate() {
        remap[old_idx] = new_idx;
    }
    let new_states: Vec<DuelState> = order
        .iter()
        .map(|&old_idx| {
            let st = &states[old_idx];
            DuelState {
                ob: st.ob,
                pb: st.pb,
                nx: st.nx,
                tempo: st.tempo,
                kappa: st.kappa,
                exit: st.exit,
                handoff: st.handoff.map(|(d, opt)| (d, opt.map(|j| remap[j]))),
                moves: st
                    .moves
                    .iter()
                    .map(|&(c, br)| {
                        let br2 = match br {
                            DuelBranch::WinTop => DuelBranch::WinTop,
                            DuelBranch::ReplyWin(d) => DuelBranch::ReplyWin(d),
                            DuelBranch::Reply(d, j) => DuelBranch::Reply(d, remap[j]),
                            DuelBranch::Spill(j) => DuelBranch::Spill(remap[j]),
                        };
                        (c, br2)
                    })
                    .collect(),
            }
        })
        .collect();
    DuelTable { cols, states: new_states }
}

/// Solve a local 1-4 column `Goal` and return a self-verified minimal `DuelTable`.
pub fn solve_duel(g: &Goal, cfg: DuelSolveConfig) -> Option<DuelTable> {
    let mut cols = Vec::new();
    for c in 0..g.w {
        if ((g.footprint >> c) & 1) != 0 {
            cols.push(c);
        }
    }
    if cols.is_empty() || cols.len() > 4 {
        return None;
    }
    let cells = col_cells(g.h, g.footprint, g.w);
    let board = rows(g.h, g.h, g.w);
    let outside = board ^ cells;
    let mut solver = Solver {
        g,
        cols: cols.clone(),
        cells,
        outside,
        cfg,
        nodes: 0,
        memo: HashMap::new(),
        states: Vec::new(),
    };
    let root_k = StateKey {
        ob: 0,
        pb: 0,
        nx: g.next0 & cells,
        tempo: g.tempo,
        kappa: g.kappa,
    };
    let root_idx = solver.solve(root_k)?;
    let table = compact_duel(cols, &solver.states, root_idx);
    if table.states.len() > cfg.max_states {
        return None;
    }
    debug_assert!(check_duel(&table, g));
    Some(table)
}
