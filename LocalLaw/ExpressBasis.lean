import LocalLaw.Conditional

namespace LocalLaw.ExpressBasis
open LocalLaw.Conditional (Fact)

inductive Form where
  | duty | right | permission | assigned
  deriving DecidableEq

structure Rule where
  context : String
  actor : String
  form : Form
  action : String

/-- 本模型只检查“依法”部分有无经外部核实的相应依据及其落实情况。
    是否属于本句情形、期限、例外、实际权限及依据的内容均须结合原文独立核实。
    对尚未行使的权利和许可不要求给出已经履行的证据。 -/
structure Record where
  scope : Fact
  actorMatches : String → Fact
  applicableBasis : String → Fact
  occurred : String → Fact
  conforms : String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | wrongActor | pending | basisMismatch | notPerformed
  | unexercisedRight | optionUnused | assignmentOnly | confirmed | deviation
  deriving DecidableEq

def absent : Form → Result
  | .duty => .notPerformed
  | .right => .unexercisedRight
  | .permission => .optionUnused
  | .assigned => .assignmentOnly

def assess (f : Form) : Fact → Fact → Fact → Fact → Fact → Result
  | .no, _, _, _, _ => .outside
  | .yes, .no, _, _, _ => .wrongActor
  | .yes, .yes, .no, _, _ => .basisMismatch
  | .yes, .yes, .yes, .no, _ => absent f
  | .yes, .yes, .yes, .yes, .yes => .confirmed
  | .yes, .yes, .yes, .yes, .no => .deviation
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess r.form x.scope (x.actorMatches r.actor) (x.applicableBasis r.action)
    (x.occurred r.action) (x.conforms r.action)

def verified (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ x.actorMatches r.actor = .yes ∧ x.applicableBasis r.action = .yes ∧
    x.occurred r.action = .yes ∧ x.conforms r.action = .yes

theorem assess_iff (f : Form) (s a b o c : Fact) :
    assess f s a b o c = .confirmed ↔
    s = .yes ∧ a = .yes ∧ b = .yes ∧ o = .yes ∧ c = .yes := by
  have h : absent f ≠ .confirmed := by cases f <;> decide
  unfold assess
  split <;> simp_all
  all_goals grind

theorem verified_iff (r : Rule) (e : Evidence) :
    review r e = .confirmed ↔ verified r e := assess_iff _ _ _ _ _ _

def tests (r : Rule) : List Result :=
  let f := fun s a b o c => review r (fun _ => ⟨s,fun _ => a,fun _ => b,fun _ => o,fun _ => c⟩)
  let g := f .yes .yes
  [g .yes .yes .yes,g .yes .yes .no,g .yes .yes .unknown,
   g .yes .no .yes,g .yes .no .unknown,g .yes .unknown .yes,
   g .no .yes .yes,g .unknown .yes .yes,
   f .yes .no .yes .yes .yes,f .yes .unknown .yes .yes .yes,
   f .no .yes .yes .yes .yes,f .unknown .yes .yes .yes .yes]
end LocalLaw.ExpressBasis
