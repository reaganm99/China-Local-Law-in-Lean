import LocalLaw.Conditional

namespace LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | option | scope

structure Rule where
  passage : String
  main : String
  exception : String
  mode : Mode

/-- 前提只查一般分支，另以同一事项核对明示例外。行为取原文规范词后的完整内容，
    在禁止分支表示禁行行为是否发生，在选择分支表示是否选用。 -/
structure Evidence where
  generalCase : String → Fact
  sameCase : Fact
  exceptionApplies : String → Fact
  action : String → Fact

inductive Result where
  | outside | unrelated | pending | setAside | withinScope
  | fulfilled | missing | prohibitedObserved | notObserved | chosen | notChosen
  deriving DecidableEq

def active (r : Rule) (e : Evidence) : Result :=
  match r.mode, e.action r.main with
  | .scope, _ => .withinScope
  | .duty, .yes => .fulfilled
  | .duty, .no => .missing
  | .ban, .yes => .prohibitedObserved
  | .ban, .no => .notObserved
  | .option, .yes => .chosen
  | .option, .no => .notChosen
  | _, .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.generalCase r.passage with
  | .no => .outside
  | .unknown => .pending
  | .yes => match e.sameCase with
    | .no => .unrelated
    | .unknown => .pending
    | .yes => match e.exceptionApplies r.exception with
      | .yes => .setAside
      | .unknown => .pending
      | .no => active r e

private theorem active_ne (r : Rule) (e : Evidence) : active r e ≠ .setAside := by
  unfold active
  cases r.mode <;> cases e.action r.main <;> decide

theorem exception_iff (r : Rule) (e : Evidence) :
    review r e = .setAside ↔ e.generalCase r.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies r.exception = .yes := by
  cases h : e.generalCase r.passage <;> cases s : e.sameCase <;>
    cases x : e.exceptionApplies r.exception <;> simp [review, h, s, x, active_ne]

theorem ordinary (r : Rule) (e : Evidence)
    (h : e.generalCase r.passage = .yes) (s : e.sameCase = .yes)
    (x : e.exceptionApplies r.exception = .no) : review r e = active r e := by
  simp [review, h, s, x]

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ => .yes⟩
  let t := fun x y => review r {e with exceptionApplies := fun _ => x, action := fun _ => y}
  [review r {e with generalCase := fun _ => .no}, review r {e with generalCase := fun _ => .unknown},
   review r {e with sameCase := .no}, review r {e with sameCase := .unknown},
   t .yes .yes, t .yes .no, t .yes .unknown, t .unknown .yes, t .unknown .no, t .unknown .unknown,
   t .no .yes, t .no .no, t .no .unknown]

end LocalLaw.StatedExceptions
