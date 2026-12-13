import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第二条（节选）　散居少数民族是指居住在民族自治地方以外的少数民族和居住在民族自治地方但不是实行区域自治的少数民族。
散居少数民族的定义
-/
-- 限少数民族成员，居住于自治地方内的还须不属于当地实行区域自治的民族。
def appliesTo_862d13e5b518_2 (minority insideAutonomousArea isLocalAutonomousGroup : Bool) : Bool :=
  minority && (!insideAutonomousArea || !isLocalAutonomousGroup)
theorem rule_862d13e5b518_2 : appliesTo_862d13e5b518_2 true false false = true ∧ appliesTo_862d13e5b518_2 false false false = false := by decide
example : appliesTo_862d13e5b518_2 true false false = true := by decide
example : appliesTo_862d13e5b518_2 false false false = false := by decide
example : appliesTo_862d13e5b518_2 true true true = false := by decide

end LocalLaw.Supplement
