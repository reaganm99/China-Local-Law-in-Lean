import LocalLaw.Conditional
namespace LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

inductive Kind where
  | fund | committee | panel

structure Rule where
  actor : String
  subject : String
  kind : Kind
  legality : Bool

/-- 各项材料由外部核验。依法设立且明列“依法”时另核依据。
    拟议或获准本身不能代替相应设立记录。 -/
structure Evidence where
  scope : Fact
  authority : String → Fact
  lawful : Fact
  sameTarget : String → Fact
  fundCreated : Fact
  committeeCreated : Fact
  panelCreated : Fact

def recorded (r : Rule) (e : Evidence) : Fact :=
  match r.kind with
  | .fund => e.fundCreated
  | .committee => e.committeeCreated
  | .panel => e.panelCreated

def hasRecord (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.authority r.actor = .yes ∧ e.sameTarget r.subject = .yes ∧
  (r.legality = false ∨ e.lawful = .yes) ∧ recorded r e = .yes

instance (r : Rule) (e : Evidence) : Decidable (hasRecord r e) := by
  unfold hasRecord
  infer_instance

def tests (r : Rule) : List Bool :=
  let e : Evidence := ⟨.yes, fun _ => .yes, .yes, fun _ => .yes, .yes, .yes, .yes⟩
  let run := fun (x : Evidence) => decide (hasRecord r x)
  [run e, run {e with scope := .no}, run {e with authority := fun _ => .no},
   run {e with sameTarget := fun _ => .no}, run {e with lawful := .unknown},
   run {e with fundCreated := .no}, run {e with committeeCreated := .no},
   run {e with panelCreated := .no},
   run {e with fundCreated := .unknown, committeeCreated := .unknown, panelCreated := .unknown}]

end LocalLaw.CreationRecords
