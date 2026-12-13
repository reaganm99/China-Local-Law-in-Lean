import Std

/- 《天津市地名管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
-/

namespace LocalLaw.«天津市».«本级».«天津市地名管理条例»

/- 原文
第二十条　因自然变化、行政区划调整、城市建设等原因，已不再使用的地名，由市或者区地名主管部门予以注销。
-/

/- 不再使用的地名注销。因自然变化区划调整或城市建设等不再使用的地名由市区主管部门注销 -/
def retiredPlaceNameCancellation (unusedPlaceName naturalChange districtAdjustment construction municipalOrDistrictPlaceNameAuthority : Bool) : Bool :=
  unusedPlaceName && (naturalChange || districtAdjustment || construction) && municipalOrDistrictPlaceNameAuthority

theorem retiredPlaceNameCancellationBoundary :
    retiredPlaceNameCancellation true true true true true = true ∧ retiredPlaceNameCancellation true true true true false = false := by decide

example : retiredPlaceNameCancellation true true true true true = true := by decide
example : retiredPlaceNameCancellation true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市地名管理条例»
