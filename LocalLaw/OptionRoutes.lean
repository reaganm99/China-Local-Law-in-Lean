import LocalLaw.Conditional

namespace LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

inductive Mode where
  | ordinary | deferVote | delegate | joint

structure Rule where
  context : String
  action : String
  mode : Mode

/-- scope 包括场合、主体、前置同意和法定例外。选择与实际执行分别举证。
暂缓表决核对是否确实暂缓该事项，委托和会同核对相应关系。 -/
structure Evidence where
  scope : String → Fact
  linked : Fact
  selected : Fact
  postponed : String → Fact
  entrusted : String → Fact
  joined : String → Fact
  actionRecord : String → Fact

inductive Result where
  | outside | pending | unrelated | unused | wrongRoute | chosenNoRecord
  | recorded | voteDeferred | delegated | jointRecord
  deriving DecidableEq

def route (r : Rule) (e : Evidence) : Fact :=
  match r.mode with
  | .ordinary => .yes
  | .deferVote => e.postponed r.action
  | .delegate => e.entrusted r.action
  | .joint => e.joined r.action

def success : Mode → Result
  | .ordinary => .recorded
  | .deferVote => .voteDeferred
  | .delegate => .delegated
  | .joint => .jointRecord

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .no => bad
  | .unknown => .pending
  | .yes => next

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.context) .outside <|
  gate e.linked .unrelated <|
  gate e.selected .unused <|
  gate (route r e) .wrongRoute <|
  gate (e.actionRecord r.action) .chosenNoRecord (success r.mode)

private theorem gate_iff (m : Mode) (x : Fact) (bad next : Result) (h : bad ≠ success m) :
    gate x bad next = success m ↔ x = .yes ∧ next = success m := by
  have hp : Result.pending ≠ success m := by cases m <;> decide
  cases x <;> simp [gate, h, hp]

theorem success_iff (r : Rule) (e : Evidence) :
    review r e = success r.mode ↔ e.scope r.context = .yes ∧ e.linked = .yes ∧
    e.selected = .yes ∧ route r e = .yes ∧ e.actionRecord r.action = .yes := by
  unfold review
  iterate 5 rw [gate_iff _ _ _ _ (by cases r.mode <;> decide)]
  simp

theorem unused_iff (r : Rule) (e : Evidence) :
    review r e = .unused ↔ e.scope r.context = .yes ∧ e.linked = .yes ∧ e.selected = .no := by
  unfold review
  cases e.scope r.context <;> simp [gate]
  cases e.linked <;> simp
  cases e.selected <;> simp
  cases route r e <;> simp
  cases e.actionRecord r.action <;> cases r.mode <;> decide

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, .yes, fun _ => .yes, fun _ => .yes,
    fun _ => .yes, fun _ => .yes⟩
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with linked := .no}, review r {e with linked := .unknown},
   review r {e with selected := .no, actionRecord := fun _ => .unknown},
   review r {e with selected := .unknown}, review r {e with actionRecord := fun _ => .no},
   review r {e with actionRecord := fun _ => .unknown},
   review r {e with postponed := fun _ => .no}, review r {e with entrusted := fun _ => .no},
   review r {e with joined := fun _ => .no},
   review r {e with postponed := fun _ => .unknown, entrusted := fun _ => .unknown, joined := fun _ => .unknown}]

end LocalLaw.OptionRoutes
