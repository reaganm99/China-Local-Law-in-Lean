import Std

/- 《昆明市地下水保护条例》
昆明市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市地下水保护条例»

/- 原文
第二十七条　除第二十五条第一款规定的情形外，可能危害建筑物安全的区域应当禁止新增取用地下水，并逐步削减地下水取水量。
-/

/- 新增禁令。建筑安全可能受危害区域禁止新增取水并逐步削减，法定例外除外。 -/
def groundwaterSafetyRestriction27 (possibleBuildingHarm newExtraction paragraph25Exception : Bool) : Bool := possibleBuildingHarm && newExtraction && !paragraph25Exception
theorem groundwaterSafetyRestriction27Positive : groundwaterSafetyRestriction27 true true false = true := rfl
example : groundwaterSafetyRestriction27 true true false = true := rfl
example : groundwaterSafetyRestriction27 true true true = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市地下水保护条例»
