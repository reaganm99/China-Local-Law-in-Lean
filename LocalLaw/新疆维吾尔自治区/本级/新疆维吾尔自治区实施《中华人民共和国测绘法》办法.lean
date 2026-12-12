import Std

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国测绘法》办法»

/- 原文
第八条　县级以上人民政府发展和改革主管部门会同本级人民政府自然资源主管部门，根据本行政区域的基础测绘规划，编制本行政区域的基础测绘年度计划，并分别报上一级主管部门备案。
-/

/- 基础测绘年度计划的部门协作和备案。县级以上发展改革主管部门会同同级自然资源主管部门依据本地规划编制年度计划，并分别向各自上一级主管部门备案。 -/
def annualPlanProcedure (usesLocalPlan jointDrafting developmentFiling resourcesFiling : Bool) :
    Bool :=
  usesLocalPlan && jointDrafting && developmentFiling && resourcesFiling

theorem missingResourcesFilingLeavesPlanProcedureIncomplete
    (usesLocalPlan jointDrafting developmentFiling resourcesFiling : Bool)
    (h : resourcesFiling = false) :
    annualPlanProcedure usesLocalPlan jointDrafting developmentFiling resourcesFiling =
      false := by
  simp [annualPlanProcedure, h]

example : annualPlanProcedure true true true true = true := by decide
example : annualPlanProcedure true true true false = false := by decide

/- 原文
第二十七条　地图的编制、出版、展示、登载、更新和互联网地图服务等活动应当遵守国家和自治区有关地图管理的规定。
除全国性中小学教学地图外，在自治区行政区域内使用的其他中小学教学地图（含教材、教学资料、教学用品中的地图），应当由自治区中小学教学地图审定机构会同自治区人民政府自然资源主管部门组织审定。
-/

/- 第二款规定的中小学教学地图审定。适用于在自治区内使用的中小学教学地图，但全国性中小学教学地图除外。 -/
def regionalTeachingMapReviewRequired (usedInRegion schoolTeachingMap nationwide : Bool) :
    Bool :=
  usedInRegion && schoolTeachingMap && !nationwide

theorem nationalTeachingMapsExcludedFromRegionalReview
    (usedInRegion schoolTeachingMap nationwide : Bool) (h : nationwide = true) :
    regionalTeachingMapReviewRequired usedInRegion schoolTeachingMap nationwide =
      false := by
  simp [regionalTeachingMapReviewRequired, h]

example : regionalTeachingMapReviewRequired true true false = true := by decide
example : regionalTeachingMapReviewRequired true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国测绘法》办法»
