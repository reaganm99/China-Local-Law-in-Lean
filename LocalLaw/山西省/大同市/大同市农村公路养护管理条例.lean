import Std

/- 《大同市农村公路养护管理条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612870f0e02f06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
-/

namespace LocalLaw.«山西省».«大同市».«大同市农村公路养护管理条例»

/- 原文
第十七条　村道养护资金的主要来源包括：
（一）省人民政府交通运输主管部门从成品油消费税中统筹安排的农村公路养护资金；
（二）县（区）人民政府从财政预算中安排不低于上年一般预算收入百分之一的农村公路养护资金；
（三）村民委员会采用“一事一议”方法出资出劳或者自修、自建和自养。
-/

/- 村道养护资金的县区财政预算部分。县区财政预算安排的农村公路养护资金不低于上年一般预算收入的百分之一 -/
def villageRoadBudgetMeetsMinimum (previousRevenue allocation : Nat) : Prop :=
  previousRevenue ≤ 100 * allocation

theorem villageRoadBudgetAtOnePercent (previousRevenue allocation : Nat)
    (h : previousRevenue = 100 * allocation) :
    villageRoadBudgetMeetsMinimum previousRevenue allocation := by
  unfold villageRoadBudgetMeetsMinimum
  rw [h]
  exact Nat.le_refl _

example : villageRoadBudgetMeetsMinimum 10000 100 := by
  unfold villageRoadBudgetMeetsMinimum
  decide
example : ¬ villageRoadBudgetMeetsMinimum 10001 100 := by
  unfold villageRoadBudgetMeetsMinimum
  decide

/- 原文
第二十七条　农村公路养护质量应当达到：路面平整坚实、横坡适度、路肩整洁、边坡稳定和排水畅通，构造物、桥涵及隧道完好，沿线设施完善，绿化协调美观。
-/

/- 农村公路养护质量。养护质量须满足路面、横坡、路肩、边坡、排水、构造物桥涵隧道、沿线设施及绿化各项标准 -/
def roadMaintenanceQuality
    (firmEvenSurface properCrossfall tidyShoulder stableSlope clearDrainage
      soundStructures completeFacilities coordinatedGreenery : Bool) : Bool :=
  firmEvenSurface && properCrossfall && tidyShoulder && stableSlope && clearDrainage &&
    soundStructures && completeFacilities && coordinatedGreenery

theorem roadMaintenanceRequiresAllCriteria
    (firmEvenSurface properCrossfall tidyShoulder stableSlope clearDrainage
      soundStructures completeFacilities coordinatedGreenery : Bool) :
    roadMaintenanceQuality firmEvenSurface properCrossfall tidyShoulder stableSlope clearDrainage
      soundStructures completeFacilities coordinatedGreenery = true ↔
      firmEvenSurface = true ∧ properCrossfall = true ∧ tidyShoulder = true ∧ stableSlope = true ∧
        clearDrainage = true ∧ soundStructures = true ∧ completeFacilities = true ∧
          coordinatedGreenery = true := by
  simp [roadMaintenanceQuality, Bool.and_eq_true, and_assoc]

example : roadMaintenanceQuality true true true true true true true true = true := by decide
example : roadMaintenanceQuality true true true true false true true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市农村公路养护管理条例»


/- 《大同市农村公路养护管理条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612870f0e02f06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
-/

namespace LocalLaw.«山西省».«大同市».«大同市农村公路养护管理条例».Extra14

/- 原文
第十四条　农村公路养护资金提倡采用社会捐助、沿线受益单位捐助等多渠道、多形式的方式筹集。
-/

/- 农村公路养护社会资金倡导。养护资金提倡社会捐助或沿线受益单位捐助等多渠道筹集 -/
def ruralRoadMaintenanceDonations (ruralRoadMaintenanceFunding publicDonation roadsideBeneficiaryDonation : Bool) : Bool :=
  ruralRoadMaintenanceFunding && (publicDonation || roadsideBeneficiaryDonation)

theorem ruralRoadMaintenanceDonationsBoundary :
    ruralRoadMaintenanceDonations true true true = true ∧ ruralRoadMaintenanceDonations false true true = false := by decide

example : ruralRoadMaintenanceDonations true true true = true := by decide
example : ruralRoadMaintenanceDonations false true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市农村公路养护管理条例».Extra14
