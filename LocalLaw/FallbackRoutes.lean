import LocalLaw.Conditional

namespace LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

structure Rule where
  scope : String
  sources : String
  criterion : String
  referral : String
  fallback : Option (String × String)

structure Evidence where
  applicable : String → Fact
  breach : Fact
  sameConduct : Fact
  provision : String → String → Fact
  localCondition : String → Fact

inductive Result where
  | outside | pending | noBreach | differentConduct | noDirection | localNotMet
  | refer (text : String)
  | applyLocal (text : String)
  deriving DecidableEq

def localBranch (r : Rule) (e : Evidence) : Result :=
  match r.fallback with
  | none => .noDirection
  | some (condition, action) =>
    match e.localCondition condition with
    | .yes => .applyLocal action
    | .no => .localNotMet
    | .unknown => .pending

def ready (r : Rule) (e : Evidence) : Prop :=
  e.applicable r.scope = .yes ∧ e.breach = .yes ∧ e.sameConduct = .yes

def review (r : Rule) (e : Evidence) : Result :=
  match e.applicable r.scope, e.breach, e.sameConduct with
  | .no, _, _ => .outside
  | .yes, .no, _ => .noBreach
  | .yes, .yes, .no => .differentConduct
  | .yes, .yes, .yes =>
    match e.provision r.sources r.criterion with
    | .yes => .refer r.referral
    | .no => localBranch r e
    | .unknown => .pending
  | _, _, _ => .pending

theorem outcomes (r : Rule) (e : Evidence) (action : String) :
    (review r e = .refer r.referral ↔
      ready r e ∧ e.provision r.sources r.criterion = .yes) ∧
    (review r e = .applyLocal action ↔ ready r e ∧
      e.provision r.sources r.criterion = .no ∧
      ∃ c, r.fallback = some (c, action) ∧ e.localCondition c = .yes) := by
  unfold review ready
  cases e.applicable r.scope <;> cases e.breach <;> cases e.sameConduct <;> simp
  cases e.provision r.sources r.criterion <;> simp
  cases hr : r.fallback with
  | none => simp [localBranch, hr]
  | some p =>
    obtain ⟨c, value⟩ := p
    cases hc : e.localCondition c <;> simp [localBranch, hr, hc, and_assoc]

inductive Outcome where
  | outside | pending | noBreach | different | unspecified | notMet | referred | localApplied
  deriving DecidableEq

def describe : Result → Outcome
  | .outside => .outside
  | .pending => .pending
  | .noBreach => .noBreach
  | .differentConduct => .different
  | .noDirection => .unspecified
  | .localNotMet => .notMet
  | .refer _ => .referred
  | .applyLocal _ => .localApplied

def tests (r : Rule) : List Outcome :=
  let run := fun a b c p f =>
    describe (review r ⟨fun _ => a, b, c, fun _ _ => p, fun _ => f⟩)
  let pick := run .yes .yes .yes
  [run .no .yes .yes .yes .yes, run .unknown .yes .yes .yes .yes,
   run .yes .no .yes .yes .yes, run .yes .unknown .yes .yes .yes,
   run .yes .yes .no .yes .yes, run .yes .yes .unknown .yes .yes,
   pick .yes .yes, pick .yes .no, pick .unknown .yes, pick .no .yes,
   pick .no .no, pick .no .unknown]

end LocalLaw.FallbackRoutes
