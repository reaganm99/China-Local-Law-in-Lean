import Std

/- 《山西省旅游发展促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
-/

namespace LocalLaw.«山西省».«本级».«山西省旅游发展促进条例»

/- 原文
第三条　旅游业发展坚持中国共产党的领导，贯彻新发展理念，坚持守正创新、提质增效、融合发展，统筹政府与市场、供给与需求、保护与开发、国内与国际、发展与安全，实现社会效益、经济效益和生态效益相统一。
-/

/- 条末三类效益统一。以社会、经济、生态效益均纳入统一目标为本模型的合取检验 -/
def unifiedTourismBenefits (social economic ecological : Bool) : Bool :=
  social && economic && ecological

theorem missingEcologicalBenefitFails (social economic : Bool) :
    unifiedTourismBenefits social economic false = false := by
  cases social <;> cases economic <;> rfl

example : unifiedTourismBenefits true true true = true := rfl
example : unifiedTourismBenefits true true false = false := rfl

end LocalLaw.«山西省».«本级».«山西省旅游发展促进条例»
