import Std

/- 《泰州市绿化条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市绿化条例»

/- 原文
第十一条　城市绿地系统规划应当安排与城市性质、规模和发展需要相适应的绿化用地面积。在城市新建区，城市绿地不得低于总用地面积的百分之三十；在旧城改造区，城市绿地不得低于总用地面积的百分之二十五。
-/

/- 城市新建区和旧城改造区的最低绿地比例。城市新建区绿地比例最低为百分之三十，旧城改造区最低为百分之二十五。 -/
inductive PlanningArea where
  | newUrban
  | oldCityRedevelopment

def meetsGreenSpaceThreshold (area : PlanningArea) (green total : Nat) : Prop :=
  match area with
  | .newUrban => 30 * total ≤ 100 * green
  | .oldCityRedevelopment => 25 * total ≤ 100 * green

theorem meetsOldCityThreshold_only_of_between_thresholds (green total : Nat)
    (meetsOld : 25 * total ≤ 100 * green) (belowNew : 100 * green < 30 * total) :
    meetsGreenSpaceThreshold .oldCityRedevelopment green total ∧
    ¬meetsGreenSpaceThreshold .newUrban green total :=
  ⟨meetsOld, Nat.not_le_of_lt belowNew⟩

example : meetsGreenSpaceThreshold .newUrban 30 100 := by unfold meetsGreenSpaceThreshold; decide
example : ¬meetsGreenSpaceThreshold .newUrban 29 100 := by unfold meetsGreenSpaceThreshold; decide
example : meetsGreenSpaceThreshold .oldCityRedevelopment 25 100 := by unfold meetsGreenSpaceThreshold; decide
example : ¬meetsGreenSpaceThreshold .oldCityRedevelopment 24 100 := by unfold meetsGreenSpaceThreshold; decide

/- 原文
第三十二条　除抢险救灾外，经批准的单位或者个人进行过度修剪、移植、砍伐城镇树木以及临时占用绿地的，应当在现场显著位置设立公告牌，公告期自施工之日起至完工之日止。
过度修剪、移植、砍伐城镇树木以及临时占用绿地的，应当在施工范围周边设置警示标志。
-/

/- 有关城镇树木作业及临时占用绿地的施工公告牌和警示标志。经批准实施列举作业且不属于抢险救灾的，应在现场显著位置设公告牌，公告期自施工之日起至完工之日止。列举作业还须在施工范围周边设警示标志。 -/
inductive GreenSpaceWork where
  | excessivePruning
  | transplanting
  | felling
  | temporaryOccupation
  | other

def isSpecifiedWork : GreenSpaceWork → Bool
  | .excessivePruning | .transplanting | .felling | .temporaryOccupation => true
  | .other => false

def requiresSiteNotice (work : GreenSpaceWork) (approved emergencyResponse : Bool) : Bool :=
  isSpecifiedWork work && approved && !emergencyResponse

def requiresPerimeterWarnings (work : GreenSpaceWork) : Bool := isSpecifiedWork work

theorem emergencyWork_requires_warning_without_notice (work : GreenSpaceWork)
    (specified : isSpecifiedWork work = true) :
    requiresSiteNotice work true true = false ∧ requiresPerimeterWarnings work = true := by
  simp [requiresSiteNotice, requiresPerimeterWarnings, specified]

example : requiresSiteNotice .temporaryOccupation true false = true := by decide
example : requiresSiteNotice .felling true true = false := by decide
example : requiresPerimeterWarnings .excessivePruning = true := by decide
example : requiresPerimeterWarnings .other = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市绿化条例»
