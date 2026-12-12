import Std

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2024-12-18，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定»

/- 原文
第三条　任何单位和个人有权对违反餐饮服务业环境污染防治的行为进行投诉和举报。接到投诉或者举报的部门，应当按照管理权限及时进行查处，并将处理结果告知投诉人或者举报人。
-/

/- 投诉或举报的部门处理与反馈。接到投诉或举报的部门，应按照管理权限及时查处，并将处理结果告知投诉人或者举报人。 -/
def complaintHandlingCompliant (complaintReceived reportReceived withinAuthority
    timely notified : Bool) : Prop :=
  (complaintReceived = true ∨ reportReceived = true) →
    withinAuthority = true ∧ timely = true ∧ notified = true

theorem unnotifiedReportFailsHandling {complaintReceived withinAuthority timely : Bool} :
    ¬ complaintHandlingCompliant complaintReceived true withinAuthority timely false := by
  intro compliant
  exact Bool.noConfusion (compliant (Or.inr rfl)).2.2

example : complaintHandlingCompliant true false true true true := by
  unfold complaintHandlingCompliant
  decide

example : ¬ complaintHandlingCompliant true false true false true := by
  unfold complaintHandlingCompliant
  decide

/- 原文
第四条　餐饮服务业发展规划，应当符合环境功能区和污染防治要求，推进餐饮服务场所与居民住宅楼分离，建设相对独立的餐饮服务场所集聚经营区。
具备条件的餐饮服务场所集聚经营区，应当建设专门的油烟集中处理设施。
-/

/- 餐饮服务业发展规划的要求。餐饮服务业发展规划应当符合环境功能区和污染防治要求，推进餐饮服务场所与居民住宅楼分离，并建设相对独立的集聚经营区。 -/
def cateringPlanCompliant (zoning pollutionPrevention promotesSeparation
    buildsIndependentCluster : Bool) : Prop :=
  zoning = true ∧ pollutionPrevention = true ∧ promotesSeparation = true ∧
    buildsIndependentCluster = true

theorem planMeetsBothEnvironmentalRequirements
    {zoning pollutionPrevention promotesSeparation buildsIndependentCluster : Bool}
    (plan : cateringPlanCompliant zoning pollutionPrevention promotesSeparation
      buildsIndependentCluster) : zoning = true ∧ pollutionPrevention = true :=
  ⟨plan.1, plan.2.1⟩

example : cateringPlanCompliant true true true true := by
  unfold cateringPlanCompliant
  decide

example : ¬ cateringPlanCompliant true true false true := by
  unfold cateringPlanCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定»
