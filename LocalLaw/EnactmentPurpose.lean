import Std

namespace LocalLaw.EnactmentPurpose

structure Rule where
  goals : List String
  basis : Option String
  background : Option String

/-- 三类材料分别核验。仅能使用同一法规同一版本的说明，目的与所据规定不能互相替代。
    对于没有明列的栏目，核对不要求提交对应材料，也不排除其他依据。 -/
structure Review where
  sameVersion : Bool
  supported : String → Bool
  traced : String → Bool
  identified : String → Bool

def present (f : String → Bool) : Option String → Bool
  | none => true
  | some text => f text

def linked (r : Rule) (e : Review) : Bool :=
  e.sameVersion && !r.goals.isEmpty && r.goals.all e.supported &&
  present e.traced r.basis && present e.identified r.background

theorem present_iff (f : String → Bool) (v : Option String) :
    present f v = true ↔ ∀ s, v = some s → f s = true := by
  cases v <;> simp [present]

theorem linked_iff (r : Rule) (e : Review) :
    linked r e = true ↔ e.sameVersion = true ∧ r.goals ≠ [] ∧
      (∀ goal ∈ r.goals, e.supported goal = true) ∧
      (∀ text, r.basis = some text → e.traced text = true) ∧
      (∀ text, r.background = some text → e.identified text = true) := by
  simp [linked, present_iff, List.all_eq_true, and_assoc]

def tests (r : Rule) : List Bool :=
  let yes := fun (_ : String) => true
  let no := fun (_ : String) => false
  let e : Review := ⟨true, yes, yes, yes⟩
  let missing := fun s => linked r {e with supported := fun x => x != s}
  [linked r e, linked r {e with sameVersion := false}, linked r {e with supported := no},
   missing (r.goals.headD ""), missing (r.goals.getLast?.getD ""),
   linked r {e with traced := no}, linked r {e with identified := no},
   linked {r with goals := []} e]

end LocalLaw.EnactmentPurpose
