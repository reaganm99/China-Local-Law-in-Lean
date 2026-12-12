import LocalLaw.Conditional

namespace LocalLaw.SeparateClauses
open LocalLaw.Conditional (Fact)

inductive Form where
  | must | mustNot
  deriving DecidableEq

structure Clause where
  actor : String
  form : Form
  action : String

structure Rule where
  first : Clause
  second : Clause

/-- 查询同一条号内两段各自的适用性和行为事实。禁止句的行为发生按肯定事实输入。
    首段以 true 标识，次段以 false 标识。不同对象和时段的事实分别提供，不假定一方履行能代替另一方。 -/
structure Evidence where
  applies : Bool → Clause → Fact
  happened : Bool → Clause → Fact

inductive Finding where
  | outside | pending | satisfied | missing | forbidden
  deriving DecidableEq

def inspect : Form → Fact → Fact → Finding
  | _, .no, _ => .outside
  | .must, .yes, .yes | .mustNot, .yes, .no => .satisfied
  | .must, .yes, .no => .missing
  | .mustNot, .yes, .yes => .forbidden
  | _, _, _ => .pending

def checkOne (first : Bool) (c : Clause) (e : Evidence) : Finding :=
  inspect c.form (e.applies first c) (e.happened first c)

def review (r : Rule) (e : Evidence) : Finding × Finding :=
  (checkOne true r.first e, checkOne false r.second e)

def desired : Form → Fact
  | .must => .yes
  | .mustNot => .no

theorem satisfied_iff (first : Bool) (c : Clause) (e : Evidence) :
    checkOne first c e = .satisfied ↔ e.applies first c = .yes ∧ e.happened first c = desired c.form := by
  unfold checkOne
  cases c.form <;> cases e.applies first c <;> cases e.happened first c <;> decide

theorem both_iff (r : Rule) (e : Evidence) :
    review r e = (.satisfied, .satisfied) ↔
      (e.applies true r.first = .yes ∧ e.happened true r.first = desired r.first.form) ∧
      (e.applies false r.second = .yes ∧ e.happened false r.second = desired r.second.form) := by
  simp [review, satisfied_iff]

def tests (r : Rule) : List Finding :=
  let f := fun a b c d =>
    let x := review r ⟨fun first _ => if first then a else c,
                        fun first _ => if first then b else d⟩
    [x.1,x.2]
  let x := desired r.first.form
  let y := desired r.second.form
  f .yes .yes .yes .yes ++ f .yes .no .yes .no ++ f .yes x .yes y ++
    f .yes x .no .yes ++ f .no .yes .yes y ++ f .unknown x .yes y ++
    f .yes .unknown .yes y ++ f .yes x .unknown y ++ f .yes x .yes .unknown

end LocalLaw.SeparateClauses
