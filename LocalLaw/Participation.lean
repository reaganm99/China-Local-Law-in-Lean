import LocalLaw.Conditional

namespace LocalLaw.Participation
open LocalLaw.Conditional (Fact)

inductive Mode where
  | strengthen | coordination | assistance | promotion | delegation | procedure | combined
  deriving DecidableEq

structure Rule where
  context : String
  mode : Mode
  verb : String
  task : String

/-- scope 核实主体、适用条件及例外，onTask 核对行动对象和事项。
    primary 核实特定角色的行为，复合用语先核对第一项。派员时先查派出记录。
    secondary 只取相应类型的补充证据。加大或加强须对照原有情况，派员须核实具体指派内容，
    复合用语还须核对第二项。支持、鼓励等只核对该角色的行动，不以第三人实现目标为条件。 -/
structure Evidence where
  scope : Rule → Fact
  onTask : Rule → Fact
  primary : Mode → String → String → Fact
  secondary : Mode → Rule → Fact

inductive Result where
  | outside | pending | wrongTask | missing | incomplete | met
  deriving DecidableEq

def needsMore : Mode → Bool
  | .strengthen | .delegation | .combined => true
  | _ => false

def extra (r : Rule) (e : Evidence) : Fact :=
  if needsMore r.mode then e.secondary r.mode r else .yes

def outcome : Fact → Fact → Fact → Fact → Result
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ => .wrongTask
  | .yes, .yes, .no, _ => .missing
  | .yes, .yes, .yes, .no => .incomplete
  | .yes, .yes, .yes, .yes => .met
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  outcome (e.scope r) (e.onTask r) (e.primary r.mode r.verb r.task) (extra r e)

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  e.scope r = .yes ∧ e.onTask r = .yes ∧ e.primary r.mode r.verb r.task = .yes ∧
    (needsMore r.mode = true → e.secondary r.mode r = .yes)

theorem outcome_iff (s a b c : Fact) :
    outcome s a b c = .met ↔ s = .yes ∧ a = .yes ∧ b = .yes ∧ c = .yes := by
  cases s <;> cases a <;> cases b <;> cases c <;> decide

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ fulfilled r e := by
  unfold review fulfilled
  rw [outcome_iff]
  cases h : needsMore r.mode <;> simp [extra, h]

def tests (r : Rule) : List Result :=
  let f := fun s a b c => review r ⟨fun _ => s, fun _ => a, fun _ _ _ => b, fun _ _ => c⟩
  let only := fun k => review r ⟨fun _ => .yes, fun _ => .yes,
    fun m _ _ => if m == k then .yes else .unknown, fun _ _ => .yes⟩
  [only .strengthen, only .coordination, only .assistance, only .promotion,
   only .delegation, only .procedure, only .combined,
   f .yes .yes .yes .no, f .yes .yes .yes .unknown, f .no .yes .yes .yes,
   f .yes .no .yes .yes, f .yes .yes .no .yes, f .unknown .yes .yes .yes,
   f .yes .unknown .yes .yes, f .yes .yes .unknown .yes]

example : review ⟨"有关部门", .procedure, "征求", "专家意见"⟩
    ⟨fun _ => .yes, fun _ => .yes,
     fun _ verb _ => if verb == "邀请" then .yes else .unknown, fun _ _ => .yes⟩ =
    .pending := rfl
example : review ⟨"提案人", .delegation, "派人", "听取意见"⟩
    ⟨fun _ => .yes, fun _ => .yes, fun _ _ _ => .yes, fun _ _ => .no⟩ =
    .incomplete := rfl

end LocalLaw.Participation
