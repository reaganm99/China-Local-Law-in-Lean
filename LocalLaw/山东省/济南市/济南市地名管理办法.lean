import Std

/- 《济南市地名管理办法》
济南市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
-/

namespace LocalLaw.«山东省».«济南市».«济南市地名管理办法»

/- 原文
第六条　地名管理应当从本市地名的历史和现状出发，保持地名的相对稳定，对体现当地历史、文化的地名应当予以保护。
-/

/- 地名管理与历史文化保护。以历史现状和相对稳定为一般管理要求，对体现当地历史或文化的地名加入保护检查。 -/
def placeNameManagementComplies (considersHistoryAndPresent keepsRelativeStability
    reflectsLocalHistory reflectsLocalCulture protectsName : Bool) : Bool :=
  considersHistoryAndPresent && keepsRelativeStability &&
    (!(reflectsLocalHistory || reflectsLocalCulture) || protectsName)

theorem culturalNameNeedsProtection (considers stable reflectsHistory : Bool) :
    placeNameManagementComplies considers stable reflectsHistory true false = false := by
  simp [placeNameManagementComplies]

example : placeNameManagementComplies true true true false true = true := by decide
example : placeNameManagementComplies true true false true false = false := by decide

/- 原文
第三十八条　本办法自2003年10月1日起施行。
-/

/- 施行日期。用年月日排序键表达已核定的施行起点，测试2003年10月1日与2003年9月30日。 -/
def placeNamesCommencementReached (dateKey : Nat) : Bool :=
  decide (20031001 ≤ dateKey)

theorem placeNamesStartBoundary :
    placeNamesCommencementReached 20031001 = true ∧
    placeNamesCommencementReached 20030930 = false := by decide

example : placeNamesCommencementReached 20031001 = true := by decide
example : placeNamesCommencementReached 20030930 = false := by decide

end LocalLaw.«山东省».«济南市».«济南市地名管理办法»
