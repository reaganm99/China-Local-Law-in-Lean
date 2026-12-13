import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十二条（节选）　基层供销合作社因章程规定的解散事由出现、社员（代表）大会决议解散、因合并或者分立需要解散、依法被吊销营业执照或者被撤销等原因解散，依法完成清算、注销登记后终止。
基层供销合作社终止条件
-/
-- 解散依据已合法成立，清算和注销登记须均已完成。
def appliesTo_cb02cc99a150_22 (dissolved liquidationComplete deregistered : Bool) : Bool :=
  dissolved && liquidationComplete && deregistered
theorem rule_cb02cc99a150_22 : appliesTo_cb02cc99a150_22 true true true = true ∧ appliesTo_cb02cc99a150_22 false true true = false := by decide
example : appliesTo_cb02cc99a150_22 true true true = true := by decide
example : appliesTo_cb02cc99a150_22 false true true = false := by decide
example : appliesTo_cb02cc99a150_22 true false true = false := by decide
example : appliesTo_cb02cc99a150_22 true true false = false := by decide

end LocalLaw.Supplement
