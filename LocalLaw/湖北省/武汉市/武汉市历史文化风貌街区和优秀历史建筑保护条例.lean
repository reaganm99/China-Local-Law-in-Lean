import Std

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
武汉市人民代表大会常务委员会 · 索引公布日 2012-12-09
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市历史文化风貌街区和优秀历史建筑保护条例»

/- 原文
第四十六条　鼓励具有重要历史意义的优秀历史建筑所有权人、使用人开办展馆展室，对社会开放。
-/

/- 历史建筑公共展馆展室开放倡导。鼓励有重要历史意义的优秀历史建筑所有权人或使用人开设展馆展室向公众开放 -/
def historicalBuildingPublicExhibitionEncouraged (importantHistoricalBuilding owner user publicExhibitionSpace : Bool) : Bool :=
  importantHistoricalBuilding && (owner || user) && publicExhibitionSpace

theorem historicalBuildingPublicExhibitionEncouragedBoundary :
    historicalBuildingPublicExhibitionEncouraged true true true true = true ∧ historicalBuildingPublicExhibitionEncouraged true true true false = false := by decide

example : historicalBuildingPublicExhibitionEncouraged true true true true = true := by decide
example : historicalBuildingPublicExhibitionEncouraged true true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市历史文化风貌街区和优秀历史建筑保护条例»
