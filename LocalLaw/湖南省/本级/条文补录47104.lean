import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二十五条（节选）　禁止从事烧窑、烧荒、
分项核对（用火限制）
-/
-- 仅译条文所指范围内危害安全的烧窑、烧荒两个分支，范围及影响由外部给定。
def appliesTo_99c123dc9228_25 (withinScope harmful kilnBurning fieldBurning : Bool) : Bool :=
  withinScope && (harmful && (kilnBurning || fieldBurning))
theorem rule_99c123dc9228_25 (withinScope harmful kilnBurning fieldBurning : Bool) :
    appliesTo_99c123dc9228_25 withinScope harmful kilnBurning fieldBurning = true ↔ withinScope = true ∧ (harmful = true ∧ (kilnBurning = true ∨ fieldBurning = true)) := by
  simp [appliesTo_99c123dc9228_25]
example : appliesTo_99c123dc9228_25 true true true true = true := by decide
example : appliesTo_99c123dc9228_25 true true true false = true := by decide
example : appliesTo_99c123dc9228_25 true true false true = true := by decide
example : appliesTo_99c123dc9228_25 true true false false = false := by decide
example : appliesTo_99c123dc9228_25 true false true true = false := by decide
example : appliesTo_99c123dc9228_25 true false true false = false := by decide
example : appliesTo_99c123dc9228_25 true false false true = false := by decide
example : appliesTo_99c123dc9228_25 true false false false = false := by decide

end LocalLaw.Supplement
