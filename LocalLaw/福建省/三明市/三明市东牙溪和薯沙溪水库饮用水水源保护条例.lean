import Std

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
-/

namespace LocalLaw.«福建省».«三明市».«三明市东牙溪和薯沙溪水库饮用水水源保护条例»

/- 原文
第十一条　建立水库水源保护区制度。
水库水源保护区域包括保护区和准保护区。保护区包括经省人民政府批准的东牙溪水库水源一级保护区、二级保护区和薯沙溪水库水源一级保护区、二级保护区，准保护区指经省人民政府批准的薯沙溪水库水源准保护区。具体范围按照省人民政府批准划定，并向社会公布。
-/

/- 第十一条第二款保护区域分类。一级和二级保护区可设于东牙溪或薯沙溪水库，准保护区仅指经省政府批准的薯沙溪水库水源准保护区 -/
inductive Reservoir where
  | dongyaxi | shushaxi
  deriving DecidableEq

inductive WaterZone where
  | primary | secondary | quasi

def isSourceProtectionArea (reservoir : Reservoir) (zone : WaterZone)
    (approvedByProvince : Bool) : Bool :=
  approvedByProvince && (match zone with
    | .primary | .secondary => true
    | .quasi => decide (reservoir = .shushaxi))

theorem quasiZoneOnlyAtShushaxi (reservoir : Reservoir) (approvedByProvince : Bool)
    (h : isSourceProtectionArea reservoir .quasi approvedByProvince = true) :
    reservoir = .shushaxi ∧ approvedByProvince = true := by
  cases reservoir <;> cases approvedByProvince <;> simp_all [isSourceProtectionArea]

example : isSourceProtectionArea .dongyaxi .secondary true = true := by decide
example : isSourceProtectionArea .shushaxi .quasi true = true := by decide
example : isSourceProtectionArea .dongyaxi .quasi true = false := by decide
example : isSourceProtectionArea .shushaxi .quasi false = false := by decide

end LocalLaw.«福建省».«三明市».«三明市东牙溪和薯沙溪水库饮用水水源保护条例»


/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
-/

namespace LocalLaw.«福建省».«三明市».«三明市东牙溪和薯沙溪水库饮用水水源保护条例».Extra5

/- 原文
第五条　水库水源保护工作实行政府主导、分级负责、属地管理、权责统一的管理体制。
-/

/- 水库水源保护工作的管理体制。管理体制须同时体现政府主导、分级负责、属地管理、权责统一。 -/
def protectionManagement (governmentLeads tieredResponsibility territorialManagement unifiedAuthorityResponsibility : Bool) : Bool :=
  governmentLeads && tieredResponsibility && territorialManagement && unifiedAuthorityResponsibility

theorem managementRequiresGovernmentLeadership (g t m u : Bool)
    (h : protectionManagement g t m u = true) : g = true := by
  cases g <;> simp_all [protectionManagement]

example : protectionManagement true true true true = true := by decide
example : protectionManagement true true false true = false := by decide

end LocalLaw.«福建省».«三明市».«三明市东牙溪和薯沙溪水库饮用水水源保护条例».Extra5
