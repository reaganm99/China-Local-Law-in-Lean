import Std

/- 《杭州市生活垃圾管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-06-02，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市生活垃圾管理条例»

/- 原文
第十二条　按照国土空间规划确定的生活垃圾收集、处理设施用地，未经法定程序，不得改变用途。
-/

/- 规划确定的生活垃圾设施用地变更。只有用地属于规划确定的收集、处理设施用地且发生用途变更时，才检查法定程序 -/
def facilityLandUseComplies
    (designated changedUse followedLegalProcedure : Bool) : Bool :=
  !(designated && changedUse) || followedLegalProcedure

theorem facility_land_use_violation_iff (designated changedUse followedLegalProcedure : Bool) :
    facilityLandUseComplies designated changedUse followedLegalProcedure = false ↔
      designated = true ∧ changedUse = true ∧ followedLegalProcedure = false := by
  cases designated <;> cases changedUse <;> cases followedLegalProcedure <;> decide

example : facilityLandUseComplies true true true = true := rfl
example : facilityLandUseComplies true true false = false := rfl
example : facilityLandUseComplies true false false = true := rfl

/- 原文
第三十四条　居民、单位装饰装修房屋产生的建筑垃圾，应当在生活垃圾分类投放管理责任人指定的地点临时堆放，不得混入生活垃圾投放。
-/

/- 装修建筑垃圾投放。装修产生的建筑垃圾须在指定地点临时堆放，并与生活垃圾分开投放 -/
def renovationWasteComplies
    (temporarilyStoredAtDesignatedSite mixedWithDomesticWaste : Bool) : Bool :=
  temporarilyStoredAtDesignatedSite && !mixedWithDomesticWaste

theorem mixed_renovation_waste_fails (temporarilyStoredAtDesignatedSite : Bool) :
    renovationWasteComplies temporarilyStoredAtDesignatedSite true = false := by
  cases temporarilyStoredAtDesignatedSite <;> rfl

example : renovationWasteComplies true false = true := rfl
example : renovationWasteComplies true true = false := rfl
example : renovationWasteComplies false false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市生活垃圾管理条例»
