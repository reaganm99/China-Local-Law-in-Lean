import LocalLaw.Conditional

namespace LocalLaw.JointTasks
open LocalLaw.Conditional (Fact)

/-- 按原文顺序保留至少两项任务。 -/
structure Rule where
  actor : String
  first : String
  second : String
  remaining : List String

def items (r : Rule) : List String :=
  r.first :: r.second :: r.remaining

/-- 对本次核对的主体先确认适用范围与义务是否到期，再按各项完整文字给出证据。
    项号从一开始。未核实的项必须填 unknown。 -/
structure Record where
  applies : String → Fact
  evidence : String → Nat → String → Fact

inductive Result where
  | outside | pending | missing | complete
  deriving DecidableEq

def observation (r : Rule) (x : Record) (task : String × Nat) : Fact :=
  x.evidence r.actor task.2 task.1

def review (r : Rule) (x : Record) : Result :=
  match x.applies r.actor with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    let findings := ((items r).zipIdx 1).map (observation r x)
    if .no ∈ findings then .missing
    else if .unknown ∈ findings then .pending
    else .complete

def gap (r : Rule) (x : Record) : Prop :=
  x.applies r.actor = .yes ∧
    ∃ task ∈ (items r).zipIdx 1, observation r x task = .no

theorem missing_iff (r : Rule) (x : Record) :
    review r x = .missing ↔ gap r x := by
  cases a : x.applies r.actor <;> simp [review, gap, a, List.mem_map]
  split <;> simp_all

def scenario (r : Rule) (scope : Fact) (f : Nat → Fact) : Result :=
  review r ⟨fun _ => scope, fun _ i _ => f i⟩

def tests (r : Rule) : List Result :=
  [scenario r .yes (fun _ => .yes),
   scenario r .yes (fun i => if i = 1 then .no else .yes),
   scenario r .yes (fun i => if i = (items r).length then .no else .yes),
   scenario r .yes (fun i => if i = 2 then .unknown else .yes),
   scenario r .yes (fun i => if i = 1 then .unknown else .no),
   scenario r .no (fun _ => .no),
   scenario r .unknown (fun _ => .no)]

end LocalLaw.JointTasks
