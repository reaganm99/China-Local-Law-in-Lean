import Std

/- 《北海市重点历史文化街区保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-30
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市重点历史文化街区保护条例»

/- 原文
第三条　重点历史文化街区保护范围包括核心保护范围和建设控制地带，具体以经批准公布的保护规划确定的范围为准。
-/

/- 经批准公布的保护规划与两类分区。以经批准公布的规划所划定核心保护范围或建设控制地带为准。 -/
def withinPlanProtectionArea (approved published core controlZone : Bool) : Bool :=
  approved && published && (core || controlZone)

theorem unpublishedPlanCannotDefineProtectedArea :
    withinPlanProtectionArea true false true false = false := by decide

example : withinPlanProtectionArea true true false true = true := by decide
example : withinPlanProtectionArea true true false false = false := by decide

/- 原文
第四条　重点历史文化街区的保护遵循政府主导、公众参与、保护优先、科学规划、合理利用的原则。
-/

/- 街区保护的原则。同时检查政府主导、公众参与、保护优先、科学规划与合理利用。 -/
def followsDistrictProtectionPrinciples
    (governmentLead publicParticipation protectionFirst scientificPlanning reasonableUse : Bool) : Bool :=
  governmentLead && publicParticipation && protectionFirst && scientificPlanning && reasonableUse

theorem publicParticipationRemainsRequired :
    followsDistrictProtectionPrinciples true false true true true = false := by decide

example : followsDistrictProtectionPrinciples true true true true true = true := by decide
example : followsDistrictProtectionPrinciples true true false true true = false := by decide

/- 原文
第二十二条　重点历史文化街区核心保护范围内的消防设施、消防通道，应当按照有关的消防技术标准和规范设置，并保持消防通道畅通。确因保护重点历史文化街区的需要，无法按照标准和规范设置的，由市、县人民政府消防主管部门会同同级城乡规划主管部门制订相应的防火安全保障方案，并由消防主管部门监督方案的实施。
-/

/- 核心保护范围内特殊情形的方案会同制订程序。核心保护范围内确因保护街区需要且无法按标准规范设置时，触发同级主管部门会同制订方案程序。 -/
def jointPlanProcedureRequired (inCore conservationNeed cannotMeetStandards : Bool) : Bool :=
  inCore && conservationNeed && cannotMeetStandards

theorem departureAloneDoesNotTriggerJointPlan :
    jointPlanProcedureRequired true false true = false := by decide

example : jointPlanProcedureRequired true true true = true := by decide
example : jointPlanProcedureRequired false true true = false := by decide

/- 原文
第二十七条　重点历史文化街区核心保护范围内的交通管理由市、县人民政府公安机关交通管理部门根据保护规划要求，针对各重点历史文化街区的实际情况制定车辆通行、停放等管理规定，并负责组织实施。
-/

/- 制定核心保护范围车辆管理规定所依据的条件。核心保护范围车辆管理规定应依据保护规划要求并结合街区实际情况。 -/
def trafficRuleBasesMet (followsProtectionPlan reflectsDistrictConditions : Bool) : Bool :=
  followsProtectionPlan && reflectsDistrictConditions

theorem districtConditionsMustInformTrafficRules :
    trafficRuleBasesMet true false = false := by decide

example : trafficRuleBasesMet true true = true := by decide
example : trafficRuleBasesMet false true = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市重点历史文化街区保护条例»
