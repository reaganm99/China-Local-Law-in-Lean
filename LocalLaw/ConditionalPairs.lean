import LocalLaw.Conditional

namespace LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

inductive Link where
  | independent | later | degree

structure Rule where
  first : String
  firstText : String
  second : String
  secondText : String
  relation : Link

/-- 两个条件的资料都要核实该分支继承的上下文。逾期等分支另核是否已到相应阶段，
    情节分支另核程度是否达到。已进入前段不自动推出后段。 -/
structure Evidence where
  commonScope : Fact
  sameMatter : Fact
  condition : String → Fact
  stageConfirmed : Fact
  degreeConfirmed : Fact

def additional (r : Rule) (e : Evidence) : Fact :=
  match r.relation with
  | .independent => .yes
  | .later => e.stageConfirmed
  | .degree => e.degreeConfirmed

inductive Finding where
  | inactive | pending | refer (clause : String)
  deriving DecidableEq

def guardFact (x : Fact) (f : Finding) : Finding :=
  match x with
  | .no => .inactive
  | .unknown => .pending
  | .yes => f

def branch (e : Evidence) (cond : String) (other : Fact) (text : String) : Finding :=
  guardFact e.commonScope <| guardFact e.sameMatter <|
    guardFact (e.condition cond) <| guardFact other (.refer text)

def review (r : Rule) (e : Evidence) : Finding × Finding :=
  (branch e r.first .yes r.firstText, branch e r.second (additional r e) r.secondText)

theorem branch_iff (e : Evidence) (c : String) (other : Fact) (text : String) :
    branch e c other text = .refer text ↔ e.commonScope = .yes ∧ e.sameMatter = .yes ∧
      e.condition c = .yes ∧ other = .yes := by
  cases h : e.commonScope <;> cases k : e.sameMatter <;>
    cases i : e.condition c <;> cases other <;> simp [branch, guardFact, h, k, i]

theorem review_iff (r : Rule) (e : Evidence) :
    ((review r e).1 = .refer r.firstText ↔ e.commonScope = .yes ∧ e.sameMatter = .yes ∧
      e.condition r.first = .yes) ∧
    ((review r e).2 = .refer r.secondText ↔ e.commonScope = .yes ∧ e.sameMatter = .yes ∧
      e.condition r.second = .yes ∧ additional r e = .yes) := by
  simp [review, branch_iff]

def tests (r : Rule) : List Bool :=
  let mk := fun (a b : Fact) => Evidence.mk .yes .yes (fun s => if s == r.first then a else b) .yes .yes
  let e := mk .yes .yes
  let check := fun (f : Evidence) (p : Finding × Finding) => decide (review r f = p)
  let left := Finding.refer r.firstText
  let right := Finding.refer r.secondText
  [check e (left, right), check (mk .yes .no) (left, .inactive),
   check (mk .no .yes) (.inactive, right), check (mk .unknown .yes) (.pending, right),
   check (mk .yes .unknown) (left, .pending), check (mk .no .no) (.inactive, .inactive),
   check {e with sameMatter := .no} (.inactive, .inactive),
   check {e with commonScope := .unknown} (.pending, .pending),
   check {e with stageConfirmed := .no} (left, .inactive),
   check {e with degreeConfirmed := .unknown} (left, .pending),
   check {e with degreeConfirmed := .no, stageConfirmed := .no} (left, right),
   check e (right, left)]

end LocalLaw.ConditionalPairs
