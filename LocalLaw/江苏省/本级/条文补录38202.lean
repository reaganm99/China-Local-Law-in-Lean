import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四十四条（节选）　港澳投资者个人的子女和港澳投资企业中的港澳职工的子女在本省就学，与当地学生享受同等待遇，可纳入所在地医疗保险覆盖范围。
港澳相关子女就学的当地待遇
-/
-- 两类主体分别是港澳投资者个人子女及港澳投资企业中港澳职工子女。当地学生同等待遇不等同自动纳入医保。
def appliesTo_9387840c209b_44 (studiesHere investorChild employeeChild : Bool) : Bool :=
  studiesHere && (investorChild || employeeChild)
theorem rule_9387840c209b_44 : appliesTo_9387840c209b_44 true false true = true ∧ appliesTo_9387840c209b_44 false false true = false := by decide
example : appliesTo_9387840c209b_44 true false true = true := by decide
example : appliesTo_9387840c209b_44 true true false = true := by decide
example : appliesTo_9387840c209b_44 false false true = false := by decide
example : appliesTo_9387840c209b_44 true false false = false := by decide

end LocalLaw.Supplement
