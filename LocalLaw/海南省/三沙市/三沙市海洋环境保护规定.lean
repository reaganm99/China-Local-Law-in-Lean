import Std

/- 《三沙市海洋环境保护规定》
三沙市人民代表大会常务委员会 · 索引公布日 2024-11-10，施行日 2024-11-10
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
-/

namespace LocalLaw.«海南省».«三沙市».«三沙市海洋环境保护规定»

/- 原文
第十五条　违反本规定，造成或者可能造成海洋环境污染、生态破坏的，或者有关证据可能灭失或者被隐匿的，依照本规定行使海洋环境监督管理权的部门和机构可以依法采取查封、扣押有关船舶、设施、设备、物品等行政强制措施。
-/

/- 行政强制措施的授权条件。对有监督管理权的部门和机构建模，污染或生态破坏及其可能性须与违反本规定相结合，证据可能灭失或被隐匿是另一触发情形。 -/
def enforcementGround (authorized violated pollutionOrDamage evidenceRisk : Bool) : Bool :=
  authorized && ((violated && pollutionOrDamage) || evidenceRisk)
theorem evidenceRiskSuffices (violated pollutionOrDamage : Bool) :
    enforcementGround true violated pollutionOrDamage true = true := by
  cases violated <;> cases pollutionOrDamage <;> rfl
example : enforcementGround true true true false = true := rfl
example : enforcementGround false true true true = false := rfl

end LocalLaw.«海南省».«三沙市».«三沙市海洋环境保护规定»
