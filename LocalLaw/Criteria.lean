import Std

namespace LocalLaw.Criteria

/-- 逐项核对，跳过经外部核实不适用的项。未知和经核实不成立分开处理。 -/
inductive Item where
  | yes | no | unknown | exempt
  deriving DecidableEq

inductive Mode where
  | obligation | prohibition | alternative
  deriving DecidableEq

inductive Report where
  | wrongCount | unmet | prohibited | matched | pending | noneApplicable | clear
  deriving DecidableEq

def target : Mode → Item
  | .obligation => .no
  | .prohibition | .alternative => .yes

def finding : Mode → Report
  | .obligation => .unmet
  | .prohibition => .prohibited
  | .alternative => .matched

/-- 仅区分有无确定的未履行项、禁止行为或触发情形，不推断下一步法律后果。 -/
def review (m : Mode) (n : Nat) (xs : List Item) : Report :=
  if xs.length ≠ n then .wrongCount
  else if target m ∈ xs then finding m
  else if .unknown ∈ xs then .pending
  else if xs.all (· == .exempt) then .noneApplicable
  else .clear

theorem finding_iff (m : Mode) (n : Nat) (xs : List Item) :
    review m n xs = finding m ↔ xs.length = n ∧ target m ∈ xs := by
  unfold review
  repeat' split
  all_goals cases m <;> simp_all [finding]

/-- 事项以原文的整个描述为单位。具体事实能否归入该事项需另行判断。 -/
structure Domain where
  province : String
  city : String
  subject : String
  hasReferral : Bool

inductive Evidence where
  | yes | no | unknown
  deriving DecidableEq

inductive Result where
  | unconfirmed | outsideClause | refer | included
  deriving DecidableEq

def territory (d : Domain) (p c : String) : Prop :=
  p = d.province ∧ (d.city = "" ∨ c = d.city)

instance (d : Domain) (p c : String) : Decidable (territory d p c) := by
  unfold territory
  infer_instance

/-- p、c 是条文所指地域的规范名称。省级立法不按下一级城市排除。
subjectOK 是对 d.subject 的核实结果。other 仅用于明文“另有规定”的转引。 -/
def route (d : Domain) (p c : String) (subjectOK : String → Evidence) (other : Evidence) : Result :=
  if ¬ territory d p c ∨ subjectOK d.subject = .no then .outsideClause
  else if subjectOK d.subject = .unknown then .unconfirmed
  else if d.hasReferral then
    match other with
    | .yes => .refer
    | .unknown => .unconfirmed
    | .no => .included
  else .included

theorem included_iff (d : Domain) (p c : String) (fact : String → Evidence) (other : Evidence) :
    route d p c fact other = .included ↔
      territory d p c ∧ fact d.subject = .yes ∧ (d.hasReferral = false ∨ other = .no) := by
  by_cases h : territory d p c <;> cases hd : d.hasReferral <;> cases hf : fact d.subject <;> cases other <;>
    simp [route, h, hd, hf]

end LocalLaw.Criteria
