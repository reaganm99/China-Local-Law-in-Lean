import Std

namespace LocalLaw.DistributedRoles

inductive Mode where
  | separate | coordinated | support
  deriving DecidableEq

structure Rule where
  bodies : String
  remit : String
  work : String
  mode : Mode

/-- 同一事项下，清单中每一项由主体编号和分工编号组成。
    分工编号指明该主体的具体任务，协作记录也按该任务查。共用的事项不要求各方完成相同工作。 -/
structure Record where
  sameCase : Bool
  scope : String → String → Bool
  completeList : Bool
  assignments : List (Nat × Nat)
  belongs : String → Nat → Nat → Bool
  done : String → Nat → Nat → Bool
  joined : Nat → Nat → Bool
  helped : Nat → Nat → Bool

def part (r : Rule) (e : Record) (a : Nat × Nat) : Bool :=
  e.belongs r.remit a.1 a.2 && e.done r.work a.1 a.2 &&
    match r.mode with
    | .separate => true
    | .coordinated => e.joined a.1 a.2
    | .support => e.helped a.1 a.2

def confirmed (r : Rule) (e : Record) : Bool :=
  e.sameCase && e.scope r.bodies r.work && e.completeList &&
  !e.assignments.isEmpty && e.assignments.all (part r e)

theorem confirmed_iff (r : Rule) (e : Record) :
    confirmed r e = true ↔ e.sameCase = true ∧ e.scope r.bodies r.work = true ∧
      e.completeList = true ∧ e.assignments ≠ [] ∧
      ∀ a ∈ e.assignments, part r e a = true := by
  simp [confirmed, List.all_eq_true, and_assoc]

theorem unrelated_task (r : Rule) (e : Record) (a : Nat × Nat)
    (ha : a ∈ e.assignments) (h : e.belongs r.remit a.1 a.2 = false) :
    confirmed r e = false := by
  cases hf : confirmed r e with
  | false => rfl
  | true =>
    have ok := ((confirmed_iff r e).mp hf).2.2.2.2 a ha
    simp [part, h] at ok

def tests (r : Rule) : List Bool :=
  let items := [(2,7),(3,8),(3,9)]
  let eq := fun (i j : Nat) => items.contains (i,j)
  let pairs := fun (_ : String) => eq
  let e : Record := ⟨true, fun _ _ => true, true, items, pairs, pairs, eq, eq⟩
  [confirmed r e, confirmed r {e with sameCase := false},
   confirmed r {e with scope := fun _ _ => false},
   confirmed r {e with completeList := false}, confirmed r {e with assignments := []},
   confirmed r {e with assignments := [(3,7),(2,8)], done := fun _ _ _ => true},
   confirmed r {e with done := fun _ i j => i == 2 || j == 9},
   confirmed r {e with done := fun _ i j => i == 3 || j == 9},
   confirmed r {e with joined := fun _ _ => false},
   confirmed r {e with helped := fun _ _ => false},
   confirmed r {e with assignments := [(3,8)]}]

end LocalLaw.DistributedRoles
