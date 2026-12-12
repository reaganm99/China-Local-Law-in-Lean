import LocalLaw.Conditional
namespace LocalLaw.WrittenSteps
open LocalLaw.Conditional (Fact)

inductive Action where
  | submit | notify | inform | reply | report | respond | explain | solicit | request | convey
  deriving DecidableEq

structure Rule where
  lead : String
  optional : Bool
  action : Action
  subject : String
  reasons : Bool

/-- 核对所引书面程序的主体、动作、形式和明列的说明理由步骤。
    所引“可以”只检验该选项；未选择时不判作未履行。
    收件人、电子形式效力、期限及未拆分的其他约束另行核实。 -/
structure Record where
  scope : Fact
  selected : Fact
  done : Action → String → Fact
  written : Fact
  gaveReasons : Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | pending | unused | missing | formMismatch | noReasons | met
  deriving DecidableEq

def assess : Fact → Fact → Fact → Fact → Fact → Result
  | .no, _, _, _, _ => .outside
  | .yes, .no, _, _, _ => .unused
  | .yes, .yes, .no, _, _ => .missing
  | .yes, .yes, .yes, .no, _ => .formMismatch
  | .yes, .yes, .yes, .yes, .no => .noReasons
  | .yes, .yes, .yes, .yes, .yes => .met
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.scope (if r.optional then x.selected else .yes) (x.done r.action r.subject)
    x.written (if r.reasons then x.gaveReasons else .yes)

def complete (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ (r.optional = true → x.selected = .yes) ∧
  x.done r.action r.subject = .yes ∧ x.written = .yes ∧ (r.reasons = true → x.gaveReasons = .yes)

theorem assess_iff (a b c d f : Fact) :
    assess a b c d f = .met ↔ a = .yes ∧ b = .yes ∧ c = .yes ∧ d = .yes ∧ f = .yes := by
  unfold assess
  split <;> simp_all
  all_goals grind

theorem review_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ complete r e := by
  cases h : r.optional <;> cases g : r.reasons <;> simp [review,complete,h,g,assess_iff]

def tests (r : Rule) : List Result :=
  let f := fun a b c d e => review r (fun _ => ⟨a,b,fun _ _ => c,d,e⟩)
  let g := f .yes .yes
  [g .yes .yes .yes,g .no .yes .yes,g .unknown .yes .yes,
   g .yes .no .yes,g .yes .unknown .yes,g .yes .yes .no,g .yes .yes .unknown,
   f .yes .no .yes .yes .yes,f .yes .unknown .yes .yes .yes,
   f .no .yes .yes .yes .yes,f .unknown .yes .yes .yes .yes]
end LocalLaw.WrittenSteps
