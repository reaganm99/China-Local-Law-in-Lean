import Std

/- 《成都市古树名木保护管理规定》
成都市人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
-/

namespace LocalLaw.«四川省».«成都市».«成都市古树名木保护管理规定»

/- 原文
第十一条　古树名木主管部门应当按照"一树一档"要求，建立古树名木图文档案；每五年开展一次普查，每年组织一次检查，对古树名木信息实施动态管理。
-/

/- 一树一档及普查检查频次。主管部门一树一档管理，每五年普查一次且每年检查一次 -/
def ancientTreeRecordsCompliant (oneFilePerTree : Bool) (surveyYears inspectionYears : Nat) : Bool :=
  oneFilePerTree && decide (surveyYears ≤ 5 ∧ inspectionYears ≤ 1)

theorem ancientTreeReviewIntervals :
    ancientTreeRecordsCompliant true 5 1 = true ∧
    ancientTreeRecordsCompliant true 6 1 = false ∧
    ancientTreeRecordsCompliant true 5 2 = false := by decide

example : ancientTreeRecordsCompliant true 4 1 = true := by decide
example : ancientTreeRecordsCompliant false 4 1 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市古树名木保护管理规定»
