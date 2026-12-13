import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第二十条（节选）　负责培训国家工作人员的各类教育机构，应当将国防教育纳入培训计划，设置适当的国防教育课程。
培训机构的课程安排
-/
-- 以负责国家工作人员培训为范围，核对计划及适当课程两项均落实。
def appliesTo_a614a187900b_20 (trainsStateStaff includedInPlan appropriateCourse : Bool) : Bool :=
  trainsStateStaff && includedInPlan && appropriateCourse
theorem rule_a614a187900b_20 : appliesTo_a614a187900b_20 true true true = true ∧ appliesTo_a614a187900b_20 false true true = false := by decide
example : appliesTo_a614a187900b_20 true true true = true := by decide
example : appliesTo_a614a187900b_20 false true true = false := by decide
example : appliesTo_a614a187900b_20 true false true = false := by decide
example : appliesTo_a614a187900b_20 true true false = false := by decide

end LocalLaw.Supplement
