import Std

/- 《中山市中山特色菜产业发展促进条例》
中山市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
-/

namespace LocalLaw.«广东省».«中山市».«中山市中山特色菜产业发展促进条例»

/- 原文
第三条　本条例所称中山特色菜，是指具有以下特征之一的菜品、小吃，包括但不限于红烧石岐乳鸽、小榄炸鱼球、沙溪扣肉、三乡濑粉、中山荔枝柴烧鹅、中山金吒等：
（一）以中山特色食材为主要原材料的；
（二）采用中山技艺加工制作的，工艺流程相对完整；
（三）体现中山地域饮食文化或者历史渊源的；
（四）具有本地特色并经行业认定或者市民广泛认同的。
-/

/- 特色菜四项特征。以已属于菜品或小吃为前提，分别记录主要原料、制作技艺及工艺完整度、文化或历史渊源，以及本地特色与认同。 -/
def zhongshanDishTraits (mainIngredient technique complete cultural historical
    localTrait industryRecognition publicRecognition : Bool) : Bool :=
  mainIngredient || (technique && complete) || cultural || historical ||
    (localTrait && (industryRecognition || publicRecognition))

theorem completeZhongshanTechniqueQualifies :
    zhongshanDishTraits false true true false false false false false = true := by decide

example : zhongshanDishTraits false false false false false true false true = true := by
  decide
example : zhongshanDishTraits false true false false false false false true = false := by
  decide

/- 原文
第四条　本条例所称中山特色食材，是指在本市具有较大生产规模或者较高市场认可度，或者已获得地理标志保护以及符合地理标志条件的农产品及加工品，包括但不限于石岐鸽、沙栏鸡、黄圃腊味、神湾菠萝、三角生鱼、中山脆肉鲩、中山麻鸭等。
-/

/- 特色食材的定义条件。以农产品及其加工品资格为前提，记录本地生产规模、市场认可度、地理标志保护及符合地理标志条件四个入口。 -/
def zhongshanIngredient (agriculturalProductOrProcessed localScale marketRecognition
    giProtected giEligible : Bool) : Bool :=
  agriculturalProductOrProcessed && (localScale || marketRecognition || giProtected || giEligible)

theorem geographicIndicationEligibilityQualifies :
    zhongshanIngredient true false false false true = true := by decide

example : zhongshanIngredient true false true false false = true := by decide
example : zhongshanIngredient false true true true true = false := by decide

end LocalLaw.«广东省».«中山市».«中山市中山特色菜产业发展促进条例»
