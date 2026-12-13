import LocalLaw.Conditional

namespace LocalLaw.FilingRoutes
open LocalLaw.Conditional (Fact)

inductive Purpose where
  | filing | approval | notice
  deriving DecidableEq

inductive Authority where
  | government | standing | assembly | court | procuratorate | department
  | agency | organ | committee | bureau | office | unit
  deriving DecidableEq

structure Rule where
  context : String
  recipient : String
  authority : Authority

/-- 使用同一报送记录。材料、主体、层级、地域、管辖及期限须依原文另行查明。
“已报送”不等于备案已完成。报其他机关或送请批准也不能代替报送备案。 -/
structure Evidence where
  scope : Fact
  sent : Fact
  authority : Authority → Fact
  namedRecipient : Fact
  purpose : Purpose → Fact

inductive Result where
  | outside | pending | missing | wrongAuthority | wrongRecipient | wrongPurpose | matched
  deriving DecidableEq

def step (fact : Fact) (bad rest : Result) : Result :=
  match fact with
  | .unknown => .pending
  | .no => bad
  | .yes => rest

def review (r : Rule) (e : Evidence) : Result :=
  step e.scope .outside <| step e.sent .missing <|
  step (e.authority r.authority) .wrongAuthority <|
  step e.namedRecipient .wrongRecipient <| step (e.purpose .filing) .wrongPurpose .matched

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.sent = .yes ∧ e.authority r.authority = .yes ∧
    e.namedRecipient = .yes ∧ e.purpose .filing = .yes

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  have h (f : Fact) (bad next : Result) (hn : bad ≠ .matched) :
      step f bad next = .matched ↔ f = .yes ∧ next = .matched := by
    cases f <;> simp [step, hn]
  simp [review, confirmed, h]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, .yes, fun _ => .yes, .yes, fun _ => .yes⟩
  let only := fun (p : Purpose) =>
    review r {good with purpose := fun x => if x = p then .yes else .no}
  let authority := fun (a : Authority) =>
    review r {good with authority := fun x => if x = a then .yes else .no}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with sent := .no}, review r {good with sent := .unknown},
   review r {good with namedRecipient := .no}, review r {good with namedRecipient := .unknown},
   review r {good with authority := fun _ => .unknown}, review r {good with purpose := fun _ => .unknown},
   only .filing, only .approval, only .notice, authority .government, authority .standing, authority .assembly,
   authority .department, authority .agency, authority .organ, authority .committee, authority .office]

end LocalLaw.FilingRoutes
