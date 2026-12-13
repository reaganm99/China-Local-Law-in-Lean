import LocalLaw.Conditional

namespace LocalLaw.ActionChecklist
open LocalLaw.Conditional (Fact)

structure Rule where
  subject : String
  actions : List String

/-- 各段均以同一义务主体、同一事项为前提，逐段提供材料。
    只有明确排除的要求可以略过。未核实是否适用时，不能确认整组记录齐备。 -/
structure Evidence where
  sameCase : Bool
  context : String → Fact
  applicable : String → Fact
  recorded : String → String → Fact

def documented (r : Rule) (e : Evidence) (act : String) : Bool :=
  e.applicable act == .yes && e.recorded r.subject act == .yes

def complete (r : Rule) (e : Evidence) : Bool :=
  e.sameCase && e.context r.subject == .yes && r.actions.any (documented r e) &&
    r.actions.all fun act => e.applicable act == .no || documented r e act

theorem complete_iff (r : Rule) (e : Evidence) :
    complete r e = true ↔ e.sameCase = true ∧ e.context r.subject = .yes ∧
      (∃ a ∈ r.actions, documented r e a = true) ∧
      ∀ a ∈ r.actions, e.applicable a = .no ∨ documented r e a = true := by
  simp [complete,List.all_eq_true,List.any_eq_true,and_assoc]

theorem omitted (r : Rule) (e : Evidence) (a : String) (h : a ∈ r.actions)
    (ha : e.applicable a = .yes) (hn : e.recorded r.subject a = .no) : complete r e = false := by
  cases c : complete r e with
  | false => rfl
  | true =>
    have missing := ((complete_iff r e).mp c).2.2.2 a h
    simp [ha, documented, hn] at missing

def tests (r : Rule) : List Bool :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,fun _ _ => .yes⟩
  let k := r.actions.headD ""
  let skip := fun (s : String) => if s == k then Fact.no else .yes
  let gap := {e with recorded := fun _ => skip}
  [complete r e, complete r {e with sameCase := false}, complete r {e with context := fun _ => .no},
   complete r {e with context := fun _ => .unknown}, complete r {e with applicable := fun _ => .no},
   complete r {e with applicable := fun _ => .unknown}, complete r {e with recorded := fun _ _ => .unknown},
   complete r gap, complete r {gap with applicable := skip},
   complete r {gap with applicable := fun a => if a == k then .unknown else .yes}]

end LocalLaw.ActionChecklist
