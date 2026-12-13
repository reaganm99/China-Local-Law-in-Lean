import LocalLaw.Conditional

namespace LocalLaw.EventWindows
open LocalLaw.Conditional (Fact)

inductive Mode where
  | before | within | after
  deriving DecidableEq

structure Rule where
  anchor : String
  action : String
  mode : Mode

/-- 由外部把条文所说的事件或期间映射到同一时间轴上，首尾为已确认属于该阶段的点。
    点事件用两个相同端点。若没有确认先后或边界，须把时间资料标为未知。 -/
structure Evidence where
  sameCase : Bool
  context : String → Fact
  occurrence : String → Fact
  timeline : Fact
  first : Nat
  last : Nat
  atPoint : Nat

def inPhase (m : Mode) (e : Evidence) : Bool :=
  match m with
  | .before => decide (e.atPoint < e.first)
  | .within => decide (e.first ≤ e.atPoint ∧ e.atPoint ≤ e.last)
  | .after => decide (e.last < e.atPoint)

def recordedInPhase (r : Rule) (e : Evidence) : Bool :=
  e.sameCase && e.context r.anchor == .yes && e.occurrence r.action == .yes &&
    e.timeline == .yes && decide (e.first ≤ e.last) && inPhase r.mode e

theorem timing_iff (r : Rule) (e : Evidence) :
    recordedInPhase r e = true ↔ e.sameCase = true ∧ e.context r.anchor = .yes ∧
    e.occurrence r.action = .yes ∧ e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase r.mode e = true := by
  simp [recordedInPhase,and_assoc]

theorem inconsistent (r : Rule) (e : Evidence) (h : e.last < e.first) :
    recordedInPhase r e = false := by
  simp [recordedInPhase,Nat.not_le.mpr h]

def tests (r : Rule) : List Bool :=
  let point := match r.mode with | .before => 3 | .within => 5 | .after => 7
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,.yes,4,6,point⟩
  [recordedInPhase r e, recordedInPhase r {e with sameCase := false},
   recordedInPhase r {e with context := fun _ => .no}, recordedInPhase r {e with occurrence := fun _ => .unknown},
   recordedInPhase r {e with timeline := .unknown}, recordedInPhase r {e with first := 9},
   recordedInPhase r {e with atPoint := 3}, recordedInPhase r {e with atPoint := 4},
   recordedInPhase r {e with atPoint := 5}, recordedInPhase r {e with atPoint := 6},
   recordedInPhase r {e with atPoint := 7}]

end LocalLaw.EventWindows
