import LocalLaw.Conditional

namespace LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/-- version 是库存版本号的 SHA-256 前十二位，使用前须在库存中检查唯一性。
未在引文中单列的款号、项号记为零，表示核对所引整体，不能以任意分项替代。 -/
structure Citation where
  version : String
  article : Nat
  paragraph : Nat
  item : Nat
  deriving DecidableEq

structure Rule where
  target : Citation
  remainder : String

structure Evidence where
  basis : Citation
  applicable : Fact
  breach : Fact
  related : Fact
  conditions : String → Fact

inductive Result where
  | differentCitation | outside | pending | noBreach | unrelated | missingCondition | triggerMatched
  deriving DecidableEq

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  if e.basis = r.target then
    gate e.applicable .outside <|
    gate e.breach .noBreach <|
    gate e.related .unrelated <|
    gate (e.conditions r.remainder) .missingCondition .triggerMatched
  else .differentCitation

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .triggerMatched) :
    gate x bad next = .triggerMatched ↔ x = .yes ∧ next = .triggerMatched := by
  cases x <;> simp [gate, h]

theorem trigger_iff (r : Rule) (e : Evidence) :
    review r e = .triggerMatched ↔
      e.basis = r.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions r.remainder = .yes := by
  by_cases h : e.basis = r.target
  · simp only [review, if_pos h]
    iterate 4 rw [gate_iff _ _ _ (by decide)]
    simp [h]
  · simp [review, h]

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨r.target, .yes, .yes, .yes, fun _ => .yes⟩
  let alter := fun t => review r {e with basis := t}
  [review r e, alter {r.target with version := "another-version"},
   alter {r.target with article := r.target.article+1},
   alter {r.target with paragraph := r.target.paragraph+1},
   alter {r.target with item := r.target.item+1},
   review r {e with applicable := .no}, review r {e with applicable := .unknown},
   review r {e with breach := .no}, review r {e with breach := .unknown},
   review r {e with related := .no}, review r {e with related := .unknown},
   review r {e with conditions := fun _ => .no},
   review r {e with conditions := fun _ => .unknown}]

end LocalLaw.CitedTriggers
