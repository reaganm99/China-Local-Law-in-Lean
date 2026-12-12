import LocalLaw.Conditional

namespace LocalLaw.Standards
open LocalLaw.Conditional (Fact)

inductive Basis where
  | principles | technical | planning | provisions

structure Rule where
  basis : Basis
  lead : String
  verb : String
  first : String
  more : List String

def criteria (r : Rule) : List String := r.first :: r.more

/-- 适用条件及例外先按全文确认。check 按原文逐项给出满足情况。
    外部依据须已确定适用的版本、范围和内容。 -/
structure Record where
  applies : Fact
  verified : Fact
  check : String → Fact

abbrev Evidence := Rule → Record

def ready (r : Rule) (e : Evidence) : Fact :=
  match r.basis with
  | .principles => .yes
  | _ => (e r).verified

inductive Result where
  | outside | pending | unmet | met
  deriving DecidableEq

def assess (xs : List Fact) : Result :=
  if .no ∈ xs then .unmet
  else if .unknown ∈ xs then .pending
  else .met

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).applies, ready r e with
  | .no, _ => .outside
  | .yes, .yes => assess ((criteria r).map (e r).check)
  | _, _ => .pending

def gap (r : Rule) (e : Evidence) : Prop :=
  (e r).applies = .yes ∧ ready r e = .yes ∧ ∃ s ∈ criteria r, (e r).check s = .no

theorem negative (xs : List Fact) : assess xs = .unmet ↔ .no ∈ xs := by
  unfold assess
  split <;> simp_all
  split <;> simp

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .unmet ↔ gap r e := by
  cases a : (e r).applies <;> cases v : ready r e <;>
    simp [review, gap, a, v, negative, List.mem_map]

def sample (r : Rule) (a v f : Fact) : Result :=
  review r (fun _ => ⟨a, v, fun _ => f⟩)

def tests (r : Rule) : List Result :=
  [sample r .yes .yes .yes, sample r .yes .yes .no, sample r .yes .unknown .no,
   sample r .yes .no .yes, sample r .no .yes .no, sample r .yes .yes .unknown,
   sample r .unknown .yes .no]

example : assess [.yes, .unknown, .no] = .unmet := rfl
example : assess [.unknown, .yes] = .pending := rfl
end LocalLaw.Standards
