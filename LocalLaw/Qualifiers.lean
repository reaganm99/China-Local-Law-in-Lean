import LocalLaw.Conditional

namespace LocalLaw.Qualifiers
open LocalLaw.Conditional (Fact)

inductive Mode where
  | lawful | priority | timing | quality | reference
  deriving DecidableEq

structure Rule where
  context : String
  mode : Mode
  qualifier : String
  action : String

/-- scope 涵盖主体、条件、时点和例外。criterion 表示适用于原文用语的核对尺度是否已经查明。
    例如核对“优先”需要比较对象和适用顺位，核对“及时”需要相关时间事实及判断依据。
    仅有完成记录不足以判断这些限定是否满足。 -/
structure Record where
  scope : Fact
  acted : Fact
  criterion : Mode → String → Fact
  complies : Mode → String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | pending | omitted | defect | met
  deriving DecidableEq

def outcome : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ => .omitted
  | .yes, .yes, .yes, .no => .defect
  | .yes, .yes, .yes, .yes => .met
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  outcome x.scope x.acted (x.criterion r.mode r.qualifier) (x.complies r.mode r.qualifier)

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ x.acted = .yes ∧ x.criterion r.mode r.qualifier = .yes ∧
    x.complies r.mode r.qualifier = .yes

theorem outcome_iff (s a c v : Fact) :
    outcome s a c v = .met ↔ s = .yes ∧ a = .yes ∧ c = .yes ∧ v = .yes := by
  cases s <;> cases a <;> cases c <;> cases v <;> decide

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ fulfilled r e := by
  exact outcome_iff _ _ _ _

def tests (r : Rule) : List Result :=
  let f := fun m s a c v => review r (fun _ =>
    ⟨s, a, fun k _ => if k == m then c else .unknown, fun _ _ => v⟩)
  let test := fun m => f m .yes .yes .yes .yes
  [test .lawful, test .priority, test .timing, test .quality, test .reference,
   f r.mode .yes .no .unknown .unknown, f r.mode .yes .yes .yes .no,
   f r.mode .yes .yes .unknown .no, f r.mode .yes .yes .no .yes,
   f r.mode .yes .yes .yes .unknown, f r.mode .no .yes .yes .yes,
   f r.mode .unknown .yes .yes .yes]

example : review ⟨"主管部门", .timing, "及时", "通知申请人"⟩
    (fun _ => ⟨.yes,.yes,fun _ s => if s == "定期" then .yes else .unknown,fun _ _ => .yes⟩) =
    .pending := rfl
example : outcome .yes .unknown .yes .no = .pending := rfl

end LocalLaw.Qualifiers
