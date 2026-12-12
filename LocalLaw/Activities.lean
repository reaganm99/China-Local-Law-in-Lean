import LocalLaw.Measures

namespace LocalLaw.Activities
open LocalLaw.Conditional (Fact)
open LocalLaw.Measures (Result compareFacts negative)

inductive Action where
  | strengthen | organize | conduct | implement | organizeConduct | organizeImplement

structure Rule where
  actor : String
  action : Action
  matter : String

/-- 主体、适用条件、例外、时点及范围结合全文核实。加强程度依据外部可核实的标准或对照事实判断，
    无法判断时取 unknown。实际开展和实施可由被组织方完成，不要求组织者亲自完成。 -/
structure Record where
  applies : Fact
  organized : Fact
  conducted : Fact
  implemented : Fact
  strengthened : Fact

abbrev Evidence := Rule → Record

def requirements (a : Action) (x : Record) : List Fact :=
  match a with
  | .strengthen => [x.strengthened]
  | .organize => [x.organized]
  | .conduct => [x.conducted]
  | .implement => [x.implemented]
  | .organizeConduct => [x.organized, x.conducted]
  | .organizeImplement => [x.organized, x.implemented]

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).applies with
  | .yes => compareFacts (requirements r.action (e r))
  | .no => .outside
  | .unknown => .pending

def gap (r : Rule) (e : Evidence) : Prop :=
  (e r).applies = .yes ∧ .no ∈ requirements r.action (e r)

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .missing ↔ gap r e := by
  cases h : (e r).applies <;> simp [review, gap, h, negative]

def tests (r : Rule) : List Result :=
  let f := fun a b c d t => review r (fun _ => ⟨a,b,c,d,t⟩)
  [f .yes .yes .yes .yes .yes, f .yes .no .no .no .no,
   f .yes .yes .no .no .no, f .yes .no .yes .no .no, f .yes .no .no .yes .no,
   f .yes .yes .yes .yes .unknown, f .no .yes .yes .yes .yes, f .unknown .yes .yes .yes .yes]

example : requirements .organizeConduct ⟨.yes,.yes,.no,.yes,.yes⟩ = [.yes,.no] := rfl
example : requirements .strengthen ⟨.yes,.yes,.yes,.yes,.unknown⟩ = [.unknown] := rfl

end LocalLaw.Activities
