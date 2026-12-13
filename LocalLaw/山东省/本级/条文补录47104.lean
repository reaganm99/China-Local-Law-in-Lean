import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十九条（节选）　不得修筑围墙、设置铁丝网等障碍物。
分项核对（建设行为限制）
-/
-- 仅核对本条所指范围内修筑围墙或设置其他明列障碍物的禁令，适用范围由外部确认。
def appliesTo_09fa367ed826_19 (withinScope buildsWall installsOtherListedBarrier : Bool) : Bool :=
  withinScope && (buildsWall || installsOtherListedBarrier)
theorem rule_09fa367ed826_19 (withinScope buildsWall installsOtherListedBarrier : Bool) :
    appliesTo_09fa367ed826_19 withinScope buildsWall installsOtherListedBarrier = true ↔ withinScope = true ∧ (buildsWall = true ∨ installsOtherListedBarrier = true) := by
  simp [appliesTo_09fa367ed826_19]
example : appliesTo_09fa367ed826_19 true true true = true := by decide
example : appliesTo_09fa367ed826_19 true true false = true := by decide
example : appliesTo_09fa367ed826_19 true false true = true := by decide
example : appliesTo_09fa367ed826_19 true false false = false := by decide
example : appliesTo_09fa367ed826_19 false true true = false := by decide
example : appliesTo_09fa367ed826_19 false true false = false := by decide
example : appliesTo_09fa367ed826_19 false false true = false := by decide
example : appliesTo_09fa367ed826_19 false false false = false := by decide

end LocalLaw.Supplement
