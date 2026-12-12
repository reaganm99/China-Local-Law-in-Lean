import Std

namespace LocalLaw.Conditional

inductive Clause where
  | duty (condition actor action : String)
  | ban (condition actor action : String)
  | both (actor first second : String)

/-- 按当前条文和同一事件提供证据。空的主体名称表示须从原文上下文确定当事人。 -/
inductive Key where
  | condition (words : String)
  | subject (actor : String)
  | action (actor words : String)
  | additional (actor words : String)

inductive Fact where
  | yes | no | unknown
  deriving DecidableEq

inductive Result where
  | outside | scopePending | actionPending | aligned | opposed
  deriving DecidableEq

def gate (premise : Fact) (status : Result) : Result :=
  match premise with
  | .no => .outside
  | .unknown => .scopePending
  | .yes => status

def dutyStatus : Fact → Result
  | .yes => .aligned
  | .no => .opposed
  | .unknown => .actionPending

def banStatus : Fact → Result
  | .yes => .opposed
  | .no => .aligned
  | .unknown => .actionPending

/-- 并列义务中有一项已确定未履行，即可确认存在缺项。 -/
def joint : Fact → Fact → Result
  | .no, _ | _, .no => .opposed
  | .yes, .yes => .aligned
  | _, _ => .actionPending

def evaluate (r : Clause) (f : Key → Fact) : Result :=
  match r with
  | .duty c a b => gate (f (.condition c)) (dutyStatus (f (.action a b)))
  | .ban c a b => gate (f (.condition c)) (banStatus (f (.action a b)))
  | .both a b d => gate (f (.subject a)) (joint (f (.action a b)) (f (.additional a d)))

def Opposed (r : Clause) (f : Key → Fact) : Prop :=
  match r with
  | .duty c a b => f (.condition c) = .yes ∧ f (.action a b) = .no
  | .ban c a b => f (.condition c) = .yes ∧ f (.action a b) = .yes
  | .both a b d => f (.subject a) = .yes ∧ (f (.action a b) = .no ∨ f (.additional a d) = .no)

theorem opposed_iff (r : Clause) (f : Key → Fact) :
    evaluate r f = .opposed ↔ Opposed r f := by
  have hg (x : Fact) (s : Result) : gate x s = .opposed ↔ x = .yes ∧ s = .opposed := by
    cases x <;> simp [gate]
  have hd (x : Fact) : dutyStatus x = .opposed ↔ x = .no := by
    cases x <;> simp [dutyStatus]
  have hb (x : Fact) : banStatus x = .opposed ↔ x = .yes := by
    cases x <;> simp [banStatus]
  have hj (x y : Fact) : joint x y = .opposed ↔ x = .no ∨ y = .no := by
    cases x <;> cases y <;> simp [joint]
  cases r <;> simp only [evaluate, Opposed, hg, hd, hb, hj]

/-- 测试时按适用前提、第一行为、第二行为给值。单项条文忽略第三个输入。 -/
def trial (r : Clause) (scope first second : Fact) : Result :=
  evaluate r fun
    | .condition _ | .subject _ => scope
    | .action _ _ => first
    | .additional _ _ => second

def probes (r : Clause) : Result × Result × Result × Result × Result × Result :=
  (trial r .yes .yes .yes, trial r .yes .no .unknown, trial r .yes .yes .no,
   trial r .yes .unknown .yes, trial r .no .no .no, trial r .unknown .yes .yes)

end LocalLaw.Conditional
