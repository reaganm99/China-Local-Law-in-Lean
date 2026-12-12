import LocalLaw.Conditional

namespace LocalLaw.Commendations
open LocalLaw.Conditional (Fact)

inductive Wording where
  | praise | reward | both | either | listed | combined
  deriving DecidableEq

structure Rule where
  introduction : String
  achievement : String
  individuals : Bool
  organizations : Bool
  context : String
  mode : Wording

inductive Applicant where
  | person | organization
  deriving DecidableEq

structure Record where
  applicable : Fact
  recipient : Option Applicant
  achieved : String → Fact
  competent : Fact
  eligible : Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | pending | otherRecipient | missingAchievement | differentBody | conditionsUnmet
  | praise | reward | both | either | listed | combined
  deriving DecidableEq

def forms : Wording → Result
  | .praise => .praise
  | .reward => .reward
  | .both => .both
  | .either => .either
  | .listed => .listed
  | .combined => .combined

def named (r : Rule) : Applicant → Bool
  | .person => r.individuals
  | .organization => r.organizations

/-- 只在同一成果、对象、适格办理主体和所引规定均核实后返回原文所列形式。
    顿号并列、合称均保留，不能据此推定须同时授予两种待遇。 -/
def evaluate (m : Wording) : Fact → Option Bool → Fact → Fact → Fact → Result
  | .no, _, _, _, _ => .outside
  | .yes, some false, _, _, _ => .otherRecipient
  | .yes, some true, .no, _, _ => .missingAchievement
  | .yes, some true, .yes, .no, _ => .differentBody
  | .yes, some true, .yes, .yes, .no => .conditionsUnmet
  | .yes, some true, .yes, .yes, .yes => forms m
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  evaluate r.mode x.applicable (x.recipient.map (named r)) (x.achieved r.achievement)
    x.competent x.eligible

def ready (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.applicable = .yes ∧ x.recipient.map (named r) = some true ∧
    x.achieved r.achievement = .yes ∧ x.competent = .yes ∧ x.eligible = .yes

theorem evaluate_iff (m : Wording) (s : Fact) (n : Option Bool) (a c b : Fact) :
    evaluate m s n a c b = forms m ↔
      s = .yes ∧ n = some true ∧ a = .yes ∧ c = .yes ∧ b = .yes := by
  unfold evaluate
  split <;> cases m <;> simp_all [forms]
  all_goals grind

theorem ready_iff (r : Rule) (e : Evidence) :
    review r e = forms r.mode ↔ ready r e := evaluate_iff _ _ _ _ _ _

def tests (r : Rule) : List Result :=
  let f := fun s n a c b => review r (fun _ => ⟨s,n,fun _ => a,c,b⟩)
  let who := some (if r.individuals then Applicant.person else .organization)
  [f .yes (some .person) .yes .yes .yes, f .yes (some .organization) .yes .yes .yes,
   f .yes none .yes .yes .yes, f .yes who .no .yes .yes, f .yes who .unknown .yes .yes,
   f .yes who .yes .no .yes, f .yes who .yes .unknown .yes,
   f .yes who .yes .yes .no, f .yes who .yes .yes .unknown,
   f .no who .yes .yes .yes, f .unknown who .yes .yes .yes]

end LocalLaw.Commendations
