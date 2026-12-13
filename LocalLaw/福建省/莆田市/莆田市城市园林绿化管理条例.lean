import Std

/- 《莆田市城市园林绿化管理条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市城市园林绿化管理条例»

/- 原文
第三条　城市园林绿化应当坚持以人为本、生态优先、科学规划、因地制宜、建管并重的原则，注重地域特色、文化传承、景观融合，城市生态绿心及周边城区宜结合河网水系展现“荔林水乡”景观特色。
-/

/- 第三条末句关于城市生态绿心及周边城区的景观建议。城市生态绿心及周边城区宜结合河网水系展现荔林水乡景观特色 -/
def landscapeRecommendationApplies (inEcologicalGreenHeart inSurroundingUrbanArea : Bool) :
    Bool :=
  inEcologicalGreenHeart || inSurroundingUrbanArea

theorem landscapeRecommendationInEitherArea (greenHeart surrounding : Bool)
    (h : greenHeart = true ∨ surrounding = true) :
    landscapeRecommendationApplies greenHeart surrounding = true := by
  rcases h with h | h
  · simp [landscapeRecommendationApplies, h]
  · simp [landscapeRecommendationApplies, h]

example : landscapeRecommendationApplies false true = true := rfl
example : landscapeRecommendationApplies false false = false := rfl

end LocalLaw.«福建省».«莆田市».«莆田市城市园林绿化管理条例»
