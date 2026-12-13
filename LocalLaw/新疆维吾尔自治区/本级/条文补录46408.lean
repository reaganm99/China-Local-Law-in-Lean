import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第五十四条（节选）　实施下列行为之一，情节轻微，尚不构成犯罪的，依照《中华人民共和国反恐怖主义法》第八十一条的规定处罚：（一）干涉他人宗教信仰自由的;
分项核对（第八十一条转引首项）
-/
-- 仅译干涉他人宗教信仰自由且情节轻微、尚不构成犯罪的分支。
def appliesTo_e68acf1bd3be_54 (interferesWithReligion minorCircumstances constitutesCrime : Bool) : Bool :=
  interferesWithReligion && (minorCircumstances && !constitutesCrime)
theorem rule_e68acf1bd3be_54 (interferesWithReligion minorCircumstances constitutesCrime : Bool) :
    appliesTo_e68acf1bd3be_54 interferesWithReligion minorCircumstances constitutesCrime = true ↔ interferesWithReligion = true ∧ (minorCircumstances = true ∧ constitutesCrime = false) := by
  simp [appliesTo_e68acf1bd3be_54]
example : appliesTo_e68acf1bd3be_54 true true false = true := by decide
example : appliesTo_e68acf1bd3be_54 true true true = false := by decide
example : appliesTo_e68acf1bd3be_54 true false true = false := by decide
example : appliesTo_e68acf1bd3be_54 true false false = false := by decide
example : appliesTo_e68acf1bd3be_54 false true true = false := by decide
example : appliesTo_e68acf1bd3be_54 false true false = false := by decide

end LocalLaw.Supplement
