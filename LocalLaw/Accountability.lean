import LocalLaw.Conditional

namespace LocalLaw.Accountability
open LocalLaw.Conditional (Fact)

inductive Kind where
  | discipline | administrative
  deriving DecidableEq

structure Rule where
  lead : String
  outcome : String
  authority : Option String
  target : Option String
  kind : Kind
  first : String
  more : List String

/-- inScope 包含主体与职务范围、适用版本、例外和处分所需的外部法定前提。
    ground 逐项核实全部构成要素。office、person 按原文核对处理机关和责任对象。
    form 核对处分种类。各项均以同一事由、人员和拟作处理为准。 -/
structure Record where
  inScope : Fact
  ground : String → Fact
  office : String → Fact
  person : String → Fact
  form : Kind → Fact

abbrev Evidence := Rule → Record

def anyGround (xs : List Fact) : Fact :=
  if .yes ∈ xs then .yes else if .unknown ∈ xs then .unknown else .no

/-- 条文未单列的对象或机关仍需结合外部前提核查，此处没有额外明示限制。 -/
def explicitCheck (f : String → Fact) : Option String → Fact
  | none => .yes
  | some s => f s

inductive Result where
  | outside | noGround | wrongOffice | wrongPerson | wrongForm | matched | pending
  deriving DecidableEq

def assess : Fact → Fact → Fact → Fact → Fact → Result
  | .no, _, _, _, _ => .outside
  | .yes, .no, _, _, _ => .noGround
  | .yes, .yes, .no, _, _ => .wrongOffice
  | .yes, .yes, .yes, .no, _ => .wrongPerson
  | .yes, .yes, .yes, .yes, .no => .wrongForm
  | .yes, .yes, .yes, .yes, .yes => .matched
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.inScope (anyGround ((r.first :: r.more).map x.ground))
    (explicitCheck x.office r.authority) (explicitCheck x.person r.target) (x.form r.kind)

def supported (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.inScope = .yes ∧ (∃ g ∈ r.first :: r.more, x.ground g = .yes) ∧
    explicitCheck x.office r.authority = .yes ∧ explicitCheck x.person r.target = .yes ∧
    x.form r.kind = .yes

theorem any_yes (xs : List Fact) : anyGround xs = .yes ↔ .yes ∈ xs := by
  unfold anyGround
  split <;> simp_all
  split <;> simp

set_option maxHeartbeats 600000 in
theorem assess_iff (s a b c d : Fact) :
    assess s a b c d = .matched ↔
      s = .yes ∧ a = .yes ∧ b = .yes ∧ c = .yes ∧ d = .yes := by
  cases s <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ supported r e := by
  simp only [review, assess_iff, any_yes, List.mem_map, supported]

def tests (r : Rule) : List Result :=
  let f := fun s a b c d => review r (fun _ => ⟨s, fun _ => a, fun _ => b, fun _ => c, fun _ => d⟩)
  let only := fun k => review r (fun _ => ⟨.yes, fun _ => .yes, fun _ => .yes,
    fun _ => .yes, fun t => if t == k then .yes else .no⟩)
  [only .discipline, only .administrative, f .no .yes .yes .yes .yes,
   f .yes .no .yes .yes .yes, f .yes .yes .no .yes .yes, f .yes .yes .yes .no .yes,
   f .unknown .yes .yes .yes .yes, f .yes .unknown .yes .yes .yes,
   f .yes .yes .yes .yes .unknown]

example : anyGround [.unknown, .yes, .no] = .yes := rfl
example : anyGround [.no, .unknown] = .unknown := rfl
end LocalLaw.Accountability
