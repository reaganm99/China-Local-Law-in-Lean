import LocalLaw.Conditional

namespace LocalLaw.AssignedOffices
open LocalLaw.Conditional (Fact)

/-- 分类用于分派核验，不将同类机构或同类行为视为等同。 -/
inductive Office where
  | assembly | standing | government | department | committee | body | agency | unit
  | office | meeting | presidium | organization | court | procuratorate
  deriving DecidableEq

inductive Step where
  | decision | approval | drafting | submission | publication | operation
  | supervision | response | order
  deriving DecidableEq

structure Rule where
  context : String
  optional : Bool
  office : Office
  actor : String
  step : Step
  action : String

/-- 适用性包括引文前提、例外及上下文中省略的对象。核对同一事项的实际办理记录。
    承办机构按完整名称、地域和层级核对。责令改正只核对责令，实际改正另核。 -/
structure Record where
  applicable : Fact
  used : Fact
  officeEvidence : Office → String → Fact
  stepEvidence : Step → String → Fact

abbrev Evidence := Rule → Record

inductive Finding where
  | outside | unused | missing | pending | wrongOffice | wrongStep | bothWrong | matched
  deriving DecidableEq

def inspect : Fact → Fact → Finding
  | .no, .no => .bothWrong
  | .no, _ => .wrongOffice
  | _, .no => .wrongStep
  | .yes, .yes => .matched
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Finding :=
  let x := e r
  match x.applicable,x.used with
  | .no, _ => .outside
  | .yes, .no => if r.optional then .unused else .missing
  | .yes, .yes => inspect (x.officeEvidence r.office r.actor) (x.stepEvidence r.step r.action)
  | _, _ => .pending

def confirmed (r : Rule) (e : Evidence) : Prop :=
  (e r).applicable = .yes ∧ (e r).used = .yes ∧
  (e r).officeEvidence r.office r.actor = .yes ∧ (e r).stepEvidence r.step r.action = .yes

theorem inspect_iff (a b : Fact) :
    inspect a b = .matched ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  cases a : (e r).applicable <;> cases b : (e r).used <;>
    cases c : r.optional <;> simp [review,confirmed,a,b,c,inspect_iff]

def tests (r : Rule) : List Finding :=
  let f := fun a b c d => review r (fun _ => ⟨a,b,fun _ _ => c,fun _ _ => d⟩)
  let g := f .yes .yes
  let actor := fun k => review r (fun _ =>
    ⟨.yes,.yes,fun i t => if i == k && t == r.actor then .yes else .no,fun _ _ => .yes⟩)
  let step := fun k => review r (fun _ =>
    ⟨.yes,.yes,fun _ _ => .yes,fun i t => if i == k && t == r.action then .yes else .no⟩)
  [g .yes .yes,g .yes .no,g .no .yes,g .no .no,g .yes .unknown,g .unknown .yes,
   f .no .yes .yes .yes,f .unknown .yes .yes .yes,f .yes .no .yes .yes,
   f .yes .unknown .yes .yes,actor .government,actor .department,actor .standing,
   step .order,step .decision,step .approval,step .publication,step .operation]

end LocalLaw.AssignedOffices
