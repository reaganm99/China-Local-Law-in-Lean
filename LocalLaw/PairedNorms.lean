import LocalLaw.Conditional

namespace LocalLaw.PairedNorms
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | option | right
  deriving DecidableEq

structure Clause where
  preface : String
  mode : Mode
  action : String

structure Rule where
  first : Clause
  second : Clause

inductive Finding where
  | outside | pending | performed | absent | breach | notSeen | chosen | unused | exercised | notExercised
  deriving DecidableEq

/-- 两个分句可能有不同的行为人、前提或程序阶段。省略语须由同一版本的上下文补足。
    occurrence 只在完整核对对应行为后才能明确填 yes 或 no。 -/
structure Evidence where
  applies : Clause → Fact
  occurrence : Clause → Fact

def interpret : Mode → Fact → Finding
  | _, .unknown => .pending
  | .duty, .yes => .performed
  | .duty, .no => .absent
  | .ban, .yes => .breach
  | .ban, .no => .notSeen
  | .option, .yes => .chosen
  | .option, .no => .unused
  | .right, .yes => .exercised
  | .right, .no => .notExercised

def assess (c : Clause) (e : Evidence) : Finding :=
  match e.applies c with
  | .yes => interpret c.mode (e.occurrence c)
  | .no => .outside
  | .unknown => .pending

def review (r : Rule) (a b : Evidence) : Finding × Finding :=
  (assess r.first a, assess r.second b)

theorem occurrence_iff (c : Clause) (e : Evidence) :
    assess c e = interpret c.mode .yes ↔ e.applies c = .yes ∧ e.occurrence c = .yes := by
  cases m : c.mode <;> cases s : e.applies c <;> cases f : e.occurrence c <;>
    simp [assess, m, s, f, interpret]

theorem review_iff (r : Rule) (a b : Evidence) :
    review r a b = (interpret r.first.mode .yes, interpret r.second.mode .yes) ↔
      (a.applies r.first = .yes ∧ a.occurrence r.first = .yes) ∧
      (b.applies r.second = .yes ∧ b.occurrence r.second = .yes) := by
  simp only [review, Prod.mk.injEq, occurrence_iff]

def tests (r : Rule) : List Finding :=
  let sample := fun (a b : Fact) => Evidence.mk (fun _ => a) (fun _ => b)
  let pos := sample .yes .yes
  let neg := sample .yes .no
  let unknown := sample .yes .unknown
  let unclear := sample .unknown .yes
  let excluded := sample .no .yes
  [(review r pos neg).1, (review r pos neg).2,
   (review r neg pos).1, (review r neg pos).2,
   (review r unknown pos).1, (review r pos unknown).2,
   (review r excluded pos).1, (review r pos excluded).2,
   (review r unclear pos).1, (review r pos unclear).2,
   (review r excluded pos).2, (review r pos excluded).1]

end LocalLaw.PairedNorms
