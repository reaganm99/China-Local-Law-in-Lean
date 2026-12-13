import Std

/- 《淮南市寿州古城保护条例》
淮南市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市寿州古城保护条例»

/- 原文
第十九条　科学规划建设寿州古城内外道路交通设施，逐步改善寿州古城内和古城周边道路交通状况。寿县人民政府公安机关交通管理部门应当会同住建、旅游等部门优化古城内外交通线路，设置旅游专用通道，对进入寿州古城范围内的机动车辆实行限制通行、禁止通行等措施；限制通行、禁止通行的具体规定由寿县人民政府另行制定，并向社会公布。
-/

/- 寿州古城内外道路交通规划与交通措施职责。科学规划建设交通设施并逐步改善交通状况。公安交管部门会同住建、旅游等部门优化线路、设置旅游专用通道，对进入古城的机动车采取限制或禁止通行等措施。具体规定由寿县人民政府另行制定并向社会公布。 -/
structure AncientCityTransportDuties where
  facilitiesScientificallyPlannedAndBuilt : Bool
  roadTrafficGraduallyImproved : Bool
  routesOptimizedJointlyByTrafficHousingTourismAndOtherDepartments : Bool
  dedicatedTouristPassageEstablished : Bool
  entryMeasuresTakenForMotorVehicles : Bool
  separateRulesMadeByShouCountyGovernment : Bool
  rulesAnnouncedToPublic : Bool

def separateTrafficRulesComplete (duties : AncientCityTransportDuties) : Bool :=
  duties.separateRulesMadeByShouCountyGovernment && duties.rulesAnnouncedToPublic

def ancientCityTransportDutiesMet (duties : AncientCityTransportDuties) : Bool :=
  duties.facilitiesScientificallyPlannedAndBuilt &&
    duties.roadTrafficGraduallyImproved &&
    duties.routesOptimizedJointlyByTrafficHousingTourismAndOtherDepartments &&
    duties.dedicatedTouristPassageEstablished &&
    duties.entryMeasuresTakenForMotorVehicles &&
    separateTrafficRulesComplete duties

theorem separateTrafficRulesRequirePublicAnnouncement (duties : AncientCityTransportDuties)
    (made : duties.separateRulesMadeByShouCountyGovernment = true) :
    separateTrafficRulesComplete duties = true ↔ duties.rulesAnnouncedToPublic = true := by
  simp [separateTrafficRulesComplete, made]

example : ancientCityTransportDutiesMet ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : ancientCityTransportDutiesMet ⟨true, true, true, true, true, true, false⟩ = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市寿州古城保护条例»
