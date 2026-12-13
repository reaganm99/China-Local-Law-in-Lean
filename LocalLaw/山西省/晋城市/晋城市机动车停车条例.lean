import Std

/- 《晋城市机动车停车条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-07-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市机动车停车条例»

/- 原文
第三十六条　机动车应当在规定地点停放。在非禁止停车的路段临时停放车辆时，应当紧靠道路右侧，不得妨碍其他车辆、行人通行，且驾驶人不得离开车辆，上下人员或者装卸物品后立即驶离。
-/

/- 第二句。将适用路段与靠右、不妨碍通行、驾驶人未离车及作业结束后立即驶离的要求一并检验 -/
def temporaryStopConforms (nonProhibitedSegment : Prop)
    (keepsRight blocksOtherVehicles blocksPedestrians driverLeaves departsImmediatelyAfterTask : Bool) : Prop :=
  nonProhibitedSegment ∧ keepsRight = true ∧ blocksOtherVehicles = false ∧
    blocksPedestrians = false ∧ driverLeaves = false ∧ departsImmediatelyAfterTask = true

theorem temporaryStopRequiresDriverAndDeparture {segment right vehicles pedestrians leaves departs}
    (h : temporaryStopConforms segment right vehicles pedestrians leaves departs) :
    leaves = false ∧ departs = true :=
  h.2.2.2.2

example : temporaryStopConforms True true false false false true := by
  exact ⟨True.intro, rfl, rfl, rfl, rfl, rfl⟩

example : ¬ temporaryStopConforms True true false true false true := by
  intro h
  cases h.2.2.2.1

/- 原文
第三十九条　任何单位和个人不得在道路临时停车泊位上设置地桩、地锁等障碍，或者以其他方式阻碍、影响道路临时停车泊位的使用，但因市政公用设施日常维护或者大修改造等需要影响泊位使用的除外。
-/

/- 全条。道路临时停车泊位受阻时，检验是否有条文列明的市政公用设施维护或大修改造需要 -/
def prohibitedObstructionOfRoadSpace (roadSpace obstructs maintenanceNeed overhaulNeed : Bool) : Prop :=
  roadSpace = true ∧ obstructs = true ∧ maintenanceNeed = false ∧ overhaulNeed = false

theorem obstructionWithoutListedMaintenance {maintenance overhaul : Bool}
    (hMaintenance : maintenance = false) (hOverhaul : overhaul = false) :
    prohibitedObstructionOfRoadSpace true true maintenance overhaul :=
  ⟨rfl, rfl, hMaintenance, hOverhaul⟩

example : prohibitedObstructionOfRoadSpace true true false false := by
  unfold prohibitedObstructionOfRoadSpace
  decide

example : ¬ prohibitedObstructionOfRoadSpace true true true false := by
  unfold prohibitedObstructionOfRoadSpace
  decide

end LocalLaw.«山西省».«晋城市».«晋城市机动车停车条例»
