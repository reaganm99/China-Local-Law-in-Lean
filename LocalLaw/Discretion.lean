import LocalLaw.Conditional

namespace LocalLaw.Discretion
open LocalLaw.Conditional (Fact)

inductive Mode where
  | convene | decision | entrust | request | organization | method
  deriving DecidableEq

structure Rule where
  context : String
  gate : Option String
  modifier : Option String
  mode : Mode
  verb : String
  matter : String

inductive Claim where
  | option | mandatory | guaranteed

/-- 从全文确定主体、地域、前置程序、后续限制及例外。若出现另列的批准、决定或必要性，
    单独核实该条件。文中方式与依据也要分别确认。action 按整个事项判断所询行为是否相符，
    不拆分“或者”连接的选项或“委托”涉及的双方，也不要求已经实际行使该选项。 -/
structure Record where
  scope : Fact
  gate : String → Fact
  modifier : String → Fact
  action : Mode → String → String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | notStated | outside | conditionMissing | formMismatch | differentAction | pending | supported
  deriving DecidableEq

def checked : Option String → (String → Fact) → Fact
  | none, _ => .yes
  | some x, f => f x

def assess : Claim → Fact → Fact → Fact → Fact → Result
  | .mandatory, _, _, _, _ | .guaranteed, _, _, _, _ => .notStated
  | .option, .no, _, _, _ => .outside
  | .option, .yes, .no, _, _ => .conditionMissing
  | .option, .yes, .yes, .no, _ => .formMismatch
  | .option, .yes, .yes, .yes, .no => .differentAction
  | .option, .yes, .yes, .yes, .yes => .supported
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) (c : Claim) : Result :=
  let x := e r
  assess c x.scope (checked r.gate x.gate) (checked r.modifier x.modifier)
    (x.action r.mode r.verb r.matter)

def supported (r : Rule) (e : Evidence) (c : Claim) : Prop :=
  c = .option ∧ (e r).scope = .yes ∧
    (∀ s, r.gate = some s → (e r).gate s = .yes) ∧
    (∀ s, r.modifier = some s → (e r).modifier s = .yes) ∧
    (e r).action r.mode r.verb r.matter = .yes

theorem assess_iff (c : Claim) (s g m a : Fact) :
    assess c s g m a = .supported ↔
      c = .option ∧ s = .yes ∧ g = .yes ∧ m = .yes ∧ a = .yes := by
  cases c <;> cases s <;> cases g <;> cases m <;> cases a <;> simp [assess]

theorem checked_iff (o : Option String) (f : String → Fact) :
    checked o f = .yes ↔ ∀ s, o = some s → f s = .yes := by
  cases o <;> simp [checked]

theorem supported_iff (r : Rule) (e : Evidence) (c : Claim) :
    review r e c = .supported ↔ supported r e c := by
  simp only [review, assess_iff, checked_iff, supported]

def tests (r : Rule) : List Result :=
  let f := fun c s g m a => review r (fun _ => ⟨s, fun _ => g, fun _ => m, fun _ _ _ => a⟩) c
  let only := fun k => review r (fun _ => ⟨.yes, fun _ => .yes, fun _ => .yes,
    fun m _ _ => if m == k then .yes else .unknown⟩) .option
  [only .convene, only .decision, only .entrust, only .request, only .organization, only .method,
   f .option .yes .no .yes .yes, f .option .yes .unknown .yes .yes,
   f .option .yes .yes .no .yes, f .option .yes .yes .unknown .yes,
   f .option .yes .yes .yes .no, f .option .no .yes .yes .yes, f .option .unknown .yes .yes .yes,
   f .mandatory .yes .yes .yes .yes, f .guaranteed .yes .yes .yes .yes]

example : review ⟨"经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
    (fun _ => ⟨.yes, fun s => if s == "经主席团决定" then .yes else .unknown,
      fun _ => .yes, fun _ _ _ => .yes⟩) .option = .pending := rfl
end LocalLaw.Discretion
