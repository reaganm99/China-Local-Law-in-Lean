import Std
namespace LocalLaw.MinimumFrequency

inductive Period where
  | week | month | quarter | halfYear | year | semester | schoolYear | term
  deriving DecidableEq

structure Rule where
  context : String
  period : Period
  minimum : Nat
  activity : String

/-- 每个数为同一主体某一完整期间已核实的合格活动次数。缺失用 none。
    具体期间边界及次数是否合格须另行认定。只检查所列期间，不用其他期间的超额次数抵扣。 -/
structure Record where
  period : Period
  counts : List (Option Nat)

inductive Result where
  | wrongPeriod | shortfall | pending | met
  deriving DecidableEq

def enough (n : Nat) : Option Nat → Prop
  | some x => n ≤ x
  | none => False

def evaluate (n : Nat) : List (Option Nat) → Result
  | [] => .met
  | some x :: rest => if n ≤ x then evaluate n rest else .shortfall
  | none :: rest => if evaluate n rest = .shortfall then .shortfall else .pending

def review (r : Rule) (x : Record) : Result :=
  if x.period ≠ r.period then .wrongPeriod
  else if x.counts.isEmpty then .pending
  else evaluate r.minimum x.counts

theorem evaluate_iff (n : Nat) (xs : List (Option Nat)) :
    evaluate n xs = .met ↔ ∀ x ∈ xs, enough n x := by
  induction xs with
  | nil => simp [evaluate]
  | cons x xs ih =>
    cases x with
    | none => simp [evaluate, enough]; split <;> simp
    | some k => by_cases h : n ≤ k <;> simp [evaluate,enough,h,ih]

theorem met_iff (r : Rule) (x : Record) :
    review r x = .met ↔ x.period = r.period ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough r.minimum k := by
  cases x with
  | mk p xs =>
    cases xs <;> by_cases h : p = r.period <;> simp [review, h, evaluate_iff]

def tests (r : Rule) : List Result :=
  let n := r.minimum
  let s := some n
  let t := some (n-1)
  let u := some (n+1)
  let f := fun xs => review r ⟨r.period,xs⟩
  [f [t],f [s],f [u],f [t,u],f [u,t],f [s,u],f [none],f [],f [none,t],f [s,none],
   review r ⟨.year,[s]⟩,review r ⟨.month,[s]⟩]
end LocalLaw.MinimumFrequency
