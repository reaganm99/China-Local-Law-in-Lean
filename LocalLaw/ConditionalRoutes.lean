import LocalLaw.Conditional

namespace LocalLaw.ConditionalRoutes
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | option | referral | assignment | right | exclusion
  deriving DecidableEq

structure Rule where
  condition : String
  response : String
  mode : Mode

inductive Result where
  | outside | pending | exception | notTriggered
  | required | prohibited | possible | referred | assigned | available | excluded
  deriving DecidableEq

/-- 同一事项、同一条文。conditionFacts 核实前件整体，包含其中的否定、择一和共同条件。
    适用的例外和补充前提须另外核实。responseScope 核对后文对应的主体、程序及其他限定。 -/
structure Evidence where
  sameMatter : Bool
  applicable : Fact
  conditionFacts : String → Fact
  exceptionApplies : Fact
  responseScope : String → Fact

def result : Mode → Result
  | .duty => .required
  | .ban => .prohibited
  | .option => .possible
  | .referral => .referred
  | .assignment => .assigned
  | .right => .available
  | .exclusion => .excluded

def applyRule (r : Rule) (e : Evidence) : Result :=
  if !e.sameMatter then .outside else
  match e.applicable, e.conditionFacts r.condition, e.exceptionApplies, e.responseScope r.response with
  | .no, _, _, _ => .outside
  | _, .no, _, _ => .notTriggered
  | _, _, .yes, _ => .exception
  | _, _, _, .no => .outside
  | .yes, .yes, .no, .yes => result r.mode
  | _, _, _, _ => .pending

theorem result_ne (m : Mode) :
    Result.outside ≠ result m ∧ Result.pending ≠ result m ∧
    Result.exception ≠ result m ∧ Result.notTriggered ≠ result m := by
  cases m <;> decide

theorem triggered_iff (r : Rule) (e : Evidence) :
    applyRule r e = result r.mode ↔ e.sameMatter = true ∧ e.applicable = .yes ∧
      e.conditionFacts r.condition = .yes ∧ e.exceptionApplies = .no ∧
      e.responseScope r.response = .yes := by
  obtain ⟨h₀,h₁,h₂,h₃⟩ := result_ne r.mode
  unfold applyRule
  split
  · simp_all
  · split <;> simp_all

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨true,.yes,fun _ => .yes,.no,fun _ => .yes⟩
  [applyRule r e, applyRule r {e with sameMatter := false},
   applyRule r {e with applicable := .no}, applyRule r {e with applicable := .unknown},
   applyRule r {e with conditionFacts := fun _ => .no}, applyRule r {e with conditionFacts := fun _ => .unknown},
   applyRule r {e with exceptionApplies := .yes}, applyRule r {e with exceptionApplies := .unknown},
   applyRule r {e with responseScope := fun _ => .no}, applyRule r {e with responseScope := fun _ => .unknown},
   applyRule r {e with conditionFacts := fun _ => .no, exceptionApplies := .unknown}]

end LocalLaw.ConditionalRoutes
