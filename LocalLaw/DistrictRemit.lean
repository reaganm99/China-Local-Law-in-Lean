import LocalLaw.Conditional

namespace LocalLaw.DistrictRemit
open LocalLaw.Conditional (Fact)

inductive Role where
  | responsible | inCharge | assist | organize | undertake
  deriving DecidableEq

structure Rule where
  office : String
  modifier : String
  role : Role
  territory : Option String
  task : String

/-- 分别核对完整主体、完整事项、职责用语与明示地域。
    未另列地域时，仍须先查明上下文中的地域、级别和管辖范围。 -/
structure Record where
  inContext : Fact
  officeMatches : Fact
  taskMatches : Fact
  role : Option Role
  within : String → Fact

abbrev Evidence := Rule → Record

def area (r : Rule) (x : Record) : Fact :=
  match r.territory with
  | none => .yes
  | some scope => x.within scope

inductive Finding where
  | outside | pending | otherOffice | otherTask | otherRole | outsideArea | matched
  deriving DecidableEq

def review (r : Rule) (e : Evidence) : Finding :=
  let x := e r
  match x.inContext,x.officeMatches,x.taskMatches,area r x,x.role with
  | .no, _, _, _, _ => .outside
  | .yes, .no, _, _, _ => .otherOffice
  | .yes, .yes, .no, _, _ => .otherTask
  | .yes, .yes, .yes, .no, _ => .outsideArea
  | .yes, .yes, .yes, .yes, some v => if v = r.role then .matched else .otherRole
  | _, _, _, _, _ => .pending

def confirmed (r : Rule) (e : Evidence) : Prop :=
  (e r).inContext = .yes ∧ (e r).officeMatches = .yes ∧ (e r).taskMatches = .yes ∧
    area r (e r) = .yes ∧ (e r).role = some r.role

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  cases a : (e r).inContext <;> cases b : (e r).officeMatches <;>
    cases c : (e r).taskMatches <;> cases d : area r (e r) <;>
      simp [review,confirmed,a,b,c,d]
  cases (e r).role <;> simp

def tests (r : Rule) : List Finding :=
  let f := fun a b c d v => review r (fun _ => ⟨a,b,c,v,fun _ => d⟩)
  let g := fun a b c d => f a b c d (some r.role)
  let h := f .yes .yes .yes .yes
  [g .yes .yes .yes .yes,g .no .yes .yes .yes,g .unknown .yes .yes .yes,
   g .yes .no .yes .yes,g .yes .unknown .yes .yes,g .yes .yes .no .yes,
   g .yes .yes .unknown .yes,g .yes .yes .yes .no,g .yes .yes .yes .unknown,
   h none,h (some .responsible),h (some .inCharge),h (some .assist),
   h (some .organize),h (some .undertake)]

end LocalLaw.DistrictRemit
