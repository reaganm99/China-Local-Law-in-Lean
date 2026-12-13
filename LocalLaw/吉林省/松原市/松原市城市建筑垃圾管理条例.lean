import Std

/- 《松原市城市建筑垃圾管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2025-12-15
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城市建筑垃圾管理条例»

/- 原文
第八条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾，不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾。
-/

/- 第八条第一、第二项禁止行为。禁止随意倾倒、抛撒或者堆放建筑垃圾，也禁止将建筑垃圾混入生活垃圾 -/
def prohibitedConstructionWasteHandling
    (constructionWaste arbitraryDisposal mixedIntoHouseholdWaste : Bool) : Bool :=
  constructionWaste && (arbitraryDisposal || mixedIntoHouseholdWaste)

theorem constructionWasteMixedIntoHouseholdWasteProhibited
    (constructionWaste arbitraryDisposal mixedIntoHouseholdWaste : Bool)
    (hWaste : constructionWaste = true) (hMixing : mixedIntoHouseholdWaste = true) :
    prohibitedConstructionWasteHandling constructionWaste arbitraryDisposal mixedIntoHouseholdWaste = true := by
  simp [prohibitedConstructionWasteHandling, hWaste, hMixing]

example : prohibitedConstructionWasteHandling true false true = true := by decide
example : prohibitedConstructionWasteHandling true false false = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城市建筑垃圾管理条例»
