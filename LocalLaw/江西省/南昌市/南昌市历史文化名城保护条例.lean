import Std

/- 《南昌市历史文化名城保护条例》
南昌市人民代表大会常务委员会 · 索引公布日 2017-12-05，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市历史文化名城保护条例»

/- 原文
第二十条　历史风貌区保护规划应当包括以下内容：
1.  评估风貌区特色和历史价值，提出风貌区控制内容和保护要求；
2.  风貌区的保护范围，包括核心保护范围和建设控制地带；
3.  建筑分类保护和控制措施；
4.  街巷、历史环境要素的保护控制。
-/

/- 历史风貌区保护规划组成。规划评估价值、提出保护要求、划定核心建设控制区并制定建筑街巷要素保护措施 -/
def historicCharacterAreaPlanContents (historicalAssessment protectionRequirements coreAndControlAreas buildingClassControls streetAndHistoricElementControls : Bool) : Bool :=
  historicalAssessment && protectionRequirements && coreAndControlAreas && buildingClassControls && streetAndHistoricElementControls

theorem historicCharacterAreaPlanContentsBoundary :
    historicCharacterAreaPlanContents true true true true true = true ∧ historicCharacterAreaPlanContents true true true true false = false := by decide

example : historicCharacterAreaPlanContents true true true true true = true := by decide
example : historicCharacterAreaPlanContents true true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市历史文化名城保护条例»
