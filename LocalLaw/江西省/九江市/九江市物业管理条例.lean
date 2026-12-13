import Std

/- 《九江市物业管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
-/

namespace LocalLaw.«江西省».«九江市».«九江市物业管理条例»

/- 原文
第二十六条　物业服务人应当依照有关法律、法规和物业服务合同约定提供下列基本服务项目：
（一）公共场所的清洁卫生、垃圾清运以及其他保洁服务，公共排水管网的清淤疏通；
（二）公共区域的安全防范；
（三）公共绿地的日常养护；
（四）物业共用部位和共用设施设备的日常维修养护。
-/

/- 物业服务人的保洁、排水清疏、绿地养护与共用部位设施维修养护。物业服务人依有关法律、法规和合同约定提供这些基本服务。 -/
structure PropertyServices where
  publicCleaning : Bool
  wasteCollection : Bool
  otherCleaning : Bool
  publicDrainageClearing : Bool
  publicGreenspaceMaintenance : Bool
  sharedAreasMaintenance : Bool
  sharedEquipmentMaintenance : Bool

def propertyServicesCovered (s : PropertyServices) : Bool :=
  s.publicCleaning && s.wasteCollection && s.otherCleaning &&
  s.publicDrainageClearing && s.publicGreenspaceMaintenance &&
  s.sharedAreasMaintenance && s.sharedEquipmentMaintenance

theorem missingDrainageServiceFails (s : PropertyServices) (h : s.publicDrainageClearing = false) :
    propertyServicesCovered s = false := by simp [propertyServicesCovered, h]

example : propertyServicesCovered ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : propertyServicesCovered ⟨true, true, true, false, true, true, true⟩ = false := rfl

end LocalLaw.«江西省».«九江市».«九江市物业管理条例»
