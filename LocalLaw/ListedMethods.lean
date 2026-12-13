import LocalLaw.Conditional

namespace LocalLaw.ListedMethods
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  methods : List String
  kind : String
  matter : String

/-- 一条办理记录中是否有原文明列的示例与事项相符。每个短语作为整体核对。
没有命中明列示例时仍须审查“等”涵盖的其他手段，不推断其不合规。 -/
structure Evidence where
  scope : Fact
  onMatter : String → Fact
  sameRecord : Fact
  used : String → Fact

inductive Result where
  | outside | pending | otherMatter | separate | listed | otherNeedsReview
  deriving DecidableEq

def combine : Fact → Fact → Fact
  | .yes, _ | _, .yes => .yes
  | .unknown, _ | _, .unknown => .unknown
  | .no, .no => .no

def scan (f : String → Fact) (xs : List String) : Fact :=
  xs.foldr (fun x acc => combine (f x) acc) .no

theorem scan_iff (f : String → Fact) (xs : List String) :
    scan f xs = .yes ↔ ∃ x ∈ xs, f x = .yes := by
  induction xs with
  | nil => simp [scan]
  | cons x xs ih =>
    change combine (f x) (scan f xs) = .yes ↔ _
    simp only [List.mem_cons, or_and_right, exists_or, exists_eq_left, ← ih]
    cases f x <;> cases scan f xs <;> simp [combine]

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.onMatter r.matter with
    | .no => .otherMatter
    | .unknown => .pending
    | .yes =>
      match e.sameRecord with
      | .no => .separate
      | .unknown => .pending
      | .yes =>
        match scan e.used r.methods with
        | .yes => .listed
        | .no => .otherNeedsReview
        | .unknown => .pending

def matched (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.onMatter r.matter = .yes ∧ e.sameRecord = .yes ∧
  ∃ m ∈ r.methods, e.used m = .yes

theorem listed_iff (r : Rule) (e : Evidence) :
    review r e = .listed ↔ matched r e := by
  unfold matched review
  rw [← scan_iff]
  cases e.scope <;> simp
  cases e.onMatter r.matter <;> simp
  cases e.sameRecord <;> simp
  cases scan e.used r.methods <;> simp

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun _ => .yes, .yes, fun _ => .yes⟩
  let only := fun (x : String) => review r {good with used := fun y => if x = y then .yes else .unknown}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with onMatter := fun _ => .no}, review r {good with onMatter := fun _ => .unknown},
   review r {good with sameRecord := .no}, review r {good with sameRecord := .unknown},
   review r {good with used := fun _ => .no}, review r {good with used := fun _ => .unknown},
   only "", only (r.methods.headD ""), only (r.methods.getLast?.getD "")]

end LocalLaw.ListedMethods
