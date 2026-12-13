import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十八条（节选）　散居少数民族人口较多地方的人民政府，在制定国民经济和社会发展计划的时候，要充分照顾散居少数民族的特点和需要。
制定发展计划时的照顾义务
-/
-- 核对充分照顾散居少数民族特点和需要的义务何时适用。
def appliesTo_3a2385d78f22_18 (manyScatteredMinorities localGovernment draftingDevelopmentPlan : Bool) : Bool :=
  manyScatteredMinorities && localGovernment && draftingDevelopmentPlan
theorem rule_3a2385d78f22_18 : appliesTo_3a2385d78f22_18 true true true = true ∧ appliesTo_3a2385d78f22_18 false true true = false := by decide
example : appliesTo_3a2385d78f22_18 true true true = true := by decide
example : appliesTo_3a2385d78f22_18 false true true = false := by decide
example : appliesTo_3a2385d78f22_18 true false true = false := by decide
example : appliesTo_3a2385d78f22_18 true true false = false := by decide

end LocalLaw.Supplement
