import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十三条（节选）　台湾同胞投资者个人的子女和台湾同胞投资企业中的台湾同胞职工的子女就学，与当地学生享受同等待遇，并可获适当照顾。
台胞子女就学待遇
-/
-- 投资者个人与台资企业中职工均限台湾同胞。只判断就学同等待遇，适当照顾另核。
def appliesTo_e4eaec802e44_23 (inSchool investorChild employeeChild : Bool) : Bool :=
  inSchool && (investorChild || employeeChild)
theorem rule_e4eaec802e44_23 : appliesTo_e4eaec802e44_23 true false true = true ∧ appliesTo_e4eaec802e44_23 false false true = false := by decide
example : appliesTo_e4eaec802e44_23 true false true = true := by decide
example : appliesTo_e4eaec802e44_23 true true false = true := by decide
example : appliesTo_e4eaec802e44_23 false false true = false := by decide
example : appliesTo_e4eaec802e44_23 true false false = false := by decide

end LocalLaw.Supplement
