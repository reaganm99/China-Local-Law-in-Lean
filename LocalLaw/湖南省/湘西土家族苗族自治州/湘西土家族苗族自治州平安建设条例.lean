import Std

/- 《湘西土家族苗族自治州平安建设条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2024-02-22，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2d1cd4d3e52
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州平安建设条例»

/- 原文
第二条　州、县市平安建设组织协调机构在同级党委的领导下，负责本行政区域内平安建设的统筹协调、服务指导、监督检查工作，可以确定有关部门和单位作为平安建设成员单位。成员单位根据职责分工，开展平安建设工作。
-/

/- 第一句组织协调机构的行政职责。州、县市组织协调机构在同级党委领导下负责统筹协调、服务指导和监督检查 -/
def coordinationDutiesMet (coordination guidance inspection : Bool) : Bool :=
  coordination && guidance && inspection

theorem inspectionRequiredDespiteCoordinationAndGuidance (inspection : Bool) :
    coordinationDutiesMet true true inspection = true → inspection = true := by
  simp [coordinationDutiesMet]

example : coordinationDutiesMet true true true = true := by decide
example : coordinationDutiesMet true true false = false := by decide

/- 原文
第三条　州、县市人民政府应当履行平安建设职责，将平安建设纳入国民经济和社会发展规划，所需经费纳入同级财政预算；应当完善社会治安整体防控体系建设，建立健全社会治安防控运行机制。
乡镇人民政府（街道办事处）负责本辖区内平安建设工作，明确专门机构或人员承担具体工作。
村民委员会（居民委员会）协助乡镇人民政府（街道办事处）开展平安建设工作，鼓励将平安建设纳入村规民约、居民公约。
-/

/- 第一款规划和预算。州、县市人民政府应当将有关工作纳入国民经济和社会发展规划，并将所需经费纳入同级财政预算 -/
def planAndBudgetMet (inDevelopmentPlan inSameLevelBudget _inOtherLevelBudget : Bool) :
    Bool :=
  inDevelopmentPlan && inSameLevelBudget

theorem otherLevelBudgetCannotSubstitute (inDevelopmentPlan : Bool) :
    planAndBudgetMet inDevelopmentPlan false true = false := by
  simp [planAndBudgetMet]

example : planAndBudgetMet true true false = true := by decide
example : planAndBudgetMet true false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州平安建设条例»
