import Std

/- 《大连市海域使用管理条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fdcc173ede
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市海域使用管理条例»

/- 原文
第三条　在本市管理海域范围内持续使用特定海域3个月以上的排他性用海活动，适用本条例。
-/

/- 条例适用范围。以本市管理范围、排他性和持续使用不少于三个月共同确定适用范围 -/
def seaUseWithinScope (withinCityWaters exclusive : Bool) (continuousMonths : Nat) : Prop :=
  withinCityWaters = true ∧ exclusive = true ∧ 3 ≤ continuousMonths

theorem threeMonthsMeetsDurationThreshold :
    seaUseWithinScope true true 3 := by
  unfold seaUseWithinScope
  decide

example : seaUseWithinScope true true 4 := by
  unfold seaUseWithinScope
  decide
example : ¬ seaUseWithinScope true true 2 := by
  unfold seaUseWithinScope
  decide
example : ¬ seaUseWithinScope true false 3 := by
  unfold seaUseWithinScope
  decide

/- 原文
第十五条　海域使用实行分级审批：
（一）围海30公顷以下和不改变海域自然属性300公顷以下的项目用海，由区（市）县人民政府批准，报市人民政府备案；
（二）围海30公顷以上60公顷以下和不改变海域自然属性300公顷以上500公顷以下的项目用海，由市人民政府批准，报省人民政府备案。
前款所称"以下"不包括本数在内。
-/

/- 第一款围海和不改变海域自然属性项目的分级审批。按两类项目分别比较面积下限及排除上限，并记录审批和备案机关；用百分之一公顷为面积单位 -/
inductive SeaUseKind where
  | enclosure | naturalAttributesUnchanged

inductive ApprovalAndFiling where
  | districtApprovalCityFiling | cityApprovalProvinceFiling
  deriving DecidableEq

def approvalAndFiling (use : SeaUseKind) (areaInHundredthsOfHectare : Nat) :
    Option ApprovalAndFiling :=
  let (cityMinimum, cityUpperBound) := match use with
    | .enclosure => (3000, 6000)
    | .naturalAttributesUnchanged => (30000, 50000)
  if areaInHundredthsOfHectare < cityMinimum then
    some .districtApprovalCityFiling
  else if areaInHundredthsOfHectare < cityUpperBound then
    some .cityApprovalProvinceFiling
  else
    none

theorem enclosureAtThirtyMovesToCity :
    approvalAndFiling .enclosure 3000 = some .cityApprovalProvinceFiling := by decide

example : approvalAndFiling .enclosure 2999 = some .districtApprovalCityFiling := by decide
example : approvalAndFiling .enclosure 6000 = none := by decide
example : approvalAndFiling .naturalAttributesUnchanged 30000 =
    some .cityApprovalProvinceFiling := by decide
example : approvalAndFiling .naturalAttributesUnchanged 50000 = none := by decide

end LocalLaw.«辽宁省».«大连市».«大连市海域使用管理条例»
