import LocalLaw.Conditional

namespace LocalLaw.GovernmentLevels
open LocalLaw.Conditional (Fact)

/-- “市”按该部法规的称谓核对，不把未限定的“市”自动解释为设区的市。
    括号中的市、县级市和明确写出的设区的市保留各自的身份。 -/
inductive UnitKind where
  | province | city | dividedCity | countyCity | county | district | township | town
  deriving DecidableEq

inductive Form where
  | duty | power | assignment
  deriving DecidableEq

structure Rule where
  wording : String
  named : List UnitKind
  department : Option String
  alsoGovernment : Bool
  form : Form
  task : String

/-- 同一政府层级下，政府本身与主管部门分别查证。
    地域、主体类别及各机关分工由原文上下文和外部资料给出。
    级别不明时应填 none。 -/
structure Record where
  area : Fact
  category : Option UnitKind
  departmentMatches : Option String → Fact
  applicable : String → Fact
  performed : String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | differentLevel | differentBody | notApplicable | pending
  | fulfilled | missing | empowered | assigned
  deriving DecidableEq

def outcome : Form → Fact → Result
  | .power, _ => .empowered
  | .assignment, _ => .assigned
  | .duty, .yes => .fulfilled
  | .duty, .no => .missing
  | .duty, .unknown => .pending

/-- 逐个查询主体是否在列。并列提到政府与部门时，各自负责的事项另核。
    none 查询政府本身，some 查询原文所指部门。 -/
def body (r : Rule) (x : Record) : Fact :=
  let dep := x.departmentMatches r.department
  if r.alsoGovernment then
    match x.departmentMatches none, dep with
    | .yes, _ | _, .yes => .yes
    | .no, .no => .no
    | _, _ => .unknown
  else dep

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  match x.area, x.category with
  | .no, _ => .outside
  | .yes, some k =>
    if k ∈ r.named then
      match body r x, x.applicable r.task with
      | .no, _ => .differentBody
      | .yes, .no => .notApplicable
      | .yes, .yes => outcome r.form (x.performed r.task)
      | _, _ => .pending
    else .differentLevel
  | _, _ => .pending

theorem other_level_iff (r : Rule) (e : Evidence) :
    review r e = .differentLevel ↔
    (e r).area = .yes ∧ ∃ k, (e r).category = some k ∧ k ∉ r.named := by
  cases a : (e r).area <;> cases h : (e r).category <;> simp [review,a,h]
  rename_i k
  by_cases mem : k ∈ r.named
  · cases body r (e r) <;> cases (e r).applicable r.task <;>
      cases r.form <;> cases (e r).performed r.task <;> simp [mem, outcome]
  · simp [mem]

theorem fulfilled_iff (r : Rule) (e : Evidence) :
    review r e = .fulfilled ↔
      (e r).area = .yes ∧ (∃ k, (e r).category = some k ∧ k ∈ r.named) ∧
      body r (e r) = .yes ∧ (e r).applicable r.task = .yes ∧
      r.form = .duty ∧ (e r).performed r.task = .yes := by
  cases a : (e r).area <;> cases h : (e r).category <;> simp [review,a,h]
  rename_i k
  by_cases mem : k ∈ r.named
  · cases body r (e r) <;> cases (e r).applicable r.task <;>
      cases r.form <;> cases (e r).performed r.task <;> simp [mem, outcome]
  · simp [mem]

def tests (r : Rule) : List Result :=
  let f := fun s c b a t => review r (fun _ => ⟨s,c,fun _ => b,fun _ => a,fun _ => t⟩)
  let first := r.named.head?
  let oneBody := fun gov dep => review r (fun _ =>
    ⟨.yes,first,fun k => if k.isNone then gov else dep,fun _ => .yes,fun _ => .yes⟩)
  let levels : List UnitKind := [.province,.city,.dividedCity,.countyCity,.county,.district,.township,.town]
  (levels.map fun k => f .yes (some k) .yes .yes .yes) ++
    [f .yes first .yes .yes .no, f .yes first .yes .yes .unknown,
     f .no first .yes .yes .yes, f .unknown first .yes .yes .yes, f .yes none .yes .yes .yes,
     f .yes first .no .yes .yes, f .yes first .unknown .yes .yes,
     f .yes first .yes .no .yes, f .yes first .yes .unknown .yes,
     oneBody .yes .no, oneBody .no .yes, oneBody .unknown .no]

end LocalLaw.GovernmentLevels
