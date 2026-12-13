import LocalLaw.Conditional

namespace LocalLaw.OfficeMandates
open LocalLaw.Conditional (Fact)

inductive Capacity where
  | ordinary | division | joint | specific | unified | lead | primary
  deriving DecidableEq

structure Rule where
  office : String
  capacity : Capacity
  area : Option String
  task : String

/-- 核对某一具体事项是否落入该分句分配的职责。对共同负责的条款须确认共同分工；
对牵头负责的条款仅参与不足以确认牵头。未明列地域时，不由此推定无限地域。 -/
structure Evidence where
  applicable : Fact
  office : String → Fact
  task : String → Fact
  within : String → Fact
  assigned : Capacity → Fact

def territory (r : Rule) (e : Evidence) : Fact :=
  match r.area with
  | none => .yes
  | some a => e.within a

def capacity (r : Rule) (e : Evidence) : Fact :=
  if r.capacity = .ordinary then .yes else e.assigned r.capacity

inductive Result where
  | outside | mismatch | pending | responsible
  deriving DecidableEq

def check : List Fact → Result
  | [] => .responsible
  | .no :: _ => .mismatch
  | .yes :: tail => check tail
  | .unknown :: tail => if check tail = .mismatch then .mismatch else .pending

theorem check_iff (xs : List Fact) : check xs = .responsible ↔ ∀ x ∈ xs, x = .yes := by
  induction xs with
  | nil => simp [check]
  | cons x xs ih =>
    cases x <;> simp [check, ih]
    split <;> simp

def review (r : Rule) (e : Evidence) : Result :=
  match e.applicable with
  | .no => .outside
  | .unknown => .pending
  | .yes => check [e.office r.office, e.task r.task, territory r e, capacity r e]

def withinRemit (r : Rule) (e : Evidence) : Prop :=
  e.applicable = .yes ∧ e.office r.office = .yes ∧ e.task r.task = .yes ∧
  (∀ a ∈ r.area, e.within a = .yes) ∧
  (r.capacity ≠ .ordinary → e.assigned r.capacity = .yes)

theorem responsible_iff (r : Rule) (e : Evidence) :
    review r e = .responsible ↔ withinRemit r e := by
  unfold review withinRemit
  cases e.applicable <;> simp [check_iff]
  unfold territory capacity
  cases r.area <;> cases r.capacity <;> simp

def tests (r : Rule) : List Result :=
  let yes : Evidence := ⟨.yes, fun _ => .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩
  let only := fun (k : Capacity) => review r {yes with assigned := fun x => if x = k then .yes else .no}
  [review r yes, review r {yes with applicable := .no}, review r {yes with applicable := .unknown},
   review r {yes with office := fun _ => .no}, review r {yes with task := fun _ => .no},
   review r {yes with task := fun _ => .unknown},
   review r {yes with office := fun _ => .unknown, task := fun _ => .no},
   review r {yes with within := fun _ => .no}, review r {yes with within := fun _ => .unknown},
   review r {yes with assigned := fun _ => .no}, review r {yes with assigned := fun _ => .unknown},
   only .ordinary, only .division, only .joint, only .specific, only .unified, only .lead, only .primary]

end LocalLaw.OfficeMandates
