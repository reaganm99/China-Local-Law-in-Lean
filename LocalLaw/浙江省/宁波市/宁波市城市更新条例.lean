import Std

/- 《宁波市城市更新条例》
宁波市人民代表大会常务委员会 · 索引公布日 2026-06-12，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城市更新条例»

/- 原文
第二十五条　对多个城市更新项目或者区域综合类城市更新项目，市、区（县、市）人民政府可以根据城市更新专项规划和片区策划，确定有关部门、街道办事处、镇（乡）人民政府、市场主体等，统筹推进更新意愿达成、资源整合、项目实施等工作。
-/

/- 第二十五条统筹推进。市、区（县、市）政府可以依据城市更新专项规划和片区策划对多个项目或者区域综合类项目确定统筹推进主体。 -/
def mayDesignateCoordinators (multipleProjects regionalComprehensive : Bool)
    (basedOnSpecialPlan basedOnAreaScheme : Bool) : Bool :=
  (multipleProjects || regionalComprehensive) && basedOnSpecialPlan && basedOnAreaScheme

theorem coordinationForEitherProjectScope (multipleProjects regionalComprehensive : Bool) :
    mayDesignateCoordinators multipleProjects regionalComprehensive true true =
      (multipleProjects || regionalComprehensive) := by
  simp [mayDesignateCoordinators]

example : mayDesignateCoordinators false true true true = true := by decide
example : mayDesignateCoordinators true false true false = false := by decide
example : mayDesignateCoordinators false false true true = false := by decide

/- 原文
第三十四条　城市更新中难以独立开发的边角地、夹心地、插花地等零星建设用地，符合国土空间规划和低效产业用地再开发条件的，经区（县、市）人民政府批准，可以和邻宗低效产业用地一并更新开发，按照低效用地有关规定办理供地手续。
-/

/- 第三十四条零星建设用地并宗更新。难以独立开发的零星建设用地须符合国土空间规划和低效产业用地再开发条件，并取得区（县、市）政府批准，方可与邻宗低效产业用地一并更新。 -/
def mayJointlyRenew (scatteredParcel difficultToDevelopIndependently adjacentLowEfficiencyLand
    spatialPlanConforming meetsRedevelopmentConditions districtGovernmentApproved : Bool) : Bool :=
  scatteredParcel && difficultToDevelopIndependently && adjacentLowEfficiencyLand &&
    spatialPlanConforming && meetsRedevelopmentConditions && districtGovernmentApproved

theorem jointRenewalRequiresBothLandConditions (spatialPlanConforming meetsRedevelopmentConditions : Bool) :
    mayJointlyRenew true true true spatialPlanConforming meetsRedevelopmentConditions true =
      (spatialPlanConforming && meetsRedevelopmentConditions) := by
  simp [mayJointlyRenew]

example : mayJointlyRenew true true true true true true = true := by decide
example : mayJointlyRenew true true true true true false = false := by decide
example : mayJointlyRenew true true true false true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市城市更新条例»
