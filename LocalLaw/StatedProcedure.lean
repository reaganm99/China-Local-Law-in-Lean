import LocalLaw.Conditional

namespace LocalLaw.StatedProcedure
open LocalLaw.Conditional (Fact)

inductive Track where
  | rules | division | process | power | standard
  deriving DecidableEq

structure Rule where
  context : String
  elective : Bool
  reference : String
  action : String
  track : Track
  alsoProcess : Bool

/-- 条文明示按规定办理时，先查明所指规则及其版本。各自职责、法定权限和程序
    分开取证。选择不行使“可以”所给的选项，与按规定完成办理分别记录。 -/
structure Record where
  applicable : Fact
  attempted : Fact
  sourceIdentified : Fact
  conforms : Track → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | unused | missing | pending | deviation | processIssue | bothIssues | met
  deriving DecidableEq

def secondary (r : Rule) (x : Record) : Fact :=
  if r.alsoProcess then x.conforms .process else .yes

def inspect : Fact → Fact → Result
  | .no, .no => .bothIssues
  | .no, _ => .deviation
  | _, .no => .processIssue
  | .yes, .yes => .met
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  match x.applicable,x.attempted,x.sourceIdentified with
  | .no, _, _ => .outside
  | .yes, .no, _ => if r.elective then .unused else .missing
  | .yes, .yes, .yes => inspect (x.conforms r.track) (secondary r x)
  | _, _, _ => .pending

def observed (r : Rule) (e : Evidence) : Prop :=
  (e r).applicable = .yes ∧ (e r).attempted = .yes ∧ (e r).sourceIdentified = .yes ∧
    (e r).conforms r.track = .yes ∧ (r.alsoProcess = true → (e r).conforms .process = .yes)

theorem inspect_iff (a b : Fact) :
    inspect a b = .met ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ observed r e := by
  cases a : (e r).applicable <;> cases b : (e r).attempted <;>
    cases c : (e r).sourceIdentified <;>
    simp [review,observed,a,b,c,inspect_iff,secondary] <;>
    split <;> simp_all

def tests (r : Rule) : List Result :=
  let f := fun a b c t u => review r (fun _ =>
    ⟨a,b,c,fun p => if p == r.track then t else u⟩)
  let g := f .yes .yes .yes
  let only := fun t => review r (fun _ =>
    ⟨.yes,.yes,.yes,fun p => if p == t then .yes else .unknown⟩)
  [g .yes .yes,g .no .yes,g .unknown .yes,g .yes .no,g .yes .unknown,g .no .no,
   f .no .yes .yes .yes .yes,f .unknown .yes .yes .yes .yes,
   f .yes .no .yes .yes .yes,f .yes .unknown .yes .yes .yes,
   f .yes .yes .no .yes .yes,f .yes .yes .unknown .yes .yes,
   only .rules,only .division,only .process,only .power,only .standard]

end LocalLaw.StatedProcedure
