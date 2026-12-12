import Std

/- 《黄南藏族自治州平安建设条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2024-10-29，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州平安建设条例»

/- 原文
第六条　平安建设实行目标管理责任制。机关、团体、企业事业单位以及其他组织，应当根据工作职责，明确工作目标，确定工作任务、责任部门和责任人。
-/

/- 目标管理责任制。适用组织应根据工作职责明确目标并确定任务、责任部门和责任人。 -/
def hasResponsibilityPlan
    (setsGoals setsTasks namesDepartment namesPerson : Bool) : Bool :=
  setsGoals && setsTasks && namesDepartment && namesPerson

theorem missingResponsiblePersonFails (goals tasks department : Bool) :
    hasResponsibilityPlan goals tasks department false = false := by
  simp [hasResponsibilityPlan]

example : hasResponsibilityPlan true true true true = true := by decide
example : hasResponsibilityPlan true true false true = false := by decide

/- 原文
第七条　自治州、县（市）人民政府应当将平安建设纳入国民经济和社会发展规划，为平安建设提供必要的经费保障。
-/

/- 自治州、县（市）人民政府的规划与经费职责。政府应将平安建设纳入国民经济和社会发展规划，并提供必要经费保障。 -/
def meetsPlanningAndFundingDuties
    (includedInDevelopmentPlan necessaryFundingProvided : Bool) : Bool :=
  includedInDevelopmentPlan && necessaryFundingProvided

theorem fundingAloneInsufficient :
    meetsPlanningAndFundingDuties false true = false := by decide

example : meetsPlanningAndFundingDuties true true = true := by decide
example : meetsPlanningAndFundingDuties true false = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州平安建设条例»
