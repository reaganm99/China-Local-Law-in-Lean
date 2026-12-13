import LocalLaw.Conditional

namespace LocalLaw.ExpressExceptions
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | option

structure Rule where
  context : String
  mode : Mode
  action : String
  exception : String

/-- 同一案件中分别核对通常前提、明示例外与行为。命中例外只排除该段通常结论。 -/
structure Evidence where
  scope : Fact
  excepted : String → Fact
  happened : String → Fact

inductive Result where
  | outside | pending | exceptionApplies | fulfilled | missing | prohibited | clear | chosen | unused
  deriving DecidableEq

def ordinary : Mode → Fact → Result
  | _, .unknown => .pending
  | .duty, .yes => .fulfilled
  | .duty, .no => .missing
  | .ban, .yes => .prohibited
  | .ban, .no => .clear
  | .option, .yes => .chosen
  | .option, .no => .unused

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .unknown => .pending
  | .no => .outside
  | .yes =>
    match e.excepted r.exception with
    | .unknown => .pending
    | .yes => .exceptionApplies
    | .no => ordinary r.mode (e.happened r.action)

theorem exception_iff (r : Rule) (e : Evidence) :
    review r e = .exceptionApplies ↔ e.scope = .yes ∧ e.excepted r.exception = .yes := by
  unfold review
  cases e.scope <;> simp
  cases e.excepted r.exception <;> simp
  cases r.mode <;> cases e.happened r.action <;> decide

theorem main_iff (r : Rule) (e : Evidence) :
    review r e = ordinary r.mode .yes ↔
    e.scope = .yes ∧ e.excepted r.exception = .no ∧ e.happened r.action = .yes := by
  unfold review
  cases r.mode <;> cases e.scope <;> simp [ordinary]
  all_goals cases e.excepted r.exception <;> simp
  all_goals cases e.happened r.action <;> simp

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .no, fun _ => .yes⟩
  let test := fun (x a : Fact) => review r ⟨.yes, fun _ => x, fun _ => a⟩
  [review r {good with scope := .no}, review r {good with scope := .unknown},
   test .yes .yes, test .yes .no, test .yes .unknown, test .unknown .yes,
   test .unknown .no, test .unknown .unknown, test .no .yes, test .no .no, test .no .unknown]

end LocalLaw.ExpressExceptions
