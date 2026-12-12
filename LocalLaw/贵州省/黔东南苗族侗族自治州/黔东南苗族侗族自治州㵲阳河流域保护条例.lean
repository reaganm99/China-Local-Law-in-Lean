import Std

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
黔东南苗族侗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州㵲阳河流域保护条例»

/- 原文
第九条　州、流域内县级人民政府应当将㵲阳河流域管理保护纳入国民经济和社会发展计划，将㵲阳河流域管理保护经费列入同级政府财政预算。
-/

/- 州及流域内县级政府。管理保护同时纳入发展计划和同级财政预算 -/
def planningAndBudget (inPlan inBudget : Bool) : Bool :=
  inPlan && inBudget

theorem missingBudget (inPlan : Bool) : planningAndBudget inPlan false = false := by
  cases inPlan <;> decide

example : planningAndBudget true true = true := by decide
example : planningAndBudget true false = false := by decide

/- 原文
第二十四条　出让地块涉及㵲阳河管理范围的，规划行政主管部门在出具规划指标时，应当符合国土空间规划和㵲阳河流域专项规划，并将㵲阳河流域保护综合规划和专项规划的相关要求纳入项目用地规划设计条件，自然资源主管部门应当在土地使用权出让合同中明确建设要求。不符合规划条件的，不能办理用地预审和规划许可。
-/

/- 涉及㵲阳河管理范围的出让地块。不符合规划条件时不得办理用地预审和规划许可 -/
def processingBlocked (inRiverManagementArea meetsPlanningConditions : Bool) : Bool :=
  inRiverManagementArea && !meetsPlanningConditions

theorem planningFailureBlocks : processingBlocked true false = true := by decide

example : processingBlocked true true = false := by decide
example : processingBlocked true false = true := by decide

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州㵲阳河流域保护条例»
