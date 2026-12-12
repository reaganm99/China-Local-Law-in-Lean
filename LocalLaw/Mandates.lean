import LocalLaw.Conditional

namespace LocalLaw.Mandates
open LocalLaw.Conditional (Fact)

inductive Basis where
  | direct | allocated

structure Rule where
  basis : Basis
  office : String
  matter : String

/-- 同一件事、同一机关。地域、事项范围及例外随 inScope 核实。
    share 表示分工是否涵盖该事项，performed 指履行属于该机关的部分。 -/
structure Record where
  inScope : String → String → Fact
  share : String → String → Fact
  performed : String → String → Fact

inductive Status where
  | outside | pending | performed | missing
  deriving DecidableEq

def allocation (r : Rule) (x : Record) : Fact :=
  match r.basis with
  | .direct => .yes
  | .allocated => x.share r.office r.matter

def assess (r : Rule) (x : Record) : Status :=
  match x.inScope r.office r.matter, allocation r x with
  | .no, _ | _, .no => .outside
  | .yes, .yes =>
    match x.performed r.office r.matter with
    | .yes => .performed
    | .no => .missing
    | .unknown => .pending
  | _, _ => .pending

theorem missing_iff (r : Rule) (x : Record) :
    assess r x = .missing ↔ x.inScope r.office r.matter = .yes ∧
      allocation r x = .yes ∧ x.performed r.office r.matter = .no := by
  cases h : x.inScope r.office r.matter <;> cases a : allocation r x <;>
    cases p : x.performed r.office r.matter <;> simp [assess, h, a, p]

def scenario (r : Rule) (s a p : Fact) : Status :=
  assess r ⟨fun _ _ => s, fun _ _ => a, fun _ _ => p⟩

def tests (r : Rule) : List Status :=
  [scenario r .yes .yes .yes, scenario r .yes .yes .no,
   scenario r .yes .no .no, scenario r .yes .unknown .no,
   scenario r .no .yes .no, scenario r .unknown .yes .no, scenario r .yes .yes .unknown]

end LocalLaw.Mandates
