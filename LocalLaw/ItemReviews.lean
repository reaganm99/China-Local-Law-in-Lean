import LocalLaw.Conditional

namespace LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/-- 引导语和序号共同限定核对的对象。一个编号对应完整的一项，不能再从中任挑片段。 -/
inductive Mode where
  | legislation | agenda | task
  | duty | role | trigger | ban | right | option | support | includeItem | standard
  deriving DecidableEq

structure Rule where
  heading : String
  mode : Mode
  items : List String

/-- scope 针对该引导语、主体、前提及例外。linked 核实各证据均属于同一事项。
applies 是该分项自身的附加条件。established 按原项的完整文字及并列关系逐项提供事实。
二者同时按序号和原文取值，不能拿另一项的记录来替代。 -/
structure Evidence where
  scope : String → Fact
  linked : Fact
  applies : Nat → String → Fact
  established : Nat → String → Fact

inductive Result where
  | badIndex | outside | unrelated | pending | inapplicable | notMatched
  | legislativeMatter | agendaMatter | taskMatch
  | dutyMatch | roleMatch | reasonMatch | banMatch | rightMatch
  | optionMatch | supportMatch | included | standardMatch
  deriving DecidableEq

def positive : Mode → Result
  | .legislation => .legislativeMatter
  | .agenda => .agendaMatter
  | .task => .taskMatch
  | .duty => .dutyMatch
  | .role => .roleMatch
  | .trigger => .reasonMatch
  | .ban => .banMatch
  | .right => .rightMatch
  | .option => .optionMatch
  | .support => .supportMatch
  | .includeItem => .included
  | .standard => .standardMatch

def itemAt (r : Rule) : Nat → Option String
  | 0 => none
  | n+1 => r.items[n]?

def review (r : Rule) (i : Nat) (e : Evidence) : Result :=
  match itemAt r i with
  | none => .badIndex
  | some x =>
    match e.scope r.heading with
    | .unknown => .pending
    | .no => .outside
    | .yes =>
      match e.linked with
      | .unknown => .pending
      | .no => .unrelated
      | .yes =>
        match e.applies i x with
        | .unknown => .pending
        | .no => .inapplicable
        | .yes =>
          match e.established i x with
          | .unknown => .pending
          | .no => .notMatched
          | .yes => positive r.mode

theorem positive_iff (r : Rule) (i : Nat) (e : Evidence) :
    review r i e = positive r.mode ↔
    e.scope r.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt r i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes := by
  have h (m : Mode) : Result.badIndex ≠ positive m ∧ Result.pending ≠ positive m ∧
      Result.outside ≠ positive m ∧ Result.unrelated ≠ positive m ∧
      Result.inapplicable ≠ positive m ∧ Result.notMatched ≠ positive m := by
    cases m <;> simp [positive]
  obtain ⟨a,b,c,d,f,g⟩ := h r.mode
  cases hx : itemAt r i with
  | none => simp [review, hx, a]
  | some s =>
    cases hs : e.scope r.heading <;> simp [review, hx, hs, b, c]
    cases hl : e.linked <;> simp [b, d]
    cases ha : e.applies i s <;> simp [b, f]
    cases hm : e.established i s <;> simp [b, g]

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .yes⟩
  let last := r.items.length
  let one := { e with established := fun i _ => if i = 1 then .yes else .no }
  let first := { e with established := fun _ s => if r.items.head? = some s then .yes else .no }
  [review r 0 e, review r (last+1) e, review r 1 one, review r last e,
   review r last one, review r last first, review r 1 first,
   review r 1 {e with scope := fun _ => .no}, review r 1 {e with scope := fun _ => .unknown},
   review r 1 {e with linked := .no}, review r 1 {e with linked := .unknown},
   review r 1 {e with applies := fun _ _ => .no}, review r 1 {e with applies := fun _ _ => .unknown},
   review r 1 {e with established := fun _ _ => .unknown}]

end LocalLaw.ItemReviews
