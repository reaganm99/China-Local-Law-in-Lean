import Std

/- 《渭南市全民健身促进条例》
渭南市人民代表大会常务委员会 · 索引公布日 2024-09-29，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市全民健身促进条例»

/- 原文
第三条　全民健身坚持以人民为中心，遵循政府主导、部门协同、全民参与、共建共享、融合发展、科学文明的原则。
-/

/- 全民健身工作。政府主导、部门协同及全民参与均为条例列举的原则。 -/
def governancePrinciples (governmentLed coordination publicParticipation : Bool) : Bool :=
  governmentLed && coordination && publicParticipation

theorem publicParticipationRequired (governmentLed coordination : Bool) :
    governancePrinciples governmentLed coordination false = false := by
  cases governmentLed <;> cases coordination <;> decide

example : governancePrinciples true true true = true := by decide
example : governancePrinciples true true false = false := by decide

/- 原文
第十四条　事业单位和国有企业带头开放可用于健身的空间，做到能开尽开。
-/

/- 事业单位和国有企业的健身空间。在空间可用于健身且具备开放条件时承担率先开放义务。 -/
def openingDuty (publicInstitution stateEnterprise fitnessUsable canOpen : Bool) : Bool :=
  (publicInstitution || stateEnterprise) && fitnessUsable && canOpen

theorem eligibleStateEnterpriseOpens (publicInstitution : Bool) :
    openingDuty publicInstitution true true true = true := by
  cases publicInstitution <;> decide

example : openingDuty true false true true = true := by decide
example : openingDuty false true true false = false := by decide

end LocalLaw.«陕西省».«渭南市».«渭南市全民健身促进条例»
