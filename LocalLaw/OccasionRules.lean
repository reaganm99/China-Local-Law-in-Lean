import LocalLaw.Conditional

namespace LocalLaw.OccasionRules
open LocalLaw.Conditional (Fact)

inductive Link where
  | condition | before | during | after
  deriving DecidableEq

inductive Mode where
  | duty | option | ban

structure Rule where
  trigger : String
  link : Link
  mode : Mode
  action : String

/-- 同一案中的参照事件和行为由外部核实。时序依条文语义判断，不假设固定日数。
例如“办理时”可指整个办理环节。条件句没有另列时序时，不增加时间限制。 -/
structure Evidence where
  scope : Fact
  triggered : String → Fact
  occurred : String → Fact
  timing : Option Link

inductive Result where
  | outside | pending | notTriggered | missing | unused | clear | wrongOccasion
  | fulfilled | exercised | prohibited
  deriving DecidableEq

def absent : Mode → Result
  | .duty => .missing
  | .option => .unused
  | .ban => .clear

def present : Mode → Result
  | .duty => .fulfilled
  | .option => .exercised
  | .ban => .prohibited

def fits (link : Link) (obs : Option Link) : Fact :=
  if link = .condition then .yes
  else match obs with
  | none | some .condition => .unknown
  | some x => if x = link then .yes else .no

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.triggered r.trigger with
    | .no => .notTriggered
    | .unknown => .pending
    | .yes =>
      match e.occurred r.action with
      | .no => absent r.mode
      | .unknown => .pending
      | .yes =>
        match fits r.link e.timing with
        | .unknown => .pending
        | .no => .wrongOccasion
        | .yes => present r.mode

def matched (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.triggered r.trigger = .yes ∧ e.occurred r.action = .yes ∧
  (r.link = .condition ∨ e.timing = some r.link)

theorem present_iff (r : Rule) (e : Evidence) :
    review r e = present r.mode ↔ matched r e := by
  have h : fits r.link e.timing = .yes ↔ (r.link = .condition ∨ e.timing = some r.link) := by
    cases r.link <;> cases e.timing with
    | none => decide
    | some t => cases t <;> decide
  unfold matched review
  rw [← h]
  cases r.mode <;> cases e.scope <;> simp [present]
  all_goals cases e.triggered r.trigger <;> simp
  all_goals cases e.occurred r.action <;> simp [absent]
  all_goals cases fits r.link e.timing <;> simp

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .yes, fun _ => .yes, some r.link⟩
  let test := fun (x : Link) => review r {good with timing := some x}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with triggered := fun _ => .no}, review r {good with triggered := fun _ => .unknown},
   review r {good with occurred := fun _ => .no}, review r {good with occurred := fun _ => .unknown},
   review r {good with timing := none}, test .condition, test .before, test .during, test .after]

end LocalLaw.OccasionRules
