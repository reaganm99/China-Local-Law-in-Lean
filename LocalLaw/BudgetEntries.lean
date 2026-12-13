import Std

namespace LocalLaw.BudgetEntries

inductive Scope where
  | local | levels | office | named
  deriving DecidableEq

structure Rule where
  expense : String
  budget : String
  scope : Scope

/-- 预算编号由核实过的机关、层级、年度和预算类别共同确定。
    各级预算以核实过的全部层级为准，没有预算清单时不作肯定判断。 -/
structure Ledger where
  applies : String → Bool
  identified : String → Scope → Bool
  listComplete : Bool
  required : List Nat
  records : List (Nat × String)

def covered (r : Rule) (l : Ledger) : Bool :=
  l.applies r.expense && l.identified r.budget r.scope && l.listComplete &&
  !l.required.isEmpty && l.required.all fun key => l.records.contains (key, r.expense)

theorem covered_iff (r : Rule) (l : Ledger) :
    covered r l = true ↔ l.applies r.expense = true ∧ l.identified r.budget r.scope = true ∧
      l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, r.expense) ∈ l.records := by
  simp [covered, List.all_eq_true, and_assoc]

def tests (r : Rule) : List Bool :=
  let lv := fun (name : String) (s : Scope) => name == r.budget && s == r.scope
  let ex := r.expense
  let l : Ledger := ⟨fun _ => true, lv, true, [4,8], [(4,ex),(8,ex)]⟩
  let t := fun rows => covered r {l with records := rows}
  [covered r l, t [(8,ex)], t [(4,ex)], t [(4,ex),(4,ex)], t [(4,ex),(8,"其他经费")],
   covered r {l with required := []}, covered r {l with listComplete := false},
   covered r {l with identified := fun _ _ => false}, covered r {l with applies := fun _ => false},
   covered r {l with required := [8], records := [(8,ex)]}]

end LocalLaw.BudgetEntries
