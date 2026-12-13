import Std

/- 《辽宁省大伙房饮用水水源保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省大伙房饮用水水源保护条例»

/- 原文
第十一条　准保护区所在地的市、县人民政府应当建立节水减污机制，推进循环经济和清洁生产，严格限制高污染、高耗水、高排放行业发展，限期淘汰严重污染水环境的生产技术、工艺、设备和产品。
对准保护区内的超过国家或者省规定的污染物排放标准和总量控制指标的企业，以及使用有毒、有害原料进行生产或者在生产中排放有毒、有害物质的企业，按照国家有关规定实施强制性清洁生产审核。审核结果应当报告所在地生态环境主管部门，作为核定企业水污染物排放总量控制指标的依据。
除污染防治项目外，在准保护区内重点水污染物排放总量超过区域总量控制指标的，生态环境主管部门暂停审批该区域新建项目的环境影响评价文件。
-/

/- 重点水污染物区域排放超限时的环评暂停审批。以准保护区、区域排放总量超限和项目性质限定暂停审批的情形 -/
def article11SuspendNewProjectEIA (inQuasiProtectionArea aboveRegionalCap newProject pollutionControlProject : Bool) : Bool :=
  inQuasiProtectionArea && aboveRegionalCap && newProject && !pollutionControlProject

theorem article11_pollution_control_exception (inArea aboveCap newProject : Bool) :
    article11SuspendNewProjectEIA inArea aboveCap newProject true = false := by
  simp [article11SuspendNewProjectEIA]

example : article11SuspendNewProjectEIA true true true false = true := by decide
example : article11SuspendNewProjectEIA true true true true = false := by decide
example : article11SuspendNewProjectEIA false true true false = false := by decide
example : article11SuspendNewProjectEIA true false true false = false := by decide

/- 原文
第十二条　二级保护区及准保护区所在地的市、县人民政府应当建立经济社会与生态文明相协调的发展模式，鼓励和引导群众转变生产生活方式，建立生态型产业体系，发展绿色、有机农业，制定绿色、有机农业区域发展规划，推广生物防治病虫害等先进的农业生产技术，实施农药、化肥减施工程，减少种植业水污染物排放。
二级保护区及准保护区所在地的市、县人民政府应当推广循环水养殖、不投饵料养殖等生态养殖技术，在准保护区建立生态养殖区，减少水产养殖业污染。
-/

/- 市、县人民政府制定绿色有机农业区域发展规划的地域范围。范围涵盖二级保护区与准保护区所在地的市、县人民政府 -/
def article12RegionalPlanningDuty (cityGovernment countyGovernment secondTierLocation quasiProtectionLocation : Bool) : Bool :=
  (cityGovernment || countyGovernment) && (secondTierLocation || quasiProtectionLocation)

theorem article12_planning_jurisdiction (city county secondTier quasi : Bool)
    (h : article12RegionalPlanningDuty city county secondTier quasi = true) :
    (city = true ∨ county = true) ∧ (secondTier = true ∨ quasi = true) := by
  simpa [article12RegionalPlanningDuty, Bool.and_eq_true, Bool.or_eq_true] using h

example : article12RegionalPlanningDuty true false true false = true := by decide
example : article12RegionalPlanningDuty false true false true = true := by decide
example : article12RegionalPlanningDuty true false false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省大伙房饮用水水源保护条例»
