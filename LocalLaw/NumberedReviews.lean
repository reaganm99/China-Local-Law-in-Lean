import LocalLaw.Conditional

namespace LocalLaw.NumberedReviews
open LocalLaw.Conditional (Fact)

inductive Mode where
  | joint | ban | option | right | trigger
  deriving DecidableEq

structure Rule where
  header : String
  mode : Mode
  first : String
  second : String
  rest : List String

def count (r : Rule) := r.rest.length + 2

/-- 顺序与原文编号相同。逐项义务填是否满足该项，包括其内部禁止要求；
其余类型填行为发生、权利行使或情形命中。明确不适用与事实未明分别处理。 -/
inductive Item where
  | yes | no | excluded | unknown
  deriving DecidableEq

inductive Result where
  | outside | wrongLength | pending | noneApplicable
  | fulfilled | missing | prohibited | clear | chosen | unused
  | exercised | notExercised | triggered | notTriggered
  deriving DecidableEq

def witness : Mode → Item
  | .joint => .no
  | _ => .yes

def hit : Mode → Result
  | .joint => .missing
  | .ban => .prohibited
  | .option => .chosen
  | .right => .exercised
  | .trigger => .triggered

def other : Mode → Result
  | .joint => .fulfilled
  | .ban => .clear
  | .option => .unused
  | .right => .notExercised
  | .trigger => .notTriggered

def review (r : Rule) (scope : Fact) (xs : List Item) : Result :=
  match scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    if xs.length ≠ count r then .wrongLength
    else if witness r.mode ∈ xs then hit r.mode
    else if .unknown ∈ xs then .pending
    else if xs.all (· == .excluded) then .noneApplicable
    else other r.mode

/-- 对逐项义务，已核实的任一缺项足以报告缺项。其余类型查有无对应的肯定项。 -/
theorem hit_iff (r : Rule) (s : Fact) (xs : List Item) :
    review r s xs = hit r.mode ↔ s = .yes ∧ xs.length = count r ∧ witness r.mode ∈ xs := by
  have h (m : Mode) : .outside ≠ hit m ∧ .pending ≠ hit m ∧ .wrongLength ≠ hit m ∧
      .noneApplicable ≠ hit m ∧ other m ≠ hit m := by
    cases m <;> simp [hit, other]
  obtain ⟨a,b,c,d,e⟩ := h r.mode
  cases s <;> simp only [review] <;> try simp [a,b]
  by_cases len : xs.length = count r
  · by_cases t : witness r.mode ∈ xs
    · simp [len,t]
    · simp [len,t]
      split
      · exact b
      · split <;> simp [d,e]
  · simp [len,c]

def tests (r : Rule) : List Result :=
  let all := fun (x : Item) => List.replicate (count r) x
  let pair := fun (a b : Item) => review r .yes (a :: b :: List.replicate r.rest.length .excluded)
  [review r .no (all .yes), review r .unknown (all .yes), review r .yes [.yes],
   review r .yes (.no :: all .yes), review r .yes (all .excluded), review r .yes (all .unknown),
   review r .yes (all .yes), review r .yes (all .no),
   pair .yes .no, pair .no .yes, pair .yes .unknown, pair .unknown .no,
   pair .excluded .yes, pair .no .excluded]

end LocalLaw.NumberedReviews
