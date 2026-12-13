import Std

/- 《黄冈市养老服务促进条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2025-06-18，施行日 2025-06-18
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市养老服务促进条例»

/- 原文
第十二条　养老服务设施应当按照公共配套设施和老年人设施的建设标准、设计规范进行建设，符合环境保护、无障碍设施、消防安全、食品安全、卫生防疫、紧急救援等要求。
-/

/- 养老服务设施的建设标准和设计规范。建设养老服务设施须遵守公共配套设施及老年人设施两类建设标准和设计规范。 -/
def facilityConstructionStandardsMet
    (publicConstruction publicDesign elderConstruction elderDesign : Bool) : Bool :=
  publicConstruction && publicDesign && elderConstruction && elderDesign

theorem elderFacilityDesignRequired (publicConstruction publicDesign elderConstruction : Bool) :
    facilityConstructionStandardsMet publicConstruction publicDesign elderConstruction false = false := by
  simp [facilityConstructionStandardsMet]

example : facilityConstructionStandardsMet true true true true = true := by decide
example : facilityConstructionStandardsMet true true true false = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市养老服务促进条例»
