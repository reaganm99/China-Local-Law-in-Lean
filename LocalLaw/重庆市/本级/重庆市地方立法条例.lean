import Std

/- 《重庆市地方立法条例》
重庆市人民代表大会 · 索引公布日 2024-01-24，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
-/

namespace LocalLaw.«重庆市».«本级».«重庆市地方立法条例»

/- 原文
第十三条　年度立法计划审议项目一般在上一年度立法计划的预备项目中选取，预备项目一般在上一年度立法计划的调研项目中选取。
-/

/- 年度项目一般来源。审议项目通常从上一年预备项目中选择，预备项目通常从上一年调研项目中选择。 -/
inductive LegislativeProjectStage where
  | research | preparatory | deliberation
  deriving DecidableEq
def ordinaryProjectSource : LegislativeProjectStage → Option LegislativeProjectStage
  | .research => none
  | .preparatory => some .research
  | .deliberation => some .preparatory
theorem preparatoryProjectOrdinarySource (previousStage : LegislativeProjectStage) :
    ordinaryProjectSource .preparatory = some previousStage ↔ previousStage = .research := by
  cases previousStage <;> decide
example : ordinaryProjectSource .deliberation = some .preparatory := by decide
example : ordinaryProjectSource .deliberation ≠ some .research := by decide

end LocalLaw.«重庆市».«本级».«重庆市地方立法条例»
