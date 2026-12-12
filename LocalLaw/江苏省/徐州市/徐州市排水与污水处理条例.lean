import Std

/- 《徐州市排水与污水处理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市排水与污水处理条例»

/- 原文
第十二条　市、县（市、区）人民政府应当规划、建设和管理农村排水与污水处理设施，保障建设资金。
毗邻城镇排水管网的村庄，排放污水应当就近接入城镇排水管网；其他村庄应当相对集中建设污水处理设施和管网。
市、县（市、区）相关部门应当对农村污水处理设施和管网建设予以指导。
-/

/- 农村村庄污水的接入与设施建设。毗邻城镇排水管网的村庄应就近接入该管网排放污水，其余村庄应相对集中建设污水处理设施和管网。 -/
inductive VillageWastewaterRoute where
  | nearbyUrbanConnection
  | concentratedFacilitiesAndNetwork
  deriving DecidableEq

def villageWastewaterRoute (adjacentToUrbanNetwork : Bool) : VillageWastewaterRoute :=
  if adjacentToUrbanNetwork then .nearbyUrbanConnection else .concentratedFacilitiesAndNetwork

theorem concentratedFacilitiesIffNotAdjacent (adjacent : Bool) :
    villageWastewaterRoute adjacent = .concentratedFacilitiesAndNetwork ↔ adjacent = false := by
  cases adjacent <;> decide

example : villageWastewaterRoute true = .nearbyUrbanConnection := by decide
example : villageWastewaterRoute false = .concentratedFacilitiesAndNetwork := by decide
example : villageWastewaterRoute false ≠ .nearbyUrbanConnection := by decide

/- 原文
第三十条　公共排水与污水处理设施的保护范围为：
（一）直径六百毫米以上（含六百毫米）的排水管道和污水输送干线管道两侧各五米以内的区域；
（二）直径六百毫米以下的排水管道两侧各一米以内的区域；
（三）窨井、泵站、污水处理设施、雨水和再生水利用设施规划红线内的区域；
排水河道、排水沟渠保护范围由排水行政主管部门会同规划等部门划定。
排水行政主管部门应当对公共排水设施设置保护标识。
-/

/- 非污水输送干线的公共排水管道两侧保护范围。直径达到六百毫米的公共排水管道两侧各五米以内属于保护范围，直径不足六百毫米的管道两侧各一米以内属于保护范围。模型的量值以毫米计。 -/
def ordinaryDrainagePipeProtection (diameterMm sideDistanceMm : Nat) : Prop :=
  (600 ≤ diameterMm ∧ sideDistanceMm ≤ 5000) ∨
    (diameterMm < 600 ∧ sideDistanceMm ≤ 1000)

theorem intermediateDistanceProtectedIffDiameterAtLeast600
    (diameterMm sideDistanceMm : Nat) (beyondOneMetre : 1000 < sideDistanceMm)
    (withinFiveMetres : sideDistanceMm ≤ 5000) :
    ordinaryDrainagePipeProtection diameterMm sideDistanceMm ↔ 600 ≤ diameterMm := by
  unfold ordinaryDrainagePipeProtection
  omega

example : ordinaryDrainagePipeProtection 600 5000 := by
  unfold ordinaryDrainagePipeProtection
  decide
example : ¬ ordinaryDrainagePipeProtection 599 1001 := by
  unfold ordinaryDrainagePipeProtection
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市排水与污水处理条例»
