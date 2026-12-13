import LocalLaw.Conditional

namespace LocalLaw.QualifiedEvents
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | option | ban
  deriving DecidableEq

structure Rule where
  context : String
  mode : Mode
  qualifier : Option String
  verb : String
  complement : String

/-- 只考察同一具体事项的一次行为。scope 包括前文、例外、指代和履行时点。
actor 核对行为主体，act 核对动作，content 核对原文整个后续短语。
qualified 按原词取证。“非法”等定性须由外部独立核实。 -/
structure Evidence where
  scope : Fact
  actor : Fact
  act : Fact
  content : Fact
  qualified : String → Fact

inductive Result where
  | outside | pending | fulfilled | missing | exercised | unused | prohibited | notTriggered
  deriving DecidableEq

def condition (r : Rule) (e : Evidence) : Fact :=
  match r.qualifier with
  | none => .yes
  | some q => e.qualified q

def joint : Fact → Fact → Fact
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def event (r : Rule) (e : Evidence) : Fact :=
  joint (joint e.actor e.act) (joint e.content (condition r e))

def status : Mode → Fact → Result
  | _, .unknown => .pending
  | .duty, .yes => .fulfilled
  | .duty, .no => .missing
  | .option, .yes => .exercised
  | .option, .no => .unused
  | .ban, .yes => .prohibited
  | .ban, .no => .notTriggered

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .unknown => .pending
  | .no => .outside
  | .yes => status r.mode (event r e)

def occurred (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.actor = .yes ∧ e.act = .yes ∧
    e.content = .yes ∧ condition r e = .yes

theorem event_iff (r : Rule) (e : Evidence) :
    review r e = .fulfilled ∨ review r e = .exercised ∨ review r e = .prohibited ↔
      occurred r e := by
  have j (a b : Fact) : joint a b = .yes ↔ a = .yes ∧ b = .yes := by
    cases a <;> cases b <;> simp [joint]
  have s (m : Mode) (f : Fact) :
      status m f = .fulfilled ∨ status m f = .exercised ∨ status m f = .prohibited ↔
        f = .yes := by
    cases m <;> cases f <;> simp [status]
  unfold review occurred
  cases e.scope <;> simp [s, event, j, and_assoc]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, .yes, .yes, .yes, fun _ => .yes⟩
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with actor := .no}, review r {good with actor := .unknown},
   review r {good with act := .no}, review r {good with act := .unknown},
   review r {good with content := .no}, review r {good with content := .unknown},
   review r {good with qualified := fun _ => .no}, review r {good with qualified := fun _ => .unknown},
   review r {good with act := .unknown, content := .no},
   review r {good with actor := .no, qualified := fun _ => .unknown}]

end LocalLaw.QualifiedEvents
