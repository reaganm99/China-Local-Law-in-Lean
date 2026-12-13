import LocalLaw.Conditional

namespace LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

inductive Kind where
  | authorization | circumstance | standard

structure Rule where
  context : String
  kind : Kind
  basis : String
  action : String

/-- 个案与适用条件、所据内容和行为记录分别核实。
    授权事项查权限，情况类核对实际事实，援引的规则先查所据版本及适用性。 -/
structure Evidence where
  scope : String → Fact
  sameCase : Fact
  withinRemit : String → String → Fact
  facts : String → Fact
  applicableSource : String → Fact
  record : String → Fact
  follows : String → String → Fact

inductive Result where
  | outside | unrelated | pending | beyondRemit | differentFacts | sourceDoesNotApply
  | notRecorded | wrongBasis | recorded
  deriving DecidableEq

def basisFact (r : Rule) (e : Evidence) : Fact :=
  match r.kind with
  | .authorization => e.withinRemit r.basis r.action
  | .circumstance => e.facts r.basis
  | .standard => e.applicableSource r.basis

def negative : Kind → Result
  | .authorization => .beyondRemit
  | .circumstance => .differentFacts
  | .standard => .sourceDoesNotApply

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.context) .outside <|
  gate e.sameCase .unrelated <|
  gate (basisFact r e) (negative r.kind) <|
  gate (e.record r.action) .notRecorded <|
  gate (e.follows r.basis r.action) .wrongBasis .recorded

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .recorded) :
    gate x bad next = .recorded ↔ x = .yes ∧ next = .recorded := by
  cases x <;> simp [gate, h]

theorem recorded_iff (r : Rule) (e : Evidence) :
    review r e = .recorded ↔ e.scope r.context = .yes ∧ e.sameCase = .yes ∧
      basisFact r e = .yes ∧ e.record r.action = .yes ∧ e.follows r.basis r.action = .yes := by
  have h : negative r.kind ≠ .recorded := by cases r.kind <;> decide
  unfold review
  iterate 2 rw [gate_iff _ _ _ (by decide)]
  rw [gate_iff _ _ _ h]
  iterate 2 rw [gate_iff _ _ _ (by decide)]
  simp

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ => .yes,
    fun _ => .yes, fun _ => .yes, fun _ _ => .yes⟩
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with sameCase := .no}, review r {e with sameCase := .unknown},
   review r {e with withinRemit := fun _ _ => .no}, review r {e with withinRemit := fun _ _ => .unknown},
   review r {e with facts := fun _ => .no}, review r {e with facts := fun _ => .unknown},
   review r {e with applicableSource := fun _ => .no},
   review r {e with applicableSource := fun _ => .unknown},
   review r {e with record := fun _ => .no}, review r {e with record := fun _ => .unknown},
   review r {e with follows := fun _ _ => .no}, review r {e with follows := fun _ _ => .unknown}]

end LocalLaw.BasisActions
