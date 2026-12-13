import LocalLaw.Conditional

namespace LocalLaw.LinkedDuties
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  first : String
  second : String

/-- 同一主体、同一事项的两项行为分别取证，不以其中一项代替另一项。 -/
structure Evidence where
  scope : Fact
  record : String → Fact
  sameCase : Fact

inductive Result where
  | outside | pending | neither | firstMissing | secondMissing | incomplete | splitCase | both
  deriving DecidableEq

def inspect : Fact → Fact → Fact → Result
  | .no, .no, _ => .neither
  | .yes, .no, _ => .secondMissing
  | .no, .yes, _ => .firstMissing
  | .no, .unknown, _ | .unknown, .no, _ => .incomplete
  | .yes, .yes, .yes => .both
  | .yes, .yes, .no => .splitCase
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes => inspect (e.record r.first) (e.record r.second) e.sameCase

theorem both_iff (r : Rule) (e : Evidence) :
    review r e = .both ↔ e.scope = .yes ∧ e.record r.first = .yes ∧
    e.record r.second = .yes ∧ e.sameCase = .yes := by
  unfold review
  cases e.scope <;> simp
  cases e.record r.first <;> cases e.record r.second <;> cases e.sameCase <;> simp [inspect]

def tests (r : Rule) : List Result :=
  let test := fun (x y z : Fact) => review r ⟨.yes, fun s => if s = r.first then x else y, z⟩
  [review r ⟨.no, fun _ => .yes, .yes⟩, review r ⟨.unknown, fun _ => .yes, .yes⟩,
   test .yes .yes .yes, test .yes .yes .no, test .yes .yes .unknown,
   test .no .no .yes, test .yes .no .yes, test .no .yes .yes, test .unknown .unknown .yes,
   test .unknown .no .yes, test .no .unknown .yes, test .unknown .yes .yes, test .yes .unknown .yes]

end LocalLaw.LinkedDuties
