import Std

namespace LocalLaw.AnnualEvents

inductive Period where
  | month | day | week | nth

structure Rule where
  passage : String
  period : Period
  month : Nat
  day : Nat
  ordinal : Nat

/-- 用目标年指定月的一日为零，前一日为负一。周界在外部按当地口径核实。
    firstWeekStart 是该月第一周起点，anchorOffset 是指定日在所在周的零基位置。 -/
structure Calendar where
  year : Nat
  anchorOffset : Option Nat
  firstWeekStart : Option Int

def lengthOfMonth (year month : Nat) : Nat :=
  if year == 0 || month == 0 || month > 12 then 0
  else if month == 2 then
    if year % 400 == 0 || (year % 4 == 0 && year % 100 != 0) then 29 else 28
  else if [4, 6, 9, 11].contains month then 30 else 31

def window (r : Rule) (c : Calendar) : Option (Int × Int) := do
  let n := lengthOfMonth c.year r.month
  if n == 0 then return ← none
  let d := Int.ofNat r.day - 1
  match r.period with
  | .month => return (0, Int.ofNat n)
  | .day =>
    if r.day == 0 || r.day > n then return ← none
    return (d, d + 1)
  | .week =>
    if r.day == 0 || r.day > n then return ← none
    let i ← c.anchorOffset
    if i >= 7 then return ← none
    let a := d - Int.ofNat i
    return (a, a + 7)
  | .nth =>
    if r.ordinal == 0 then return ← none
    let first ← c.firstWeekStart
    let a := first + Int.ofNat (7 * (r.ordinal - 1))
    if a + 7 ≤ 0 || a ≥ Int.ofNat n then return ← none
    return (a, a + 7)

def within (r : Rule) (c : Calendar) (offset : Int) : Option Bool :=
  (window r c).map fun (a, b) => decide (a ≤ offset ∧ offset < b)

theorem within_iff (r : Rule) (c : Calendar) (offset : Int) :
    within r c offset = some true ↔
      ∃ a b, window r c = some (a, b) ∧ a ≤ offset ∧ offset < b := by
  unfold within
  cases h : window r c with
  | none => simp
  | some ab =>
    rcases ab with ⟨a,b⟩
    simp
    constructor
    · exact fun h => ⟨a, b, ⟨rfl, rfl⟩, h⟩
    · rintro ⟨i, j, ⟨rfl, rfl⟩, h⟩
      exact h

def tests (r : Rule) (a b : Int) : List (Option Bool) :=
  let c : Calendar := ⟨2024, some 2, some 0⟩
  let t := within r c
  [t (a - 1), t a, t (b - 1), t b,
   within r {c with year := 0} a, within r {c with firstWeekStart := none} a,
   within r {c with anchorOffset := none} a, within r {c with anchorOffset := some 7} a]

example : lengthOfMonth 1900 2 = 28 := rfl
example : lengthOfMonth 2000 2 = 29 := rfl
example : lengthOfMonth 2023 2 = 28 := rfl
example : lengthOfMonth 2024 2 = 29 := rfl

end LocalLaw.AnnualEvents
