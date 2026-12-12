import LocalLaw.Conditional

namespace LocalLaw.Deliberation
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  first : String
  second : String
  firstYears : Nat
  secondYears : Nat

/-- 两段期间分别计算。年数为依适用规则算出的已满周年数，不能将两段相加。
    分歧须满足条文明示的事由且导致搁置。重新列入须是对应议案、会议和审议事项。
    missing 值用 none 或 unknown 表示，不能当作事实不成立。 -/
structure Record where
  applicable : Fact
  shelvedForDispute : Fact
  shelvedYears : Option Nat
  voteDeferred : Fact
  sinceDeferral : Option Nat
  relistedInPeriod : Fact

abbrev Evidence := Rule → Record

def reached (n : Nat) : Option Nat → Fact
  | none => .unknown
  | some elapsed => if elapsed ≥ n then .yes else .no

def both : Fact → Fact → Fact
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def either : Fact → Fact → Fact
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

def absent : Fact → Fact
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

def review (r : Rule) (e : Evidence) : Fact :=
  let x := e r
  both x.applicable (either (both x.shelvedForDispute (reached r.firstYears x.shelvedYears))
    (both x.voteDeferred (both (reached r.secondYears x.sinceDeferral) (absent x.relistedInPeriod))))

def threshold (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.applicable = .yes ∧
    ((x.shelvedForDispute = .yes ∧ ∃ n, x.shelvedYears = some n ∧ r.firstYears ≤ n) ∨
     (x.voteDeferred = .yes ∧ (∃ n, x.sinceDeferral = some n ∧ r.secondYears ≤ n) ∧
      x.relistedInPeriod = .no))

theorem reached_iff (n : Nat) (elapsed : Option Nat) :
    reached n elapsed = .yes ↔ ∃ i, elapsed = some i ∧ n ≤ i := by
  cases elapsed <;> simp [reached]

theorem both_yes (a b : Fact) : both a b = .yes ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem either_yes (a b : Fact) : either a b = .yes ↔ a = .yes ∨ b = .yes := by
  cases a <;> cases b <;> decide

theorem absent_yes (a : Fact) : absent a = .yes ↔ a = .no := by cases a <;> decide

theorem threshold_iff (r : Rule) (e : Evidence) :
    review r e = .yes ↔ threshold r e := by
  simp only [review, threshold, both_yes, either_yes, absent_yes, reached_iff]

def tests (r : Rule) : List Fact :=
  let a := r.firstYears
  let b := r.secondYears
  let first := fun n => review r (fun _ => ⟨.yes,.yes,n,.no,none,.unknown⟩)
  let second := fun n relisted => review r (fun _ => ⟨.yes,.no,none,.yes,n,relisted⟩)
  [first (some (a-1)), first (some a), first (some (a+1)), first none,
   second (some (b-1)) .no, second (some b) .no, second (some (b+1)) .no,
   second (some b) .yes, second (some b) .unknown, second none .no,
   review r (fun _ => ⟨.yes,.yes,some (a-1),.yes,some (b-1),.no⟩),
   review r (fun _ => ⟨.yes,.unknown,none,.yes,some b,.no⟩),
   review r (fun _ => ⟨.no,.yes,some a,.yes,some b,.no⟩)]

example : both .no .unknown = .no := rfl
example : either .yes .unknown = .yes := rfl
end LocalLaw.Deliberation
