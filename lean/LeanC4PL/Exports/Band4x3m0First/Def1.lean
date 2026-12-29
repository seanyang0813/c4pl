import LeanC4PL.Band

namespace LeanC4PL.Exports.Band4x3m0First
open Connect4 LeanC4PL LeanC4PL.Band

def p1_s0 : BandTree := (.node (.node (.node (.node (.node (.leaf { mineLo := 2130566, oppLo := 12665089, mineTop := 0, oppTop := 0, cols := #[.top 0, .top 0, .top 0, .midOdd], replies := [] }) (.leaf { mineLo := 4227715, oppLo := 10567940, mineTop := 0, oppTop := 0, cols := #[.midOdd, .top 0, .top 0, .top 0], replies := [] })) (.node (.leaf { mineLo := 4227717, oppLo := 10567938, mineTop := 0, oppTop := 0, cols := #[.top 0, .top 0, .top 0, .midOdd], replies := [] }) (.leaf { mineLo := 4227717, oppLo := 10567938, mineTop := 0, oppTop := 0, cols := #[.top 0, .top 0, .midOdd, .top 0], replies := [] }))) (.node (.node (.leaf { mineLo := 4260483, oppLo := 10535172, mineTop := 0, oppTop := 0, cols := #[.midOdd, .top 0, .top 0, .top 0], replies := [] }) (.leaf { mineLo := 4260485, oppLo := 10535170, mineTop := 0, oppTop := 0, cols := #[.top 0, .top 0, .top 0, .midOdd], replies := [] })) (.node (.leaf { mineLo := 4211458, oppLo := 10584197, mineTop := 0, oppTop := 0, cols := #[.top 0, .top 0, .midUsed, .midOdd], replies := [] }) (.leaf { mineLo := 4211458, oppLo := 10584197, mineTop := 0, oppTop := 0, cols := #[.top 0, .top 0, .top 0, .midOdd], replies := [] })))) (.node (.node (.node (.leaf { mineLo := 4211458, oppLo := 10584197, mineTop := 0, oppTop := 0, cols := #[.midUsed, .top 0, .top 0, .midOdd], replies := [] }) .empty) .empty) .empty)) .empty)

def part_1 : BandTree := (.node (.node (.node (.node p1_s0 .empty) .empty) .empty) .empty)

end LeanC4PL.Exports.Band4x3m0First
