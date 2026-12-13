import Std

/- 《九江市固体废物污染环境防治条例》
九江市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
-/

namespace LocalLaw.«江西省».«九江市».«九江市固体废物污染环境防治条例»

/- 原文
第二条　本市行政区域内固体废物污染环境的防治，适用本条例。
本条例所称固体废物，包括工业固体废物、生活垃圾、建筑垃圾、农业固体废物、危险废物等固体废物。放射性固体废物污染环境的防治不适用本条例。
-/

/- 适用范围。本市行政区域内固体废物污染防治纳入，放射性固体废物污染防治除外。 -/
def solidWastePreventionApplies (inCity : Bool) (solidWaste : Bool) (radioactive : Bool) := inCity && solidWaste && !radioactive

theorem solidWastePreventionAppliesCondition (inCity : Bool) (solidWaste : Bool) (radioactive : Bool) (h₁ : inCity = true) (h₂ : solidWaste = true) (h₃ : radioactive = false) :
    solidWastePreventionApplies inCity solidWaste radioactive = true := by
  simp [solidWastePreventionApplies, *]

example : solidWastePreventionApplies true true false = true := by decide
example : solidWastePreventionApplies true true true = false := by decide

end LocalLaw.«江西省».«九江市».«九江市固体废物污染环境防治条例»
