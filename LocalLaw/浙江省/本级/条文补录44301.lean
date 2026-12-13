import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二十七条（节选）　经营高空、高速、水上水下、探险等高风险项目的单位应当制定安全操作规程，每日投入运营前对涉及人身安全的设施、设备进行试运行和例行安全检查，并对安全附件和安全保护装置进行检查确认。
高风险经营项目的日常合规要求
-/
-- 限列举高风险项目经营单位，试运行和例检均指每日运营前涉及人身安全的设施设备，附件和保护装置均须检查确认。
def appliesTo_b5167ffa0dff_27 (writtenSafetyRules dailyTrial routineCheck accessoriesChecked protectionChecked : Bool) : Bool :=
  writtenSafetyRules && dailyTrial && routineCheck && accessoriesChecked && protectionChecked
theorem rule_b5167ffa0dff_27 : appliesTo_b5167ffa0dff_27 true true true true true = true ∧ appliesTo_b5167ffa0dff_27 false true true true true = false := by decide
example : appliesTo_b5167ffa0dff_27 true true true true true = true := by decide
example : appliesTo_b5167ffa0dff_27 false true true true true = false := by decide
example : appliesTo_b5167ffa0dff_27 true false true true true = false := by decide
example : appliesTo_b5167ffa0dff_27 true true false true true = false := by decide
example : appliesTo_b5167ffa0dff_27 true true true false true = false := by decide
example : appliesTo_b5167ffa0dff_27 true true true true false = false := by decide

end LocalLaw.Supplement
