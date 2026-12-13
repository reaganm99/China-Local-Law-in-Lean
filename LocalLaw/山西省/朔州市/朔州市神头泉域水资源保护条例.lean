import Std

/- 《朔州市神头泉域水资源保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-08-04
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市神头泉域水资源保护条例»

/- 原文
第十八条　神头泉域范围内应当坚持实施节水增效、节水减排、节水降损、节水开源，培育节水产业，建设节水设施，推广节水新技术与新工艺，加强取水行为、用水过程的管理和监督。
-/

/- 神头泉域范围内的取水和用水管理、监督。本条同时要求加强取水行为与用水过程的管理和监督。 -/
def satisfiesManagementOversight
    (inSpringArea withdrawalManaged withdrawalSupervised useManaged useSupervised : Bool) : Bool :=
  !inSpringArea || (withdrawalManaged && withdrawalSupervised && useManaged && useSupervised)

theorem missingUseOversightLeavesGap
    (withdrawalManaged withdrawalSupervised useManaged : Bool) :
    satisfiesManagementOversight true withdrawalManaged withdrawalSupervised useManaged false = false := by
  simp [satisfiesManagementOversight]

example : satisfiesManagementOversight true true true true true = true := by decide
example : satisfiesManagementOversight true true false true true = false := by decide

/- 原文
第二十一条　神头泉域范围内应当采取绿化造林、生态护岸、水生物净化等措施保持水土、涵养水源，促进神头泉域生态自然修复。
-/

/- 神头泉域范围内自然修复的列举措施。绿化造林、生态护岸和水生物净化是本条列举的措施，其他措施留作条文开放列举处理。 -/
def hasListedRestorationMeasure
    (inSpringArea afforestation ecologicalBankProtection aquaticPurification : Bool) : Bool :=
  inSpringArea && (afforestation || ecologicalBankProtection || aquaticPurification)

theorem bankProtectionIsListedMeasure (afforestation aquaticPurification : Bool) :
    hasListedRestorationMeasure true afforestation true aquaticPurification = true := by
  simp [hasListedRestorationMeasure]

example : hasListedRestorationMeasure true true false false = true := by decide
example : hasListedRestorationMeasure false true true true = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市神头泉域水资源保护条例»
