import LocalLaw.ActionRows

namespace LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)
open LocalLaw.ActionRows (checkAll all_yes any_no)

structure Rule where
  context : String
  prohibitions : List String

/-- 对完整禁令记录行为事实。未查明不等于未发生，未经许可、擅自等限制必须和行为一起核实。 -/
structure Evidence where
  scope : String → Fact
  linked : Fact
  occurred : String → Fact

inductive Result where
  | outside | pending | unrelated | noItems | prohibitedSeen | noneOccurred
  deriving DecidableEq

def avoided (e : Evidence) (s : String) : Fact :=
  match e.occurred s with
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

def review (r : Rule) (e : Evidence) : Result :=
  if r.prohibitions.isEmpty then .noItems else
  match e.scope r.context, e.linked with
  | .no, _ => .outside
  | .yes, .no => .unrelated
  | .yes, .yes =>
    match checkAll (avoided e) r.prohibitions with
    | .yes => .noneOccurred
    | .no => .prohibitedSeen
    | .unknown => .pending
  | _, _ => .pending

theorem outcomes (r : Rule) (e : Evidence) :
    (review r e = .noneOccurred ↔
      r.prohibitions ≠ [] ∧ e.scope r.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ r.prohibitions, e.occurred s = .no) ∧
    (review r e = .prohibitedSeen ↔
      r.prohibitions ≠ [] ∧ e.scope r.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ r.prohibitions, e.occurred s = .yes) := by
  have a (s : String) : e.occurred s = .no ↔ avoided e s = .yes := by
    unfold avoided; cases e.occurred s <;> decide
  have b (s : String) : e.occurred s = .yes ↔ avoided e s = .no := by
    unfold avoided; cases e.occurred s <;> decide
  simp only [a, b, ← all_yes, ← any_no]
  by_cases h : r.prohibitions = []
  · simp [review, h]
  have hx : r.prohibitions.isEmpty = false := by simp [h]
  cases hs : e.scope r.context <;> cases hl : e.linked <;> simp [review, hs, hl, hx, h]
  cases checkAll (avoided e) r.prohibitions <;> decide

def tests (r : Rule) : List Result :=
  let run := fun s l f => review r ⟨fun _ => s, l, f⟩
  let allYes := fun (_ : String) => Fact.yes
  let check := run .yes .yes
  let pair := fun a b s => if some s = r.prohibitions.head? then a else b
  [run .no .yes allYes, run .unknown .yes allYes, run .yes .no allYes,
   run .yes .unknown allYes, check allYes, check (fun _ => .no), check (fun _ => .unknown),
   check (pair .yes .unknown), check (pair .no .yes),
   check (pair .unknown .yes), check (pair .no .unknown),
   review {r with prohibitions := []} ⟨fun _ => .yes, .yes, allYes⟩]

end LocalLaw.BanRecords
