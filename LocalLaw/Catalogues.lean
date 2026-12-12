import LocalLaw.Conditional

namespace LocalLaw.Catalogues
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | prohibition | right | power | option | responsibility
  deriving DecidableEq

structure Rule where
  mode : Mode
  lead : String
  items : List String

/-- 由全文及外部材料核定特定事项是否落入本项、对象与条件是否相符、是否有适用的例外。
    核对履行情况时，acted 对禁止事项表示实施了所禁行为，对义务事项表示满足了该项完整要求。 -/
structure Evidence where
  scope : Fact
  applies : String → Fact
  exceptionApplies : String → Fact
  acted : String → Fact

inductive Result where
  | invalidIndex | outside | pending | excepted | unmet | met | prohibitedAct
  | listedRight | listedPower | availableOption | assignedResponsibility
  deriving DecidableEq

def resolve (m : Mode) (acted : Fact) : Result :=
  match m, acted with
  | .duty, .yes | .prohibition, .no => .met
  | .duty, .no => .unmet
  | .prohibition, .yes => .prohibitedAct
  | .right, _ => .listedRight
  | .power, _ => .listedPower
  | .option, _ => .availableOption
  | .responsibility, _ => .assignedResponsibility
  | _, _ => .pending

def reviewItem (m : Mode) (x : Evidence) (s : String) : Result :=
  if x.scope = .no ∨ x.applies s = .no then .outside
  else if x.scope = .unknown ∨ x.applies s = .unknown then .pending
  else match x.exceptionApplies s with
    | .yes => .excepted
    | .unknown => .pending
    | .no => resolve m (x.acted s)

/-- 使用原文中从一开始的序号。越界输入与事项不适用分开处理。 -/
def review (r : Rule) (x : Evidence) : Nat → Result
  | 0 => .invalidIndex
  | k + 1 =>
    match r.items[k]? with
    | none => .invalidIndex
    | some s => reviewItem r.mode x s

def eligible (x : Evidence) (s : String) : Prop :=
  x.scope = .yes ∧ x.applies s = .yes ∧ x.exceptionApplies s = .no

theorem review_cases (m : Mode) (x : Evidence) (s : String) :
    reviewItem m x s = resolve m (x.acted s) ∨ reviewItem m x s = .pending ∨
      reviewItem m x s = .outside ∨ reviewItem m x s = .excepted := by
  unfold reviewItem
  split
  · simp
  split
  · simp
  cases x.exceptionApplies s <;> simp

theorem applicable (r : Rule) (x : Evidence) (k : Nat) (s : String)
    (h : r.items[k]? = some s) (a : eligible x s) :
    review r x (k+1) = resolve r.mode (x.acted s) := by
  rcases a with ⟨hs, ha, he⟩
  simp [review, h, reviewItem, hs, ha, he]

def tests (r : Rule) : List Result :=
  let f := fun n a b c d => review r ⟨a,fun _ => b,fun _ => c,fun _ => d⟩ n
  [f 0 .yes .yes .no .yes, f 1 .yes .yes .no .yes, f 2 .yes .yes .no .no,
   f 1 .yes .yes .no .unknown, f 1 .yes .yes .yes .yes, f 2 .yes .yes .unknown .yes,
   f 1 .no .yes .no .yes, f 2 .yes .no .no .yes, f 1 .unknown .yes .no .yes]

example : review ⟨.duty, "", ["甲","乙"]⟩ ⟨.yes,fun _ => .yes,fun _ => .no,fun _ => .yes⟩ 3 =
    .invalidIndex := rfl
example : review ⟨.prohibition, "", ["甲","乙"]⟩
    ⟨.yes,fun _ => .yes,fun _ => .no,fun s => if s == "乙" then .yes else .no⟩ 2 =
    .prohibitedAct := rfl

end LocalLaw.Catalogues
