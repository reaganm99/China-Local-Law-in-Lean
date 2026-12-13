import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十九条（节选）　但不得在通道内滞留。
分项核对（滞留限制）
-/
-- 仅核对本条所列国境外人员在本条所指通道内滞留的分支，不推断其他许可。
def appliesTo_99c123dc9228_19 (withinScope remainsInPassage : Bool) : Bool :=
  withinScope && remainsInPassage
theorem rule_99c123dc9228_19 (withinScope remainsInPassage : Bool) :
    appliesTo_99c123dc9228_19 withinScope remainsInPassage = true ↔ withinScope = true ∧ remainsInPassage = true := by
  simp [appliesTo_99c123dc9228_19]
example : appliesTo_99c123dc9228_19 true true = true := by decide
example : appliesTo_99c123dc9228_19 true false = false := by decide
example : appliesTo_99c123dc9228_19 false true = false := by decide
example : appliesTo_99c123dc9228_19 false false = false := by decide

end LocalLaw.Supplement
