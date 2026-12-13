import Std

/- 《辽阳市汤河水库饮用水水源保护条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2023-10-12
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市汤河水库饮用水水源保护条例»

/- 原文
第七条　实行水源保护区制度。
水源保护区划分为一级保护区、二级保护区。在饮用水水源保护区外围划定准保护区。
一级保护区、二级保护区及准保护区的具体范围按省人民政府批准划定方案为准，并由市人民政府向社会公告。
-/

/- 第三款划定范围与公告程序。一级保护区、二级保护区和准保护区均以省人民政府批准的划定方案确定具体范围，并由市人民政府向社会公告。 -/
inductive WaterZone where
  | primary
  | secondary
  | peripheral

structure Delimitation where
  scopeMatchesProvincialApproval : WaterZone → Bool
  cityAnnouncedPublicly : WaterZone → Bool

def delimitationComplete (record : Delimitation) (zone : WaterZone) : Bool :=
  record.scopeMatchesProvincialApproval zone && record.cityAnnouncedPublicly zone

theorem approvedScopeAndCityNotice (record : Delimitation) (zone : WaterZone) :
    delimitationComplete record zone = true ↔
      record.scopeMatchesProvincialApproval zone = true ∧
      record.cityAnnouncedPublicly zone = true := by
  simp [delimitationComplete]

example : delimitationComplete ⟨fun _ => true, fun _ => true⟩ .primary = true := by decide
example : delimitationComplete ⟨fun _ => true, fun _ => false⟩ .peripheral = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市汤河水库饮用水水源保护条例»
