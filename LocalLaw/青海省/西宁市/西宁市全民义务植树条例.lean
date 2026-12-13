import Std

/- 《西宁市全民义务植树条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市全民义务植树条例»

/- 原文
第十四条　单位义务植树工作纳入年度目标责任制考核内容。
-/

/- 单位义务植树工作的考核归属。单位义务植树工作纳入年度目标责任制考核。 -/
inductive AssessmentItem where
  | unitObligatoryTreePlanting | other
  deriving DecidableEq

def includesUnitTreePlanting (items : List AssessmentItem) : Bool :=
  items.contains .unitObligatoryTreePlanting

theorem omittedPlantingFailsAssessmentRequirement
    (items : List AssessmentItem) (omitted : AssessmentItem.unitObligatoryTreePlanting ∉ items) :
    includesUnitTreePlanting items = false := by
  simpa [includesUnitTreePlanting] using omitted

example : includesUnitTreePlanting [.other, .unitObligatoryTreePlanting] = true := by decide
example : includesUnitTreePlanting [.other] = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市全民义务植树条例»
