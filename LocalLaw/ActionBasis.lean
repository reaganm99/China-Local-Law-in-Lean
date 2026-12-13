import LocalLaw.Conditional

namespace LocalLaw.ActionBasis
open LocalLaw.Conditional (Fact)

inductive Mode where
  | record | duty | option | right

inductive Kind where
  | rule | standard | requirement | process | plan | need | circumstance | division | condition
  deriving DecidableEq

structure Rule where
  context : String
  mode : Mode
  kind : Kind
  basis : String
  action : String

/-- 外部先核实相同事项、主体、期限和例外。对本案每种依据分别给出匹配证据。
相符性指办理记录符合该条明列的依据关系，例如结合实际、按照职责分工。 -/
structure Evidence where
  scope : Fact
  found : Fact
  basis : Kind → Fact
  conformity : Fact

inductive Result where
  | outside | pending | matched | wrongBasis | deviation | noRecord | missing | unused | notExercised
  deriving DecidableEq

def absent : Mode → Result
  | .record => .noRecord
  | .duty => .missing
  | .option => .unused
  | .right => .notExercised

def inspectRecord : Fact → Fact → Result
  | .no, _ => .wrongBasis
  | .unknown, _ => .pending
  | .yes, .unknown => .pending
  | .yes, .no => .deviation
  | .yes, .yes => .matched

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.found with
    | .no => absent r.mode
    | .unknown => .pending
    | .yes => inspectRecord (e.basis r.kind) e.conformity

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.found = .yes ∧ e.basis r.kind = .yes ∧ e.conformity = .yes

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  have hn : absent r.mode ≠ .matched := by cases r.mode <;> simp [absent]
  unfold review confirmed
  cases e.scope <;> simp
  cases e.found <;> simp [hn]
  cases e.basis r.kind <;> cases e.conformity <;> simp [inspectRecord]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, .yes, fun _ => .yes, .yes⟩
  let only := fun (k : Kind) => review r {good with basis := fun t => if k = t then .yes else .no}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with found := .no}, review r {good with found := .unknown},
   review r {good with basis := fun _ => .unknown}, review r {good with conformity := .no},
   review r {good with conformity := .unknown},
   only .rule, only .standard, only .requirement, only .process, only .plan,
   only .need, only .circumstance, only .division, only .condition]

end LocalLaw.ActionBasis
