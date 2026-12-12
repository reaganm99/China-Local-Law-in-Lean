import LocalLaw.Conditional

namespace LocalLaw.Clearances
open LocalLaw.Conditional (Fact)

inductive Form where
  | prohibition | prerequisite | duty
  deriving DecidableEq

inductive Step where
  | consent | license | approval | confirmation | reviewConsent | examinationConsent
  | approvalReview | deliberation | examination | review | acceptance | qualification
  | registration | filing | decision | recognition
  deriving DecidableEq

structure Rule where
  context : String
  form : Form
  requirement : String
  step : Step
  action : String

/-- 在同一事项和适用版本下，核对机关、相对人、效力、例外和未拆分的前提。
    validStep 按原文的具体手续及限定核实是否已有效取得。“申请”不能代替批准。
    chronology 记录手续完成时刻与行为时刻。仅当可比较时提供同一尺度的自然数序号，
    同一序号不能断定先后。未明示先后的独立手续要求不额外推定时序。 -/
structure Record where
  inScope : Fact
  validStep : Step → String → Fact
  chronology : Option (Nat × Nat)

abbrev Evidence := Rule → Record

inductive Result where
  | outside | pending | absent | late | satisfied
  deriving DecidableEq

def order (form : Form) (dates : Option (Nat × Nat)) : Fact :=
  match form, dates with
  | .duty, _ => .yes
  | _, none => .unknown
  | _, some (s,t) => if s < t then .yes else if t < s then .no else .unknown

def assess : Fact → Fact → Fact → Result
  | .no, _, _ => .outside
  | .yes, .no, _ => .absent
  | .yes, .yes, .no => .late
  | .yes, .yes, .yes => .satisfied
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.inScope (x.validStep r.step r.requirement) (order r.form x.chronology)

def completed (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.inScope = .yes ∧ x.validStep r.step r.requirement = .yes ∧
    (r.form = .duty ∨ ∃ a b, x.chronology = some (a,b) ∧ a < b)

theorem order_iff (m : Form) (dates : Option (Nat × Nat)) :
    order m dates = .yes ↔ m = .duty ∨ ∃ a b, dates = some (a,b) ∧ a < b := by
  cases dates with
  | none => cases m <;> simp [order]
  | some p =>
    rcases p with ⟨a,b⟩
    cases m <;> simp [order, and_assoc] <;> split <;> simp_all

theorem assess_iff (s a t : Fact) :
    assess s a t = .satisfied ↔ s = .yes ∧ a = .yes ∧ t = .yes := by
  cases s <;> cases a <;> cases t <;> decide

theorem completed_iff (r : Rule) (e : Evidence) :
    review r e = .satisfied ↔ completed r e := by
  simp only [review, completed, assess_iff, order_iff]

def tests (r : Rule) : List Result :=
  let f := fun s t dates => review r (fun _ => ⟨s, fun _ _ => t, dates⟩)
  let only := fun k => review r (fun _ =>
    ⟨.yes, fun step _ => if step == k then .yes else .unknown, some (8,9)⟩)
  [f .yes .yes (some (9,10)), f .yes .yes (some (10,10)), f .yes .yes (some (11,10)),
   f .yes .yes none, f .yes .no (some (9,10)), f .yes .unknown (some (9,10)),
   f .no .yes (some (9,10)), f .unknown .yes (some (9,10)),
   only .consent, only .approval, only .registration, only .acceptance, only .license]

example : order .prohibition (some (12,11)) = .no := rfl
example : order .prerequisite (some (12,12)) = .unknown := rfl

end LocalLaw.Clearances
