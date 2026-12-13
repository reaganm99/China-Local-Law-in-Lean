import Std

/- 《西宁市水资源管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2024-06-24，施行日 2024-06-24
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市水资源管理条例»

/- 原文
第三条　水资源属于国家所有。农村牧区集体经济组织修建的涝池和管理的水库等水工程中的水，归集体经济组织使用。农牧民在自家庭院和承包地上自挖水井的水，归个人使用。
-/

/- 水资源所有权及两类用水归属。水资源国家所有。农村牧区集体经济组织修建的涝池和管理的水库等水工程中的水归其使用；农牧民在自家庭院或承包地自挖的水井归个人使用。 -/
inductive WaterSource where
  | collectivePond (builtByRuralCollective : Bool)
  | waterProject (managedByRuralCollective : Bool)
  | privateWell (dugByFarmerOrHerder ownCourtyard contractedLand : Bool)
  | other

inductive WaterUseAllocation where
  | collective | individual | unspecified
  deriving DecidableEq

def waterResourceOwnershipIsState (_ : WaterSource) : Bool := true

def waterUseAllocation : WaterSource → WaterUseAllocation
  | .collectivePond built => if built then .collective else .unspecified
  | .waterProject managed => if managed then .collective else .unspecified
  | .privateWell dug courtyard land =>
      if dug && (courtyard || land) then .individual else .unspecified
  | .other => .unspecified

theorem useAllocationPreservesStateOwnership :
    waterUseAllocation (.collectivePond true) = .collective ∧
    waterUseAllocation (.waterProject true) = .collective ∧
    waterUseAllocation (.privateWell true true false) = .individual ∧
    waterUseAllocation (.privateWell true false true) = .individual ∧
    (∀ source, waterResourceOwnershipIsState source = true) := by
  simp [waterUseAllocation, waterResourceOwnershipIsState]

example : waterUseAllocation (.privateWell true true false) = .individual := by decide
example : waterUseAllocation (.privateWell true false false) = .unspecified := by decide

end LocalLaw.«青海省».«西宁市».«西宁市水资源管理条例»
