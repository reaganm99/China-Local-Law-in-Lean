import LocalLaw.Conditional

namespace LocalLaw.Rectifications
open LocalLaw.Conditional (Fact)

inductive Timing where
  | unmarked | deadline | immediate
  deriving DecidableEq

structure Rule where
  condition : String
  office : String
  marker : String
  timing : Timing
  directive : String

/-- applicable 结合全文、所引规定、例外、对象及事实，核实本分支是否适用。
    competent 核实发令机关是否符合本分支的分工，issued 核实是否发出了相应指令。
    specifies 只核对指令中明示的期限或即时性，不能据此推断当事人已履行。 -/
structure Evidence where
  applicable : Rule → Fact
  competent : String → Fact
  issued : Rule → Fact
  specifies : Rule → Timing → Fact

inductive Result where
  | outside | pending | wrongOffice | missing | timingGap | matched
  deriving DecidableEq

def timingCheck (r : Rule) (e : Evidence) : Fact :=
  match r.timing with
  | .unmarked => .yes
  | t => e.specifies r t

def outcome : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ => .wrongOffice
  | .yes, .yes, .no, _ => .missing
  | .yes, .yes, .yes, .no => .timingGap
  | .yes, .yes, .yes, .yes => .matched
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  outcome (e.applicable r) (e.competent r.office) (e.issued r) (timingCheck r e)

def matched (r : Rule) (e : Evidence) : Prop :=
  e.applicable r = .yes ∧ e.competent r.office = .yes ∧ e.issued r = .yes ∧
    (r.timing = .unmarked ∨ e.specifies r r.timing = .yes)

theorem outcome_iff (a c i t : Fact) :
    outcome a c i t = .matched ↔ a = .yes ∧ c = .yes ∧ i = .yes ∧ t = .yes := by
  cases a <;> cases c <;> cases i <;> cases t <;> decide

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ matched r e := by
  unfold review matched
  rw [outcome_iff]
  cases h : r.timing <;> simp [timingCheck, h]

def tests (r : Rule) : List Result :=
  let f := fun a c i t => review r ⟨fun _ => a, fun _ => c, fun _ => i, fun _ x => t x⟩
  let yes := fun _ => Fact.yes
  let only := fun k => f .yes .yes .yes (fun j => if j == k then .yes else .no)
  [f .yes .yes .yes yes, f .no .yes .yes yes, f .yes .no .yes yes,
   f .yes .yes .no yes, f .unknown .yes .yes yes, f .yes .unknown .yes yes,
   f .yes .yes .unknown yes, only .deadline, only .immediate,
   f .yes .yes .yes (fun _ => .no), f .yes .yes .yes (fun _ => .unknown)]

example : review ⟨"前提", "主管部门", "", .deadline, "改正"⟩
    ⟨fun _ => .yes, fun _ => .yes, fun _ => .yes,
      fun _ k => if k == .immediate then .yes else .no⟩ = .timingGap := rfl

end LocalLaw.Rectifications
