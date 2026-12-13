import Std

/- 《天津市法律援助若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
-/

namespace LocalLaw.«天津市».«本级».«天津市法律援助若干规定»

/- 原文
第十一条　本市加强与北京市、河北省以及其他地区的法律援助交流合作，鼓励和支持法律援助机构在案件办理和质量评估、人员培训、业务交流、宣传教育等方面深化区域协作，提高法律援助服务水平。
-/

/- 法律援助机构跨地区协作。支持与列明地区协作办案、质量评估、培训及业务宣传等 -/
def regionalLegalAidCollaboration (legalAidInstitution regionalCooperation caseHandling qualityEvaluation staffTraining communicationOrEducation : Bool) : Bool :=
  legalAidInstitution && regionalCooperation && (caseHandling || qualityEvaluation || staffTraining || communicationOrEducation)

theorem regionalLegalAidCollaborationBoundary :
    regionalLegalAidCollaboration true true true true true true = true ∧ regionalLegalAidCollaboration true false true true true true = false := by decide

example : regionalLegalAidCollaboration true true true true true true = true := by decide
example : regionalLegalAidCollaboration true false true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市法律援助若干规定»
