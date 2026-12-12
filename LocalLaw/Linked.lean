import LocalLaw.Conditional
namespace LocalLaw.Linked
open LocalLaw.Conditional (Fact)

inductive Detail where
  | none | timing (text : String) | audience (text : String)
  | legalBasis (text : String) | form (text : String)

structure Rule where
  context : String
  initial : String
  detail : Detail
  additional : String

/-- 以原文中的同一事项、责任主体和适用时点为准。完整条件与例外另核。
    initial 与 additional 是两段完整要求，对其中的列举或选择关系不再拆分。 -/
structure Record where
  scope : Fact
  done : String → Fact
  timing : String → Fact
  audience : String → Fact
  legalBasis : String → Fact
  form : String → Fact

abbrev Evidence := Rule → Record

def checkDetail (d : Detail) (x : Record) : Fact :=
  match d with
  | .none => .yes
  | .timing t => x.timing t
  | .audience t => x.audience t
  | .legalBasis t => x.legalBasis t
  | .form t => x.form t

inductive Result where
  | outside | pending | firstMissing | secondMissing | bothMissing | detailMissing | met
  deriving DecidableEq

def combine : Fact → Fact → Fact → Result
  | .no, .no, _ => .bothMissing
  | .no, _, _ => .firstMissing
  | _, .no, _ => .secondMissing
  | _, .yes, .no => .detailMissing
  | .yes, .yes, .yes => .met
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  match x.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes => combine (x.done r.initial) (x.done r.additional) (checkDetail r.detail x)

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.scope = .yes ∧ x.done r.initial = .yes ∧ x.done r.additional = .yes ∧
    checkDetail r.detail x = .yes

theorem combine_iff (a b c : Fact) : combine a b c = .met ↔
    a = .yes ∧ b = .yes ∧ c = .yes := by
  cases a <;> cases b <;> cases c <;> decide

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ fulfilled r e := by
  cases h : (e r).scope <;> simp [review, fulfilled, h, combine_iff]

def tests (r : Rule) : List Result :=
  let f := fun s a b c d e t => review r (fun _ =>
    ⟨s,fun v => if v == r.initial then a else b,fun _ => c,fun _ => d,fun _ => e,fun _ => t⟩)
  [f .yes .yes .yes .yes .yes .yes .yes, f .yes .no .yes .yes .yes .yes .yes,
   f .yes .yes .no .yes .yes .yes .yes, f .yes .no .no .yes .yes .yes .yes,
   f .yes .yes .yes .no .yes .yes .yes, f .yes .yes .yes .yes .no .yes .yes,
   f .yes .yes .yes .yes .yes .no .yes, f .yes .yes .yes .yes .yes .yes .no,
   f .yes .yes .yes .unknown .unknown .unknown .unknown, f .no .yes .yes .yes .yes .yes .yes,
   f .unknown .yes .yes .yes .yes .yes .yes, f .yes .yes .unknown .yes .yes .yes .yes]

example : combine .yes .unknown .no = .pending := rfl
example : combine .no .unknown .yes = .firstMissing := rfl

end LocalLaw.Linked
