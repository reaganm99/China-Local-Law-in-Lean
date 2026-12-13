import LocalLaw.Conditional

namespace LocalLaw.EnumeratedTests
open LocalLaw.Conditional (Fact)

inductive Mode where
  | reason | prohibited | candidate | duty | role | procedure
  deriving DecidableEq

structure Rule where
  head : String
  mode : Mode
  items : List String

/-- 分项是否适用须核实各项前提及例外。recorded 为各项命中的完整证据，
    对义务、职责及流程指该项有对应履行记录，对禁令则指被禁止的行为确已发生。
    引导语里的共同前提由 common 核实。 -/
structure Evidence where
  sameCase : Bool
  common : String → Fact
  relevant : String → Fact
  recorded : Mode → String → Fact

def requiresAll : Mode → Bool
  | .duty | .role | .procedure => true
  | _ => false

def matched (r : Rule) (e : Evidence) (s : String) : Bool :=
  e.relevant s == .yes && e.recorded r.mode s == .yes

def accounted (r : Rule) (e : Evidence) (s : String) : Bool :=
  e.relevant s == .no || matched r e s

def confirmed (r : Rule) (e : Evidence) : Bool :=
  e.sameCase && e.common r.head == .yes && r.items.any (matched r e) &&
    (!requiresAll r.mode || r.items.all (accounted r e))

theorem confirmed_iff (r : Rule) (e : Evidence) :
    confirmed r e = true ↔ e.sameCase = true ∧ e.common r.head = .yes ∧
      (∃ s ∈ r.items, matched r e s = true) ∧
      (requiresAll r.mode = true → ∀ s ∈ r.items, accounted r e s = true) := by
  cases h : requiresAll r.mode <;> simp [confirmed, h, List.any_eq_true, List.all_eq_true, and_assoc]

theorem unknown_prevents_completion (r : Rule) (e : Evidence)
    (h : requiresAll r.mode = true) (s : String) (hs : s ∈ r.items)
    (hu : e.relevant s = .unknown) : confirmed r e = false := by
  cases hc : confirmed r e with
  | false => rfl
  | true =>
    have hn := ((confirmed_iff r e).mp hc).2.2.2 h s hs
    simp [accounted,matched,hu] at hn

def tests (r : Rule) : List Bool :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,fun _ _ => .yes⟩
  let pair := {r with items := ["甲","乙"]}
  let one := {e with recorded := fun _ s => if s == "甲" then .yes else .no}
  let choice := fun (v : Fact) => confirmed pair
    {one with relevant := fun s => if s == "乙" then v else .yes}
  [confirmed r e, confirmed r {e with sameCase := false},
   confirmed r {e with common := fun _ => .unknown}, confirmed r {e with common := fun _ => .no},
   confirmed r {e with relevant := fun _ => .no}, confirmed r {e with recorded := fun _ _ => .unknown},
   confirmed r {e with recorded := fun _ _ => .no}, confirmed {r with items := []} e,
   choice .no, choice .yes, choice .unknown,
   confirmed pair {one with relevant := fun s => if s == "乙" then .yes else .no}]

end LocalLaw.EnumeratedTests
