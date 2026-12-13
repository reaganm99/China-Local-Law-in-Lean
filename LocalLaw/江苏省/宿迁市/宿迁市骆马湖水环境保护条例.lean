import Std

/- 《宿迁市骆马湖水环境保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市骆马湖水环境保护条例»

/- 原文
第二条　本条例适用于本市骆马湖水环境保护区域内的水污染防治、水生态修复以及水环境监督管理等活动。
前款所称骆马湖水环境保护区域（以下简称骆马湖区域），包括骆马湖水体、湖中岛、湖滩地、堤防及护堤地、中运河宿迁船闸至皂河船闸段南堤与骆马湖南岸的围合区（以下简称骆马湖湖区）及其东岸汇水区。骆马湖保护区域的界桩和标识牌由市人民政府设置，并向社会公布。
法律、法规对骆马湖水环境保护另有规定的，适用其规定。
-/

/- 保护区域内的条例适用。对保护区域内的水污染防治、水生态修复和水环境监督管理，法律、法规另有规定的适用其规定 -/
inductive LakeLocation where
  | waterBody | island | lakeBeach | embankmentAndProtectionLand | enclosedArea | easternCatchment
  | outside
  deriving DecidableEq

inductive LakeActivity where
  | pollutionControl | ecologicalRestoration | environmentalSupervision | other
  deriving DecidableEq

inductive LakeRuleScope where
  | ordinance | specialProvision | unclassified
  deriving DecidableEq

def lakeRuleScope (location : LakeLocation) (activity : LakeActivity)
    (hasSpecialProvision : Bool) : LakeRuleScope :=
  if location = .outside ∨ activity = .other then .unclassified
  else if hasSpecialProvision then .specialProvision
  else .ordinance

theorem restorationSpecialRule {location : LakeLocation}
    (inside : location ≠ .outside) :
    lakeRuleScope location .ecologicalRestoration true = .specialProvision := by
  simp [lakeRuleScope, inside]

example : lakeRuleScope .easternCatchment .pollutionControl false = .ordinance := by decide
example : lakeRuleScope .island .environmentalSupervision true = .specialProvision := by decide
example : lakeRuleScope .outside .pollutionControl false = .unclassified := by decide

/- 原文
第十条　骆马湖区域内的产业布局应当符合水环境质量改善目标，不得超过生态系统和资源环境的承载能力。
市人民政府组织生态环境等部门根据省下达的重点水污染物排放总量控制指标，结合骆马湖区域水环境质量改善目标，制定并组织实施重点水污染物排放总量控制指标的分解方案和削减计划，督促相关企业事业单位遵守分解落实到本单位的重点污染物排放总量控制指标。
-/

/- 骆马湖区域产业布局。布局须符合水环境质量改善目标并且不超过生态系统和资源环境各自的承载能力 -/
def lakeIndustrialLayoutComplies
    (meetsWaterQualityGoal withinEcosystemCapacity withinResourceEnvironmentCapacity : Bool) :
    Bool :=
  meetsWaterQualityGoal && withinEcosystemCapacity && withinResourceEnvironmentCapacity

theorem industrialLayoutRequirements (goal ecosystem resources : Bool) :
    lakeIndustrialLayoutComplies goal ecosystem resources = true ↔
      goal = true ∧ ecosystem = true ∧ resources = true := by
  simp [lakeIndustrialLayoutComplies, Bool.and_eq_true, and_assoc]

example : lakeIndustrialLayoutComplies true true true = true := by decide
example : lakeIndustrialLayoutComplies true false true = false := by decide
example : lakeIndustrialLayoutComplies true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市骆马湖水环境保护条例»


/- 《宿迁市骆马湖水环境保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市骆马湖水环境保护条例».Extra6

/- 原文
第六条　本市根据依法批准的流域水生态环境保护规划和实际需要，会商徐州市编制本行政区域的骆马湖水生态环境保护规划，明确水环境质量改善目标和各部门在水生态环境保护中的职责。
-/

/- 骆马湖水生态环境保护规划。本市依依法批准的流域规划和实际需要，会商徐州市编制本行政区域规划，并明确改善目标和部门职责。 -/
def waterProtectionPlanningCompliant
    (basedOnApprovedBasinPlan addressesActualNeeds consultedXuzhou
      preparedForLocalArea specifiesImprovementTargets specifiesDepartmentDuties : Bool) : Bool :=
  basedOnApprovedBasinPlan && addressesActualNeeds && consultedXuzhou &&
    preparedForLocalArea && specifiesImprovementTargets && specifiesDepartmentDuties

theorem planningRequiresConsultation :
    waterProtectionPlanningCompliant true true false true true true = false := by decide

example : waterProtectionPlanningCompliant true true true true true true = true := by decide
example : waterProtectionPlanningCompliant true true true true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市骆马湖水环境保护条例».Extra6
