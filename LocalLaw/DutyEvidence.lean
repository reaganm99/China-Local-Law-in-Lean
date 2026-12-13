import LocalLaw.Conditional

namespace LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

inductive Frame where
  | subject | event | condition

structure Rule where
  lead : String
  frame : Frame
  requirement : String

/-- 每份记录须先按个案和原文完整要求归类。反向记录指有材料表明要求未满足。 -/
structure Record where
  caseId : Nat
  wording : String
  supports : Bool

structure Evidence where
  caseId : Nat
  scope : String → Fact
  subject : String → Fact
  occasion : String → Fact
  condition : String → Fact
  excepted : Fact
  records : List Record

def frameMatches (r : Rule) (e : Evidence) : Fact :=
  match r.frame with
  | .subject => .yes
  | .event => e.occasion r.lead
  | .condition => e.condition r.lead

def found (r : Rule) (e : Evidence) (positive : Bool) : Bool :=
  e.records.any (fun x => x.caseId == e.caseId && x.wording == r.requirement &&
    x.supports == positive)

inductive Result where
  | outside | unrelated | frameAbsent | exception | pending
  | noRecord | supports | rebuts | conflict
  deriving DecidableEq

def assess (pos neg : Bool) : Result :=
  match pos, neg with
  | true, true => .conflict
  | true, false => .supports
  | false, true => .rebuts
  | false, false => .noRecord

def gate (f : Fact) (reject next : Result) : Result :=
  match f with
  | .yes => next
  | .no => reject
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.lead) .outside <|
  gate (e.subject r.lead) .unrelated <|
  gate (frameMatches r e) .frameAbsent <|
  match e.excepted with
  | .yes => .exception
  | .unknown => .pending
  | .no => assess (found r e true) (found r e false)

private theorem gate_iff (f : Fact) (reject next : Result) (h : reject ≠ .supports) :
    gate f reject next = .supports ↔ f = .yes ∧ next = .supports := by
  cases f <;> simp [gate, h]

theorem support_iff (r : Rule) (e : Evidence) :
    review r e = .supports ↔ e.scope r.lead = .yes ∧ e.subject r.lead = .yes ∧
      frameMatches r e = .yes ∧ e.excepted = .no ∧
      found r e true = true ∧ found r e false = false := by
  unfold review
  iterate 3 rw [gate_iff _ _ _ (by decide)]
  cases e.excepted <;> cases found r e true <;> cases found r e false <;> simp [assess]

def tests (r : Rule) : List Result :=
  let pos : Record := ⟨1, r.requirement, true⟩
  let neg := {pos with supports := false}
  let e : Evidence := ⟨1, fun _ => .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes, .no, [pos]⟩
  let t := fun xs => review r {e with records := xs}
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with subject := fun _ => .no}, review r {e with subject := fun _ => .unknown},
   review r {e with excepted := .yes}, review r {e with excepted := .unknown},
   t [], t [neg], t [neg,pos], t [pos,neg], t [{neg with caseId := 2},pos],
   t [{pos with wording := ""}], t [pos,pos],
   review r {e with occasion := fun _ => .no}, review r {e with occasion := fun _ => .unknown},
   review r {e with condition := fun _ => .no}, review r {e with condition := fun _ => .unknown}]

end LocalLaw.DutyEvidence
