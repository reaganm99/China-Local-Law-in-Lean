import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十三条（节选）　在急性传染性地方病暴发期，进出疫区用于地方病防治的专用车辆，依据有关规定，减免缴纳有关费用。
地方病防治车辆费用减免
-/
-- 限本条指定暴发期的专用车辆优惠，减免范围另依有关规定。
def appliesTo_1a5f89e11c3b_33 (outbreak entersArea leavesArea dedicatedVehicle diseaseControl : Bool) : Bool :=
  outbreak && (entersArea || leavesArea) && dedicatedVehicle && diseaseControl
theorem rule_1a5f89e11c3b_33 : appliesTo_1a5f89e11c3b_33 true false true true true = true ∧ appliesTo_1a5f89e11c3b_33 false false true true true = false := by decide
example : appliesTo_1a5f89e11c3b_33 true false true true true = true := by decide
example : appliesTo_1a5f89e11c3b_33 true true false true true = true := by decide
example : appliesTo_1a5f89e11c3b_33 false false true true true = false := by decide
example : appliesTo_1a5f89e11c3b_33 true false false true true = false := by decide
example : appliesTo_1a5f89e11c3b_33 true false true false true = false := by decide
example : appliesTo_1a5f89e11c3b_33 true false true true false = false := by decide

end LocalLaw.Supplement
