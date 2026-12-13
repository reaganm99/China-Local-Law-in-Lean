import Std

/- 《包头市义务植树条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市义务植树条例»

/- 原文
第十条　市人民政府林业和草原行政主管部门根据市林业和草原发展规划，制定市义务植树年度实施计划。
旗县区人民政府林业和草原行政主管部门根据市义务植树年度实施计划和本级林业和草原发展规划，制定本级义务植树年度实施计划，明确义务植树任务。
-/

/- 第二款。旗县区年度实施计划应以市年度实施计划和本级林草发展规划为依据，并明确植树任务。 -/
def countyPlantingPlanMeetsRequirements (usesCityPlan usesLocalForestryPlan statesTasks : Bool) : Bool :=
  usesCityPlan && usesLocalForestryPlan && statesTasks

theorem countyPlanHasBothBasesAndTasks (cityPlan localPlan tasks : Bool)
    (h : countyPlantingPlanMeetsRequirements cityPlan localPlan tasks = true) :
    cityPlan = true ∧ localPlan = true ∧ tasks = true := by
  cases cityPlan <;> cases localPlan <;> cases tasks <;> simp_all [countyPlantingPlanMeetsRequirements]

example : countyPlantingPlanMeetsRequirements true true true = true := by decide
example : countyPlantingPlanMeetsRequirements true false true = false := by decide

/- 原文
第十六条　适龄公民每人每年义务植树三至五棵，或者义务完成相当于一至二个劳动日的与义务植树相关的活动。
-/

/- 年度义务劳动量。适龄公民每年可植树三至五棵或完成相当于一至二个劳动日的相关活动。 -/
def meetsAnnualPlantingWorkload (eligible : Bool) (trees relatedWorkdays : Nat) : Prop :=
  eligible = true ∧ ((3 ≤ trees ∧ trees ≤ 5) ∨ (1 ≤ relatedWorkdays ∧ relatedWorkdays ≤ 2))

theorem relatedLaborRangeSuffices (trees relatedWorkdays : Nat)
    (minimum : 1 ≤ relatedWorkdays) (maximum : relatedWorkdays ≤ 2) :
    meetsAnnualPlantingWorkload true trees relatedWorkdays :=
  ⟨rfl, Or.inr ⟨minimum, maximum⟩⟩

example : meetsAnnualPlantingWorkload true 5 0 := by
  unfold meetsAnnualPlantingWorkload
  decide

example : ¬ meetsAnnualPlantingWorkload true 2 0 := by
  unfold meetsAnnualPlantingWorkload
  decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市义务植树条例»


/- 《包头市义务植树条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市义务植树条例».Extra4

/- 原文
第四条　每年的四月份为全市义务植树月。
-/

/- 全市义务植树月。每年四月为全市义务植树月。 -/
def isTreePlantingMonth (month : Nat) : Bool :=
  month == 4

theorem tree_planting_month_iff (month : Nat) :
    isTreePlantingMonth month = true ↔ month = 4 := by
  simp [isTreePlantingMonth]

example : isTreePlantingMonth 4 = true := by decide
example : isTreePlantingMonth 5 = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市义务植树条例».Extra4
