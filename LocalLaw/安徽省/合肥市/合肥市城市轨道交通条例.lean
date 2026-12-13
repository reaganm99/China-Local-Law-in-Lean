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


/- 《合肥市城市轨道交通条例》
合肥市人民代表大会常务委员会 · 索引公布日 2019-12-30，施行日 2020-02-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市城市轨道交通条例».Extra35

/- 原文
第三十五条　禁止携带下列物品进站、乘车：
（一）有毒、有害、易燃、易爆、放射性、腐蚀性以及其他可能危及人身和财产安全的危险物品；
（二）国家规定的管制器具。
-/

/- 全文。进站乘车不得携带法定危险品或国家管制器具。 -/
def railEntryPossessionBar35 (enterStation rideRail dangerousObject nationalControlledImplement : Bool) : Bool := (enterStation || rideRail) && (dangerousObject || nationalControlledImplement)
theorem railEntryPossessionBar35Positive : railEntryPossessionBar35 false true false true = true := rfl
example : railEntryPossessionBar35 false true false true = true := rfl
example : railEntryPossessionBar35 false false false true = false := rfl

/- 原文
第四十二条　在城市轨道交通安全保护区内进行下列作业的，作业单位应当按照有关规定制定包括设计方案、施工方案、监测方案、应急预案等内容的安全防护方案，经城市轨道交通建设运营单位同意后，签订安全协议，依法办理有关手续并对作业影响区域进行动态监测：
（一）新建、改建、扩建或者拆除建筑物、构筑物；
（二）挖掘、爆破、地基加固、打井、降水、勘察、打桩、基坑施工、桩基础施工、钻探、灌浆、喷锚、地下顶进作业；
（三）敷设排污、排水、燃气、电力等各类管线，搭架管线、吊装等架空作业，以及其他需要跨越或者横穿城市轨道线路设施的作业；
（四）取土、采石、采砂、疏浚河道，以及取用、回灌地下水的；
（五）大面积增加或者减少建筑物、构筑物载荷的活动；
（六）电焊、气焊和使用明火等具有火灾危险作业；
（七）其他可能危害城市轨道交通运营安全的活动。
-/

/- 通用行政程序。安全保护区内法定作业须制定方案，获运营单位同意、签署协议、办手续及动态监测。 -/
def railSafeWorkProcess42 (withinSafetyZone coveredWork protectionPlan operatorAgreement signedSafetyAgreement legalProcedures ongoingMonitoring : Bool) : Bool := withinSafetyZone && coveredWork && protectionPlan && operatorAgreement && signedSafetyAgreement && legalProcedures && ongoingMonitoring
theorem railSafeWorkProcess42Positive : railSafeWorkProcess42 true true true true true true true = true := rfl
example : railSafeWorkProcess42 true true true true true true true = true := rfl
example : railSafeWorkProcess42 true true true true false true true = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市城市轨道交通条例».Extra35
