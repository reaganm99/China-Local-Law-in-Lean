import LocalLaw.Conditional

namespace LocalLaw.ExternalChoices
open LocalLaw.Conditional (Fact)

inductive Source where
  | law | regulation | administrative | localRule | rules | department | government
  | state | stateCouncil | stateProvince | province | city | current | agreement
  deriving DecidableEq

structure Rule where
  opening : String
  subject : String
  closing : String
  first : Source
  others : List Source
  directs : Bool

/-- 限于同一事项。present 须按原文“另有”“已有”等定语确认该类依据确有相关内容。
applies 核实同一依据的效力、事项和适用范围。无法核实或存在未决冲突时填 unknown。 -/
structure Evidence where
  scope : Fact
  present : Source → Fact
  applies : Source → Fact

inductive Result where
  | outside | pending | refer | excepted | notTriggered
  deriving DecidableEq

def test (e : Evidence) (s : Source) : Fact :=
  match e.present s, e.applies s with
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def sources (r : Rule) := r.first :: r.others

def branch (r : Rule) : Result := if r.directs then .refer else .excepted

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    if (sources r).any (fun s => test e s == .yes) then branch r
    else if (sources r).any (fun s => test e s == .unknown) then .pending else .notTriggered

def matched (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ ∃ s ∈ sources r, e.present s = .yes ∧ e.applies s = .yes

theorem branch_iff (r : Rule) (e : Evidence) :
    review r e = branch r ↔ matched r e := by
  have h (s : Source) : test e s = .yes ↔ e.present s = .yes ∧ e.applies s = .yes := by
    unfold test
    cases e.present s <;> cases e.applies s <;> simp
  have a : .outside ≠ branch r := by unfold branch; split <;> simp
  have b : .pending ≠ branch r := by unfold branch; split <;> simp
  have c : .notTriggered ≠ branch r := by unfold branch; split <;> simp
  unfold review matched
  cases e.scope <;> simp only [List.any_eq_true, beq_iff_eq, h] <;> try simp [a,b]
  split <;> simp_all

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .yes, fun _ => .yes⟩
  let onlyAt := fun (s : Source) => review r {good with present := fun x => if x = s then .yes else .no}
  let splitCase : Evidence := ⟨.yes, fun x => if x = r.first then .yes else .no,
      fun x => if x = r.first then .no else .yes⟩
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with present := fun _ => .no}, review r {good with applies := fun _ => .no},
   review r {good with present := fun _ => .unknown}, review r {good with applies := fun _ => .unknown},
   review r splitCase, onlyAt .law, onlyAt .regulation, onlyAt .administrative,
   onlyAt .rules, onlyAt .agreement, onlyAt .state, onlyAt .current]

end LocalLaw.ExternalChoices
