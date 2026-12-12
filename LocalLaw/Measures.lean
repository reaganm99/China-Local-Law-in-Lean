import LocalLaw.Conditional

namespace LocalLaw.Measures
open LocalLaw.Conditional (Fact)

inductive Task where
  | establish | improve | both | formulate | compile | includeIn (target : String)

structure Rule where
  task : Task
  context : String
  subject : String

/-- 依据原文确定责任主体、适用条件和核对时点。各项取证针对同一事项。
    对纳入事项分别核对所列内容和原文指定的目标文件或范围。 -/
structure Record where
  due : Fact
  established : Fact
  improved : Fact
  formulated : Fact
  compiled : Fact
  listed : Fact
  targetMatches : String → Fact

abbrev Evidence := Rule → Record

def requirements (t : Task) (x : Record) : List Fact :=
  match t with
  | .establish => [x.established]
  | .improve => [x.improved]
  | .both => [x.established, x.improved]
  | .formulate => [x.formulated]
  | .compile => [x.compiled]
  | .includeIn target => [x.listed, x.targetMatches target]

inductive Result where
  | outside | pending | missing | met
  deriving DecidableEq

def compareFacts (xs : List Fact) : Result :=
  if .no ∈ xs then .missing
  else if .unknown ∈ xs then .pending
  else .met

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).due with
  | .yes => compareFacts (requirements r.task (e r))
  | .no => .outside
  | .unknown => .pending

def gap (r : Rule) (e : Evidence) : Prop :=
  (e r).due = .yes ∧ .no ∈ requirements r.task (e r)

theorem negative (xs : List Fact) : compareFacts xs = .missing ↔ .no ∈ xs := by
  unfold compareFacts
  split <;> simp_all
  split <;> simp

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .missing ↔ gap r e := by
  cases h : (e r).due <;> simp [review, gap, h, negative]

def row (due a b : Fact) : Record :=
  ⟨due, a, b, a, b, a, fun _ => b⟩

def tests (r : Rule) : List Result :=
  let f := fun d a b => review r (fun _ => row d a b)
  [f .yes .yes .yes, f .yes .no .no, f .yes .yes .no, f .yes .no .yes,
   f .yes .unknown .unknown, f .no .yes .yes, f .unknown .yes .yes]

example : requirements (.includeIn "本级财政预算")
    { row .yes .yes .yes with targetMatches := fun s => if s == "年度计划" then .yes else .no } =
    [.yes, .no] := rfl
example : compareFacts [.unknown, .no] = .missing := rfl
end LocalLaw.Measures
