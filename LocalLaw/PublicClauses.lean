import LocalLaw.Conditional
namespace LocalLaw.PublicClauses
open LocalLaw.Conditional (Fact)

inductive Direction where
  | duty | ban | right | permission
  deriving DecidableEq

inductive Party where
  | person | unit | organization
  deriving DecidableEq

structure Rule where
  context : String
  collective : Party
  direction : Direction
  action : String

/-- 身份按所引法规定义提供。“单位”和“组织”不在本模型中互相换算。
    判断同一主体的行为是否发生，不能用另一主体的行为补足。
    对“不准擅自……”等句，行为事实须包含原文限定。 -/
structure Record where
  scope : Fact
  exception : Party → Fact
  applicable : Party → Fact
  occurred : Party → String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | differentParty | outside | excepted | pending | notApplicable
  | performed | missing | forbidden | avoided | right | permission
  deriving DecidableEq

def evaluate : Direction → Fact → Result
  | .duty, .yes => .performed
  | .duty, .no => .missing
  | .ban, .yes => .forbidden
  | .ban, .no => .avoided
  | .right, _ => .right
  | .permission, _ => .permission
  | _, _ => .pending

def named (r : Rule) (p : Party) : Prop := p = .person ∨ p = r.collective
instance (r : Rule) (p : Party) : Decidable (named r p) := by unfold named; infer_instance

def review (r : Rule) (e : Evidence) (p : Party) : Result :=
  let x := e r
  if named r p then
    match x.scope, x.exception p, x.applicable p with
    | .no, _, _ => .outside
    | .yes, .yes, _ => .excepted
    | .yes, .no, .no => .notApplicable
    | .yes, .no, .yes => evaluate r.direction (x.occurred p r.action)
    | _, _, _ => .pending
  else .differentParty

theorem exception_iff (r : Rule) (e : Evidence) (p : Party) :
    review r e p = .excepted ↔ named r p ∧ (e r).scope = .yes ∧ (e r).exception p = .yes := by
  have h (d : Direction) (t : Fact) : evaluate d t ≠ .excepted := by cases d <;> cases t <;> decide
  by_cases n : named r p
  · cases a : (e r).scope <;> cases b : (e r).exception p <;> cases c : (e r).applicable p <;>
      simp [review,n,a,b,c,h]
  · simp [review,n]

def tests (r : Rule) : List Result :=
  let f := fun s ex ap ob => review r (fun _ =>
    ⟨s,fun _ => ex,fun _ => ap,fun p _ => if p == .person then ob else .no⟩)
  let g := f .yes .no .yes .yes
  [g .person,g .unit,g .organization, f .yes .no .yes .unknown .person,
   f .yes .no .yes .no .person,f .no .no .yes .yes .person,
   f .unknown .no .yes .yes r.collective, f .yes .yes .yes .yes r.collective,
   f .yes .unknown .yes .yes .person,f .yes .no .no .yes .person,
   f .yes .no .unknown .yes .person]
end LocalLaw.PublicClauses
