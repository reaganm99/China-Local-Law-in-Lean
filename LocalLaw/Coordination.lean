import LocalLaw.Conditional

namespace LocalLaw.Coordination
open LocalLaw.Conditional (Fact)

inductive Relation where
  | joint | assist | cooperate | coordinate | combine
  deriving DecidableEq

inductive Form where
  | duty | assignment | option
  deriving DecidableEq

structure Rule where
  context : String
  firstParty : String
  form : Form
  relation : Relation
  otherParty : String
  task : String

/-- 同一事项中，按原文整体核实第一方和相对方。协助与配合等关系有方向，
    主体重叠或兼具不同职能时应核实所履行的具体角色。范围、前提和例外另核。
    arrangement 为拟核对的分工关系，performed 为该关系下的实际履行。 -/
structure Record where
  scope : Fact
  firstMatches : String → Fact
  partnerMatches : String → Fact
  arrangement : Relation → String → Fact
  performed : Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | wrongFirst | wrongPartner | otherArrangement | pending
  | fulfilled | notFulfilled | assigned | optional
  deriving DecidableEq

def outcome : Form → Fact → Result
  | .assignment, _ => .assigned
  | .option, _ => .optional
  | .duty, .yes => .fulfilled
  | .duty, .no => .notFulfilled
  | .duty, .unknown => .pending

def assess : Fact → Fact → Fact → Fact → Form → Fact → Result
  | .no, _, _, _, _, _ => .outside
  | .yes, .no, _, _, _, _ => .wrongFirst
  | .yes, .yes, .no, _, _, _ => .wrongPartner
  | .yes, .yes, .yes, .no, _, _ => .otherArrangement
  | .yes, .yes, .yes, .yes, f, t => outcome f t
  | _, _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.scope (x.firstMatches r.firstParty) (x.partnerMatches r.otherParty)
    (x.arrangement r.relation r.task) r.form x.performed

def corresponds (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ x.firstMatches r.firstParty = .yes ∧ x.partnerMatches r.otherParty = .yes ∧
    x.arrangement r.relation r.task = .yes

theorem assess_iff (s a b d : Fact) (f : Form) (t : Fact) :
    assess s a b d f t = outcome f t ∧ outcome f t ≠ .pending ↔
    (s = .yes ∧ a = .yes ∧ b = .yes ∧ d = .yes) ∧ outcome f t ≠ .pending := by
  cases s <;> cases a <;> cases b <;> cases d <;> simp [assess]
  all_goals cases f <;> cases t <;> simp [outcome]

theorem review_iff (r : Rule) (e : Evidence) :
    review r e = outcome r.form (e r).performed ∧ outcome r.form (e r).performed ≠ .pending ↔
      corresponds r e ∧ outcome r.form (e r).performed ≠ .pending := assess_iff _ _ _ _ _ _

def tests (r : Rule) : List Result :=
  let f := fun s first other t => review r (fun _ =>
    ⟨s, fun _ => first, fun _ => other, fun _ _ => .yes, t⟩)
  let rel := fun j => review r (fun _ => ⟨.yes,fun _ => .yes, fun _ => .yes,
    fun m _ => if m == j then .yes else .no,.yes⟩)
  [rel .joint, rel .assist, rel .cooperate, rel .coordinate, rel .combine,
   f .yes .yes .yes .no, f .yes .yes .yes .unknown, f .no .yes .yes .yes,
   f .yes .no .yes .yes, f .yes .yes .no .yes, f .unknown .yes .yes .yes,
   f .yes .unknown .yes .yes, f .yes .yes .unknown .yes]

example : outcome .duty .no = .notFulfilled := rfl
example : outcome .option .no = .optional := rfl

end LocalLaw.Coordination
