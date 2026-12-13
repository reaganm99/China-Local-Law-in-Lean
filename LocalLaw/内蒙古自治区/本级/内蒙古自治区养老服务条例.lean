import Std

/- 《内蒙古自治区养老服务条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-11-16，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区养老服务条例»

/- 原文
第十条　盟行政公署、设区的市人民政府和旗县级人民政府民政部门应当会同同级自然资源、住房和城乡建设等部门，根据国土空间规划，统筹考虑人口、公共服务资源、养老服务需求等因素，编制养老服务设施规划，报本级人民政府批准实施。
-/

/- 养老服务设施规划。民政部门应会同同级有关部门，根据国土空间规划统筹人口、公共服务资源及养老服务需求等因素编制设施规划，报本级政府批准实施。模型检验原文明列的因素和程序。 -/
def listedFacilityPlanRequirements (jointPreparation basedOnSpatialPlan populationConsidered
    resourcesConsidered needsConsidered approvedBySameLevelGovernment : Bool) : Bool :=
  jointPreparation && basedOnSpatialPlan && populationConsidered && resourcesConsidered &&
    needsConsidered && approvedBySameLevelGovernment

theorem planWithoutApprovalFails :
    listedFacilityPlanRequirements true true true true true false = false := by decide

example : listedFacilityPlanRequirements true true true true true true = true := by decide
example : listedFacilityPlanRequirements true true true false true true = false := by decide

/- 原文
第七十九条　违反本条例第六十六条规定，未依法办理登记等相关手续开展养老服务活动的，由旗县级以上人民政府民政、市场监督管理等部门依法处理。
-/

/- 养老服务活动登记等手续。违反第六十六条，未依法办理登记等相关手续并开展养老服务活动的，由旗县级以上民政、市场监督管理等部门依法处理。 -/
def article79HandlingTriggered (conductsElderCareActivity requiredFormalitiesCompleted : Bool) : Bool :=
  conductsElderCareActivity && !requiredFormalitiesCompleted

theorem noActivityDoesNotTriggerArticle79 (completed : Bool) :
    article79HandlingTriggered false completed = false := by cases completed <;> decide

example : article79HandlingTriggered true false = true := by decide
example : article79HandlingTriggered true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区养老服务条例»
