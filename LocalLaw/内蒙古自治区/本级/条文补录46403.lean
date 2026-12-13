import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第十六条（节选）　重要经济目标遭空袭时，重要经济目标单位应当立即向所在地人民防空指挥部报告情况，
分项核对（紧急报告缺项）
-/
-- 只译本条报告义务，事件及主体均已确定时核对是否立即向规定的属地机关报告，其他事项另计。
def appliesTo_460ee8a1af61_16 (coveredUnit eventOccurred reportedImmediately properRecipient : Bool) : Bool :=
  coveredUnit && (eventOccurred && (!reportedImmediately || !properRecipient))
theorem rule_460ee8a1af61_16 (coveredUnit eventOccurred reportedImmediately properRecipient : Bool) :
    appliesTo_460ee8a1af61_16 coveredUnit eventOccurred reportedImmediately properRecipient = true ↔ coveredUnit = true ∧ (eventOccurred = true ∧ (reportedImmediately = false ∨ properRecipient = false)) := by
  simp [appliesTo_460ee8a1af61_16]
example : appliesTo_460ee8a1af61_16 true true true false = true := by decide
example : appliesTo_460ee8a1af61_16 true true false true = true := by decide
example : appliesTo_460ee8a1af61_16 true true false false = true := by decide
example : appliesTo_460ee8a1af61_16 true true true true = false := by decide
example : appliesTo_460ee8a1af61_16 true false true true = false := by decide
example : appliesTo_460ee8a1af61_16 true false true false = false := by decide
example : appliesTo_460ee8a1af61_16 true false false true = false := by decide
example : appliesTo_460ee8a1af61_16 true false false false = false := by decide

end LocalLaw.Supplement
