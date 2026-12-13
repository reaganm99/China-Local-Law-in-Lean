import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十一条（节选）　核发收据只能收取成本费，不能收取成本费以外的其他费用。
核发收据的收费限制
-/
-- 只检查核发时不存在成本费之外的其他费用，未要求必收成本费。
def appliesTo_a4b86dedb239_11 (receiptIssued extraCharge : Bool) : Bool :=
  receiptIssued && !extraCharge
theorem rule_a4b86dedb239_11 : appliesTo_a4b86dedb239_11 true false = true ∧ appliesTo_a4b86dedb239_11 false false = false := by decide
example : appliesTo_a4b86dedb239_11 true false = true := by decide
example : appliesTo_a4b86dedb239_11 false false = false := by decide
example : appliesTo_a4b86dedb239_11 true true = false := by decide

end LocalLaw.Supplement
