import LocalLaw.Conditional

namespace LocalLaw.DisciplinaryRoles
open LocalLaw.Conditional (Fact)

inductive Role where
  | supervisor | otherDirect | unrelated

structure Rule where
  trigger : String
  office : Option String
  disposition : String

/-- 逐人核对责任关系。职务身份不能代替直接责任。
条文前件、程序、情节、未改正等事实由外部核实。 -/
structure Evidence where
  scope : Fact
  breach : String → Fact
  role : Option Role
  directResponsibility : Fact
  competent : String → Fact

inductive Result where
  | outside | pending | notTriggered | wrongOffice | notResponsible
  | supervisorBranch | otherBranch
  deriving DecidableEq

def authority (r : Rule) (e : Evidence) : Fact :=
  match r.office with
  | none => .yes
  | some o => e.competent o

def category : Option Role → Fact → Result
  | some .unrelated, _ | _, .no => .notResponsible
  | some .supervisor, .yes => .supervisorBranch
  | some .otherDirect, .yes => .otherBranch
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.breach r.trigger with
    | .no => .notTriggered
    | .unknown => .pending
    | .yes =>
      match authority r e with
      | .unknown => .pending
      | .no => .wrongOffice
      | .yes => category e.role e.directResponsibility

def identified (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.breach r.trigger = .yes ∧ authority r e = .yes ∧
  (e.role = some .supervisor ∨ e.role = some .otherDirect) ∧ e.directResponsibility = .yes

theorem identified_iff (r : Rule) (e : Evidence) :
    (review r e = .supervisorBranch ∨ review r e = .otherBranch) ↔ identified r e := by
  unfold review identified
  cases e.scope <;> simp
  cases e.breach r.trigger <;> simp
  cases authority r e <;> simp
  cases e.role with
  | none => cases e.directResponsibility <;> simp [category]
  | some x => cases x <;> cases e.directResponsibility <;> simp [category]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .yes, some .supervisor, .yes, fun _ => .yes⟩
  [review r good, review r {good with role := some .otherDirect}, review r {good with role := none},
   review r {good with role := some .unrelated}, review r {good with directResponsibility := .no},
   review r {good with directResponsibility := .unknown}, review r {good with scope := .no},
   review r {good with scope := .unknown}, review r {good with breach := fun _ => .no},
   review r {good with breach := fun _ => .unknown}, review r {good with competent := fun _ => .no},
   review r {good with competent := fun _ => .unknown}]

end LocalLaw.DisciplinaryRoles
