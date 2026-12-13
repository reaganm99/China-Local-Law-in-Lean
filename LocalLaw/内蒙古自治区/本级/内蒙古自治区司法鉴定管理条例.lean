import Std

/- 《内蒙古自治区司法鉴定管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-02-13，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区司法鉴定管理条例»

/- 原文
第二十条　担任司法鉴定机构的负责人除符合法律、法规规定的条件外，同时应当是本机构的司法鉴定人。
-/

/- 负责人任职条件。司法鉴定机构负责人须具备法律、法规规定的条件，同时须是本机构的司法鉴定人。 -/
def headEligible (legalConditions ownInstitutionAppraiser : Bool) : Prop :=
  legalConditions = true ∧ ownInstitutionAppraiser = true

theorem headEligible_of_legalConditions (legalConditions ownAppraiser : Bool)
    (h : legalConditions = true) :
    headEligible legalConditions ownAppraiser ↔ ownAppraiser = true :=
  ⟨And.right, fun own => ⟨h, own⟩⟩

example : headEligible true true := by
  unfold headEligible
  decide

example : ¬ headEligible true false := by
  unfold headEligible
  decide

example : ¬ headEligible false true := by
  unfold headEligible
  decide

/- 原文
第二十三条　司法鉴定机构、司法鉴定人有本条例第二十一条、第二十二条所列情形之一且超过十个工作日未申请注销的，自治区人民政府司法行政部门发出注销预先告知书，拟被注销司法鉴定机构或者司法鉴定人有权在五个工作日内作出陈述申辩，逾期未提出或者理由不成立的，依法办理注销登记。
-/

/- 注销预先告知和陈述申辩。具备列举注销情形且超过十个工作日未申请时发出预先告知书。拟被注销者有五个工作日作出陈述申辩，逾期未提出或理由不成立时依法办理注销登记。 -/
def advanceNotice (listedGround applied : Bool) (workingDays : Nat) : Prop :=
  listedGround = true ∧ applied = false ∧ 10 < workingDays

inductive DefenseStatus where
  | withinPeriod | noTimelySubmission | reasonsRejected | reasonsAccepted
  deriving DecidableEq

def cancellation (listedGround applied : Bool) (workingDays : Nat)
    (defense : DefenseStatus) : Prop :=
  advanceNotice listedGround applied workingDays ∧
    (defense = .noTimelySubmission ∨ defense = .reasonsRejected)

def defenseInTime (workingDays : Nat) : Prop := workingDays ≤ 5

theorem cancellation_timeAndMerits (listedGround applied : Bool) (days : Nat) :
    ¬ cancellation listedGround applied days .reasonsAccepted := by
  intro h
  rcases h.2 with impossible | impossible <;> cases impossible

example : cancellation true false 11 .noTimelySubmission := by
  unfold cancellation advanceNotice
  decide

example : ¬ cancellation true false 10 .reasonsRejected := by
  unfold cancellation advanceNotice
  decide

example : defenseInTime 5 := by unfold defenseInTime; decide

example : ¬ defenseInTime 6 := by unfold defenseInTime; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区司法鉴定管理条例»
