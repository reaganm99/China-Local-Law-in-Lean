import LocalLaw.Conditional

namespace LocalLaw.PolicyTerms
open LocalLaw.Conditional (Fact)

inductive Term where
  | encourage | support | advocate | promote
  deriving DecidableEq

structure Rule where
  area : String
  topic : String
  main : Term
  paired : Option Term

structure Evidence where
  applies : Rule → Fact
  matchesTopic : Rule → Fact

inductive Finding where
  | outside | differentTopic | pending | stated | notStated
  deriving DecidableEq

/-- 查询的是这一句是否对同一事项明示所问政策方向。
    未明示不推出禁止，明示鼓励或支持也不据此推出给付义务。 -/
def review (r : Rule) (e : Evidence) (t : Term) : Finding :=
  match e.applies r,e.matchesTopic r with
  | .no, _ => .outside
  | .yes, .no => .differentTopic
  | .yes, .yes =>
    if t = r.main ∨ r.paired = some t then .stated else .notStated
  | _, _ => .pending

theorem stated_iff (r : Rule) (e : Evidence) (t : Term) :
    review r e t = .stated ↔
    e.applies r = .yes ∧ e.matchesTopic r = .yes ∧
      (t = r.main ∨ r.paired = some t) := by
  cases a : e.applies r <;> cases m : e.matchesTopic r <;>
    (by_cases h : t = r.main <;> simp [review,a,m,h])

def terms (a b : Fact) (r : Rule) : List Finding :=
  let e : Evidence := ⟨fun _ => a,fun _ => b⟩
  [.encourage,.support,.advocate,.promote].map (review r e)

def tests (r : Rule) : List Finding :=
  terms .yes .yes r ++ terms .yes .no r ++ terms .no .yes r ++
    terms .unknown .yes r ++ terms .yes .unknown r

end LocalLaw.PolicyTerms
