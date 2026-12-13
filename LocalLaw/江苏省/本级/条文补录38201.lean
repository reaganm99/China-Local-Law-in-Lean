import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第九条（节选）　利用财政性资金设立的科技计划项目所形成的科技成果，有关权益归属项目承担单位，国家另有规定或者科技计划项目主管部门与项目承担单位另有书面约定的除外。
财政设项科技成果的默认归属
-/
-- 核对项目承担单位取得权益的一般情形。书面约定限主管部门与承担单位之间。
def appliesTo_dffa907e08c8_9 (publicFunds planResult stateOverride writtenAgreement : Bool) : Bool :=
  publicFunds && planResult && !stateOverride && !writtenAgreement
theorem rule_dffa907e08c8_9 : appliesTo_dffa907e08c8_9 true true false false = true ∧ appliesTo_dffa907e08c8_9 false true false false = false := by decide
example : appliesTo_dffa907e08c8_9 true true false false = true := by decide
example : appliesTo_dffa907e08c8_9 false true false false = false := by decide
example : appliesTo_dffa907e08c8_9 true false false false = false := by decide
example : appliesTo_dffa907e08c8_9 true true true false = false := by decide
example : appliesTo_dffa907e08c8_9 true true false true = false := by decide

end LocalLaw.Supplement
