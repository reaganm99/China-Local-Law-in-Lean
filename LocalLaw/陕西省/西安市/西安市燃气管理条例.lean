import Std

/- 《西安市燃气管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
-/

namespace LocalLaw.«陕西省».«西安市».«西安市燃气管理条例»

/- 原文
第三十二条　管道燃气经营企业对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施，承担运行、维护、抢修和更新改造的责任。
-/

/- 供气并管理市政和共有管道设施。燃气企业对供气范围市政设施和建筑区划业主专有部分之外设施承担法定运行维护更新职责 -/
def gasNetworkOperatorDuty (pipedGasOperator withinSupplyArea municipalGasFacility buildingAreaFacility exclusiveOwnerPart : Bool) : Bool :=
  pipedGasOperator && withinSupplyArea && (municipalGasFacility || (buildingAreaFacility && !exclusiveOwnerPart))

theorem gasNetworkOperatorDutyBoundary :
    gasNetworkOperatorDuty true true true true true = true ∧ gasNetworkOperatorDuty true true false true true = false := by decide

example : gasNetworkOperatorDuty true true true true true = true := by decide
example : gasNetworkOperatorDuty true true false true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市燃气管理条例»
