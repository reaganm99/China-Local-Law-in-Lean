import Std

/- 《内蒙古自治区动物防疫条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区动物防疫条例»

/- 原文
第三条　旗县级以上人民政府对动物防疫工作实行统一领导，将动物防疫工作纳入国民经济和社会发展规划及年度计划，加强基层动物防疫队伍和动物防疫基础设施建设，建立健全动物防疫体系，制定并组织实施动物疫病防治规划。
苏木乡镇人民政府、街道办事处应当充分发挥综合保障和技术推广机构的作用，配备与本辖区养殖规模相适应的动物防疫人员，组织群众做好动物疫病预防与控制工作，嘎查村民委员会、居民委员会予以协助。
-/

/- 第一款纳入规划和年度计划的职责。对旗县级以上人民政府，国民经济和社会发展规划与年度计划均应纳入动物防疫工作。 -/
def animalHealthPlanningDutyMet (countyLevelOrHigher inDevelopmentPlan inAnnualPlan :
    Bool) : Bool :=
  !countyLevelOrHigher || (inDevelopmentPlan && inAnnualPlan)

theorem developmentPlanAloneLeavesDutyUnmet :
    animalHealthPlanningDutyMet true true false = false := by decide

example : animalHealthPlanningDutyMet true true true = true := by decide
example : animalHealthPlanningDutyMet true false true = false := by decide
example : animalHealthPlanningDutyMet false false false = true := by decide

/- 原文
第四条　旗县级以上人民政府农牧主管部门负责本行政区域的动物防疫及其监督管理工作。
旗县级以上人民政府发展和改革、公安机关、财政、生态环境、交通运输、卫生健康、市场监督管理、林业和草原等部门，按照各自职责做好动物防疫相关工作。
-/

/- 第一款农牧主管部门的辖区监督管理职责。旗县级以上人民政府农牧主管部门负责本行政区域内的监督管理。 -/
def hasAnimalHealthSupervisionDuty (countyLevelOrHigher agricultureDepartment
    withinJurisdiction : Bool) : Bool :=
  countyLevelOrHigher && agricultureDepartment && withinJurisdiction

theorem supervisionDutyLimitedToOwnArea (atRequiredLevel agricultural : Bool) :
    hasAnimalHealthSupervisionDuty atRequiredLevel agricultural false = false := by
  simp [hasAnimalHealthSupervisionDuty]

example : hasAnimalHealthSupervisionDuty true true true = true := by decide
example : hasAnimalHealthSupervisionDuty true false true = false := by decide
example : hasAnimalHealthSupervisionDuty false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区动物防疫条例»
