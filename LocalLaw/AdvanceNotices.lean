import LocalLaw.Conditional

namespace LocalLaw.AdvanceNotices
open LocalLaw.Conditional (Fact)

inductive UnitKind where
  | days | months | business
  deriving DecidableEq

structure Rule where
  context : String
  event : String
  task : String
  unit : UnitKind
  amount : Nat
  exceptSpecial : Bool

/-- 方向和时距须依据原文事件及适用日历另核。不能将月折算为固定天数，工作日也不可换成自然日。
    atBoundary 表示恰好达到所列数值时是否满足原文“前”的要求。未确定时保留待核。 -/
structure Interval where
  beforeEvent : Fact
  unit : UnitKind
  amount : Nat
  atBoundary : Fact

structure Record where
  applies : Fact
  special : Fact
  performed : Fact
  interval : Interval

abbrev Evidence := Rule → Record

inductive Result where
  | outside | excepted | missing | pending | otherUnit | short | met
  deriving DecidableEq

def compareLead (n actual : Nat) (boundary : Fact) : Result :=
  if actual < n then .short
  else if n < actual then .met
  else match boundary with
    | .yes => .met
    | .no => .short
    | .unknown => .pending

def timing (r : Rule) (i : Interval) : Result :=
  match i.beforeEvent with
  | .unknown => .pending
  | .no => .short
  | .yes =>
    if i.unit = r.unit then compareLead r.amount i.amount i.atBoundary else .otherUnit

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  match x.applies, (if r.exceptSpecial then x.special else .no), x.performed with
  | .no, _, _ => .outside
  | .yes, .yes, _ => .excepted
  | .yes, .no, .no => .missing
  | .yes, .no, .yes => timing r x.interval
  | _, _, _ => .pending

def sufficient (r : Rule) (i : Interval) : Prop :=
  i.beforeEvent = .yes ∧ i.unit = r.unit ∧
    (r.amount < i.amount ∨ (r.amount = i.amount ∧ i.atBoundary = .yes))

theorem lead_iff (n a : Nat) (b : Fact) :
    compareLead n a b = .met ↔ n < a ∨ (n = a ∧ b = .yes) := by
  by_cases lt : a < n
  · have g : ¬ n < a := by omega
    have eq : n ≠ a := by omega
    simp [compareLead, lt, g, eq]
  by_cases gt : n < a
  · simp [compareLead, lt, gt]
  have h : a = n := by omega
  subst a
  cases b <;> simp [compareLead]

theorem timing_iff (r : Rule) (i : Interval) :
    timing r i = .met ↔ sufficient r i := by
  cases h : i.beforeEvent <;> by_cases u : i.unit = r.unit <;>
    simp [timing, sufficient, h, u, lead_iff]

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.applies = .yes ∧ (r.exceptSpecial = true → x.special = .no) ∧
    x.performed = .yes ∧ sufficient r x.interval

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ fulfilled r e := by
  cases h : r.exceptSpecial <;> cases a : (e r).applies <;>
    cases s : (e r).special <;> cases p : (e r).performed <;>
    simp [review, fulfilled, h, a, s, p, timing_iff]

def other : UnitKind → UnitKind
  | .days => .business
  | _ => .days

def tests (r : Rule) : List Result :=
  let f := fun a s p b u n t => review r (fun _ => ⟨a, s, p, ⟨b, u, n, t⟩⟩)
  let n := r.amount
  let g := f .yes .no .yes .yes r.unit
  [g (n - 1) .yes, g n .no, g n .unknown, g n .yes, g (n + 1) .unknown,
   f .yes .yes .yes .yes r.unit n .yes, f .yes .unknown .yes .yes r.unit n .yes,
   f .yes .no .no .yes r.unit n .yes, f .yes .no .yes .no r.unit n .yes,
   f .yes .no .yes .unknown r.unit n .yes, f .yes .no .yes .yes (other r.unit) n .yes,
   f .no .no .yes .yes r.unit n .yes, f .unknown .no .yes .yes r.unit n .yes]
end LocalLaw.AdvanceNotices
