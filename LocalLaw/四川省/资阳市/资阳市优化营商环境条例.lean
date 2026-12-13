import Std

/- 《资阳市优化营商环境条例》
资阳市人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市优化营商环境条例»

/- 原文
第四十三条　市、县（区）人民政府依托“互联网＋监管”系统，推进各部门监管业务协同开展，推行远程监管、移动监管、预警防控等非现场监管，加强监管信息的归集、共享和应用，为开展“双随机一公开”监管、重点监管、信用监管、协同监管等提供支撑，实现事前、事中、事后监管相结合，防范化解苗头性和跨行业、跨区域风险。
-/

/- 市、县（区）人民政府的监管信息职责。市、县（区）人民政府依托互联网＋监管系统，推进部门监管业务协同，加强监管信息归集、共享和应用，为本条所列监管工作提供支撑。模型限于信息职责。 -/
structure RegulatoryInformationDuties where
  collection : Bool
  sharing : Bool
  application : Bool

def regulatoryInformationDutiesComplete (duties : RegulatoryInformationDuties) : Bool :=
  duties.collection && duties.sharing && duties.application

theorem informationDutiesRequireAllThree (duties : RegulatoryInformationDuties) :
    regulatoryInformationDutiesComplete duties = true ↔
      duties.collection = true ∧ duties.sharing = true ∧ duties.application = true := by
  simp [regulatoryInformationDutiesComplete, Bool.and_eq_true, and_assoc]

example : regulatoryInformationDutiesComplete ⟨true, true, true⟩ = true := by decide
example : regulatoryInformationDutiesComplete ⟨true, false, true⟩ = false := by decide

/- 原文
第五十一条　公民、法人、其他组织认为地方性法规、规章、规范性文件的内容、程序存在违背国家优化营商环境决策部署、违反法律、法规规定或者明显不适当情形的，有权依法提出书面审查建议，由有关机关依法处理并告知结果。
-/

/- 提出书面审查建议的主体、对象、理由及处理告知职责。公民、法人、其他组织认为所列文件内容或程序存在任一种明示情形，有权依法提出书面审查建议，由有关机关依法处理并告知结果。理由表示建议人的判断。 -/
inductive ReviewApplicant where
  | citizen
  | legalPerson
  | otherOrganization

inductive ReviewInstrument where
  | localRegulation
  | rule
  | normativeDocument

structure BusinessEnvironmentReviewSuggestion where
  applicant : ReviewApplicant
  instrument : ReviewInstrument
  written : Bool
  allegesConflictWithNationalPolicy : Bool
  allegesViolationOfLawOrRegulation : Bool
  allegesManifestInappropriateness : Bool

def fallsWithinReviewSuggestionRule (suggestion : BusinessEnvironmentReviewSuggestion) : Bool :=
  suggestion.written &&
    (suggestion.allegesConflictWithNationalPolicy ||
      suggestion.allegesViolationOfLawOrRegulation ||
      suggestion.allegesManifestInappropriateness)

def reviewAgencyDutyDischarged (suggestion : BusinessEnvironmentReviewSuggestion)
    (lawfullyHandled resultNotified : Bool) : Bool :=
  !fallsWithinReviewSuggestionRule suggestion || (lawfullyHandled && resultNotified)

theorem reviewSuggestionRequiresHandlingAndNotice
    (suggestion : BusinessEnvironmentReviewSuggestion)
    (applicable : fallsWithinReviewSuggestionRule suggestion = true)
    (lawfullyHandled resultNotified : Bool) :
    reviewAgencyDutyDischarged suggestion lawfullyHandled resultNotified = true ↔
      lawfullyHandled = true ∧ resultNotified = true := by
  simp [reviewAgencyDutyDischarged, applicable, Bool.and_eq_true]

example : reviewAgencyDutyDischarged
    ⟨.citizen, .rule, true, false, true, false⟩ true true = true := by decide
example : reviewAgencyDutyDischarged
    ⟨.legalPerson, .normativeDocument, true, false, false, true⟩ true false = false := by decide
example : fallsWithinReviewSuggestionRule
    ⟨.otherOrganization, .localRegulation, false, true, false, false⟩ = false := by decide

end LocalLaw.«四川省».«资阳市».«资阳市优化营商环境条例»
