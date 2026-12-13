import LocalLaw.Conditional

namespace LocalLaw.NamedOffices
open LocalLaw.Conditional (Fact)

inductive Route where
  | approval | decision | coordination | routine
  deriving DecidableEq

structure Rule where
  scope : String
  office : String
  task : String
  route : Route

/-- 同一事项中，主体须与条文指定者一致，且有地域与级别权限。
    共同办理按原句核实其他参加者。决定和批准应区别于提案和申请。 -/
structure Evidence where
  sameMatter : Bool
  conditions : String → Fact
  identity : String → Fact
  jurisdiction : Fact
  isResponsible : String → String → Fact
  recorded : String → String → Fact
  decisionMade : Fact
  approvalGiven : Fact
  participation : Fact

def routeCheck (m : Route) (e : Evidence) : Fact :=
  match m with
  | .approval => e.approvalGiven
  | .decision => e.decisionMade
  | .coordination => e.participation
  | .routine => .yes

def completed (r : Rule) (e : Evidence) : Bool :=
  e.sameMatter && e.conditions r.scope == .yes && e.identity r.office == .yes &&
    e.jurisdiction == .yes && e.isResponsible r.office r.task == .yes &&
    e.recorded r.office r.task == .yes && routeCheck r.route e == .yes

theorem completed_iff (r : Rule) (e : Evidence) :
    completed r e = true ↔ e.sameMatter = true ∧ e.conditions r.scope = .yes ∧
    e.identity r.office = .yes ∧ e.jurisdiction = .yes ∧ e.isResponsible r.office r.task = .yes ∧
    e.recorded r.office r.task = .yes ∧ routeCheck r.route e = .yes := by
  simp [completed,and_assoc]

def tests (r : Rule) : List Bool :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,.yes,fun _ _ => .yes,fun _ _ => .yes,.yes,.yes,.yes⟩
  [completed r e, completed r {e with sameMatter := false},
   completed r {e with conditions := fun _ => .unknown},
   completed r {e with identity := fun _ => .no}, completed r {e with jurisdiction := .no},
   completed r {e with isResponsible := fun _ _ => .no},
   completed r {e with recorded := fun _ _ => .unknown},
   completed r {e with decisionMade := .no}, completed r {e with approvalGiven := .no},
   completed r {e with participation := .unknown}]

end LocalLaw.NamedOffices
