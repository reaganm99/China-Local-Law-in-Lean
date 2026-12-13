import Std

/- 《乌鲁木齐市防雷减灾管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 ff8080816f21a161016f285e69511161
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市防雷减灾管理条例»

/- 原文
第十一条　本条例所称雷电防护装置（以下简称防雷装置），是指接闪器、引下线、接地装置、电涌保护器及其他连接导体的总称。
-/

/- 防雷装置的法定分类。将条文列举的五类部件统一归入防雷装置 -/
inductive LightningProtectionComponent where
  | airTerminal | downConductor | earthingDevice | surgeProtector
  | otherConnectingConductor | unrelated

def withinLightningProtectionDefinition : LightningProtectionComponent → Bool
  | .unrelated => false
  | _ => true

theorem other_connecting_conductor_included :
    withinLightningProtectionDefinition .otherConnectingConductor = true := rfl

example : withinLightningProtectionDefinition .surgeProtector = true := rfl
example : withinLightningProtectionDefinition .unrelated = false := rfl

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市防雷减灾管理条例»
