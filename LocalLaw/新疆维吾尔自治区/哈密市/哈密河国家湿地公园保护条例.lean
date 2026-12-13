import Std

/- 《哈密河国家湿地公园保护条例》
哈密市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密河国家湿地公园保护条例»

/- 原文
第一条　为了加强哈密河国家湿地公园的保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，统筹生产、生活、生态空间布局，建设人与自然和谐相处、共生共荣的宜居城市，根据《中华人民共和国湿地保护法》等法律法规，结合实际，制定本条例。
-/

/- 立法目的中的湿地保护。加强湿地公园保护并维护湿地生态功能。 -/
def wetlandEcologyObjectives (protectsPark maintainsWetlandFunction : Bool) : Bool :=
  protectsPark && maintainsWetlandFunction

theorem wetlandEcologyObjectives_requires_both (protectsPark maintainsWetlandFunction : Bool) :
    wetlandEcologyObjectives protectsPark maintainsWetlandFunction = true ↔ protectsPark = true ∧ maintainsWetlandFunction = true := by
  cases protectsPark <;> cases maintainsWetlandFunction <;> decide

example : wetlandEcologyObjectives true true = true := by decide
example : wetlandEcologyObjectives true false = false := by decide
example : wetlandEcologyObjectives false true = false := by decide

/- 原文
第三条　哈密河国家湿地公园（以下简称湿地公园）保护应当坚持保护优先、科学规划、社会参与、合理利用、可持续发展的原则。
-/

/- 保护优先和科学规划。保护措施应坚持保护优先和科学规划。 -/
def wetlandPlanningPrinciples (prioritizesProtection usesScientificPlanning : Bool) : Bool :=
  prioritizesProtection && usesScientificPlanning

theorem wetlandPlanningPrinciples_requires_both (prioritizesProtection usesScientificPlanning : Bool) :
    wetlandPlanningPrinciples prioritizesProtection usesScientificPlanning = true ↔ prioritizesProtection = true ∧ usesScientificPlanning = true := by
  cases prioritizesProtection <;> cases usesScientificPlanning <;> decide

example : wetlandPlanningPrinciples true true = true := by decide
example : wetlandPlanningPrinciples true false = false := by decide
example : wetlandPlanningPrinciples false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密河国家湿地公园保护条例»
