import Std

/- 《本溪市安全生产条例》
本溪市人民代表大会常务委员会 · 索引公布日 2024-10-15，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市安全生产条例»

/- 原文
第十一条　生产经营单位制定的安全生产规章制度应当包括：
（一）安全生产教育和培训制度；
（二）安全生产检查制度；
（三）生产经营场所、设备和设施的安全管理制度；
（四）重大危险源、重大安全隐患的普查、监控制度；
（五）危险作业管理制度；
（六）劳动防护用品配备和管理制度；
（七）安全生产奖励和惩罚制度；
（八）生产安全事故报告和处理制度；
（九）其他保障安全生产的规章制度。
-/

/- 生产经营单位安全生产规章的制度类别。规章应包含本条列明的各类制度，以及其他保障安全生产的规章制度。各输入仅表示对应类别是否具备。 -/
def safetyPoliciesComplete
    (training inspections premisesEquipment riskOversight hazardousWork
      protectiveEquipment rewardsAndPenalties incidentReportingAndHandling otherRequired : Bool) : Bool :=
  training && inspections && premisesEquipment && riskOversight && hazardousWork &&
    protectiveEquipment && rewardsAndPenalties && incidentReportingAndHandling && otherRequired

theorem missingTrainingLeavesPoliciesIncomplete
    (inspections premisesEquipment riskOversight hazardousWork protectiveEquipment
      rewardsAndPenalties incidentReportingAndHandling otherRequired : Bool) :
    safetyPoliciesComplete false inspections premisesEquipment riskOversight hazardousWork
      protectiveEquipment rewardsAndPenalties incidentReportingAndHandling otherRequired = false := by
  simp [safetyPoliciesComplete]

example : safetyPoliciesComplete true true true true true true true true true = true := by decide
example : safetyPoliciesComplete true true true true true true true false true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市安全生产条例»


/- 《本溪市安全生产条例》
本溪市人民代表大会常务委员会 · 索引公布日 2024-10-15，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市安全生产条例».Extra21

/- 原文
第二十一条　市、县（区）人民政府主要负责人是本地区安全生产第一责任人，班子其他成员对分管范围内的安全生产工作负领导责任。
-/

/- 政府班子责任分工。市、县区政府主要负责人负本地区第一责任，其他班子成员对分管范围内负领导责任。 -/
inductive GovernmentSafetyRole where
  | principal | otherLeadershipMember | outsideLeadership
inductive SafetyResponsibility where
  | primary | leadership | outsideScope
  deriving DecidableEq
def governmentSafetyResponsibility (role : GovernmentSafetyRole) (inJurisdiction inPortfolio : Bool) :
    SafetyResponsibility :=
  match role with
  | .principal => if inJurisdiction then .primary else .outsideScope
  | .otherLeadershipMember => if inPortfolio then .leadership else .outsideScope
  | .outsideLeadership => .outsideScope
theorem otherLeadershipResponsibilityIff (inJurisdiction inPortfolio : Bool) :
    governmentSafetyResponsibility .otherLeadershipMember inJurisdiction inPortfolio = .leadership ↔
    inPortfolio = true := by
  cases inPortfolio <;> simp [governmentSafetyResponsibility]
example : governmentSafetyResponsibility .principal true false = .primary := by decide
example : governmentSafetyResponsibility .otherLeadershipMember true false = .outsideScope := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市安全生产条例».Extra21
