import LocalLaw.Conditional

namespace LocalLaw.CorrectionOrders
open LocalLaw.Conditional (Fact)

inductive Timing where
  | unspecified | deadline | immediate | timely | onSite
  deriving DecidableEq

structure Rule where
  condition : String
  authority : String
  requirement : String
  timing : Timing

/-- 只核对一份责令记录是否对应本条前件、职权分工、行为内容和时间要求。
期限由外部依据原文和记录核实，未写期限时不补入任意天数。 -/
structure Evidence where
  scope : Fact
  trigger : String → Fact
  issuedBy : String → Fact
  ordered : String → Fact
  timeMatched : Timing → Fact

inductive Result where
  | outside | pending | notTriggered | wrongOffice | wrongAction | wrongTime | matched
  deriving DecidableEq

def timingFits (r : Rule) (e : Evidence) : Fact :=
  if r.timing = .unspecified then .yes else e.timeMatched r.timing

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.trigger r.condition with
    | .no => .notTriggered
    | .unknown => .pending
    | .yes =>
      match e.issuedBy r.authority with
      | .no => .wrongOffice
      | .unknown => .pending
      | .yes =>
        match e.ordered r.requirement with
        | .no => .wrongAction
        | .unknown => .pending
        | .yes =>
          match timingFits r e with
          | .no => .wrongTime
          | .unknown => .pending
          | .yes => .matched

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.trigger r.condition = .yes ∧ e.issuedBy r.authority = .yes ∧
  e.ordered r.requirement = .yes ∧ (r.timing = .unspecified ∨ e.timeMatched r.timing = .yes)

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  unfold review confirmed
  cases e.scope <;> simp
  cases e.trigger r.condition <;> simp
  cases e.issuedBy r.authority <;> simp
  cases e.ordered r.requirement <;> simp
  unfold timingFits
  by_cases h : r.timing = .unspecified <;> simp [h]
  cases e.timeMatched r.timing <;> simp

def tests (r : Rule) : List Result :=
  let ok : Evidence := ⟨.yes, fun _ => .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩
  let only := fun (t : Timing) => review r {ok with timeMatched := fun x => if x = t then .yes else .no}
  [review r ok, review r {ok with scope := .no}, review r {ok with scope := .unknown},
   review r {ok with trigger := fun _ => .no}, review r {ok with trigger := fun _ => .unknown},
   review r {ok with issuedBy := fun _ => .no}, review r {ok with issuedBy := fun _ => .unknown},
   review r {ok with ordered := fun _ => .no}, review r {ok with ordered := fun _ => .unknown},
   review r {ok with timeMatched := fun _ => .unknown},
   only .unspecified, only .deadline, only .immediate, only .timely, only .onSite]

end LocalLaw.CorrectionOrders
