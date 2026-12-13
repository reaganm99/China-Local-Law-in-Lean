import LocalLaw.Conditional

namespace LocalLaw.EventClauses
open LocalLaw.Conditional (Fact)

inductive Anchor where
  | condition | before | during | after
  deriving DecidableEq

inductive Form where
  | duty | ban | option | right

structure Rule where
  trigger : String
  anchor : Anchor
  qualifier : String
  form : Form
  action : String

/-- 核对同一事项。scope 包括主体、补充文字、期限是否已到及其他前提。
trigger 核对整个条件或所涉事件。phase 对该事件的前、中、后分别给出证据。
action 核对完整行为，含节选内的数量、期限和方式；证据不全应填 unknown。 -/
structure Evidence where
  scope : Fact
  trigger : Fact
  phase : Anchor → Fact
  action : Fact

inductive Result where
  | outside | pending | inactive | wrongPhase
  | fulfilled | missing | clear | prohibited
  | permitted | unused | exercised | unexercised
  deriving DecidableEq

def phaseOf (r : Rule) (e : Evidence) : Fact :=
  match r.anchor with
  | .condition => .yes
  | a => e.phase a

def outcome : Form → Fact → Result
  | _, .unknown => .pending
  | .duty, .yes => .fulfilled
  | .duty, .no => .missing
  | .ban, .yes => .prohibited
  | .ban, .no => .clear
  | .option, .yes => .permitted
  | .option, .no => .unused
  | .right, .yes => .exercised
  | .right, .no => .unexercised

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.trigger with
    | .no => .inactive
    | .unknown => .pending
    | .yes =>
      match phaseOf r e with
      | .no => .wrongPhase
      | .unknown => .pending
      | .yes => outcome r.form e.action

def conflict (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.trigger = .yes ∧ phaseOf r e = .yes ∧
    ((r.form = .duty ∧ e.action = .no) ∨ (r.form = .ban ∧ e.action = .yes))

/-- 只有已确认适用的义务缺项或禁止行为发生，才报告本项冲突。 -/
theorem conflict_iff (r : Rule) (e : Evidence) :
    (review r e = .missing ∨ review r e = .prohibited) ↔ conflict r e := by
  have test (f : Form) (a : Fact) :
      (outcome f a = .missing ∨ outcome f a = .prohibited) ↔
      ((f = .duty ∧ a = .no) ∨ (f = .ban ∧ a = .yes)) := by
    cases f <;> cases a <;> simp [outcome]
  unfold review conflict
  cases e.scope <;> simp
  cases e.trigger <;> simp
  cases phaseOf r e <;> simp [test]

def tests (r : Rule) : List Result :=
  let base : Evidence := ⟨.yes, .yes, fun _ => .yes, .yes⟩
  let onlyAt := fun (a : Anchor) =>
    review r {base with phase := fun b => if a = b then .yes else .no}
  [review r base, review r {base with action := .no}, review r {base with action := .unknown},
   review r {base with scope := .no}, review r {base with scope := .unknown},
   review r {base with trigger := .no}, review r {base with trigger := .unknown},
   review r {base with phase := fun _ => .no}, review r {base with phase := fun _ => .unknown},
   onlyAt .before, onlyAt .during, onlyAt .after]

end LocalLaw.EventClauses
