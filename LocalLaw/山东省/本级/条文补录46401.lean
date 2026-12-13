import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十条（节选）　军事设施管理单位不得将军事设施用于非军事目的，但是因执行抢险救灾等紧急任务的除外。
分项核对（非军事用途限制）
-/
-- 仅译管理单位不得改变用途的分支，因抢险救灾等紧急任务而使用的情形明确排除。
def appliesTo_09fa367ed826_20 (managingUnit nonMilitaryUse urgentDuty : Bool) : Bool :=
  managingUnit && (nonMilitaryUse && !urgentDuty)
theorem rule_09fa367ed826_20 (managingUnit nonMilitaryUse urgentDuty : Bool) :
    appliesTo_09fa367ed826_20 managingUnit nonMilitaryUse urgentDuty = true ↔ managingUnit = true ∧ (nonMilitaryUse = true ∧ urgentDuty = false) := by
  simp [appliesTo_09fa367ed826_20]
example : appliesTo_09fa367ed826_20 true true false = true := by decide
example : appliesTo_09fa367ed826_20 true true true = false := by decide
example : appliesTo_09fa367ed826_20 true false true = false := by decide
example : appliesTo_09fa367ed826_20 true false false = false := by decide
example : appliesTo_09fa367ed826_20 false true true = false := by decide
example : appliesTo_09fa367ed826_20 false true false = false := by decide

end LocalLaw.Supplement
