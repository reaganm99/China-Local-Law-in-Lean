import Std

/- 《深圳市节约用水条例》
深圳市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市节约用水条例»

/- 原文
第十七条　新建、扩建、改建建设项目的首次用水计划，在节约用水设施验收合格后按照设计用水量核定。
-/

/- 新建、扩建、改建项目首次用水计划的核定。节水设施验收合格后，按照设计用水量核定首次用水计划。 -/
inductive ConstructionProject where
  | newBuild | expansion | renovation | other
  deriving DecidableEq

def initialWaterPlan
    (project : ConstructionProject) (conservationFacilitiesAccepted : Bool)
    (designWaterVolume : Nat) : Option Nat :=
  if conservationFacilitiesAccepted && project != .other then some designWaterVolume else none

theorem accepted_renovation_uses_design_water_volume (volume : Nat) :
    initialWaterPlan .renovation true volume = some volume := rfl

example : initialWaterPlan .expansion true 80 = some 80 := by decide
example : initialWaterPlan .newBuild false 80 = none := by decide
example : initialWaterPlan .other true 80 = none := by decide

end LocalLaw.«广东省».«深圳市».«深圳市节约用水条例»
