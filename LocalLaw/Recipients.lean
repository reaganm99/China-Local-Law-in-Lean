import LocalLaw.Conditional

namespace LocalLaw.Recipients
open LocalLaw.Conditional (Fact)

inductive Form where
  | right | permission | obligation
  deriving DecidableEq

inductive Claim where
  | expresslyEntitled | mayProceed | mustProceed | automaticApproval
  deriving DecidableEq

structure Rule where
  context : String
  form : Form
  modifier : Option String
  recipient : String
  act : String
  matter : String

/-- 仅核对是否有对应的明示措辞。不推断有权与可以的法理关系，也不预测办理结果。 -/
def supports : Form → Claim → Bool
  | .right, .expresslyEntitled | .permission, .mayProceed | .obligation, .mustProceed => true
  | _, _ => false

structure Evidence where
  applies : Rule → Fact
  recipientMatches : String → Fact
  actionMatches : String → String → Fact
  qualifierMatches : String → Fact

inductive Result where
  | notStated | outside | pending | recipientGap | actionGap | modifierGap | matched
  deriving DecidableEq

def qualifier (r : Rule) (e : Evidence) : Fact :=
  match r.modifier with
  | none => .yes
  | some m => e.qualifierMatches m

def evaluate : Bool → Fact → Fact → Fact → Fact → Result
  | false, _, _, _, _ => .notStated
  | true, .no, _, _, _ => .outside
  | true, .yes, .no, _, _ => .recipientGap
  | true, .yes, .yes, .no, _ => .actionGap
  | true, .yes, .yes, .yes, .no => .modifierGap
  | true, .yes, .yes, .yes, .yes => .matched
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) (c : Claim) : Result :=
  evaluate (supports r.form c) (e.applies r) (e.recipientMatches r.recipient)
    (e.actionMatches r.act r.matter) (qualifier r e)

def matchesRule (r : Rule) (e : Evidence) (c : Claim) : Prop :=
  supports r.form c = true ∧ e.applies r = .yes ∧ e.recipientMatches r.recipient = .yes ∧
    e.actionMatches r.act r.matter = .yes ∧ ∀ t, r.modifier = some t → e.qualifierMatches t = .yes

theorem eval_iff (p : Bool) (a b c d : Fact) :
    evaluate p a b c d = .matched ↔ p = true ∧ a = .yes ∧ b = .yes ∧ c = .yes ∧ d = .yes := by
  cases p <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem matches_iff (r : Rule) (e : Evidence) (c : Claim) :
    review r e c = .matched ↔ matchesRule r e c := by
  unfold review matchesRule
  rw [eval_iff]
  cases h : r.modifier <;> simp [qualifier, h]

theorem never_automatic (r : Rule) (e : Evidence) :
    review r e .automaticApproval = .notStated := by
  cases h : r.form <;> simp [review, h, supports, evaluate]

def tests (r : Rule) (c : Claim) : List Result :=
  let f := fun q a b g d => review r ⟨fun _ => a, fun _ => b, fun _ _ => g, fun _ => d⟩ q
  let ok := fun q => f q .yes .yes .yes .yes
  [ok .expresslyEntitled, ok .mayProceed, ok .mustProceed, ok .automaticApproval,
   f c .yes .yes .yes .no, f c .yes .yes .yes .unknown, f c .no .yes .yes .yes,
   f c .yes .no .yes .yes, f c .yes .yes .no .yes, f c .unknown .yes .yes .yes,
   f c .yes .unknown .yes .yes, f c .yes .yes .unknown .yes]

example : review ⟨"申请人", .permission, none, "主管部门", "提出", "申请"⟩
    ⟨fun _ => .yes, fun name => if name == "其他机构" then .yes else .no,
      fun _ _ => .yes, fun _ => .yes⟩ .mayProceed = .recipientGap := rfl

end LocalLaw.Recipients
