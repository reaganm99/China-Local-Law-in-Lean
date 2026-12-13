import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第六十五条（节选）　交通运输综合执法机构可以通过监控设施设备收集违法行为记录资料，对记录内容审核后作为认定违法行为的证据。
记录资料作为交通违法证据
-/
-- 只处理该机构取得的相应记录经审核后作为认定依据的条件，不推断违法成立。
def appliesTo_cea0c0e1bcaa_65 (transportEnforcement recordedViolation contentReviewed : Bool) : Bool :=
  transportEnforcement && recordedViolation && contentReviewed
theorem rule_cea0c0e1bcaa_65 : appliesTo_cea0c0e1bcaa_65 true true true = true ∧ appliesTo_cea0c0e1bcaa_65 false true true = false := by decide
example : appliesTo_cea0c0e1bcaa_65 true true true = true := by decide
example : appliesTo_cea0c0e1bcaa_65 false true true = false := by decide
example : appliesTo_cea0c0e1bcaa_65 true false true = false := by decide
example : appliesTo_cea0c0e1bcaa_65 true true false = false := by decide

end LocalLaw.Supplement
