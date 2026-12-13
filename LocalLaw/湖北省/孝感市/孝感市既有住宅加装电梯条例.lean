import Std

/- 《孝感市既有住宅加装电梯条例》
孝感市人民代表大会常务委员会 · 索引公布日 2025-08-15，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市既有住宅加装电梯条例»

/- 原文
第六条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯意愿征询工作。
-/

/- 加装意愿征询。所在单元一户申请即可启动本单元意愿征询 -/
def canStartConsultation (applicationsInUnit : Nat) : Bool :=
  decide (1 ≤ applicationsInUnit)

theorem oneHouseholdSuffices (additional : Nat) :
    canStartConsultation (additional + 1) = true := by
  unfold canStartConsultation
  simp

example : canStartConsultation 1 = true := by decide
example : canStartConsultation 0 = false := by decide

/- 原文
第十条　初步审查意见认为既有住宅可以加装电梯的，加装人应当就加装电梯的配置、资金筹集、设计施工、竣工验收、使用管理、维护保养和费用分摊等相关事宜协商一致，签订书面协议。
-/

/- 加装书面协议。初步审查意见认为可以加装时要求协商一致并签订书面协议 -/
def meetsAgreementDuty (favorableReview consensus writtenAgreement : Bool) : Bool :=
  !favorableReview || (consensus && writtenAgreement)

theorem agreementAloneInsufficient (writtenAgreement : Bool) :
    meetsAgreementDuty true false writtenAgreement = false := rfl

example : meetsAgreementDuty true true true = true := by decide
example : meetsAgreementDuty true true false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市既有住宅加装电梯条例»
