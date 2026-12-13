import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第二十八条（节选）　农业技术推广机构和农业技术推广人员，有权检举违法推广行为，抵制违背技术规程的干预。
农业技术推广人员与机构的权利
-/
-- 抵制事项限违背技术规程的干预，检举限违法推广行为。
def appliesTo_961dcc051eac_28 (extensionAgency extensionWorker reportIllegalPromotion resistImproperInterference : Bool) : Bool :=
  (extensionAgency || extensionWorker) && (reportIllegalPromotion || resistImproperInterference)
theorem rule_961dcc051eac_28 : appliesTo_961dcc051eac_28 false true false true = true ∧ appliesTo_961dcc051eac_28 false false false true = false := by decide
example : appliesTo_961dcc051eac_28 false true false true = true := by decide
example : appliesTo_961dcc051eac_28 false true true false = true := by decide
example : appliesTo_961dcc051eac_28 true false false true = true := by decide
example : appliesTo_961dcc051eac_28 true false true false = true := by decide
example : appliesTo_961dcc051eac_28 false false false true = false := by decide
example : appliesTo_961dcc051eac_28 false true false false = false := by decide

end LocalLaw.Supplement
