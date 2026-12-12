import LocalLaw.Conditional

namespace LocalLaw.Benchmarks
open LocalLaw.Conditional (Fact)

inductive Mode where
  | source | means | circumstance | relation
  deriving DecidableEq

structure Rule where
  lead : String
  mode : Mode
  marker : String
  reference : String
  requirement : String

/-- scope 核实全文中的主体、事项、条件、时点和例外。
    关系型要求只比较两端。其余类型还要核实文中所要求的行动。
    known 表示实际适用的依据、途径、情形或比较对象已查明。
    fits 表示已经查明是否满足引文所要求的具体关系，如“衔接”或“协调”。 -/
structure Evidence where
  scope : Rule → Fact
  acted : Rule → Fact
  known : Mode → String → Fact
  fits : Rule → Fact

inductive Result where
  | outside | pending | omitted | mismatch | met
  deriving DecidableEq

def action (r : Rule) (e : Evidence) : Fact :=
  if r.mode == .relation then .yes else e.acted r

def outcome : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ => .omitted
  | .yes, .yes, .yes, .yes => .met
  | .yes, .yes, .yes, .no => .mismatch
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  outcome (e.scope r) (action r e) (e.known r.mode r.reference) (e.fits r)

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  e.scope r = .yes ∧ (r.mode = .relation ∨ e.acted r = .yes) ∧
    e.known r.mode r.reference = .yes ∧ e.fits r = .yes

theorem outcome_iff (s a b c : Fact) :
    outcome s a b c = .met ↔ s = .yes ∧ a = .yes ∧ b = .yes ∧ c = .yes := by
  cases s <;> cases a <;> cases b <;> cases c <;> decide

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ fulfilled r e := by
  unfold review fulfilled
  rw [outcome_iff]
  cases h : r.mode <;> simp [action, h]

def tests (r : Rule) : List Result :=
  let f := fun s a b c => review r ⟨fun _ => s, fun _ => a, fun _ _ => b, fun _ => c⟩
  let only := fun k => review r ⟨fun _ => .yes, fun _ => .yes,
    fun m _ => if m == k then .yes else .unknown, fun _ => .yes⟩
  [only .source, only .means, only .circumstance, only .relation,
   f .yes .no .yes .yes, f .yes .unknown .yes .yes, f .yes .yes .yes .no,
   f .yes .yes .no .yes, f .yes .yes .unknown .no, f .yes .yes .yes .unknown,
   f .no .yes .yes .yes, f .unknown .yes .yes .yes]

example : review ⟨"专项规划", .relation, "与", "国土空间规划", "相衔接"⟩
    ⟨fun _ => .yes, fun _ => .unknown,
     fun _ name => if name == "年度计划" then .yes else .unknown, fun _ => .yes⟩ = .pending := rfl

end LocalLaw.Benchmarks
