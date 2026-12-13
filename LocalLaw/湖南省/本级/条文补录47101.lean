import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十条（节选）　没有划入军事禁区、军事管理区的其他军事设施安全保护范围，
分项核对（定义的排除条件）
-/
-- 仅核对本条所指其他军事设施未划入禁区且未划入管理区这一限定，不判断边界或保护要求。
def appliesTo_99c123dc9228_10 (coveredFacility inClosedZone inManagedZone : Bool) : Bool :=
  coveredFacility && (!inClosedZone && !inManagedZone)
theorem rule_99c123dc9228_10 (coveredFacility inClosedZone inManagedZone : Bool) :
    appliesTo_99c123dc9228_10 coveredFacility inClosedZone inManagedZone = true ↔ coveredFacility = true ∧ (inClosedZone = false ∧ inManagedZone = false) := by
  simp [appliesTo_99c123dc9228_10]
example : appliesTo_99c123dc9228_10 true false false = true := by decide
example : appliesTo_99c123dc9228_10 true true true = false := by decide
example : appliesTo_99c123dc9228_10 true true false = false := by decide
example : appliesTo_99c123dc9228_10 true false true = false := by decide
example : appliesTo_99c123dc9228_10 false true true = false := by decide
example : appliesTo_99c123dc9228_10 false true false = false := by decide

end LocalLaw.Supplement
