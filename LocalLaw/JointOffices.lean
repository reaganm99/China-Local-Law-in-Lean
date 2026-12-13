import LocalLaw.Conditional

namespace LocalLaw.JointOffices
open LocalLaw.Conditional (Fact)

/-- 前文可能还包含地域、机构的上级、事项和其他前提。 -/
structure Rule where
  context : String
  partners : String
  action : String
  optional : Bool

/-- 每份材料都要分别核对是否同案、首列机构、全部会同对象及所涉办理环节。
不把两份分别只写到一方、未显示共同办理的材料拼接成一次会同办理。 -/
structure Record where
  sameMatter : Bool
  principal : Bool
  partners : Bool
  jointStep : Bool

structure Evidence where
  scope : Fact
  used : Fact
  complete : Bool
  records : List Record

inductive Result where
  | outside | pending | matched | missing | unused
  deriving DecidableEq

def jointly (x : Record) : Bool :=
  x.sameMatter && x.principal && x.partners && x.jointStep

def inspect (e : Evidence) : Result :=
  if e.records.any jointly then .matched else if e.complete then .missing else .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .unknown => .pending
  | .no => .outside
  | .yes =>
    if r.optional then
      match e.used with
      | .yes => inspect e
      | .no => .unused
      | .unknown => .pending
    else inspect e

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ (r.optional = false ∨ e.used = .yes) ∧
    ∃ x ∈ e.records, x.sameMatter = true ∧ x.principal = true ∧ x.partners = true ∧ x.jointStep = true

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  have h : inspect e = .matched ↔
      ∃ x ∈ e.records, x.sameMatter = true ∧ x.principal = true ∧ x.partners = true ∧ x.jointStep = true := by
    unfold inspect
    cases e.complete <;> simp [List.any_eq_true, jointly, and_assoc]
  unfold review confirmed
  cases e.scope <;> simp
  cases r.optional <;> cases e.used <;> simp [h]

def tests (r : Rule) : List Result :=
  let ok : Record := ⟨true, true, true, true⟩
  let a := {ok with partners := false}
  let b := {ok with principal := false}
  let good : Evidence := ⟨.yes, .yes, true, [ok]⟩
  let test := fun xs => review r {good with records := xs}
  [review r good, test [a], test [b], test [a,b], test [a,ok,b], test [],
   test [{ok with sameMatter := false}], test [{ok with jointStep := false}],
   review r {good with complete := false, records := [a,b]},
   review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with used := .no, records := []}, review r {good with used := .unknown}]

end LocalLaw.JointOffices
