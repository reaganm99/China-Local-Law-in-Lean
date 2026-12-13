import LocalLaw.Conditional

namespace LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  actions : List String

structure Evidence where
  scope : String → Fact
  linked : Fact
  action : String → Fact

inductive Result where
  | empty | outside | unrelated | pending | supported | gap
  deriving DecidableEq

def merge : Fact → Fact → Fact
  | .yes, .yes => .yes
  | .no, _ | _, .no => .no
  | _, _ => .unknown

def checkAll (f : String → Fact) : List String → Fact
  | [] => .yes
  | x :: xs => merge (f x) (checkAll f xs)

private theorem merge_yes (a b : Fact) :
    merge a b = .yes ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

private theorem merge_no (a b : Fact) :
    merge a b = .no ↔ a = .no ∨ b = .no := by
  cases a <;> cases b <;> decide

theorem all_yes (f : String → Fact) (xs : List String) :
    checkAll f xs = .yes ↔ ∀ s ∈ xs, f s = .yes := by
  induction xs with
  | nil => simp [checkAll]
  | cons x xs ih => simp [checkAll, merge_yes, ih]

theorem any_no (f : String → Fact) (xs : List String) :
    checkAll f xs = .no ↔ ∃ s ∈ xs, f s = .no := by
  induction xs with
  | nil => simp [checkAll]
  | cons x xs ih => simp [checkAll, merge_no, ih]

def review (r : Rule) (e : Evidence) : Result :=
  if r.actions.isEmpty then .empty else
  match e.scope r.context, e.linked with
  | .no, _ => .outside
  | .yes, .no => .unrelated
  | .yes, .yes =>
    match checkAll e.action r.actions with
    | .yes => .supported
    | .no => .gap
    | .unknown => .pending
  | _, _ => .pending

theorem outcomes (r : Rule) (e : Evidence) :
    (review r e = .supported ↔
      r.actions ≠ [] ∧ e.scope r.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ r.actions, e.action s = .yes) ∧
    (review r e = .gap ↔
      r.actions ≠ [] ∧ e.scope r.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ r.actions, e.action s = .no) := by
  rw [← all_yes, ← any_no]
  by_cases h : r.actions = []
  · simp [review, h]
  have hx : r.actions.isEmpty = false := by simp [h]
  cases hs : e.scope r.context <;> cases hl : e.linked <;> simp [review, hs, hl, hx, h]
  cases checkAll e.action r.actions <;> decide

def tests (r : Rule) : List Result :=
  let run := fun s l f => review r ⟨fun _ => s, l, f⟩
  let allYes := fun (_ : String) => Fact.yes
  let quick := run .yes .yes
  let separate := fun a b s => if some s = r.actions.head? then a else b
  [run .no .yes allYes, run .unknown .yes allYes, run .yes .no allYes,
   run .yes .unknown allYes, quick allYes, quick (fun _ => .no), quick (fun _ => .unknown),
   quick (separate .no .yes), quick (separate .yes .no),
   quick (separate .unknown .yes), quick (separate .yes .unknown),
   quick (separate .no .unknown), quick (separate .unknown .no), review {r with actions := []} ⟨fun _ => .yes, .yes, allYes⟩]

end LocalLaw.ActionRows
