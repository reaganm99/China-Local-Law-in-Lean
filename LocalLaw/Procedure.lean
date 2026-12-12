import LocalLaw.Conditional

namespace LocalLaw.Procedure
open LocalLaw.Conditional (Fact)

inductive Mode where
  | time | period | written | truthful | free | joint | basis | publicNotice

structure Rule where
  mode : Mode
  lead : String
  requirement : String
  action : String

/-- 只核对一个已选定的事项或周期。时点、周期和共同办理机关以所引原文为准。
    fee 使用同一最小货币单位，未知收费不能按零收费处理。 -/
structure Record where
  due : Fact
  done : Fact
  timing : Fact
  inPeriod : Fact
  inWriting : Fact
  truthful : Fact
  fee : Option Nat
  withNamedPartners : Fact
  followedBasis : Fact
  notifiedPublic : Fact

abbrev Evidence := Rule → Record

def requirementMet (mode : Mode) (x : Record) : Fact :=
  match mode with
  | .time => x.timing
  | .period => x.inPeriod
  | .written => x.inWriting
  | .truthful => x.truthful
  | .joint => x.withNamedPartners
  | .basis => x.followedBasis
  | .publicNotice => x.notifiedPublic
  | .free =>
    match x.fee with
    | none => .unknown
    | some 0 => .yes
    | some (_ + 1) => .no

inductive Result where
  | outside | pending | omitted | wrongMode | complete
  deriving DecidableEq

def assess (m : Mode) (x : Record) : Result :=
  match x.due with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match x.done with
    | .no => .omitted
    | .unknown => .pending
    | .yes =>
      match requirementMet m x with
      | .yes => .complete
      | .no => .wrongMode
      | .unknown => .pending

def review (r : Rule) (e : Evidence) := assess r.mode (e r)

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  (e r).due = .yes ∧ (e r).done = .yes ∧ requirementMet r.mode (e r) = .yes

theorem complete_iff (r : Rule) (e : Evidence) :
    review r e = .complete ↔ fulfilled r e := by
  cases h : (e r).due <;> cases a : (e r).done <;>
    cases b : requirementMet r.mode (e r) <;> simp [review, assess, fulfilled, h, a, b]

def row (due done met : Fact) : Record :=
  let fee := match met with
    | .yes => some 0
    | .no => some 1
    | .unknown => none
  ⟨due, done, met, met, met, met, fee, met, met, met⟩

def tests (r : Rule) : List Result :=
  let f := fun d a m => review r (fun _ => row d a m)
  [f .yes .yes .yes, f .yes .yes .no, f .yes .no .yes, f .no .yes .yes,
   f .unknown .yes .yes, f .yes .unknown .yes, f .yes .yes .unknown]

example : assess .joint { row .yes .yes .yes with withNamedPartners := .no } = .wrongMode := rfl
example : assess .written { row .yes .yes .no with inWriting := .yes } = .complete := rfl
example : assess .free { row .yes .yes .yes with fee := some 20 } = .wrongMode := rfl
example : assess .time { row .yes .yes .yes with timing := .unknown } = .pending := rfl
end LocalLaw.Procedure
