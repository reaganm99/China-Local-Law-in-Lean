import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十九条（节选）　投票结束后，缺席的代表或者选民不能再行投票。
投票结束后补投禁令
-/
-- 限原投票时缺席的代表或者选民。
def appliesTo_a29e12877af3_49 (votingClosed absent representative voter : Bool) : Bool :=
  votingClosed && absent && (representative || voter)
theorem rule_a29e12877af3_49 : appliesTo_a29e12877af3_49 true true false true = true ∧ appliesTo_a29e12877af3_49 false true false true = false := by decide
example : appliesTo_a29e12877af3_49 true true false true = true := by decide
example : appliesTo_a29e12877af3_49 true true true false = true := by decide
example : appliesTo_a29e12877af3_49 false true false true = false := by decide
example : appliesTo_a29e12877af3_49 true false false true = false := by decide
example : appliesTo_a29e12877af3_49 true true false false = false := by decide

end LocalLaw.Supplement
