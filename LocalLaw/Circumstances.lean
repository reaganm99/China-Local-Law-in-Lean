import LocalLaw.Conditional

namespace LocalLaw.Circumstances
open LocalLaw.Conditional (Fact)

inductive Phase where
  | caseFact | before | after | atEvent | during
  deriving DecidableEq

inductive Form where
  | duty | ban | permission
  deriving DecidableEq

structure Rule where
  context : String
  phase : Phase
  actor : String
  form : Form
  content : String

/-- 逐案核实范围、版本、例外和外部前提。trigger 按原文的完整限定及指定时间关系取证。
    subject 核对行为主体，空字串表示须结合前文认定，并非所有人。
    action 核实在适用时段内是否完成指定行为，保留原句内部的选择、数量及用途限制。
    履行期限尚未届满且履行未定时须用 unknown。 -/
structure Record where
  scope : Fact
  trigger : Phase → String → Fact
  subject : String → Fact
  action : String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | dormant | otherSubject | pending
  | performed | omitted | forbiddenAct | refrained | permitted
  deriving DecidableEq

def outcome : Form → Fact → Result
  | .permission, _ => .permitted
  | .duty, .yes => .performed
  | .duty, .no => .omitted
  | .ban, .yes => .forbiddenAct
  | .ban, .no => .refrained
  | _, .unknown => .pending

def assess : Fact → Fact → Fact → Form → Fact → Result
  | .no, _, _, _, _ => .outside
  | .yes, .no, _, _, _ => .dormant
  | .yes, .yes, .no, _, _ => .otherSubject
  | .yes, .yes, .yes, m, a => outcome m a
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.scope (x.trigger r.phase r.context) (x.subject r.actor) r.form (x.action r.content)

def supported (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ x.trigger r.phase r.context = .yes ∧ x.subject r.actor = .yes ∧
    (r.form = .permission ∨ (r.form = .duty ∧ x.action r.content = .yes) ∨
     (r.form = .ban ∧ x.action r.content = .no))

def favorable (v : Result) : Prop := v = .performed ∨ v = .refrained ∨ v = .permitted

theorem outcome_iff (m : Form) (a : Fact) : favorable (outcome m a) ↔
    m = .permission ∨ (m = .duty ∧ a = .yes) ∨ (m = .ban ∧ a = .no) := by
  cases m <;> cases a <;> simp [favorable, outcome]

theorem assess_iff (s t p : Fact) (m : Form) (a : Fact) :
    favorable (assess s t p m a) ↔
      s = .yes ∧ t = .yes ∧ p = .yes ∧ favorable (outcome m a) := by
  cases s <;> cases t <;> cases p <;> simp [assess, favorable]

theorem review_iff (r : Rule) (e : Evidence) : favorable (review r e) ↔ supported r e := by
  simp only [review, supported, assess_iff, outcome_iff]

def tests (r : Rule) : List Result :=
  let f := fun s t p a => review r (fun _ => ⟨s, fun _ _ => t, fun _ => p, fun _ => a⟩)
  let only := fun k => review r (fun _ => ⟨.yes,
    fun m _ => if m == k then .yes else .unknown, fun _ => .yes, fun _ => .yes⟩)
  [only .caseFact, only .before, only .after, only .atEvent, only .during,
   f .yes .yes .yes .no, f .yes .yes .yes .unknown,
   f .no .yes .yes .yes, f .yes .no .yes .yes, f .yes .yes .no .yes,
   f .unknown .yes .yes .yes, f .yes .unknown .yes .yes, f .yes .yes .unknown .yes]

example : assess .yes .yes .yes .permission .no = .permitted := rfl
example : assess .yes .yes .yes .duty .no = .omitted := rfl
example : assess .yes .yes .yes .ban .yes = .forbiddenAct := rfl

end LocalLaw.Circumstances
