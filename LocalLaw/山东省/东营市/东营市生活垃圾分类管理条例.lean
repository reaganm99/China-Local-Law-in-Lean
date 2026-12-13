import Std

/- 《东营市生活垃圾分类管理条例》
东营市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
-/

namespace LocalLaw.«山东省».«东营市».«东营市生活垃圾分类管理条例»

/- 原文
第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，促进生活垃圾减量化、资源化和无害化。
-/

/- 生活垃圾分类管理原则。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article3Applicable (governmentPromotion universalParticipation urbanRuralCoordination localAdaptation simpleImplementation : Bool) : Bool :=
  governmentPromotion && universalParticipation && urbanRuralCoordination && localAdaptation && simpleImplementation

theorem article3_without_localAdaptation_fails (governmentPromotion universalParticipation urbanRuralCoordination simpleImplementation : Bool) :
    article3Applicable governmentPromotion universalParticipation urbanRuralCoordination false simpleImplementation = false := by
  simp [article3Applicable, Bool.and_assoc]

example : article3Applicable true true true true true = true := by decide
example : article3Applicable true true true false true = false := by decide

end LocalLaw.«山东省».«东营市».«东营市生活垃圾分类管理条例»
