import LocalLaw.Conditional

namespace LocalLaw.CrossReferences
open LocalLaw.Conditional (Fact)

inductive Topic where
  | liability | penalty | alternative | existing
  deriving DecidableEq

structure Rule where
  scope : String
  basis : String
  condition : String
  topic : Topic

/-- 对具体事项另核地方条款的范围、例外、外部规定的来源层级、版本和内容。
    sameMatter 核对该依据是否调整同一事项。addresses 须按原文完整条件判断，
    仅知道有一部外部法规，不足以确认其中已有责任或处罚规定。 -/
structure Record where
  inScope : Fact
  applicableSource : String → Fact
  sameMatter : Fact
  addresses : Topic → String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | pending | otherSource | otherMatter | conditionAbsent | refer
  deriving DecidableEq

def assess : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ => .otherSource
  | .yes, .yes, .no, _ => .otherMatter
  | .yes, .yes, .yes, .no => .conditionAbsent
  | .yes, .yes, .yes, .yes => .refer
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.inScope (x.applicableSource r.basis) x.sameMatter (x.addresses r.topic r.condition)

def directs (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.inScope = .yes ∧ x.applicableSource r.basis = .yes ∧ x.sameMatter = .yes ∧
    x.addresses r.topic r.condition = .yes

theorem assess_iff (s a m c : Fact) :
    assess s a m c = .refer ↔ s = .yes ∧ a = .yes ∧ m = .yes ∧ c = .yes := by
  cases s <;> cases a <;> cases m <;> cases c <;> decide

theorem refer_iff (r : Rule) (e : Evidence) :
    review r e = .refer ↔ directs r e := assess_iff _ _ _ _

def tests (r : Rule) : List Result :=
  let f := fun s a m c => review r (fun _ => ⟨s, fun _ => a, m, fun _ _ => c⟩)
  let only := fun k => review r (fun _ => ⟨.yes, fun _ => .yes, .yes,
    fun t _ => if t == k then .yes else .unknown⟩)
  [only .liability, only .penalty, only .alternative, only .existing,
   f .no .yes .yes .yes, f .yes .no .yes .yes, f .yes .yes .no .yes, f .yes .yes .yes .no,
   f .unknown .yes .yes .yes, f .yes .unknown .yes .yes, f .yes .yes .unknown .yes,
   f .yes .yes .yes .unknown]

example : review ⟨"违反本条例的行为，", "法律、法规", "已有处罚规定", .penalty⟩
    (fun _ => ⟨.yes, fun x => if x == "合同" then .yes else .no,
      .yes, fun _ _ => .yes⟩) = .otherSource := rfl

end LocalLaw.CrossReferences
