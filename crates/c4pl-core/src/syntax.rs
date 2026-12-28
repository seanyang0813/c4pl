//! Deep embedding of `C4Lang` mirroring `LeanC4PL/Syntax.lean` 1-to-1.

use crate::bits::{all_cols, lines_in, mask_sub, rows, Mask};

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct ThreatMask {
    pub v: Mask,
    pub h: Mask,
    pub u: Mask,
    pub d: Mask,
}

impl ThreatMask {
    pub const EMPTY: ThreatMask = ThreatMask { v: 0, h: 0, u: 0, d: 0 };

    pub fn all(w: u32, h: u32) -> Self {
        let board = rows(h, h, w);
        Self {
            v: lines_in(1, board),
            h: lines_in(h + 1, board),
            u: lines_in(h + 2, board),
            d: lines_in(h, board),
        }
    }

    #[inline]
    pub fn union(self, other: Self) -> Self {
        Self {
            v: self.v | other.v,
            h: self.h | other.h,
            u: self.u | other.u,
            d: self.d | other.d,
        }
    }

    #[inline]
    pub fn subset(self, other: Self) -> bool {
        mask_sub(self.v, other.v)
            && mask_sub(self.h, other.h)
            && mask_sub(self.u, other.u)
            && mask_sub(self.d, other.d)
    }

    #[inline]
    pub fn diff(self, other: Self) -> Self {
        Self {
            v: self.v & !other.v,
            h: self.h & !other.h,
            u: self.u & !other.u,
            d: self.d & !other.d,
        }
    }

    #[inline]
    pub fn is_empty(self) -> bool {
        (self.v | self.h | self.u | self.d) == 0
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Polarity {
    Nu,
    Mu,
}

impl Polarity {
    #[inline]
    pub fn join(self, other: Self) -> Self {
        match (self, other) {
            (Self::Mu, _) | (_, Self::Mu) => Self::Mu,
            (Self::Nu, Self::Nu) => Self::Nu,
        }
    }

    #[inline]
    pub fn meet(self, other: Self) -> Self {
        match (self, other) {
            (Self::Mu, Self::Mu) => Self::Mu,
            _ => Self::Nu,
        }
    }

    #[inline]
    pub fn ge(self, other: Self) -> bool {
        matches!((self, other), (Self::Mu, _) | (Self::Nu, Self::Nu))
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum TempoKind {
    Linear { tin: bool, tout: bool },
    Swap,
}

impl TempoKind {
    pub const ZERO: Self = Self::Linear { tin: false, tout: false };

    #[inline]
    pub fn can_handoff(self) -> bool {
        match self {
            Self::Linear { tin, .. } => tin,
            Self::Swap => true,
        }
    }

    #[inline]
    pub fn can_spill(self) -> bool {
        match self {
            Self::Linear { tout, .. } => tout,
            Self::Swap => true,
        }
    }

    #[inline]
    pub fn after_handoff(self) -> Self {
        match self {
            Self::Linear { tout, .. } => Self::Linear { tin: false, tout },
            Self::Swap => Self::ZERO,
        }
    }

    #[inline]
    pub fn after_spill(self) -> Self {
        match self {
            Self::Linear { tin, .. } => Self::Linear { tin, tout: false },
            Self::Swap => Self::ZERO,
        }
    }

    #[inline]
    pub fn spill_kappa(self, kappa: Polarity) -> Polarity {
        match self {
            Self::Linear { .. } => kappa,
            Self::Swap => Polarity::Nu,
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Goal {
    pub w: u32,
    pub h: u32,
    pub mine0: Mask,
    pub opp0: Mask,
    pub next0: Mask,
    pub footprint: Mask,
    pub threats: ThreatMask,
    pub tempo: TempoKind,
    pub kappa: Polarity,
}

impl Goal {
    pub fn first(w: u32, h: u32, c: u32, kappa: Polarity) -> Self {
        let (mine0, opp0, next0) = crate::bits::first_start(w, h, c);
        Self {
            w,
            h,
            mine0,
            opp0,
            next0,
            footprint: all_cols(w),
            threats: ThreatMask::all(w, h),
            tempo: TempoKind::ZERO,
            kappa,
        }
    }

    pub fn second(w: u32, h: u32, kappa: Polarity) -> Self {
        let (mine0, opp0, next0) = crate::bits::second_start(w, h);
        Self {
            w,
            h,
            mine0,
            opp0,
            next0,
            footprint: all_cols(w),
            threats: ThreatMask::all(w, h),
            tempo: TempoKind::ZERO,
            kappa,
        }
    }

    pub fn full_board(w: u32, h: u32, mine0: Mask, opp0: Mask, next0: Mask, kappa: Polarity) -> Self {
        Self {
            w,
            h,
            mine0,
            opp0,
            next0,
            footprint: all_cols(w),
            threats: ThreatMask::all(w, h),
            tempo: TempoKind::ZERO,
            kappa,
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum StaticTag {
    TooLate,
    SafePairs(u128),
    Steady(Mask),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum DuelExit {
    OnTop,
    Pair(u32, u32),
    Switch(u32, u32),
    Win,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum DuelBranch {
    WinTop,
    ReplyWin(u32),
    Reply(u32, usize),
    Spill(usize),
}

#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct DuelState {
    pub ob: Mask,
    pub pb: Mask,
    pub nx: Mask,
    pub tempo: TempoKind,
    pub kappa: Polarity,
    pub exit: Option<DuelExit>,
    pub handoff: Option<(u32, Option<usize>)>,
    pub moves: Vec<(u32, DuelBranch)>,
}

#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct DuelTable {
    pub cols: Vec<u32>,
    pub states: Vec<DuelState>,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum DagReply {
    ToTable(u32),
    ToMirror(u32),
    ToExpr(u32, Box<C4Expr>),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum DagTree {
    Entry {
        mine: Mask,
        opp: Mask,
        next: Mask,
        replies: Vec<(u32, DagReply)>,
    },
    Split {
        left: Box<DagTree>,
        key: Mask,
        right: Box<DagTree>,
    },
}

impl DagTree {
    pub fn find(&self, key: Mask, mine: Mask, opp: Mask, next: Mask) -> bool {
        match self {
            DagTree::Entry { mine: m, opp: o, next: nx, .. } => {
                *m == mine && *o == opp && *nx == next
            }
            DagTree::Split { left, key: k, right } => {
                if key <= *k {
                    left.find(key, mine, opp, next)
                } else {
                    right.find(key, mine, opp, next)
                }
            }
        }
    }

    pub fn entry_count(&self) -> usize {
        match self {
            DagTree::Entry { .. } => 1,
            DagTree::Split { left, right, .. } => left.entry_count() + right.entry_count(),
        }
    }

    /// Build a balanced BST from entries sorted by `mine + next`.
    pub fn from_sorted(mut entries: Vec<(Mask, Mask, Mask, Vec<(u32, DagReply)>)>) -> Self {
        assert!(!entries.is_empty());
        entries.sort_by_key(|(m, _, nx, _)| m.wrapping_add(*nx));
        Self::build_slice(&mut entries)
    }

    fn build_slice(entries: &mut [(Mask, Mask, Mask, Vec<(u32, DagReply)>)]) -> Self {
        if entries.len() == 1 {
            let (mine, opp, next, replies) = std::mem::replace(
                &mut entries[0],
                (0, 0, 0, Vec::new()),
            );
            DagTree::Entry { mine, opp, next, replies }
        } else {
            let mid = entries.len() / 2;
            let key = entries[mid - 1].0.wrapping_add(entries[mid - 1].2);
            let (left_slice, right_slice) = entries.split_at_mut(mid);
            DagTree::Split {
                left: Box::new(Self::build_slice(left_slice)),
                key,
                right: Box::new(Self::build_slice(right_slice)),
            }
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum C4Expr {
    ClaimEven(u32),
    Pair(u32, u32),
    Switch(u32, u32),
    StaticThreat(StaticTag),
    Duel(DuelTable),
    Frame(Box<Goal>, Box<C4Expr>, Box<Goal>, Box<C4Expr>),
    Handoff(Box<Goal>, Box<C4Expr>, Box<Goal>, Box<C4Expr>),
    Exchange(Box<Goal>, Box<C4Expr>, Box<Goal>, Box<C4Expr>),
    CaseOpp(Vec<(u32, u32, C4Expr)>),
    Dag(DagTree),
    Weaken(Box<Goal>, Box<C4Expr>),
    Mirror(Box<C4Expr>),
    Shift(u32, Box<C4Expr>),
}
