import LocalLaw.Conditional

namespace LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

inductive Stage where
  | atOccasion | later | earlier | ifCase | matter

inductive Position where
  | during | prior | subsequent | unknown
  deriving DecidableEq

structure Rule where
  context : String
  stage : Stage
  handling : String

/-- 办理时间按原文所指节点比较，具体时间或期限以及边界口径由外部确认。
对于条件分句还需核对该前件。主体及行为均按“由”后的完整文字核对。 -/
structure Evidence where
  scope : String → Fact
  sameCase : Fact
  condition : String → Fact
  timing : Position
  office : String → Fact
  action : String → Fact

def compareTime (actual expected : Position) : Fact :=
  if actual = .unknown then .unknown else if actual = expected then .yes else .no

def permittedStage (r : Rule) (e : Evidence) : Fact :=
  match r.stage with
  | .atOccasion => compareTime e.timing .during
  | .later => compareTime e.timing .subsequent
  | .earlier => compareTime e.timing .prior
  | .ifCase => e.condition r.context
  | .matter => .yes

inductive Result where
  | outside | unrelated | pending | differentStage | wrongActor | noRecord | recorded
  deriving DecidableEq

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.context) .outside <|
  gate e.sameCase .unrelated <|
  gate (permittedStage r e) .differentStage <|
  gate (e.office r.handling) .wrongActor <|
  gate (e.action r.handling) .noRecord .recorded

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .recorded) :
    gate x bad next = .recorded ↔ x = .yes ∧ next = .recorded := by
  cases x <;> simp [gate, h]

theorem recorded_iff (r : Rule) (e : Evidence) :
    review r e = .recorded ↔ e.scope r.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage r e = .yes ∧ e.office r.handling = .yes ∧ e.action r.handling = .yes := by
  unfold review
  iterate 5 rw [gate_iff _ _ _ (by decide)]
  simp

def tests (r : Rule) : List Result :=
  let pos := match r.stage with
    | .later => Position.subsequent
    | .earlier => .prior
    | _ => .during
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, pos, fun _ => .yes, fun _ => .yes⟩
  let t := fun p => review r {e with timing := p}
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with sameCase := .no}, review r {e with sameCase := .unknown},
   review r {e with office := fun _ => .no}, review r {e with office := fun _ => .unknown},
   review r {e with action := fun _ => .no}, review r {e with action := fun _ => .unknown},
   review r {e with condition := fun _ => .no}, review r {e with condition := fun _ => .unknown},
   t .prior, t .during, t .subsequent, t .unknown]

end LocalLaw.HandlingStages
