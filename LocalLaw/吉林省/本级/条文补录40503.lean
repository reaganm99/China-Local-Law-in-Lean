import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十四条（节选）　人民法院已受理的承包合同纠纷，承包合同管理机关不再受理。
承包合同争议不再受理
-/
-- 限承包合同管理机关不再受理的条件。
def appliesTo_4d9ebb1a4ac5_44 (contractDispute courtAccepted : Bool) : Bool :=
  contractDispute && courtAccepted
theorem rule_4d9ebb1a4ac5_44 : appliesTo_4d9ebb1a4ac5_44 true true = true ∧ appliesTo_4d9ebb1a4ac5_44 false true = false := by decide
example : appliesTo_4d9ebb1a4ac5_44 true true = true := by decide
example : appliesTo_4d9ebb1a4ac5_44 false true = false := by decide
example : appliesTo_4d9ebb1a4ac5_44 true false = false := by decide

end LocalLaw.Supplement
