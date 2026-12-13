import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十二条（节选）　奖励见义勇为人员一般公开进行，受奖励的人员要求保密或者有关部门认为应当保密的也可以不公开进行。
见义勇为奖励公开的例外
-/
-- 核对可以不公开的条件，不推断必然不公开。
def appliesTo_3fee857051a3_12 (awarded confidentialityRequested departmentFindsNecessary : Bool) : Bool :=
  awarded && (confidentialityRequested || departmentFindsNecessary)
theorem rule_3fee857051a3_12 : appliesTo_3fee857051a3_12 true false true = true ∧ appliesTo_3fee857051a3_12 false false true = false := by decide
example : appliesTo_3fee857051a3_12 true false true = true := by decide
example : appliesTo_3fee857051a3_12 true true false = true := by decide
example : appliesTo_3fee857051a3_12 false false true = false := by decide
example : appliesTo_3fee857051a3_12 true false false = false := by decide

end LocalLaw.Supplement
