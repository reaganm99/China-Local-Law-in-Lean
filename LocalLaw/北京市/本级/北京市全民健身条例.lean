import Std

/-
《北京市全民健身条例》 · 2017年1月20日通过，2017年3月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
-/

namespace LocalLaw.«北京市».«全民健身»

/- 原文
第十七条　政府投资建设、实行专业运营的体育场馆，负有为全民健身服务的责任。场馆所属区域应当根据实际情况开辟全民健身场所。场馆及附属体育设施应当提供免费或者低收费的普遍服务。组织健身赛事和活动使用场馆的，场馆应当与赛事和活动的组织者签订合同或者协议，明确活动规则，可以适当收取费用。
-/

def universalServiceDuty (governmentBuilt professionallyOperated : Bool) : Bool :=
  governmentBuilt && professionallyOperated

/- 调用方已确认本场馆属于第十七条且用于组织健身赛事或活动。 -/
def eventContractComplete (contractOrAgreementSigned rulesSpecified : Bool) : Bool :=
  contractOrAgreementSigned && rulesSpecified

theorem eventContractRequiresRules (signed rules : Bool) :
    eventContractComplete signed rules = true ↔ signed = true ∧ rules = true := by
  simp [eventContractComplete]

example : eventContractComplete true true = true := by decide
example : eventContractComplete true false = false := by decide
example : universalServiceDuty true false = false := by decide

/- 原文
第十九条　区人民政府应当采取措施，推动中小学校在课余时间和节假日向未成年人免费开放体育设施。

中小学校用于体育教学的场馆和设施主要在乡镇人民政府、街道办事处辖区和城乡社区内按照互助合作、社区共建、资源共享的方式有序开放。区人民政府应当提供经费支持。

乡镇人民政府、街道办事处辖区内的互助合作由乡镇人民政府、街道办事处主管部门或者辖区内的健身社会组织、健身团队与学校共同负责，签订合同或者协议，明确安全责任、活动规则和费用。

城乡社区使用本区域内中小学校场馆和设施的，纳入社区共建范围。
-/

inductive SchoolPeriod where
  | afterClass
  | holiday
  | other

def districtPromotionApplies (schoolSportsFacility minor : Bool) (period : SchoolPeriod) : Bool :=
  schoolSportsFacility && minor &&
    match period with
    | .afterClass | .holiday => true
    | .other => false

theorem bothOpeningPeriods :
    districtPromotionApplies true true .afterClass = true ∧
      districtPromotionApplies true true .holiday = true := by decide

example : districtPromotionApplies true false .holiday = false := by decide
example : districtPromotionApplies true true .other = false := by decide

/- 原文
第二十二条　乡镇人民政府、街道办事处辖区内的健身团队可以向本乡镇人民政府、街道办事处或者居民委员会、村民委员会申请备案，经备案的可以加入本辖区的综合性健身社会组织，并享受场地、资金等方面的政策支持。
-/

/- localTeam 表示团队属于相关乡镇或街道辖区，filed 表示备案已经完成。 -/
def mayJoinLocalOrganization (localTeam filed : Bool) : Bool :=
  localTeam && filed

def mayReceivePolicySupport (localTeam filed : Bool) : Bool :=
  localTeam && filed

theorem filingEnablesBoth (filed : Bool) :
    (mayJoinLocalOrganization true filed = true ∧
      mayReceivePolicySupport true filed = true) ↔ filed = true := by
  simp [mayJoinLocalOrganization, mayReceivePolicySupport]

example : mayJoinLocalOrganization true true = true := by decide
example : mayReceivePolicySupport true false = false := by decide

end LocalLaw.«北京市».«全民健身»
