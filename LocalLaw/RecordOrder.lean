import LocalLaw.Conditional

namespace LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

inductive Requirement where
  | done | positive

structure Rule where
  before : String
  need : Requirement
  next : String

/-- 用同一办理记录中的先后序位，序位相同不表示已查明先后。
    同日办理的两个动作仍可依据有先后信息的材料给出不同序位。 -/
structure Evidence where
  scope : String → Fact
  sameMatter : Fact
  firstFinished : String → Fact
  accepted : String → Fact
  secondRecorded : String → Fact
  position : String → Option Nat

inductive Result where
  | outside | unrelated | incomplete | notAccepted | missing | pending | reversed | inOrder
  deriving DecidableEq

def relative (a b : Option Nat) : Result :=
  match a, b with
  | some i, some j => if i < j then .inOrder else if i = j then .pending else .reversed
  | _, _ => .pending

theorem relative_iff (a b : Option Nat) : relative a b = .inOrder ↔
    ∃ i j, a = some i ∧ b = some j ∧ i < j := by
  cases a <;> cases b <;> simp [relative]
  split <;> simp_all

def requiredOutcome (r : Rule) (e : Evidence) : Fact :=
  match r.need with
  | .done => .yes
  | .positive => e.accepted r.before

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.before) .outside <|
  gate e.sameMatter .unrelated <|
  gate (e.firstFinished r.before) .incomplete <|
  gate (requiredOutcome r e) .notAccepted <|
  gate (e.secondRecorded r.next) .missing <|
  relative (e.position r.before) (e.position r.next)

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .inOrder) :
    gate x bad next = .inOrder ↔ x = .yes ∧ next = .inOrder := by
  cases x <;> simp [gate, h]

theorem order_iff (r : Rule) (e : Evidence) :
    review r e = .inOrder ↔ e.scope r.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished r.before = .yes ∧ requiredOutcome r e = .yes ∧
      e.secondRecorded r.next = .yes ∧ ∃ i j, e.position r.before = some i ∧
        e.position r.next = some j ∧ i < j := by
  unfold review
  iterate 5 rw [gate_iff _ _ _ (by decide)]
  rw [relative_iff]

def tests (r : Rule) : List Result :=
  let order := fun (i j : Option Nat) (step : String) => if step == r.before then i else j
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes,
    order (some 2) (some 3)⟩
  let t := fun i j => review r {e with position := order i j}
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with sameMatter := .no}, review r {e with sameMatter := .unknown},
   review r {e with firstFinished := fun _ => .no}, review r {e with firstFinished := fun _ => .unknown},
   review r {e with secondRecorded := fun _ => .no}, review r {e with secondRecorded := fun _ => .unknown},
   review r {e with accepted := fun _ => .no}, review r {e with accepted := fun _ => .unknown},
   t (some 3) (some 2), t (some 3) (some 3), t none (some 2), t (some 1) none, t none none]

end LocalLaw.RecordOrder
