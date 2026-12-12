import Std

/- 《无锡市预防职务犯罪条例》
无锡市人民代表大会常务委员会 · 施行日 2001-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市预防职务犯罪条例»

/- 原文
第十七条　国家工作人员及其他公民有权对预防职务犯罪工作提出建议，有权对单位的制度不健全、管理混乱等现象提出批评意见。有关单位对建议或者批评意见应当研究处理。
-/

/- 有关单位处理意见的义务。公民提出预防建议或针对制度管理问题提出批评的，有关单位应当研究处理 -/
def opinionHandlingRequired (concernedUnit preventionSuggestion managementCriticism : Bool) : Bool :=
  concernedUnit && (preventionSuggestion || managementCriticism)

theorem opinionTriggersHandling (suggestion criticism : Bool) :
    opinionHandlingRequired true suggestion criticism = true ↔
      suggestion = true ∨ criticism = true := by
  cases suggestion <;> cases criticism <;> decide

example : opinionHandlingRequired true false true = true := by decide
example : opinionHandlingRequired false true true = false := by decide

/- 原文
第二十三条　公民、法人或者其他组织发现涉嫌职务犯罪的行为，有权向检察机关举报。检察机关应当受理并调查处理。
-/

/- 向检察机关举报的权利。发现涉嫌职务犯罪后，公民、法人或其他组织都有权向检察机关举报 -/
inductive OffenseReporter where
  | citizen | legalPerson | otherOrganization

def canReportSuspectedOffense (reporter : OffenseReporter)
    (discoveredSuspectedOffense toProcuratorate : Bool) : Bool :=
  match reporter with
  | .citizen | .legalPerson | .otherOrganization =>
    discoveredSuspectedOffense && toProcuratorate

theorem listedReportersUseSameReportConditions (reporter : OffenseReporter)
    (discoveredSuspectedOffense toProcuratorate : Bool) :
    canReportSuspectedOffense reporter discoveredSuspectedOffense toProcuratorate = true ↔
      discoveredSuspectedOffense = true ∧ toProcuratorate = true := by
  cases reporter <;> cases discoveredSuspectedOffense <;> cases toProcuratorate <;> decide

example : canReportSuspectedOffense .legalPerson true true = true := by decide
example : canReportSuspectedOffense .otherOrganization false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市预防职务犯罪条例»
