import LocalLaw.Conditional

namespace LocalLaw.FirstTwoItems
open LocalLaw.Conditional (Fact)

inductive Mode where
  | member | must | ban
  deriving DecidableEq

structure Rule where
  heading : String
  mode : Mode
  first : String
  second : String

inductive Position where
  | first | second
  deriving DecidableEq

def words (r : Rule) : Position → String
  | .first => r.first
  | .second => r.second

/-- 归类时记录待核事项是否命中本项，义务时记录该项是否落实，
    禁止时记录该项所述行为是否发生。每一项分别核实适用条件、例外和事实。 -/
structure Evidence where
  applies : Rule → Position → String → Fact
  fact : Rule → Position → String → Fact

inductive Finding where
  | outside | pending | listed | noMatch | fulfilled | missing | prohibited | clear
  deriving DecidableEq

def inspect : Mode → Fact → Fact → Finding
  | _, .no, _ => .outside
  | .member, .yes, .yes => .listed
  | .member, .yes, .no => .noMatch
  | .must, .yes, .yes => .fulfilled
  | .must, .yes, .no => .missing
  | .ban, .yes, .yes => .prohibited
  | .ban, .yes, .no => .clear
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) (i : Position) : Finding :=
  inspect r.mode (e.applies r i (words r i)) (e.fact r i (words r i))

def positive : Mode → Finding
  | .member => .listed
  | .must => .fulfilled
  | .ban => .prohibited

theorem positive_iff (r : Rule) (e : Evidence) (i : Position) :
    review r e i = positive r.mode ↔
    e.applies r i (words r i) = .yes ∧ e.fact r i (words r i) = .yes := by
  unfold review
  cases r.mode <;> cases e.applies r i (words r i) <;> cases e.fact r i (words r i) <;> decide

/-- 只就前两项作判断。两项未命中时仍可能落入其他项。 -/
def tests (r : Rule) : List Finding :=
  let f := fun a b c d =>
    let e : Evidence := ⟨fun _ i _ => if i == .first then a else c,
                           fun _ i _ => if i == .first then b else d⟩
    [review r e .first,review r e .second]
  f .yes .yes .yes .no ++ f .yes .no .yes .yes ++
    f .yes .unknown .yes .yes ++ f .yes .yes .yes .unknown ++
    f .no .yes .yes .no ++ f .yes .no .no .yes ++
    f .unknown .yes .yes .no ++ f .yes .no .unknown .yes

end LocalLaw.FirstTwoItems
