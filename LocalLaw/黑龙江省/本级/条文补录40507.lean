import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十条（节选）　技术出让方持技术合同登记机构认定登记的技术合同和现金审批单及结算凭证到银行提取技术贸易奖酬金现金。
技术出让方银行提取奖酬金的凭证
-/
-- 仅核对首句出让方材料，不处理受让方。
def appliesTo_67b1e7f64844_20 (recognizedRegisteredContract cashApproval settlementVoucher : Bool) : Bool :=
  recognizedRegisteredContract && cashApproval && settlementVoucher
theorem rule_67b1e7f64844_20 : appliesTo_67b1e7f64844_20 true true true = true ∧ appliesTo_67b1e7f64844_20 false true true = false := by decide
example : appliesTo_67b1e7f64844_20 true true true = true := by decide
example : appliesTo_67b1e7f64844_20 false true true = false := by decide
example : appliesTo_67b1e7f64844_20 true false true = false := by decide
example : appliesTo_67b1e7f64844_20 true true false = false := by decide

end LocalLaw.Supplement
