import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第二十三条（节选）　游客故意破坏园内设施和警示标志的，责令赔偿损失，造成他人人身及财产损害的，承担赔偿责任。
游客损害园内财物的赔偿
-/
-- 限园内设施和警示标志的故意损坏，核对责令赔偿损失的分支。
def appliesTo_ff6dbec764d2_23 (visitor intentional damageToListedProperty : Bool) : Bool :=
  visitor && intentional && damageToListedProperty
theorem rule_ff6dbec764d2_23 : appliesTo_ff6dbec764d2_23 true true true = true ∧ appliesTo_ff6dbec764d2_23 false true true = false := by decide
example : appliesTo_ff6dbec764d2_23 true true true = true := by decide
example : appliesTo_ff6dbec764d2_23 false true true = false := by decide
example : appliesTo_ff6dbec764d2_23 true false true = false := by decide
example : appliesTo_ff6dbec764d2_23 true true false = false := by decide

end LocalLaw.Supplement
