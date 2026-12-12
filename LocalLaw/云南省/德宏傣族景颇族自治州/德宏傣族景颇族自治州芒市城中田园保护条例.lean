import Std

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州芒市城中田园保护条例»

/- 原文
第十一条　芒市人民政府应当编制《芒市城中田园保护规划》，经自治州人民政府批准后组织实施。经批准的规划应当向社会公布。
经批准的规划不得擅自修改。因保护和建设确需修改的，应当按照批准权限和程序办理。
-/

/- 保护规划的修改。经批准的规划因保护或建设确需修改的，应按批准权限和程序办理。 -/
def approvedPlanRevisionMeetsConditions
    (neededForProtection neededForConstruction properAuthority properProcedure : Bool) : Bool :=
  (neededForProtection || neededForConstruction) && properAuthority && properProcedure

theorem approvedPlanRevisionNeedsProcedure (protection construction authority : Bool) :
    approvedPlanRevisionMeetsConditions protection construction authority false = false := by
  simp [approvedPlanRevisionMeetsConditions]

example : approvedPlanRevisionMeetsConditions false true true true = true := by decide
example : approvedPlanRevisionMeetsConditions true false false true = false := by decide
example : approvedPlanRevisionMeetsConditions false false true true = false := by decide

/- 原文
第十八条　保护区周边的村寨、社区的生活垃圾、污水，应当进行集中收集、转运，实行无害化处理。
-/

/- 周边生活垃圾和污水处理。保护区周边村寨、社区的生活垃圾和污水应集中收集、转运，并进行无害化处理。 -/
def perimeterWasteHandled
    (centralizedCollection transferred harmlessTreatment : Bool) : Bool :=
  centralizedCollection && transferred && harmlessTreatment

theorem perimeterWasteNeedsHarmlessTreatment (treated : Bool) :
    perimeterWasteHandled true true treated = treated := by
  rfl

example : perimeterWasteHandled true true true = true := by decide
example : perimeterWasteHandled true true false = false := by decide
example : perimeterWasteHandled false true true = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州芒市城中田园保护条例»
