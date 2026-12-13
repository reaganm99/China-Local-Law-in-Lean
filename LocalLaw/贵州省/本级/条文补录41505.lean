import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十九条（节选）　能够通过事中事后监管达到行政许可条件且不会产生严重后果的行政许可事项,推行行政许可告知承诺制。
告知承诺制推行条件
-/
-- 限事中事后监管能够达到行政许可条件且不会产生严重后果的事项。
def appliesTo_8c04426c8c57_39 (conditionsReachableBySupervision seriousConsequences : Bool) : Bool :=
  conditionsReachableBySupervision && !seriousConsequences
theorem rule_8c04426c8c57_39 : appliesTo_8c04426c8c57_39 true false = true ∧ appliesTo_8c04426c8c57_39 false false = false := by decide
example : appliesTo_8c04426c8c57_39 true false = true := by decide
example : appliesTo_8c04426c8c57_39 false false = false := by decide
example : appliesTo_8c04426c8c57_39 true true = false := by decide

end LocalLaw.Supplement
