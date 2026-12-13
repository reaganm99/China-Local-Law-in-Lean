import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第六十一条（节选）　城市公交、轨道交通、铁路、民航等营运单位有下列情形之一的，依照《中华人民共和国反恐怖主义法》第八十八条第一款的规定处罚：
分项核对（第八十八条第一款转引）
-/
-- 限本条列举范围内的营运单位且有本条所列情形之一，具体事实由外部认定。
def appliesTo_e68acf1bd3be_61 (coveredOperator listedCircumstance : Bool) : Bool :=
  coveredOperator && listedCircumstance
theorem rule_e68acf1bd3be_61 (coveredOperator listedCircumstance : Bool) :
    appliesTo_e68acf1bd3be_61 coveredOperator listedCircumstance = true ↔ coveredOperator = true ∧ listedCircumstance = true := by
  simp [appliesTo_e68acf1bd3be_61]
example : appliesTo_e68acf1bd3be_61 true true = true := by decide
example : appliesTo_e68acf1bd3be_61 true false = false := by decide
example : appliesTo_e68acf1bd3be_61 false true = false := by decide
example : appliesTo_e68acf1bd3be_61 false false = false := by decide

end LocalLaw.Supplement
