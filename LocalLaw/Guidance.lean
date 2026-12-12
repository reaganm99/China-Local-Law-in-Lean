import LocalLaw.Measures

namespace LocalLaw.Guidance
open LocalLaw.Conditional (Fact)
open LocalLaw.Measures (compareFacts Result negative)

/-- 依明示用语区分遵照要求、依据情况确定措施、结合具体情况。 -/
inductive Basis where
  | instruction | circumstance | consider

structure Rule where
  context : String
  mode : Basis
  reference : String
  action : String

/-- 例外、主体、适用范围和核对时点需根据全文确定。
    指定依据尚未查明时，不推定行为符合或违反该依据。 -/
structure Record where
  applies : Fact
  performed : Fact
  identified : Fact
  followed : Fact
  basedOn : Fact
  considered : Fact

abbrev Evidence := Rule → Record

def reliance (mode : Basis) (e : Record) : Fact :=
  match e.identified with
  | .yes =>
    match mode with
    | .instruction => e.followed
    | .circumstance => e.basedOn
    | .consider => e.considered
  | _ => .unknown

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).applies with
  | .yes => compareFacts [(e r).performed, reliance r.mode (e r)]
  | .no => .outside
  | .unknown => .pending

def gap (r : Rule) (e : Evidence) : Prop :=
  (e r).applies = .yes ∧ ((e r).performed = .no ∨ reliance r.mode (e r) = .no)

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .missing ↔ gap r e := by
  cases h : (e r).applies <;> simp [gap, review, h, negative] <;> simp [eq_comm]

def tests (r : Rule) : List Result :=
  let f := fun a b c d e g => review r (fun _ => ⟨a,b,c,d,e,g⟩)
  [f .yes .yes .yes .yes .yes .yes, f .yes .no .yes .yes .yes .yes,
   f .yes .yes .yes .no .yes .yes, f .yes .yes .yes .yes .no .yes, f .yes .yes .yes .yes .yes .no,
   f .yes .yes .unknown .no .no .no, f .yes .no .unknown .unknown .unknown .unknown,
   f .unknown .yes .yes .yes .yes .yes, f .no .yes .yes .yes .yes .yes]

example : reliance .instruction ⟨.yes,.yes,.unknown,.yes,.yes,.yes⟩ = .unknown := rfl
example : reliance .consider ⟨.yes,.yes,.yes,.yes,.yes,.no⟩ = .no := rfl

end LocalLaw.Guidance
