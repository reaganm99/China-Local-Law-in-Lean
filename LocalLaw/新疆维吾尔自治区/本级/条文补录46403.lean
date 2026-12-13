import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第六条（节选）　根据《中华人民共和国反恐怖主义法》第三条规定，出于恐怖主义目的，实施下列行为之一的，认定为恐怖活动：
分项核对（目的和行为要件）
-/
-- 仅译总句中法定目的与所列任一行为的合取关系，是否满足各项不得由本定义推定。
def appliesTo_e68acf1bd3be_6 (specifiedPurpose oneListedAct : Bool) : Bool :=
  specifiedPurpose && oneListedAct
theorem rule_e68acf1bd3be_6 (specifiedPurpose oneListedAct : Bool) :
    appliesTo_e68acf1bd3be_6 specifiedPurpose oneListedAct = true ↔ specifiedPurpose = true ∧ oneListedAct = true := by
  simp [appliesTo_e68acf1bd3be_6]
example : appliesTo_e68acf1bd3be_6 true true = true := by decide
example : appliesTo_e68acf1bd3be_6 true false = false := by decide
example : appliesTo_e68acf1bd3be_6 false true = false := by decide
example : appliesTo_e68acf1bd3be_6 false false = false := by decide

end LocalLaw.Supplement
