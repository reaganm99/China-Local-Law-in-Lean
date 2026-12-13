import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十二条（节选）　电子商务平台经营者不得为使用禁止食用的野生动物及其制品制作的食品提供推介、点餐、配送或者其他服务。
电子商务平台不得提供的服务
-/
-- 仅核对列出的服务类型，其他服务未排除。
def appliesTo_325032f06bc0_32 (platformOperator prohibitedWildlifeFood recommendation ordering delivery : Bool) : Bool :=
  platformOperator && prohibitedWildlifeFood && (recommendation || ordering || delivery)
theorem rule_325032f06bc0_32 : appliesTo_325032f06bc0_32 true true false false true = true ∧ appliesTo_325032f06bc0_32 false true false false true = false := by decide
example : appliesTo_325032f06bc0_32 true true false false true = true := by decide
example : appliesTo_325032f06bc0_32 true true false true false = true := by decide
example : appliesTo_325032f06bc0_32 true true true false false = true := by decide
example : appliesTo_325032f06bc0_32 false true false false true = false := by decide
example : appliesTo_325032f06bc0_32 true false false false true = false := by decide
example : appliesTo_325032f06bc0_32 true true false false false = false := by decide

end LocalLaw.Supplement
