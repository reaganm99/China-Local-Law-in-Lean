import LocalLaw.Conditional

namespace LocalLaw.TermCases
open LocalLaw.Conditional (Fact)

structure Rule where
  term : String
  restriction : String
  category : String
  enumeration : Option String

/-- 词义、属类和限定须针对同一对象。单列“包括”时，只有额外确认该对象
属于明列范围，才报告命中列举。未命中列举不直接得出排除结论。 -/
structure Evidence where
  termInContext : String → Fact
  sameObject : Fact
  category : String → Fact
  restriction : String → Fact
  listed : String → Fact

inductive Result where
  | outside | pending | separateObjects | otherCategory | missingCondition
  | coreMatched | explicitlyListed | reviewList
  deriving DecidableEq

def additional (r : Rule) (e : Evidence) : Result :=
  match r.enumeration with
  | none => .coreMatched
  | some s =>
    match e.listed s with
    | .yes => .explicitlyListed
    | .no | .unknown => .reviewList

def review (r : Rule) (e : Evidence) : Result :=
  match e.termInContext r.term with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.sameObject with
    | .no => .separateObjects
    | .unknown => .pending
    | .yes =>
      match e.category r.category, e.restriction r.restriction with
      | .no, _ => .otherCategory
      | _, .no => .missingCondition
      | .yes, .yes => additional r e
      | _, _ => .pending

def positive : Result → Prop
  | .coreMatched | .explicitlyListed => True
  | _ => False

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.termInContext r.term = .yes ∧ e.sameObject = .yes ∧
  e.category r.category = .yes ∧ e.restriction r.restriction = .yes ∧
  ∀ a ∈ r.enumeration, e.listed a = .yes

theorem positive_iff (r : Rule) (e : Evidence) :
    positive (review r e) ↔ confirmed r e := by
  have h : positive (additional r e) ↔ ∀ a ∈ r.enumeration, e.listed a = .yes := by
    unfold additional
    cases r.enumeration with
    | none => simp [positive]
    | some a => simp; cases e.listed a <;> simp [positive]
  unfold review confirmed
  cases e.termInContext r.term <;> simp
  all_goals try solve | simp [positive]
  cases e.sameObject <;> simp
  all_goals try solve | simp [positive]
  cases e.category r.category <;> cases e.restriction r.restriction <;> simp [h]
  all_goals simp [positive]

def tests (r : Rule) : List Result :=
  let ok : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩
  [review r ok, review r {ok with termInContext := fun _ => .no},
   review r {ok with termInContext := fun _ => .unknown}, review r {ok with sameObject := .no},
   review r {ok with sameObject := .unknown}, review r {ok with category := fun _ => .no},
   review r {ok with category := fun _ => .unknown}, review r {ok with restriction := fun _ => .no},
   review r {ok with restriction := fun _ => .unknown}, review r {ok with listed := fun _ => .no},
   review r {ok with listed := fun _ => .unknown},
   review r {ok with category := fun _ => .unknown, restriction := fun _ => .no}]

end LocalLaw.TermCases
