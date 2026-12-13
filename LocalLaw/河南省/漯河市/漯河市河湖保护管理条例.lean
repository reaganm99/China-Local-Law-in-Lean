import Std

/- 《漯河市河湖保护管理条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市河湖保护管理条例»

/- 原文
第十二条　河湖保护与管理规划应当包括河湖现状分析，水域岸线空间管控、防洪、供水、生态环境保护、水资源消耗总量和强度的总体要求，保护和治理目标、任务和措施以及责任主体，允许或者限制、禁止开发利用等内容。
-/

/- 规划内容。规划应记载现状分析、各项总体要求、保护治理目标任务措施及责任主体和开发利用管控。 -/
def requiredContents (currentAnalysis shoreline floodControl waterSupply ecologicalProtection
    consumptionTotal consumptionIntensity objectives tasks measures responsibleParties developmentControls : Bool) : Bool :=
  currentAnalysis && shoreline && floodControl && waterSupply && ecologicalProtection &&
    consumptionTotal && consumptionIntensity && objectives && tasks && measures &&
    responsibleParties && developmentControls

theorem missingResponsiblePartiesFails (currentAnalysis shoreline floodControl waterSupply
    ecologicalProtection consumptionTotal consumptionIntensity objectives tasks measures developmentControls : Bool) :
    requiredContents currentAnalysis shoreline floodControl waterSupply ecologicalProtection
      consumptionTotal consumptionIntensity objectives tasks measures false developmentControls = false := by
  simp [requiredContents]

example : requiredContents true true true true true true true true true true true true = true := by decide
example : requiredContents true true true true true true true true true true false true = false := by decide

/- 原文
第三十七条　河湖长未依法履行职责，造成严重后果的，根据情节轻重，依法给予处分。
-/

/- 依法处分的条件。河湖长未依法履职且造成严重后果的，依情节轻重依法给予处分。 -/
def disciplinaryTrigger (riverLakeChief failedLegalDuties causedSeriousConsequences : Bool) : Bool :=
  riverLakeChief && failedLegalDuties && causedSeriousConsequences

theorem noSeriousConsequencesNoTrigger (riverLakeChief failedLegalDuties : Bool) :
    disciplinaryTrigger riverLakeChief failedLegalDuties false = false := by
  simp [disciplinaryTrigger]

example : disciplinaryTrigger true true true = true := by decide
example : disciplinaryTrigger true true false = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市河湖保护管理条例»
