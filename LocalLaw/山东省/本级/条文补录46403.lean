import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十七条（节选）　应当征得作战工程管理单位的上级主管军事机关和当地军事设施保护委员会同意，
分项核对（建设同意要件）
-/
-- 仅译该款所列建设活动中两项同意缺少任一项的情形，取得同意不足以推出其他条件已满足。
def appliesTo_09fa367ed826_27 (specifiedConstruction superiorConsent localCommitteeConsent : Bool) : Bool :=
  specifiedConstruction && (!superiorConsent || !localCommitteeConsent)
theorem rule_09fa367ed826_27 (specifiedConstruction superiorConsent localCommitteeConsent : Bool) :
    appliesTo_09fa367ed826_27 specifiedConstruction superiorConsent localCommitteeConsent = true ↔ specifiedConstruction = true ∧ (superiorConsent = false ∨ localCommitteeConsent = false) := by
  simp [appliesTo_09fa367ed826_27]
example : appliesTo_09fa367ed826_27 true true false = true := by decide
example : appliesTo_09fa367ed826_27 true false true = true := by decide
example : appliesTo_09fa367ed826_27 true false false = true := by decide
example : appliesTo_09fa367ed826_27 true true true = false := by decide
example : appliesTo_09fa367ed826_27 false true true = false := by decide
example : appliesTo_09fa367ed826_27 false true false = false := by decide
example : appliesTo_09fa367ed826_27 false false true = false := by decide
example : appliesTo_09fa367ed826_27 false false false = false := by decide

end LocalLaw.Supplement
