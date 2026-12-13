import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第六条（节选）　企业不得向职工收取货币、实物等作为"入厂押金"。
以入厂押金为名收取财物
-/
-- 仅列明货币和实物分支，不排除其他形式。
def appliesTo_f623fb229e98_6 (enterprise fromEmployee entryDeposit money goods : Bool) : Bool :=
  enterprise && fromEmployee && entryDeposit && (money || goods)
theorem rule_f623fb229e98_6 : appliesTo_f623fb229e98_6 true true true false true = true ∧ appliesTo_f623fb229e98_6 false true true false true = false := by decide
example : appliesTo_f623fb229e98_6 true true true false true = true := by decide
example : appliesTo_f623fb229e98_6 true true true true false = true := by decide
example : appliesTo_f623fb229e98_6 false true true false true = false := by decide
example : appliesTo_f623fb229e98_6 true false true false true = false := by decide
example : appliesTo_f623fb229e98_6 true true false false true = false := by decide
example : appliesTo_f623fb229e98_6 true true true false false = false := by decide

end LocalLaw.Supplement
