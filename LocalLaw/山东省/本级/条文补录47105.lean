import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十六条（节选）　不得停留或者从事其他固定性活动。
分项核对（停留禁令）
-/
-- 仅译本条第二款中所列境外人员在该款适用场合下的两类禁止行为，不判断通行资格。
def appliesTo_09fa367ed826_26 (withinScope stays performsFixedActivity : Bool) : Bool :=
  withinScope && (stays || performsFixedActivity)
theorem rule_09fa367ed826_26 (withinScope stays performsFixedActivity : Bool) :
    appliesTo_09fa367ed826_26 withinScope stays performsFixedActivity = true ↔ withinScope = true ∧ (stays = true ∨ performsFixedActivity = true) := by
  simp [appliesTo_09fa367ed826_26]
example : appliesTo_09fa367ed826_26 true true true = true := by decide
example : appliesTo_09fa367ed826_26 true true false = true := by decide
example : appliesTo_09fa367ed826_26 true false true = true := by decide
example : appliesTo_09fa367ed826_26 true false false = false := by decide
example : appliesTo_09fa367ed826_26 false true true = false := by decide
example : appliesTo_09fa367ed826_26 false true false = false := by decide
example : appliesTo_09fa367ed826_26 false false true = false := by decide
example : appliesTo_09fa367ed826_26 false false false = false := by decide

end LocalLaw.Supplement
