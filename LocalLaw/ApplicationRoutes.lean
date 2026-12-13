import LocalLaw.Conditional

namespace LocalLaw.ApplicationRoutes
open LocalLaw.Conditional (Fact)

inductive Route where
  | direct | exclude | byReference | optional
  deriving DecidableEq

structure Rule where
  place : Option String
  matter : String
  route : Route
  text : String
  restricted : Bool

/-- 分别核实地域、主体及事项、明列的例外和参照范围。
未单独拆出的地域及主体并入事项核对。其他条款的前提与例外须另行核准。 -/
structure Evidence where
  context : Fact
  inside : String → Fact
  matchesMatter : String → Fact
  withinPart : String → Fact
  chosen : Fact

inductive Result where
  | outside | pending | notMatched | apply | excluded | refer | unused
  deriving DecidableEq

def inArea (r : Rule) (e : Evidence) : Fact :=
  match r.place with
  | none => .yes
  | some a => e.inside a

def relevant (r : Rule) (e : Evidence) : Fact :=
  if r.restricted then e.withinPart r.text else .yes

def conclude : Route → Fact → Result
  | .direct, _ => .apply
  | .exclude, _ => .excluded
  | .byReference, _ => .refer
  | .optional, .yes => .refer
  | .optional, .no => .unused
  | .optional, .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.context with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match inArea r e, e.matchesMatter r.matter, relevant r e with
    | .no, _, _ | _, .no, _ | _, _, .no => .notMatched
    | .yes, .yes, .yes => conclude r.route e.chosen
    | _, _, _ => .pending

def expected (r : Rule) : Result := conclude r.route .yes

def applies (r : Rule) (e : Evidence) : Prop :=
  e.context = .yes ∧ inArea r e = .yes ∧ e.matchesMatter r.matter = .yes ∧
  relevant r e = .yes ∧ (r.route = .optional → e.chosen = .yes)

theorem conclusion_iff (r : Rule) (e : Evidence) :
    review r e = expected r ↔ applies r e := by
  have out : Result.outside ≠ expected r := by unfold expected; cases r.route <;> decide
  have un : Result.pending ≠ expected r := by unfold expected; cases r.route <;> decide
  have miss : Result.notMatched ≠ expected r := by unfold expected; cases r.route <;> decide
  have h : conclude r.route e.chosen = expected r ↔ (r.route = .optional → e.chosen = .yes) := by
    unfold expected
    cases r.route <;> cases e.chosen <;> simp [conclude]
  unfold review applies
  cases e.context <;> simp [out, un]
  cases inArea r e <;> cases e.matchesMatter r.matter <;> cases relevant r e <;> simp [miss, un, h]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .yes, fun _ => .yes, fun _ => .yes, .yes⟩
  [review r good, review r {good with context := .no}, review r {good with context := .unknown},
   review r {good with matchesMatter := fun _ => .no}, review r {good with matchesMatter := fun _ => .unknown},
   review r {good with inside := fun _ => .no}, review r {good with inside := fun _ => .unknown},
   review r {good with withinPart := fun _ => .no}, review r {good with withinPart := fun _ => .unknown},
   review r {good with chosen := .no}, review r {good with chosen := .unknown}]

end LocalLaw.ApplicationRoutes
