import LocalLaw.Conditional

namespace LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

inductive Stage where
  | condition | during | before | after
  deriving DecidableEq

inductive Mode where
  | duty | option | ban

structure Rule where
  condition : String
  subject : String
  action : String
  stage : Stage
  mode : Mode

/-- 核对的是指定时段或场合内的完整行为记录。主体省略时依全文补足。
    触发事实与适用时段分别判断。资料不全用 unknown 或 none，不按否定处理。 -/
structure Evidence where
  scope : Fact
  facts : String → Fact
  sameSubject : String → Fact
  window : Option Stage
  occurrence : String → Fact

inductive Finding where
  | outside | pending | notTriggered | otherSubject | otherStage
  | dutyRecorded | dutyAbsent | selected | notSelected | prohibitedAct | notSeen
  deriving DecidableEq

def stageFact (r : Rule) (e : Evidence) : Fact :=
  if r.stage = .condition then .yes else
    match e.window with
    | none => .unknown
    | some w => if w = r.stage then .yes else .no

def gate (x : Fact) (miss next : Finding) : Finding :=
  match x with
  | .yes => next
  | .no => miss
  | .unknown => .pending

def positive : Mode → Finding
  | .duty => .dutyRecorded
  | .option => .selected
  | .ban => .prohibitedAct

def negative : Mode → Finding
  | .duty => .dutyAbsent
  | .option => .notSelected
  | .ban => .notSeen

def review (r : Rule) (e : Evidence) : Finding :=
  gate e.scope .outside <|
  gate (e.facts r.condition) .notTriggered <|
  gate (e.sameSubject r.subject) .otherSubject <|
  gate (stageFact r e) .otherStage <|
  gate (e.occurrence r.action) (negative r.mode) (positive r.mode)

private theorem gate_iff (f : Fact) (m : Mode) (x y : Finding)
    (hx : x ≠ positive m) : gate f x y = positive m ↔ f = .yes ∧ y = positive m := by
  cases f <;> cases m <;> simp_all [gate, positive]

theorem positive_iff (r : Rule) (e : Evidence) :
    review r e = positive r.mode ↔ e.scope = .yes ∧ e.facts r.condition = .yes ∧
      e.sameSubject r.subject = .yes ∧ stageFact r e = .yes ∧ e.occurrence r.action = .yes := by
  unfold review
  iterate 5 rw [gate_iff _ _ _ _ (by cases r.mode <;> decide)]
  simp

def tests (r : Rule) : List Finding :=
  let e : Evidence := ⟨.yes, fun _ => .yes, fun _ => .yes, some r.stage, fun _ => .yes⟩
  let t := fun w => review r {e with window := w}
  [review r e, review r {e with scope := .no}, review r {e with scope := .unknown},
   review r {e with facts := fun _ => .no}, review r {e with facts := fun _ => .unknown},
   review r {e with sameSubject := fun _ => .no}, review r {e with sameSubject := fun _ => .unknown},
   review r {e with occurrence := fun _ => .no}, review r {e with occurrence := fun _ => .unknown},
   t none, t (some .before), t (some .during), t (some .after)]

end LocalLaw.EventCriteria
