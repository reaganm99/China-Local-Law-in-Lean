import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第六十条（节选）　特殊敏感时期、大型活动举办期间、突发紧急事件情况下，重点目标的管理单位和有关单位有下列情形之一的，依照《中华人民共和国反恐怖主义法》第八十八条第二款的规定处罚：
分项核对（第八十八条第二款转引）
-/
-- 限特殊敏感时期、大型活动举办期间或突发紧急事件情况下，相关单位有本条所列情形之一。
def appliesTo_e68acf1bd3be_60 (sensitivePeriod majorEvent emergency coveredUnit listedCircumstance : Bool) : Bool :=
  (sensitivePeriod || (majorEvent || emergency)) && (coveredUnit && listedCircumstance)
theorem rule_e68acf1bd3be_60 (sensitivePeriod majorEvent emergency coveredUnit listedCircumstance : Bool) :
    appliesTo_e68acf1bd3be_60 sensitivePeriod majorEvent emergency coveredUnit listedCircumstance = true ↔ (sensitivePeriod = true ∨ (majorEvent = true ∨ emergency = true)) ∧ (coveredUnit = true ∧ listedCircumstance = true) := by
  simp [appliesTo_e68acf1bd3be_60]
example : appliesTo_e68acf1bd3be_60 true true true true true = true := by decide
example : appliesTo_e68acf1bd3be_60 true true false true true = true := by decide
example : appliesTo_e68acf1bd3be_60 true false true true true = true := by decide
example : appliesTo_e68acf1bd3be_60 true false false true true = true := by decide
example : appliesTo_e68acf1bd3be_60 false true true true true = true := by decide
example : appliesTo_e68acf1bd3be_60 true true true true false = false := by decide
example : appliesTo_e68acf1bd3be_60 true true true false true = false := by decide
example : appliesTo_e68acf1bd3be_60 true true true false false = false := by decide
example : appliesTo_e68acf1bd3be_60 true true false true false = false := by decide
example : appliesTo_e68acf1bd3be_60 true true false false true = false := by decide

end LocalLaw.Supplement
