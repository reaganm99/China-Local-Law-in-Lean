import LocalLaw.Conditional

namespace LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

inductive Minimum where
  | count (minimum : Nat)
  | ratio (numerator denominator : Nat)

structure Rule where
  passage : String
  minimum : Minimum
  writtenInPhrase : Bool

/-- 总人数与签署者均以原文指定的同一群体为限。外部核实名册、签署者资格及去重。 -/
structure Evidence where
  scope : String → Fact
  sameProposal : Fact
  rosterChecked : Fact
  written : Fact
  total : Nat
  uniqueSigners : Nat

def meets (rule : Minimum) (total count : Nat) : Bool :=
  match rule with
  | .count n => decide (n ≤ count)
  | .ratio a b => decide (a * total ≤ b * count)

inductive Result where
  | outside | unrelated | pending | invalidRoster | wrongForm | below | met
  deriving DecidableEq

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def form (r : Rule) (e : Evidence) : Fact :=
  if r.writtenInPhrase then e.written else .yes

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.passage) .outside <|
  gate e.sameProposal .unrelated <|
  gate e.rosterChecked .invalidRoster <|
  gate (form r e) .wrongForm <|
  if e.total = 0 ∨ e.total < e.uniqueSigners then .invalidRoster
  else if meets r.minimum e.total e.uniqueSigners then .met else .below

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .met) :
    gate x bad next = .met ↔ x = .yes ∧ next = .met := by
  cases x <;> simp [gate, h]

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ e.scope r.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form r e = .yes ∧ e.total ≠ 0 ∧ e.uniqueSigners ≤ e.total ∧
        meets r.minimum e.total e.uniqueSigners = true := by
  unfold review
  iterate 4 rw [gate_iff _ _ _ (by decide)]
  by_cases h : e.total = 0
  · simp [h]
  · by_cases hs : e.total < e.uniqueSigners
    · simp [hs, Nat.not_le.mpr hs]
    · simp [h, hs, Nat.le_of_not_lt hs]

def tests (r : Rule) (total minimum : Nat) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, .yes, .yes, total, minimum⟩
  let t := fun n k => review r {e with total := n, uniqueSigners := k}
  [review r e, t total (minimum - 1), t total (minimum + 1), t total (total + 1), t 0 0,
   t (total + 1) minimum, t (total + 1) (minimum + 1),
   review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with sameProposal := .no}, review r {e with sameProposal := .unknown},
   review r {e with rosterChecked := .no}, review r {e with rosterChecked := .unknown},
   review r {e with written := .no}, review r {e with written := .unknown}]

end LocalLaw.JointSignatures
