import Std

/- 《七台河市城市绿化条例》
七台河市人民代表大会常务委员会 · 索引公布日 2023-06-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市城市绿化条例»

/- 原文
第二十三条　城市绿化管理责任人应当按照有关城市绿化养护技术规范和标准，建立健全养护管理制度，制定防灾减灾、防治病虫害等措施，及时补种缺损苗木，保持绿化设施完好和树木花草繁茂。
-/

/- 第二十三条的养护管理制度与绿化设施义务。城市绿化管理责任人应依有关养护规范和标准建立健全养护管理制度并保持绿化设施完好 -/
def selectedMaintenanceDutiesMet (responsible systemMeetsStandards
    facilitiesIntact : Bool) : Prop :=
  responsible = true → systemMeetsStandards = true ∧ facilitiesIntact = true

theorem intactFacilitiesRequiredEvenWithSystem (systemMeetsStandards facilitiesIntact : Bool)
    (systemPresent : systemMeetsStandards = true) :
    selectedMaintenanceDutiesMet true systemMeetsStandards facilitiesIntact ↔
    facilitiesIntact = true := by
  simp [selectedMaintenanceDutiesMet, systemPresent]

example : selectedMaintenanceDutiesMet true true true := by
  unfold selectedMaintenanceDutiesMet
  decide

example : ¬ selectedMaintenanceDutiesMet true true false := by
  unfold selectedMaintenanceDutiesMet
  decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市城市绿化条例»
