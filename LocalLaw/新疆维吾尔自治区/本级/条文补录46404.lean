import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十四条（节选）　中级以上人民法院在审判刑事案件的过程中，可以依法认定恐怖活动组织和人员。
分项核对（法院认定权限）
-/
-- 仅译中级以上人民法院在刑事案件审判过程中可以依法认定所列组织和人员的权限，公告程序另计。
def appliesTo_e68acf1bd3be_14 (intermediateOrHigher criminalTrial lawfulBasis : Bool) : Bool :=
  intermediateOrHigher && (criminalTrial && lawfulBasis)
theorem rule_e68acf1bd3be_14 (intermediateOrHigher criminalTrial lawfulBasis : Bool) :
    appliesTo_e68acf1bd3be_14 intermediateOrHigher criminalTrial lawfulBasis = true ↔ intermediateOrHigher = true ∧ (criminalTrial = true ∧ lawfulBasis = true) := by
  simp [appliesTo_e68acf1bd3be_14]
example : appliesTo_e68acf1bd3be_14 true true true = true := by decide
example : appliesTo_e68acf1bd3be_14 true true false = false := by decide
example : appliesTo_e68acf1bd3be_14 true false true = false := by decide
example : appliesTo_e68acf1bd3be_14 true false false = false := by decide
example : appliesTo_e68acf1bd3be_14 false true true = false := by decide
example : appliesTo_e68acf1bd3be_14 false true false = false := by decide

end LocalLaw.Supplement
