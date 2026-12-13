import LocalLaw.Conditional

namespace LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

inductive Link where
  | plain | first | link | series

structure Rule where
  passage : String
  items : List String
  relation : Link

structure Evidence where
  scope : String → Fact
  sameCase : Fact
  item : String → Fact
  coordination : String → Fact
  sequenceOK : String → Fact

inductive Result where
  | outside | unrelated | pending | empty | gap | wrongRelation | recorded
  deriving DecidableEq

def relationFact (r : Rule) (e : Evidence) : Fact :=
  match r.relation with
  | .first => e.sequenceOK r.passage
  | .link => e.coordination r.passage
  | _ => .yes

def allItems : List Fact → Fact
  | [] => .yes
  | .no :: _ => .no
  | .yes :: xs => allItems xs
  | .unknown :: xs => match allItems xs with
    | .no => .no
    | _ => .unknown

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.passage) .outside <|
  gate e.sameCase .unrelated <|
  if r.items.isEmpty then .empty
  else gate (allItems (r.items.map e.item)) .gap <|
       gate (relationFact r e) .wrongRelation .recorded

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .recorded) :
    gate x bad next = .recorded ↔ x = .yes ∧ next = .recorded := by
  cases x <;> simp [gate, h]

private theorem all_iff (xs : List String) (f : String → Fact) :
    allItems (xs.map f) = .yes ↔ ∀ x ∈ xs, f x = .yes := by
  induction xs with
  | nil => simp [allItems]
  | cons x xs ih =>
    cases hx : f x with
    | yes => simp [hx, allItems, ih]
    | no => simp [hx, allItems]
    | unknown =>
      cases ht : allItems (xs.map f) <;> simp [hx, ht, allItems]

theorem recorded_iff (r : Rule) (e : Evidence) :
    review r e = .recorded ↔ e.scope r.passage = .yes ∧ e.sameCase = .yes ∧
      r.items ≠ [] ∧ (∀ x ∈ r.items, e.item x = .yes) ∧ relationFact r e = .yes := by
  unfold review
  iterate 2 rw [gate_iff _ _ _ (by decide)]
  by_cases h : r.items = []
  · simp [h]
  · simp only [List.isEmpty_iff, h, if_false]
    iterate 2 rw [gate_iff _ _ _ (by decide)]
    simp [all_iff, h]

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩
  let miss := fun x => if x = r.items.headD "" then Fact.no else .yes
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with sameCase := .no}, review r {e with sameCase := .unknown},
   review {r with items := []} e, review r {e with item := miss},
   review r {e with item := fun _ => .unknown},
   review r {e with coordination := fun _ => .no}, review r {e with coordination := fun _ => .unknown},
   review r {e with sequenceOK := fun _ => .no}, review r {e with sequenceOK := fun _ => .unknown}]

end LocalLaw.PrincipleRecords
