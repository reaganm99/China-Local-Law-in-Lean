import LocalLaw.Clearances
import LocalLaw.Standards

namespace LocalLaw.AfterApproval
open LocalLaw.Conditional (Fact)

inductive Decision where
  | approval | consent | confirmation | decision | examination
  deriving DecidableEq

inductive Action where
  | publish | implement | execute | commence | organize | promulgate | release
  | publicNotice | publicAccess | announce | distribute | deliver | organizeExecution | submitFiling
  deriving DecidableEq

structure Rule where
  context : String
  submission : String
  office : String
  decision : Decision
  first : Action
  second : Option Action

/-- 仅对同一事项核查报请、有效决定和各后续行为的顺序。
    序号须在同一时间尺度上，无法区分先后时留待核查。明确未履行和材料不足分开输入。
    除分别在批准之后之外，不推断两个后续行为之间的顺序。 -/
structure Record where
  scope : Fact
  submitted : String → Fact
  granted : Decision → String → Fact
  approvedAt : Option Nat
  occurred : Action → Fact
  occurredAt : Action → Option Nat

abbrev Evidence := Rule → Record

def later (x : Record) (a : Action) : Fact :=
  Clearances.order .prerequisite (x.approvedAt.bind fun p => (x.occurredAt a).map (fun t => (p,t)))

def evidenceFor (r : Rule) (x : Record) : List Fact :=
  [x.submitted r.office, x.granted r.decision r.office] ++
    (r.first :: r.second.toList).flatMap (fun a => [x.occurred a, later x a])

def review (r : Rule) (e : Evidence) : Standards.Result :=
  match (e r).scope with
  | .no => .outside
  | .unknown => .pending
  | .yes => Standards.assess (evidenceFor r (e r))

def inOrder (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ x.submitted r.office = .yes ∧ x.granted r.decision r.office = .yes ∧
    ∀ a ∈ r.first :: r.second.toList, x.occurred a = .yes ∧
      ∃ p t, x.approvedAt = some p ∧ x.occurredAt a = some t ∧ p < t

theorem later_iff (x : Record) (a : Action) :
    later x a = .yes ↔ ∃ p t, x.approvedAt = some p ∧ x.occurredAt a = some t ∧ p < t := by
  cases h : x.approvedAt <;> cases t : x.occurredAt a <;>
    simp [later, h, t, Clearances.order_iff, and_assoc]

theorem met_iff (xs : List Fact) :
    Standards.assess xs = .met ↔ ∀ x ∈ xs, x = .yes := by
  unfold Standards.assess
  split
  · rename_i h
    exact iff_of_false (by decide) (fun k => by have := k .no h; contradiction)
  · rename_i n
    split
    · rename_i h
      exact iff_of_false (by decide) (fun k => by have := k .unknown h; contradiction)
    · rename_i u
      exact iff_of_true rfl (by intro x h; cases x <;> simp_all)

theorem ordered_iff (r : Rule) (e : Evidence) : review r e = .met ↔ inOrder r e := by
  cases h : (e r).scope <;> cases b : r.second <;> simp [review, b, h, inOrder, met_iff, evidenceFor, later_iff, and_assoc]

def tests (r : Rule) : List Standards.Result :=
  let f := fun s sub ok act time other => review r (fun _ =>
    ⟨s,fun _ => sub,fun _ _ => ok,some 10,fun _ => act,
     fun a => if a == r.first then time else other⟩)
  let t := fun a b => f .yes .yes .yes .yes a b
  let u := some 12
  [t (some 11) u, t (some 10) u, t (some 9) u, t none u,
   t u (some 9), t u (some 10), t u none,
   f .yes .no .yes .yes u u, f .yes .yes .no .yes u u, f .yes .yes .yes .no u u,
   f .yes .yes .unknown .yes u u, f .no .yes .yes .yes u u, f .unknown .yes .yes .yes u u]

example : later ⟨.yes,fun _ => .yes,fun _ _ => .yes,some 5,fun _ => .yes,
    fun _ => some 4⟩ .publish = .no := rfl
end LocalLaw.AfterApproval
