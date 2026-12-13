import Std

namespace LocalLaw.MeasureLimits

inductive Bound where
  | upper | lower
  deriving DecidableEq

structure Rule where
  passage : String
  unit : String
  limit : Bound
  numerator : Nat
  denominator : Nat

/-- 单位按原文填写。比例用部分与总体计数，其他量可用准确的非负有理数。
    资格、分母所指群体、属地、量的种类和时间起算规则需在外部核实。 -/
structure Reading where
  applies : Option Bool
  sameQuantity : Option Bool
  unit : String
  part : Nat
  total : Nat

def fits (r : Rule) (e : Reading) : Prop :=
  e.applies = some true ∧ e.sameQuantity = some true ∧ e.unit = r.unit ∧
  0 < e.total ∧ 0 < r.denominator ∧ (r.unit ≠ "比例" ∨ e.part ≤ e.total)

instance (r : Rule) (e : Reading) : Decidable (fits r e) := by
  unfold fits
  infer_instance

def compareValue (r : Rule) (e : Reading) : Bool :=
  match r.limit with
  | .upper => decide (e.part * r.denominator ≤ r.numerator * e.total)
  | .lower => decide (r.numerator * e.total ≤ e.part * r.denominator)

def check (r : Rule) (e : Reading) : Option Bool :=
  if fits r e then some (compareValue r e) else none

theorem upper_iff (r : Rule) (e : Reading) (h : r.limit = .upper) :
    check r e = some true ↔ fits r e ∧ e.part * r.denominator ≤ r.numerator * e.total := by
  by_cases a : fits r e <;> simp [check, a, compareValue, h]

theorem lower_iff (r : Rule) (e : Reading) (h : r.limit = .lower) :
    check r e = some true ↔ fits r e ∧ r.numerator * e.total ≤ e.part * r.denominator := by
  by_cases a : fits r e <;> simp [check, a, compareValue, h]

def tests (r : Rule) : List (Option Bool) :=
  let e : Reading := ⟨some true, some true, r.unit, r.numerator, r.denominator⟩
  [check r {e with part := e.part - 1}, check r e, check r {e with part := e.part + 1},
   check r {e with total := 0}, check r {e with unit := "待核"},
   check r {e with applies := none}, check r {e with sameQuantity := some false},
   check r {e with part := 2 * e.part, total := 2 * e.total},
   check r {e with part := 11, total := 10}]

end LocalLaw.MeasureLimits
