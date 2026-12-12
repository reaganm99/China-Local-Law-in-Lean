import LocalLaw.Catalogues

namespace LocalLaw.NumberedItems
open LocalLaw.Conditional (Fact)
open LocalLaw.Catalogues

/-- 适用范围和该项事实均已核实，且该项例外成立时，单项核对返回 excepted。
    此结论不表示其余项目也能适用例外。 -/
theorem item_exception_iff (m : Mode) (e : Evidence) (s : String) :
    reviewItem m e s = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes := by
  cases a : e.scope <;> cases b : e.applies s <;> cases c : e.exceptionApplies s <;>
    simp [reviewItem, a, b, c]
  cases m <;> cases e.acted s <;> decide

theorem exception_iff (r : Rule) (e : Evidence) (k : Nat) (s : String)
    (h : r.items[k]? = some s) :
    review r e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes := by
  simp [review, h, item_exception_iff]

def probes (r : Rule) : List Result :=
  let f := fun k b => review r ⟨.yes,fun _ => .yes,fun _ => .no,fun _ => b⟩ k
  tests r ++ [f r.items.length .yes, f (r.items.length+1) .yes]

example : reviewItem .prohibition ⟨.yes,fun _ => .yes,fun _ => .yes,fun _ => .yes⟩ "甲" =
    .excepted := rfl
end LocalLaw.NumberedItems
