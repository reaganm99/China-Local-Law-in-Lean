import LocalLaw.Conditional
namespace LocalLaw.TerritorialBranches
open LocalLaw.Conditional (Fact)

structure Rule where
  region : String
  principal : String
  related : Option String

/-- 适用范围首句。后续各款、其他条文以及特别规定中的限制须另核。
    linked 只能用于明示增加的管理活动，须证明该活动与前文事项相关。
    未在本句找到独立的管理分支，不能据此断言其他条文也不适用。 -/
structure Record where
  withinArea : String → Fact
  primary : String → Fact
  linked : String → String → Fact
  excluded : Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outsideArea | excepted | noMatch | pending | principal | related | both
  deriving DecidableEq

def extensionFact (r : Rule) (x : Record) : Fact :=
  match r.related with
  | none => .no
  | some ext => x.linked r.principal ext

def choose : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outsideArea
  | .yes, .yes, _, _ => .excepted
  | .yes, .no, .yes, .yes => .both
  | .yes, .no, .yes, _ => .principal
  | .yes, .no, _, .yes => .related
  | .yes, .no, .no, .no => .noMatch
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  choose (x.withinArea r.region) x.excluded (x.primary r.principal) (extensionFact r x)

def matched (v : Result) : Prop := v = .principal ∨ v = .related ∨ v = .both

theorem choose_iff (a ex p q : Fact) :
    matched (choose a ex p q) ↔ a = .yes ∧ ex = .no ∧ (p = .yes ∨ q = .yes) := by
  cases a <;> cases ex <;> cases p <;> cases q <;> simp [choose, matched]

theorem review_iff (r : Rule) (e : Evidence) :
    matched (review r e) ↔ (e r).withinArea r.region = .yes ∧ (e r).excluded = .no ∧
      ((e r).primary r.principal = .yes ∨ extensionFact r (e r) = .yes) :=
  choose_iff _ _ _ _

def tests (r : Rule) : List Result :=
  let f := fun a ex p q =>
    review r (fun _ => ⟨fun _ => a,fun _ => p,fun _ _ => q,ex⟩)
  let g := f .yes .no
  [g .yes .no, g .no .yes, g .yes .yes, g .no .no, g .unknown .yes,
   g .no .unknown, g .unknown .no, g .yes .unknown,
   f .no .no .yes .yes, f .unknown .no .yes .yes, f .yes .yes .yes .yes, f .yes .unknown .yes .yes]
end LocalLaw.TerritorialBranches
