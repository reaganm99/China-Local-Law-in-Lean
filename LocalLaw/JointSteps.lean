import LocalLaw.SeparateClauses

namespace LocalLaw.JointSteps
open LocalLaw.Conditional (Fact)
open LocalLaw.SeparateClauses (Form desired)

structure Rule where
  context : String
  first : String
  connective : String
  second : String
  direction : Form

/-- 两项必须属于同一适用场景。连接词另有时序等要求时，先由核对人
    在原文中确认这些要求和取证范围。后一行为一律以实际发生为肯定。 -/
structure Record where
  applicable : Fact
  linked : Fact
  firstDone : Fact
  secondDone : Fact

abbrev Evidence := Rule → Record

inductive Finding where
  | outside | unrelated | pending | missingFirst | missingSecond | prohibited | bothFail | met
  deriving DecidableEq

def assess (d : Form) (a b : Fact) : Finding :=
  match d,a,b with
  | .must, .no, .no | .mustNot, .no, .yes => .bothFail
  | _, .no, _ => .missingFirst
  | .must, _, .no => .missingSecond
  | .mustNot, _, .yes => .prohibited
  | .must, .yes, .yes | .mustNot, .yes, .no => .met
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Finding :=
  let x := e r
  match x.applicable,x.linked with
  | .no, _ => .outside
  | .yes, .no => .unrelated
  | .yes, .yes => assess r.direction x.firstDone x.secondDone
  | _, _ => .pending

def complete (r : Rule) (e : Evidence) : Prop :=
  (e r).applicable = .yes ∧ (e r).linked = .yes ∧
    (e r).firstDone = .yes ∧ (e r).secondDone = desired r.direction

theorem assess_iff (d : Form) (a b : Fact) :
    assess d a b = .met ↔ a = .yes ∧ b = desired d := by
  cases d <;> cases a <;> cases b <;> decide

theorem met_iff (r : Rule) (e : Evidence) : review r e = .met ↔ complete r e := by
  cases a : (e r).applicable <;> cases b : (e r).linked <;>
    simp [review,complete,a,b,assess_iff]

def tests (r : Rule) : List Finding :=
  let f := fun a b c d => review r (fun _ => ⟨a,b,c,d⟩)
  let g := f .yes .yes
  let y := desired r.direction
  [g .yes .yes,g .yes .no,g .no .yes,g .no .no,g .unknown y,g .yes .unknown,
   g .no .unknown,g .unknown .unknown,f .no .yes .yes y,f .unknown .yes .yes y,
   f .yes .no .yes y,f .yes .unknown .yes y]

end LocalLaw.JointSteps
