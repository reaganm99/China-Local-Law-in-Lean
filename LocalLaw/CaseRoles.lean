import LocalLaw.Conditional

namespace LocalLaw.CaseRoles
open LocalLaw.Conditional (Fact)

inductive Kind where
  | toward | forParty | object | regarding | withParty | channel | setting
  deriving DecidableEq

structure Rule where
  context : String
  optional : Bool
  relation : Kind
  qualifier : String
  act : String
  detail : String

/-- 以同一事件的材料分别确认行动和限定。不能将不同办理记录中的对象与行动拼接。
scope 包括主体、先决条件、后文和例外。未查到材料时应填 unknown。 -/
structure Evidence where
  scope : Fact
  action : String → String → Fact
  fits : Kind → String → Fact
  sameRecord : Fact

inductive Result where
  | outside | pending | missing | unused | wrongRole | separate | matched
  deriving DecidableEq

def inspect : Fact → Fact → Result
  | .no, _ => .wrongRole
  | .unknown, _ => .pending
  | .yes, .unknown => .pending
  | .yes, .no => .separate
  | .yes, .yes => .matched

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.action r.act r.detail with
    | .no => if r.optional then .unused else .missing
    | .unknown => .pending
    | .yes => inspect (e.fits r.relation r.qualifier) e.sameRecord

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.action r.act r.detail = .yes ∧
  e.fits r.relation r.qualifier = .yes ∧ e.sameRecord = .yes

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  unfold review confirmed
  cases e.scope <;> simp
  cases e.action r.act r.detail <;> simp
  all_goals cases e.fits r.relation r.qualifier <;> cases e.sameRecord <;>
    cases r.optional <;> simp [inspect]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, fun a d => if a = r.act ∧ d = r.detail then .yes else .no,
    fun _ q => if q = r.qualifier then .yes else .no, .yes⟩
  let only := fun (k : Kind) => review r {good with fits := fun t _ => if t = k then .yes else .no}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with action := fun _ _ => .no}, review r {good with action := fun _ _ => .unknown},
   review r {good with fits := fun _ _ => .unknown}, review r {good with sameRecord := .no},
   review r {good with sameRecord := .unknown}, review r {good with fits := fun _ _ => .no},
   only .toward, only .forParty, only .object, only .regarding, only .withParty, only .channel, only .setting]

end LocalLaw.CaseRoles
