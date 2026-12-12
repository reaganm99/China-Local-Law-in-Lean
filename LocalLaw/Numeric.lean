import Std

namespace LocalLaw.Numeric

/-- 金额均按分输入，调用方先确认币种、计量单位和适用情形。 -/
def inBand (lo hi fen : Nat) : Bool := decide (lo ≤ fen ∧ fen ≤ hi)

theorem offset_iff (lo hi fen : Nat) (ordered : lo ≤ hi) :
    inBand lo hi fen = true ↔ lo ≤ fen ∧ fen - lo ≤ hi - lo := by
  simp only [inBand, decide_eq_true_eq]
  omega

inductive UnitOfTime where
  | day
  | workday
  deriving DecidableEq

/-- 原文计日单位与输入不一致时返回 none。负数表示已超过所列天数。 -/
def remaining (unit : UnitOfTime) (limit : Nat) (input : UnitOfTime) (used : Nat) : Option Int :=
  if input = unit then some ((limit : Int) - used) else none

theorem remaining_iff (unit : UnitOfTime) (limit used : Nat) :
    (∃ r : Int, remaining unit limit unit used = some r ∧ 0 ≤ r) ↔ used ≤ limit := by
  simp [remaining] <;> omega

end LocalLaw.Numeric
