import LocalLaw.Conditional

namespace LocalLaw.DefinedSubjects
open LocalLaw.Conditional (Fact)

structure Rule where
  term : String
  condition : String
  category : String
  alternatives : List String

/-- 同一个待归类对象。先核实使用的是本法规中的术语，再分别核对类别和完整限定语。 -/
structure Evidence where
  sameContext : Fact
  membership : String → Fact
  qualification : Fact

inductive Result where
  | outside | pending | matched | otherCategory | missingCondition | neither
  deriving DecidableEq

/-- 并列的主体类别只需命中一种。未知且无肯定证据时不得断言不属于。 -/
def member (r : Rule) (e : Evidence) : Fact :=
  let categories := r.category :: r.alternatives
  if categories.any (fun c => e.membership c == .yes) then .yes
  else if categories.all (fun c => e.membership c == .no) then .no
  else .unknown

def classify : Fact → Fact → Result
  | .no, .no => .neither
  | .no, _ => .otherCategory
  | _, .no => .missingCondition
  | .yes, .yes => .matched
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.sameContext with
  | .no => .outside
  | .unknown => .pending
  | .yes => classify (member r e) e.qualification

def fits (r : Rule) (e : Evidence) : Prop :=
  e.sameContext = .yes ∧
    (∃ c ∈ r.category :: r.alternatives, e.membership c = .yes) ∧ e.qualification = .yes

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ fits r e := by
  have h (a b : Fact) : classify a b = .matched ↔ a = .yes ∧ b = .yes := by
    cases a <;> cases b <;> simp [classify]
  have hm : member r e = .yes ↔ ∃ c ∈ r.category :: r.alternatives, e.membership c = .yes := by
    unfold member
    dsimp only
    split
    · rename_i hh
      simpa only [List.any_eq_true, beq_iff_eq, true_iff] using hh
    · rename_i hh
      simp only [List.any_eq_true, beq_iff_eq] at hh
      split <;> simp only [hh, reduceCtorEq, iff_self]
  unfold review fits
  cases e.sameContext <;> simp [h, hm]

def tests (r : Rule) : List Result :=
  let uniform := fun a b => review r ⟨.yes, fun _ => a, b⟩
  let vary := fun a b => review r ⟨.yes, fun c => if c = r.category then a else b, .yes⟩
  [uniform .yes .yes, uniform .yes .no, uniform .no .yes, uniform .no .no,
   uniform .unknown .yes, uniform .yes .unknown, uniform .no .unknown, uniform .unknown .no,
   review r ⟨.no, fun _ => .yes, .yes⟩, review r ⟨.unknown, fun _ => .yes, .yes⟩,
   vary .yes .unknown, vary .no .yes, vary .unknown .yes, vary .no .unknown]

end LocalLaw.DefinedSubjects
