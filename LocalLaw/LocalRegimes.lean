import LocalLaw.Conditional

namespace LocalLaw.LocalRegimes
open LocalLaw.Conditional (Fact)

inductive Step where
  | establish | strengthen | improve | operate | implement | promote
  deriving DecidableEq

inductive Mode where
  | duty | option | stated

structure Rule where
  context : String
  mode : Mode
  qualifier : String
  first : Step
  second : Option Step
  item : String

/-- 对同一制度整体取证，包括适用地域、主体、限定语和其他前提。
不得用已经建立的记录替代已健全、完善或实际实行的记录。 -/
structure Evidence where
  scope : Fact
  record : Step → Fact

inductive Result where
  | outside | pending | matched | missing | unused | notMatched
  deriving DecidableEq

def both : Fact → Fact → Fact
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def extra (r : Rule) (e : Evidence) : Fact :=
  match r.second with
  | none => .yes
  | some s => e.record s

def absent : Mode → Result
  | .stated => .notMatched
  | .duty => .missing
  | .option => .unused

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match both (e.record r.first) (extra r e) with
    | .yes => .matched
    | .unknown => .pending
    | .no => absent r.mode

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.record r.first = .yes ∧ extra r e = .yes

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  unfold review confirmed
  cases e.scope <;> simp
  cases e.record r.first <;> cases extra r e <;> cases r.mode <;> simp [both, absent]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .yes⟩
  let vary := fun a b => review r {good with record := fun s => if s = r.first then a else b}
  let test := fun (t : Step) => review r {good with record := fun s => if s = t then .no else .yes}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   vary .no .yes, vary .unknown .yes, vary .yes .no, vary .yes .unknown, vary .unknown .no,
   test .establish, test .strengthen, test .improve, test .operate, test .implement, test .promote]

end LocalLaw.LocalRegimes
