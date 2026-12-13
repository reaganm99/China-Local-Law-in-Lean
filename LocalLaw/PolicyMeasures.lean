import LocalLaw.ActionRows

namespace LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)
open LocalLaw.ActionRows (checkAll all_yes any_no)

structure Rule where
  context : String
  verbs : List String
  subject : String

/-- 依据同一事项、主体和适用场合提供每一行动及完整对象的事实。目的或目标的实际状态另核。 -/
structure Evidence where
  scope : String → Fact
  sameSubject : String → Fact
  measure : String → String → Fact
  outcome : String → Fact

inductive Status where
  | empty | outside | unrelated | pending | recorded | gap
  deriving DecidableEq

def actions (r : Rule) (e : Evidence) : Status :=
  if r.verbs.isEmpty then .empty else
  match e.scope r.context, e.sameSubject r.subject with
  | .no, _ => .outside
  | .yes, .no => .unrelated
  | .yes, .yes =>
    match checkAll (fun v => e.measure v r.subject) r.verbs with
    | .yes => .recorded
    | .no => .gap
    | .unknown => .pending
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Status × Fact :=
  (actions r e, e.outcome r.subject)

theorem recorded_iff (r : Rule) (e : Evidence) :
    (review r e).1 = .recorded ↔
    r.verbs ≠ [] ∧ e.scope r.context = .yes ∧ e.sameSubject r.subject = .yes ∧
    ∀ v ∈ r.verbs, e.measure v r.subject = .yes := by
  rw [← all_yes (fun v => e.measure v r.subject) r.verbs]
  by_cases h : r.verbs = []
  · simp [review, actions, h]
  have hx : r.verbs.isEmpty = false := by simp [h]
  cases hs : e.scope r.context <;> cases ht : e.sameSubject r.subject <;>
    simp [review, actions, hs, ht, hx, h]
  cases checkAll (fun v => e.measure v r.subject) r.verbs <;> decide

theorem outcome_independent (r : Rule) (e : Evidence) (f : String → Fact) :
    review r {e with outcome := f} = ((review r e).1, f r.subject) := rfl

def tests (r : Rule) : List Status :=
  let run := fun p t a b goal =>
    (review r ⟨fun _ => p, fun _ => t, fun v _ => if some v = r.verbs.head? then a else b,
      fun _ => goal⟩).1
  let m := run .yes .yes
  [run .no .yes .yes .yes .yes, run .unknown .yes .yes .yes .yes,
   run .yes .no .yes .yes .yes, run .yes .unknown .yes .yes .yes,
   m .yes .yes .yes, m .yes .yes .no, m .yes .yes .unknown, m .no .no .yes,
   m .unknown .unknown .yes, m .yes .no .yes, m .no .yes .yes,
   m .yes .unknown .no, m .unknown .yes .yes]

end LocalLaw.PolicyMeasures
