import LocalLaw.Conditional

namespace LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | permission | right

structure Rule where
  actor : String
  mode : Mode
  conduct : String

/-- 一条记录对应同一事项下的一次完整行为。行为内的主体、限定、期限和并列条件
必须按原文核对。主体和行为不可从互不对应的两份材料中各取一项。 -/
structure Entry where
  actor : String → Fact
  conduct : String → Fact
  sameMatter : Fact

def joint : Fact → Fact → Fact → Fact
  | .no, _, _ | _, .no, _ | _, _, .no => .no
  | .yes, .yes, .yes => .yes
  | _, _, _ => .unknown

def matchEntry (r : Rule) (x : Entry) : Fact :=
  joint (x.actor r.actor) (x.conduct r.conduct) x.sameMatter

def merge : Fact → Fact → Fact
  | .yes, _ | _, .yes => .yes
  | .unknown, _ | _, .unknown => .unknown
  | .no, .no => .no

def search (r : Rule) (xs : List Entry) : Fact :=
  xs.foldr (fun x acc => merge (matchEntry r x) acc) .no

def verified (r : Rule) (x : Entry) : Prop :=
  x.actor r.actor = .yes ∧ x.conduct r.conduct = .yes ∧ x.sameMatter = .yes

theorem entry_iff (r : Rule) (x : Entry) :
    matchEntry r x = .yes ↔ verified r x := by
  unfold matchEntry verified
  cases x.actor r.actor <;> cases x.conduct r.conduct <;> cases x.sameMatter <;> simp [joint]

theorem search_iff (r : Rule) (xs : List Entry) :
    search r xs = .yes ↔ ∃ x ∈ xs, verified r x := by
  induction xs with
  | nil => simp [search]
  | cons x xs ih =>
    change merge (matchEntry r x) (search r xs) = .yes ↔ _
    simp only [List.mem_cons, or_and_right, exists_or, exists_eq_left]
    rw [← ih, ← entry_iff]
    cases matchEntry r x <;> cases search r xs <;> simp [merge]

inductive Result where
  | outside | pending | recorded | missing | prohibited | clear
  | chosen | unused | exercised | notExercised
  deriving DecidableEq

def positive : Mode → Result
  | .duty => .recorded
  | .ban => .prohibited
  | .permission => .chosen
  | .right => .exercised

def negative : Mode → Result
  | .duty => .missing
  | .ban => .clear
  | .permission => .unused
  | .right => .notExercised

/-- 外部先确认适用范围和条件。只有核实全部相关记录且已届判断时点，
才能据无匹配记录判断缺项、未发现禁止行为或未行使选择。 -/
def review (r : Rule) (scope exhaustive : Fact) (xs : List Entry) : Result :=
  match scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match search r xs with
    | .yes => positive r.mode
    | .unknown => .pending
    | .no => match exhaustive with
      | .yes => negative r.mode
      | _ => .pending

theorem positive_iff (r : Rule) (s allSeen : Fact) (xs : List Entry) :
    review r s allSeen xs = positive r.mode ↔ s = .yes ∧ ∃ x ∈ xs, verified r x := by
  rw [← search_iff]
  unfold review
  cases s <;> cases r.mode <;> simp [positive]
  all_goals cases search r xs <;> cases allSeen <;> simp [negative]

theorem negative_iff (r : Rule) (s allSeen : Fact) (xs : List Entry) :
    review r s allSeen xs = negative r.mode ↔ s = .yes ∧ allSeen = .yes ∧ search r xs = .no := by
  unfold review
  cases s <;> cases r.mode <;> simp [negative]
  all_goals cases search r xs <;> cases allSeen <;> simp [positive]

def tests (r : Rule) : List Result :=
  let mk := fun (a b c : Fact) => Entry.mk (fun _ => a) (fun _ => b) c
  let yes := mk .yes .yes .yes
  let first := mk .yes .no .yes
  let second := mk .no .yes .yes
  let unclear := mk .yes .unknown .yes
  [review r .no .yes [yes], review r .unknown .yes [yes], review r .yes .yes [yes],
   review r .yes .unknown [yes], review r .yes .yes [], review r .yes .unknown [],
   review r .yes .no [], review r .yes .yes [first, second], review r .yes .no [second, first],
   review r .yes .yes [mk .yes .yes .no], review r .yes .yes [mk .yes .yes .unknown],
   review r .yes .yes [unclear, first], review r .yes .unknown [unclear, yes],
   review r .yes .no [yes, unclear], review r .yes .yes [mk .unknown .no .yes]]

end LocalLaw.RecordSets
