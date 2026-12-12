import LocalLaw.Conditional
namespace LocalLaw.ChoiceRoutes
open LocalLaw.Conditional (Fact)

/-- 两条可选路径分别按原文完整短语取证。未确认其中一条时，另一条可单独核对。
    是否能兼用、是否必须选择、能否最终办理成功须另核。 -/
structure Rule where
  context : String
  first : String
  second : String

inductive Selection where
  | first | second | jointly
  deriving DecidableEq

structure Record where
  applicable : Fact
  actor : Fact
  fits : String → Fact
  conditions : String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | pending | wrongActor | notThisRoute | conditionAbsent | available | separateReview
  deriving DecidableEq

def assess : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ => .wrongActor
  | .yes, .yes, .no, _ => .notThisRoute
  | .yes, .yes, .yes, .no => .conditionAbsent
  | .yes, .yes, .yes, .yes => .available
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) (choice : Selection) : Result :=
  let x := e r
  let check := fun item => assess x.applicable x.actor (x.fits item) (x.conditions item)
  match choice with
  | .first => check r.first
  | .second => check r.second
  | .jointly => .separateReview

def fitsOption (r : Rule) (e : Evidence) (choice : Selection) : Prop :=
  let x := e r
  let valid := fun item => x.fits item = .yes ∧ x.conditions item = .yes
  x.applicable = .yes ∧ x.actor = .yes ∧
    ((choice = .first ∧ valid r.first) ∨ (choice = .second ∧ valid r.second))

theorem assess_iff (a b c d : Fact) :
    assess a b c d = .available ↔ a = .yes ∧ b = .yes ∧ c = .yes ∧ d = .yes := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [assess]

theorem review_iff (r : Rule) (e : Evidence) (choice : Selection) :
    review r e choice = .available ↔ fitsOption r e choice := by
  cases choice <;> simp [review, fitsOption, assess_iff]

def tests (r : Rule) : List Result :=
  let f := fun s a m t u => review r (fun _ =>
    ⟨s,a,fun _ => m,fun i => if i == r.first then t else u⟩)
  let g := f .yes .yes .yes
  [g .yes .no .first, g .yes .no .second, g .no .yes .first, g .no .yes .second,
   g .unknown .yes .first, g .yes .unknown .second, g .yes .yes .jointly,
   f .no .yes .yes .yes .yes .first, f .unknown .yes .yes .yes .yes .second,
   f .yes .no .yes .yes .yes .second, f .yes .unknown .yes .yes .yes .first,
   f .yes .yes .no .yes .yes .first, f .yes .yes .unknown .yes .yes .second]
end LocalLaw.ChoiceRoutes
