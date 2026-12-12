import LocalLaw.Measures

namespace LocalLaw.Designations
open LocalLaw.Conditional (Fact)
open LocalLaw.Measures (Result compareFacts negative)

inductive Role where
  | decide | organize | prepare | publish | administer | orderCorrection
  deriving DecidableEq

structure Rule where
  context : String
  authority : String
  role : Role
  action : String
  explicitLaw : Bool
  separate : Bool

/-- 仅核对具体事项的分工。scope 包含地域、时间、前置事实和例外。
    须核实完整动作，角色相同并不表示审批、核准、决定等不同动作可以互换。
    另行制定和依照法律办理在原文明确指出时分别取证。 -/
structure Record where
  scope : Fact
  assigned : String → Fact
  performed : Role → String → Fact
  lawful : Fact
  separateMeasure : Fact

abbrev Evidence := Rule → Record

def requirements (r : Rule) (x : Record) : List Fact :=
  [x.assigned r.authority, x.performed r.role r.action] ++
  (if r.explicitLaw then [x.lawful] else []) ++
  (if r.separate then [x.separateMeasure] else [])

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).scope with
  | .no => .outside
  | .unknown => .pending
  | .yes => compareFacts (requirements r (e r))

def gap (r : Rule) (e : Evidence) : Prop :=
  (e r).scope = .yes ∧ .no ∈ requirements r (e r)

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .missing ↔ gap r e := by
  cases h : (e r).scope <;> simp [review, gap, h, negative]

def tests (r : Rule) : List Result :=
  let f := fun role s a p l d => review r (fun _ =>
    ⟨s, fun _ => a, fun k _ => if k == role then p else .no, l, d⟩)
  let test := fun role => f role .yes .yes .yes .yes .yes
  [test .decide, test .organize, test .prepare, test .publish, test .administer, test .orderCorrection,
   f r.role .yes .no .yes .yes .yes, f r.role .yes .yes .no .yes .yes,
   f r.role .yes .yes .yes .unknown .yes, f r.role .yes .yes .yes .yes .no,
   f r.role .no .yes .yes .yes .yes, f r.role .unknown .yes .yes .yes .yes,
   f r.role .yes .unknown .yes .yes .yes]

example : review ⟨"申请材料", "甲部门", .decide, "审批", false, false⟩
    (fun _ => ⟨.yes,fun a => if a == "乙部门" then .yes else .no,fun _ _ => .yes,.yes,.yes⟩) =
    .missing := rfl
example : review ⟨"申请材料", "甲部门", .decide, "审批", false, false⟩
    (fun _ => ⟨.yes,fun _ => .yes,fun _ s => if s == "受理" then .yes else .no,.yes,.yes⟩) =
    .missing := rfl
end LocalLaw.Designations
