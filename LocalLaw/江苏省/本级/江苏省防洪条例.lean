import Std

/- 《江苏省防洪条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
-/

namespace LocalLaw.«江苏省».«本级».«江苏省防洪条例»

/- 原文
第十七条　本省防洪区分为蓄滞洪区、防洪保护区、洪泛区。
本省蓄滞洪区、防洪保护区、洪泛区的范围由省水行政主管部门在防洪规划或者防御洪水方案中划定，经省以上人民政府批准后予以公告。
-/

/- 防洪区划定与公告。省水行政主管部门在防洪规划或者防御洪水方案中划定相关防洪区范围，经省以上人民政府批准后公告。 -/
def floodZoneAnnouncementReady
    (provincialWaterAuthority inFloodPlan inDefensePlan approvedAtLeastProvincially : Bool) : Bool :=
  provincialWaterAuthority && (inFloodPlan || inDefensePlan) && approvedAtLeastProvincially

theorem announcementAfterApprovedDelineation :
    floodZoneAnnouncementReady true true false true = true ∧
    floodZoneAnnouncementReady true false true true = true := ⟨rfl, rfl⟩

example : floodZoneAnnouncementReady true true true false = false := rfl
example : floodZoneAnnouncementReady true false false true = false := rfl

/- 原文
第三十六条　河道、湖泊以及海堤的治理和防洪工程设施的建设和维护管理所需资金，按照事权和财权相统一的原则，分级负责。除中央财政投入外，省财政预算中安排的资金，主要用于省重点工程的建设以及省管工程的维护管理。设区的市、县财政应当承担本地区内防洪工程设施的建设和维护管理所需资金。城市防洪工程设施的建设和维护管理所需资金，由城市人民政府承担。
-/

/- 城市防洪工程设施经费。城市人民政府承担城市防洪工程设施建设和维护管理所需经费。 -/
def cityMustFund (urbanFloodWork construction maintenanceManagement : Bool) : Bool :=
  urbanFloodWork && (construction || maintenanceManagement)

theorem cityFundsUrbanFloodWorks :
    cityMustFund true true false = true ∧ cityMustFund true false true = true := ⟨rfl, rfl⟩

example : cityMustFund false true true = false := rfl
example : cityMustFund true false false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省防洪条例»
