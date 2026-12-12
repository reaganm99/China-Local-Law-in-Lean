import LocalLaw.Conditional

namespace LocalLaw.Reach
open LocalLaw.Conditional (Fact)

/-- 按本句询问的身份归类。同一个主体在不同条文中可按不同身份核对。 -/
inductive Role where
  | person | unit | township | street | village | residents | county | prefecture | province | other

inductive Group where
  | publicActors | localLevels | countyUp | prefectureUp | townAndStreet | committees

def covers : Group → Role → Bool
  | .publicActors, .person | .publicActors, .unit => true
  | .localLevels, .township | .localLevels, .county
  | .localLevels, .prefecture | .localLevels, .province => true
  | .countyUp, .county | .countyUp, .prefecture | .countyUp, .province => true
  | .prefectureUp, .prefecture | .prefectureUp, .province => true
  | .townAndStreet, .township | .townAndStreet, .street => true
  | .committees, .village | .committees, .residents => true
  | _, _ => false

structure Rule where
  group : Group
  actor : String
  action : String
  banned : Bool

/-- 先核实所涉地域、机关职能、条件及例外，再给出主体资格和行为记录。 -/
structure Entry where
  role : Role
  applies : String → Fact
  observed : String → Fact

inductive Verdict where
  | conflict | pending | clear | outside
  deriving DecidableEq

def check (r : Rule) (x : Entry) : Verdict :=
  if covers r.group x.role then
    match x.applies r.actor with
    | .no => .outside
    | .unknown => .pending
    | .yes =>
      match x.observed r.action with
      | .unknown => .pending
      | .yes => if r.banned then .conflict else .clear
      | .no => if r.banned then .clear else .conflict
  else .outside

/-- 对有限记录核对。空清单或全都不适用时，不报告已履行。 -/
def review (r : Rule) (xs : List Entry) : Verdict :=
  let results := xs.map (check r)
  if .conflict ∈ results then .conflict
  else if .pending ∈ results then .pending
  else if .clear ∈ results then .clear
  else .outside

def contrary (r : Rule) (x : Entry) : Prop :=
  covers r.group x.role = true ∧ x.applies r.actor = .yes ∧
    x.observed r.action = (if r.banned then .yes else .no)

theorem one (r : Rule) (x : Entry) : check r x = .conflict ↔ contrary r x := by
  cases hc : covers r.group x.role <;> cases ha : x.applies r.actor <;>
    cases ho : x.observed r.action <;> cases hb : r.banned <;> simp [check, contrary, hc, ha, ho, hb]

theorem witness (r : Rule) (xs : List Entry) :
    review r xs = .conflict ↔ ∃ x ∈ xs, contrary r x := by
  have member : review r xs = .conflict ↔ .conflict ∈ xs.map (check r) := by
    unfold review
    dsimp only
    repeat' split
    all_goals simp_all
  rw [member, List.mem_map]
  simp only [one]

def exampleRow (role : Role) (applies observed : Fact) : Entry :=
  ⟨role, fun _ => applies, fun _ => observed⟩

def tests (r : Rule) (a b outside : Role) : List Verdict :=
  [review r [exampleRow a .yes .yes], review r [exampleRow b .yes .no],
   review r [exampleRow outside .yes .yes, exampleRow outside .yes .no],
   review r [exampleRow b .unknown .yes], review r [exampleRow a .yes .unknown],
   review r [exampleRow b .no .yes], review r [],
   review r [exampleRow a .yes .unknown, exampleRow a .yes .yes, exampleRow b .yes .no]]

example : covers .countyUp .prefecture = true := rfl
example : covers .localLevels .street = false := rfl
example : covers .localLevels .prefecture = true := rfl
example : covers .countyUp .township = false := rfl
end LocalLaw.Reach
