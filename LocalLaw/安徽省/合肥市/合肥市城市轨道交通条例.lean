import Std

/- 《合肥市城市轨道交通条例》
合肥市人民代表大会常务委员会 · 索引公布日 2019-12-30，施行日 2020-02-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市城市轨道交通条例»

/- 原文
第十二条　需要在已划拨或出让的土地上建设城市轨道交通的出入口、通风亭、冷却塔、无障碍电梯等附属设施的，市、县（市）人民政府应当与土地使用权人就设施建设所需用地进行协商，土地使用权人应当予以配合、支持。
-/

/- 全条，附属设施用地协商。需在已划拨或出让的土地上建设轨道交通附属设施时，市、县（市）政府应和使用权人协商用地，使用权人应配合支持。 -/
def RailFacilityLandDuties (annexNeeded allocated granted : Prop) : Prop :=
  annexNeeded ∧ (allocated ∨ granted)

theorem rail_facility_land_duties {annexNeeded allocated granted : Prop}
    (hNeed : annexNeeded) (hTenure : allocated ∨ granted) :
    RailFacilityLandDuties annexNeeded allocated granted :=
  ⟨hNeed, hTenure⟩

example : RailFacilityLandDuties True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ RailFacilityLandDuties False True False := fun h => h.1

/- 原文
第四十三条　在严格保护区内，除必需的市政、公路、绿化、环卫、人防、水域疏浚等工程，以及经依法办理许可手续的建设工程以外，不得进行其他与城市轨道交通工程无关的建设活动。
-/

/- 全条，严格保护区建设限制。严格保护区内禁止与轨道交通工程无关的建设，条文所列必需工程以及依法办理许可的建设工程除外。 -/
def RailZoneWorkForbidden (strictZone unrelated necessaryListed permitted : Bool) : Bool :=
  strictZone && unrelated && !(necessaryListed || permitted)

theorem unrelated_work_forbidden_without_exception {strictZone unrelated : Bool}
    (hZone : strictZone = true) (hWork : unrelated = true) :
    RailZoneWorkForbidden strictZone unrelated false false = true := by
  simp [RailZoneWorkForbidden, hZone, hWork]

example : RailZoneWorkForbidden true true false false = true := by decide
example : RailZoneWorkForbidden true true true false = false := by decide
example : RailZoneWorkForbidden true true false true = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市城市轨道交通条例»
