import Std

/- 《南京市农村公路条例》
南京市人民代表大会常务委员会 · 索引公布日 2009-11-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
-/

namespace LocalLaw.«江苏省».«南京市».«南京市农村公路条例»

/- 原文
第十一条　农村公路建设不得增加农民负担，不得损害农民合法利益，不得强制向单位和个人集资，不得强行让农民出工、备料，鼓励农民自愿投工投劳。
农村公路建设造成沿线建筑物、构筑物毁损的，应当依法对建筑物、构筑物所有人或者管理人给予补偿，但是违法建筑物、构筑物除外。
-/

/- 第二款补偿义务。农村公路建设毁损沿线建筑物或构筑物时，原则上依法补偿其所有人或管理人，违法建筑物或构筑物除外。 -/
def roadConstructionCompensation (constructionDamage alongRoute unlawful : Bool) : Bool :=
  constructionDamage && alongRoute && !unlawful

theorem unlawfulStructureExcluded (constructionDamage alongRoute : Bool) :
    roadConstructionCompensation constructionDamage alongRoute true = false := by
  cases constructionDamage <;> cases alongRoute <;> decide

example : roadConstructionCompensation true true false = true := by decide
example : roadConstructionCompensation true false false = false := by decide

/- 原文
第十七条　农村公路养护工程按照作业性质、复杂程度、规模大小分为小修保养、中修、大修和改建工程。
中修、大修和改建工程符合招投标条件的，应当按照国家规定采取招投标方式确定养护作业单位，但是紧急抢险工程可以除外。
县道的小修保养由县（区）公路管理机构组织实施。乡道、村道的小修保养由镇人民政府（街道办事处）采取专业养护、群众性养护或者分段承包等方式组织实施。
-/

/- 第二款招投标与紧急抢险例外。中修、大修或改建工程符合招投标条件时，应以招投标确定养护作业单位，紧急抢险工程可以例外。 -/
inductive MaintenanceType where
  | minor | medium | major | reconstruction

def maintenanceBiddingRequired (kind : MaintenanceType) (eligible emergency : Bool) : Bool :=
  match kind with
  | .minor => false
  | .medium | .major | .reconstruction => eligible && !emergency

theorem eligibleNonEmergencyRequiresBidding (kind : MaintenanceType)
    (specifiedType : kind ≠ .minor) :
    maintenanceBiddingRequired kind true false = true := by
  cases kind with
  | minor => exact False.elim (specifiedType rfl)
  | medium | major | reconstruction => decide

example : maintenanceBiddingRequired .medium true false = true := by decide
example : maintenanceBiddingRequired .major true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市农村公路条例»


/- 《南京市农村公路条例》
南京市人民代表大会常务委员会 · 索引公布日 2009-11-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
-/

namespace LocalLaw.«江苏省».«南京市».«南京市农村公路条例».Extra16

/- 原文
第十六条　农村公路养护应当按照技术规范和操作规程进行，做到路基、边坡稳定，路面、构造物完好，排水畅通，保证公路处于良好使用状态。
-/

/- 全文。农村公路按规范养护并保障路基边坡、路面构造物及排水状态。 -/
def ruralRoadUpkeep16 (ruralRoad standardsFollowed stableSubgradeAndSlope intactSurfaceAndStructures clearDrainage : Bool) : Bool := ruralRoad && standardsFollowed && stableSubgradeAndSlope && intactSurfaceAndStructures && clearDrainage
theorem ruralRoadUpkeep16Positive : ruralRoadUpkeep16 true true true true true = true := rfl
example : ruralRoadUpkeep16 true true true true true = true := rfl
example : ruralRoadUpkeep16 true true true true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市农村公路条例».Extra16
