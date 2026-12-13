import Std

/- 《九江市城市湖泊保护条例》
九江市人民代表大会常务委员会 · 索引公布日 2018-12-01，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市湖泊保护条例»

/- 原文
第十七条　城市湖泊临湖建筑物、构筑物应当科学规划，布局、高度、密度、造型和色彩等应当与城市湖泊环境相协调，严格控制天际线，严格控制与环湖绿化范围的距离，预留出城市湖泊的公共进出通道和视线通廊。
-/

/- 城市湖泊临湖建筑物及构筑物。科学规划并协调布局、高度、密度、造型、色彩，控制天际线和与环湖绿化范围的距离，预留公共进出通道和视线通廊。 -/
structure LakesidePlan where
  scientificallyPlanned : Bool
  layoutCompatible : Bool
  heightCompatible : Bool
  densityCompatible : Bool
  formCompatible : Bool
  colorCompatible : Bool
  skylineControlled : Bool
  greenbeltDistanceControlled : Bool
  publicAccessReserved : Bool
  viewCorridorReserved : Bool

def lakesidePlanComplies (p : LakesidePlan) : Bool :=
  p.scientificallyPlanned && p.layoutCompatible && p.heightCompatible &&
  p.densityCompatible && p.formCompatible && p.colorCompatible &&
  p.skylineControlled && p.greenbeltDistanceControlled &&
  p.publicAccessReserved && p.viewCorridorReserved

theorem missingViewCorridorFails (p : LakesidePlan) (h : p.viewCorridorReserved = false) :
    lakesidePlanComplies p = false := by simp [lakesidePlanComplies, h]

example : lakesidePlanComplies ⟨true, true, true, true, true, true, true, true, true, true⟩ = true := rfl
example : lakesidePlanComplies ⟨true, true, true, true, true, true, true, true, false, true⟩ = false := rfl

end LocalLaw.«江西省».«九江市».«九江市城市湖泊保护条例»
