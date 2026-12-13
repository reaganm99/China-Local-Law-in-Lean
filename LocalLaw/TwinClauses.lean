import LocalLaw.Conditional

namespace LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | option | right

structure Clause where
  lead : String
  mode : Mode
  action : String

structure Rule where
  first : Clause
  second : Clause

/-- 按原文前后顺序给两处规范词分别提供适用性和事实证据，包括省略的主体与共同限定。 -/
structure Evidence where
  scope : Clause → Fact
  occurred : Clause → Fact

inductive Result where
  | outside | pending | fulfilled | missing | prohibitedSeen | notSeen
  | chosen | unused | exercised | unexercised
  deriving DecidableEq

def positive : Mode → Result
  | .duty => .fulfilled
  | .ban => .prohibitedSeen
  | .option => .chosen
  | .right => .exercised

def negative : Mode → Result
  | .duty => .missing
  | .ban => .notSeen
  | .option => .unused
  | .right => .unexercised

def assess (c : Clause) (e : Evidence) : Result :=
  match e.scope c, e.occurred c with
  | .no, _ => .outside
  | .yes, .yes => positive c.mode
  | .yes, .no => negative c.mode
  | _, _ => .pending

def review (r : Rule) (a b : Evidence) : Result × Result :=
  (assess r.first a, assess r.second b)

def verified (c : Clause) (e : Evidence) (x : Result) : Prop :=
  (x = positive c.mode ↔ e.scope c = .yes ∧ e.occurred c = .yes) ∧
  (x = negative c.mode ↔ e.scope c = .yes ∧ e.occurred c = .no) ∧
  (x = .outside ↔ e.scope c = .no)

theorem assess_verified (c : Clause) (e : Evidence) : verified c e (assess c e) := by
  unfold verified assess
  cases e.scope c <;> cases e.occurred c <;> cases c.mode <;> decide

theorem verified_pair (r : Rule) (a b : Evidence) :
    verified r.first a (review r a b).1 ∧ verified r.second b (review r a b).2 :=
  ⟨assess_verified r.first a, assess_verified r.second b⟩

def tests (r : Rule) : List Result :=
  let mk := fun s x => (⟨fun _ => s, fun _ => x⟩ : Evidence)
  let yes := mk .yes .yes
  let no := mk .yes .no
  let xs := [(yes,yes), (yes,no), (no,yes), (no,no), (mk .no .yes,yes),
             (no,mk .no .no), (mk .unknown .no,yes), (no,mk .yes .unknown)]
  xs.flatMap fun p => let q := review r p.1 p.2; [q.1, q.2]

end LocalLaw.TwinClauses
