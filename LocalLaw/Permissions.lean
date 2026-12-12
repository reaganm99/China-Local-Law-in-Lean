import LocalLaw.Conditional

namespace LocalLaw.Permissions
open LocalLaw.Conditional (Fact)

inductive Wording where
  | may | right

structure Rule where
  wording : Wording
  condition : Option String
  actor : Option String
  action : String

/-- 检查一个主体拟采取的行为。主体省略时仍须从上下文确认资格。
    eligibility 包括地域、适用范围和例外，matches 包括行为对象、途径及其他限定。 -/
structure Request where
  eligibility : Option String → Fact
  verified : String → Fact
  matchesAction : String → Fact

inductive Result where
  | outside | pending | allowed | entitled
  deriving DecidableEq

def precondition (r : Rule) (x : Request) : Fact :=
  match r.condition with
  | none => .yes
  | some s => x.verified s

def effect : Wording → Result
  | .may => .allowed
  | .right => .entitled

/-- outside 只说明不能用本分句支持所询行为，不推断禁止。
    各项条件满足时仍由主体决定是否行使，不要求已实施。 -/
def basis (r : Rule) (x : Request) : Result :=
  match x.eligibility r.actor, precondition r x, x.matchesAction r.action with
  | .no, _, _ | _, .no, _ | _, _, .no => .outside
  | .yes, .yes, .yes => effect r.wording
  | _, _, _ => .pending

def established (r : Rule) (x : Request) : Prop :=
  x.eligibility r.actor = .yes ∧ precondition r x = .yes ∧ x.matchesAction r.action = .yes

theorem basis_iff (r : Rule) (x : Request) :
    basis r x = effect r.wording ↔ established r x := by
  cases a : x.eligibility r.actor <;> cases p : precondition r x <;>
    cases m : x.matchesAction r.action <;> cases w : r.wording <;>
      simp [basis, established, a, p, m, w, effect]

def trial (r : Rule) (a p m : Fact) : Result :=
  basis r ⟨fun _ => a, fun _ => p, fun _ => m⟩

def tests (r : Rule) : List Result :=
  [trial r .yes .yes .yes, trial r .yes .no .yes, trial r .yes .unknown .yes,
   trial r .no .yes .yes, trial r .yes .yes .no, trial r .unknown .yes .yes,
   trial r .yes .yes .unknown, trial r .unknown .unknown .no]

end LocalLaw.Permissions
