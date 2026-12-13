import Std

/- 《合肥市城市管理条例》
合肥市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市城市管理条例»

/- 原文
第四条　城市管理由市人民政府统一领导，实行属地管理，建立以县（市）区为主，乡（镇）人民政府、街道办事处为基础，部门联动、权责统一的管理体制。
-/

/- 城市管理体制。市政府统一领导并实行属地管理，以县市区为主，以乡镇及街道为基础，部门联动且权责统一 -/
def urbanManagementStructure (cityLeadership territorial countyPrimary townshipFoundation
    subdistrictFoundation departmentCoordination alignedPowersAndDuties : Bool) : Bool :=
  cityLeadership && territorial && countyPrimary && townshipFoundation &&
    subdistrictFoundation && departmentCoordination && alignedPowersAndDuties

theorem territorialManagementRequired (a b c d e f : Bool) :
    urbanManagementStructure a false b c d e f = false := by
  simp [urbanManagementStructure]

example : urbanManagementStructure true true true true true true true = true := rfl
example : urbanManagementStructure true false true true true true true = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市城市管理条例»
