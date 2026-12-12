import Std

/- 《金华市城市绿化条例》
金华市人民代表大会常务委员会 · 索引公布日 2021-04-06，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
-/

namespace LocalLaw.«浙江省».«金华市».«金华市城市绿化条例»

/- 原文
第十三条　新建、改建公共建筑和新建高架桥、人行天桥、环卫设施等市政公用设施，适宜采取立体绿化的，应当按照相关标准和技术规范实施立体绿化。
鼓励对前款以外的新建建（构）筑物和适宜实施立体绿化的既有建（构）筑物、公共空间、边坡等实施立体绿化。
立体绿化面积可以按照省的有关规定折算为建设项目附属绿地面积。
-/

/- 第一款规定的建设情形。适宜立体绿化时，新建或改建公共建筑、新建指定范围市政公用设施须实施 -/
def requiresVerticalGreening (suitable newPublic rebuiltPublic newMunicipal : Bool) : Bool :=
  suitable && (newPublic || rebuiltPublic || newMunicipal)

theorem verticalGreeningProjects :
    requiresVerticalGreening true false true false = true ∧
    requiresVerticalGreening true false false true = true := by decide

example : requiresVerticalGreening true true false false = true := by decide
example : requiresVerticalGreening false true false false = false := by decide

/- 原文
第十四条　利用公共绿地地下空间的，不得破坏原有地形地貌、水体等绿化景观，地下设施上缘应当留有保障树木正常生长要求的覆土层，并符合国家、省、市相关标准和技术规范。
-/

/- 公共绿地地下空间利用。同时保持原景观、留足保障树木生长的覆土层并符合相关标准规范 -/
def undergroundGreenSpaceComplies (landscapePreserved soilAdequate standardsMet : Bool) : Bool :=
  landscapePreserved && soilAdequate && standardsMet

theorem adequateSoilRequired (landscapePreserved standardsMet : Bool) :
    undergroundGreenSpaceComplies landscapePreserved false standardsMet = false := by
  cases landscapePreserved <;> rfl

example : undergroundGreenSpaceComplies true true true = true := by decide
example : undergroundGreenSpaceComplies true true false = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市城市绿化条例»
