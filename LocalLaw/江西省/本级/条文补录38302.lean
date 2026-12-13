import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十六条（节选）　经营者不得违反反不正当竞争法第十一条第二项规定，在有奖销售活动开始后变更有奖销售信息，但增加奖项、延长兑奖期限等变更有利于消费者的信息除外。
有奖销售活动开始后变更的禁止范围
-/
-- 仅核引用规定下的一般禁令，增加奖项和延长兑奖期限等有利于消费者的变更除外。
def appliesTo_d7b7cc1a341d_16 (operator started changesPrizeInfo benefitsConsumers : Bool) : Bool :=
  operator && started && changesPrizeInfo && !benefitsConsumers
theorem rule_d7b7cc1a341d_16 : appliesTo_d7b7cc1a341d_16 true true true false = true ∧ appliesTo_d7b7cc1a341d_16 false true true false = false := by decide
example : appliesTo_d7b7cc1a341d_16 true true true false = true := by decide
example : appliesTo_d7b7cc1a341d_16 false true true false = false := by decide
example : appliesTo_d7b7cc1a341d_16 true false true false = false := by decide
example : appliesTo_d7b7cc1a341d_16 true true false false = false := by decide
example : appliesTo_d7b7cc1a341d_16 true true true true = false := by decide

end LocalLaw.Supplement
