import LocalLaw.AfterApproval

namespace LocalLaw.GuidingPrinciples
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  verb : String
  first : String
  second : String
  rest : List String

def clauses (r : Rule) : List String := r.first :: r.second :: r.rest

/-- 每一项按原文短语整体取证。先确定适用范围及本案能否逐项核实，
    不使用总分抵扣，也不由单项冲突推断法律责任。 -/
structure Record where
  applicable : Fact
  criteriaSet : Fact
  evidence : String → Fact

abbrev Evidence := Rule → Record

def review (r : Rule) (e : Evidence) : Standards.Result :=
  let x := e r
  match x.applicable, x.criteriaSet with
  | .no, _ => .outside
  | .yes, .yes => Standards.assess ((clauses r).map x.evidence)
  | _, _ => .pending

def conflicts (r : Rule) (e : Evidence) : List String :=
  (clauses r).filter (fun p => (e r).evidence p == .no)

def confirmed (r : Rule) (e : Evidence) : Prop :=
  (e r).applicable = .yes ∧ (e r).criteriaSet = .yes ∧
  ∀ p ∈ clauses r, (e r).evidence p = .yes

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ confirmed r e := by
  cases a : (e r).applicable <;> cases c : (e r).criteriaSet <;>
    simp [review,confirmed,a,c,AfterApproval.met_iff]

theorem conflict_iff (r : Rule) (e : Evidence) (p : String) :
    p ∈ conflicts r e ↔ p ∈ clauses r ∧ (e r).evidence p = .no := by
  simp [conflicts]

def tests (r : Rule) : List Standards.Result :=
  let f := fun a c t u rest => review r (fun _ =>
    ⟨a,c,fun p => if p == r.first then t else if p == r.second then u else rest⟩)
  let g := f .yes .yes
  [g .yes .yes .yes,g .no .yes .yes,g .yes .no .yes,g .unknown .yes .yes,
   g .yes .unknown .yes,g .no .unknown .yes,g .yes .yes .no,g .yes .yes .unknown,
   f .no .yes .yes .yes .yes,f .unknown .yes .yes .yes .yes,
   f .yes .no .yes .yes .yes,f .yes .unknown .yes .yes .yes]
end LocalLaw.GuidingPrinciples
