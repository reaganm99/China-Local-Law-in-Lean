import Std

/- 《洛阳市县乡公路养护管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161283ee98e7e64
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市县乡公路养护管理条例»

/- 原文
第十九条　县道、乡道、专用公路应完善公路交通安全设施；按规定设置警告、禁令、指示、指路等公路标志；定期保养，及时修理和更换受损部分。
-/

/- 县乡专用公路养护职责。县道、乡道、专用公路定期养护并及时修理更换受损部分 -/
def roadFacilityMaintenance (countyRoad townshipRoad dedicatedRoad regularMaintenance damagedPart timelyRepairOrReplacement : Bool) : Bool :=
  (countyRoad || townshipRoad || dedicatedRoad) && regularMaintenance && (!damagedPart || timelyRepairOrReplacement)

theorem roadFacilityMaintenanceBoundary :
    roadFacilityMaintenance true true true true true true = true ∧ roadFacilityMaintenance true true true true true false = false := by decide

example : roadFacilityMaintenance true true true true true true = true := by decide
example : roadFacilityMaintenance true true true true true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市县乡公路养护管理条例»
