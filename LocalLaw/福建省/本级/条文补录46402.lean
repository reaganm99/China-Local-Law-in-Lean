import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第十六条（节选）　但因物种保护、科学研究确需网捕、电子诱捕以及植保作业等除外。
分项核对（物种保护和科研例外）
-/
-- 只核对因物种保护或科学研究确需条文明列两种方式之一的分支，植保作业等另计。
def appliesTo_428e7be28098_16 (speciesConservation research needsListedMethod : Bool) : Bool :=
  (speciesConservation || research) && needsListedMethod
theorem rule_428e7be28098_16 (speciesConservation research needsListedMethod : Bool) :
    appliesTo_428e7be28098_16 speciesConservation research needsListedMethod = true ↔ (speciesConservation = true ∨ research = true) ∧ needsListedMethod = true := by
  simp [appliesTo_428e7be28098_16]
example : appliesTo_428e7be28098_16 true true true = true := by decide
example : appliesTo_428e7be28098_16 true false true = true := by decide
example : appliesTo_428e7be28098_16 false true true = true := by decide
example : appliesTo_428e7be28098_16 true true false = false := by decide
example : appliesTo_428e7be28098_16 true false false = false := by decide
example : appliesTo_428e7be28098_16 false true false = false := by decide
example : appliesTo_428e7be28098_16 false false true = false := by decide
example : appliesTo_428e7be28098_16 false false false = false := by decide

end LocalLaw.Supplement
