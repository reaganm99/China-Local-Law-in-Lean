import Std

/- 《保定市城市更新条例》
保定市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2024-12-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
-/

namespace LocalLaw.«河北省».«保定市».«保定市城市更新条例»

/- 原文
第十一条　市、县级人民政府城市更新主管部门会同有关部门编制城市更新单元策划方案，报本级人民政府批准。
城市更新单元策划方案以城市更新规划为指引，综合考虑未来发展定位、存量更新资源、公共要素配置、空间布局等因素，确定更新总量控制、规划调整建议、更新项目划定等相关内容。
城市更新单元作为具备城市更新价值相对成片的区域，可以包含一个或者多个更新项目。
-/

/- 第三款更新项目数量。一个城市更新单元可以包含一个或者多个更新项目 -/
def updateUnitProjectCountAllowed (projects : Nat) : Prop :=
  1 ≤ projects

theorem addingAnUpdateProjectPreservesPositiveCount (projects : Nat)
    (h : updateUnitProjectCountAllowed projects) :
    updateUnitProjectCountAllowed (projects + 1) := by
  unfold updateUnitProjectCountAllowed at *
  omega

example : updateUnitProjectCountAllowed 2 := by
  unfold updateUnitProjectCountAllowed
  decide

example : ¬ updateUnitProjectCountAllowed 0 := by
  unfold updateUnitProjectCountAllowed
  decide

/- 原文
第三十四条　在符合规划且不改变用地主体的条件下，利用存量房产、土地资源用于发展国家、本省和本市支持的新产业、新业态的，在纳入城市更新年度实施计划后，可享受按原用途、原权利类型使用土地的五年过渡期政策。
对改造项目中已批未用边角地、夹心地、插花地等三亩以下的零星土地，可与周边用地整合实施。在符合国土空间规划且不影响风貌的前提下，改造项目可增加用地功能的兼容性。
-/

/- 第一款五年过渡期资格。符合规划且用地主体不变，利用存量房产或土地资源发展受支持的新产业新业态并纳入年度实施计划时，可以享受五年过渡期 -/
def fiveYearTransitionEligible (planningCompliant sameLandUser usesExistingResources
    supportedNewIndustryOrFormat inAnnualPlan : Bool) : Bool :=
  planningCompliant && sameLandUser && usesExistingResources &&
    supportedNewIndustryOrFormat && inAnnualPlan

theorem transitionRequiresAnnualPlan (planning sameUser existing supported : Bool) :
    fiveYearTransitionEligible planning sameUser existing supported false = false := by
  simp [fiveYearTransitionEligible]

example : fiveYearTransitionEligible true true true true true = true := by decide
example : fiveYearTransitionEligible true false true true true = false := by decide

end LocalLaw.«河北省».«保定市».«保定市城市更新条例»


/- 《保定市城市更新条例》
保定市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2024-12-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
-/

namespace LocalLaw.«河北省».«保定市».«保定市城市更新条例».Extra26

/- 原文
第二十六条　在城市更新活动中，应当按照海绵城市、韧性城市建设要求，提高城市防涝、防洪、防疫、防灾和应急避险等能力。
-/

/- 更新能力建设。城市更新依照海绵城市、韧性城市建设要求，提高防涝、防洪、防疫、防灾及应急避险等能力。 -/
def urbanRenewalCapacity (spongeCityRequirements resilientCityRequirements improvesWaterloggingPrevention improvesFloodPrevention improvesEpidemicPrevention improvesDisasterPrevention improvesEmergencyAvoidance : Bool) : Bool :=
  spongeCityRequirements && resilientCityRequirements && improvesWaterloggingPrevention && improvesFloodPrevention && improvesEpidemicPrevention && improvesDisasterPrevention && improvesEmergencyAvoidance

theorem urbanRenewalCapacityIff (spongeCityRequirements resilientCityRequirements improvesWaterloggingPrevention improvesFloodPrevention improvesEpidemicPrevention improvesDisasterPrevention improvesEmergencyAvoidance : Bool) :
    urbanRenewalCapacity spongeCityRequirements resilientCityRequirements improvesWaterloggingPrevention improvesFloodPrevention improvesEpidemicPrevention improvesDisasterPrevention improvesEmergencyAvoidance = true ↔ spongeCityRequirements = true ∧ resilientCityRequirements = true ∧ improvesWaterloggingPrevention = true ∧ improvesFloodPrevention = true ∧ improvesEpidemicPrevention = true ∧ improvesDisasterPrevention = true ∧ improvesEmergencyAvoidance = true := by
  simp [urbanRenewalCapacity, Bool.and_eq_true, and_assoc]

example : urbanRenewalCapacity true true true true true true true = true := by decide
example : urbanRenewalCapacity false true true true true true true = false := by decide
example : urbanRenewalCapacity true false true true true true true = false := by decide
example : urbanRenewalCapacity true true false true true true true = false := by decide
example : urbanRenewalCapacity true true true false true true true = false := by decide
example : urbanRenewalCapacity true true true true false true true = false := by decide
example : urbanRenewalCapacity true true true true true false true = false := by decide
example : urbanRenewalCapacity true true true true true true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市城市更新条例».Extra26
