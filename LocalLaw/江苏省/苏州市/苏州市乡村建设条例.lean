import Std

/- 《苏州市乡村建设条例》
苏州市人民代表大会常务委员会 · 索引公布日 2024-01-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市乡村建设条例»

/- 原文
第二条　本市行政区域内城镇开发边界以外的乡村建设活动及其管理，适用本条例。
本条例所称乡村建设活动，包括村庄规划和乡村设计、乡村风貌提升、基础设施和公共服务设施建设、农村宅基地上的住房（以下简称农村住房）建设以及其他相关建设活动。
-/

/- 直接适用范围。本市城镇开发边界外的乡村建设活动及其管理适用条例。 -/
def ruralConstructionDirectlyCovered (inCity outsideBoundary coveredActivity : Bool) : Bool :=
  inCity && outsideBoundary && coveredActivity

theorem directApplicationRequiresAll (inCity outsideBoundary coveredActivity : Bool) :
    ruralConstructionDirectlyCovered inCity outsideBoundary coveredActivity = true ↔
      inCity = true ∧ outsideBoundary = true ∧ coveredActivity = true := by
  simp [ruralConstructionDirectlyCovered, Bool.and_eq_true, and_assoc]

example : ruralConstructionDirectlyCovered true true true = true := by decide
example : ruralConstructionDirectlyCovered true false true = false := by decide

/- 原文
第六十一条　城镇开发边界内的村庄住房建设可以参照本条例有关规定执行。
-/

/- 界内村庄住房建设。城镇开发边界内的村庄住房建设可以参照条例有关规定执行。 -/
def mayApplyByReference (insideBoundary villageHousingConstruction : Bool) : Bool :=
  insideBoundary && villageHousingConstruction

theorem referenceApplicationRequiresVillageHousing (insideBoundary villageHousingConstruction : Bool) :
    mayApplyByReference insideBoundary villageHousingConstruction = true ↔
      insideBoundary = true ∧ villageHousingConstruction = true := by
  simp [mayApplyByReference, Bool.and_eq_true]

example : mayApplyByReference true true = true := by decide
example : mayApplyByReference true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市乡村建设条例»
