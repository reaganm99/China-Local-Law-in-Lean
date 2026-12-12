import LocalLaw.Accountability

namespace LocalLaw.Alternatives
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  heading : String
  first : String
  second : String
  more : List String
  residual : Option String

/-- 仅判断同一事实是否满足“之一”。scope 核对条文主体、版本、前置条件和例外。
    对每一项均应核对全部要件。末项为“其他”情形时，须另核归入该项的依据，
    不以找不到匹配项推断兜底项成立。 -/
structure Record where
  scope : Fact
  satisfies : String → Fact
  residualBasis : Fact

abbrev Evidence := Rule → Record

def items (r : Rule) : List String := r.first :: r.second :: r.more

def check (r : Rule) (x : Record) (s : String) : Fact :=
  if r.residual = some s then
    match x.satisfies s, x.residualBasis with
    | .no, _ => .no
    | .yes, .yes => .yes
    | _, _ => .unknown
  else x.satisfies s

inductive Result where
  | outside | pending | absent | triggered
  deriving DecidableEq

def assess : Fact → Fact → Result
  | .no, _ => .outside
  | .yes, .no => .absent
  | .yes, .yes => .triggered
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  assess (e r).scope (Accountability.anyGround ((items r).map (check r (e r))))

def hit (r : Rule) (e : Evidence) : Prop :=
  (e r).scope = .yes ∧ ∃ s ∈ items r, (e r).satisfies s = .yes ∧
    (r.residual = some s → (e r).residualBasis = .yes)

theorem check_iff (r : Rule) (x : Record) (s : String) :
    check r x s = .yes ↔ x.satisfies s = .yes ∧ (r.residual = some s → x.residualBasis = .yes) := by
  by_cases h : r.residual = some s
  · cases a : x.satisfies s <;> cases b : x.residualBasis <;> simp [check, h, a, b]
  · simp [check, h]

theorem assess_iff (s a : Fact) : assess s a = .triggered ↔ s = .yes ∧ a = .yes := by
  cases s <;> cases a <;> decide

theorem hit_iff (r : Rule) (e : Evidence) : review r e = .triggered ↔ hit r e := by
  simp only [review, hit, assess_iff, Accountability.any_yes, List.mem_map, check_iff]

def tests (r : Rule) : List Result :=
  let allOf := fun s a => review r (fun _ => ⟨s,fun _ => a,.unknown⟩)
  let only := fun k other basis => review r (fun _ =>
    ⟨.yes, fun i => if k == some i then .yes else other, basis⟩)
  [only (some r.first) .no .unknown, only (some r.second) .unknown .yes,
   allOf .yes .no, allOf .yes .unknown, allOf .no .yes, allOf .unknown .yes,
   only r.residual .no .yes, only r.residual .no .unknown, only r.residual .no .no]

example : assess .yes (Accountability.anyGround [.unknown, .no, .yes]) = .triggered := rfl
example : assess .yes (Accountability.anyGround [.no, .unknown]) = .pending := rfl
end LocalLaw.Alternatives
