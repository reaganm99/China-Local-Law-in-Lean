import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十四条（节选）　具体方案由军级以上主管军事机关提出，按照规定程序报批划定。
分项核对（方案报批）
-/
-- 仅核对方案是否由条文指定层级以上的主管机关提出并按程序报批，实体条件和审批结论另计。
def appliesTo_09fa367ed826_14 (competentProposer submittedAsRequired : Bool) : Bool :=
  competentProposer && submittedAsRequired
theorem rule_09fa367ed826_14 (competentProposer submittedAsRequired : Bool) :
    appliesTo_09fa367ed826_14 competentProposer submittedAsRequired = true ↔ competentProposer = true ∧ submittedAsRequired = true := by
  simp [appliesTo_09fa367ed826_14]
example : appliesTo_09fa367ed826_14 true true = true := by decide
example : appliesTo_09fa367ed826_14 true false = false := by decide
example : appliesTo_09fa367ed826_14 false true = false := by decide
example : appliesTo_09fa367ed826_14 false false = false := by decide

end LocalLaw.Supplement
