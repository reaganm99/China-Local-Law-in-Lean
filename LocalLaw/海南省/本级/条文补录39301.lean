import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十二条（节选）　申请集会、游行、示威的负责人决定不举行集会、游行、示威，可随时用书面形式撤回申请，或将许可通知书退还主管机关。
负责人不再举行时的申请处理
-/
-- 限书面撤回或将许可通知书退还主管机关两种方式。
def appliesTo_b0ec215c7918_12 (responsibleApplicant cancelled writtenWithdrawal returnsNotice : Bool) : Bool :=
  responsibleApplicant && cancelled && (writtenWithdrawal || returnsNotice)
theorem rule_b0ec215c7918_12 : appliesTo_b0ec215c7918_12 true true false true = true ∧ appliesTo_b0ec215c7918_12 false true false true = false := by decide
example : appliesTo_b0ec215c7918_12 true true false true = true := by decide
example : appliesTo_b0ec215c7918_12 true true true false = true := by decide
example : appliesTo_b0ec215c7918_12 false true false true = false := by decide
example : appliesTo_b0ec215c7918_12 true false false true = false := by decide
example : appliesTo_b0ec215c7918_12 true true false false = false := by decide

end LocalLaw.Supplement
