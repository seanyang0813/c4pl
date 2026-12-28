pub mod bits;
pub mod syntax;
pub mod typecheck;

pub use bits::Mask;
pub use syntax::*;
pub use typecheck::{check_duel, check_duel_detailed, typecheck, DuelCounterexample};
