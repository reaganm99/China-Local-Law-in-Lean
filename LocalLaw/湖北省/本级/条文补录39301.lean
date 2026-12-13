import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十八条（节选）　优先向残疾人、老年人、未成年人、重大疾病以及精神疾病患者、困难家庭等特殊群体和军人军属、退役军人等优抚对象提供公共法律服务。
公共法律服务优先对象
-/
-- 仅译特殊群体和优抚对象的明列分支，患者类型和优抚资格按原文另核。
def appliesTo_bd33d7233293_18 (disabled elderly minor patientAsListed familyInNeed priorityRecipient : Bool) : Bool :=
  disabled || elderly || minor || patientAsListed || familyInNeed || priorityRecipient
theorem rule_bd33d7233293_18 : appliesTo_bd33d7233293_18 false false false false false true = true ∧ appliesTo_bd33d7233293_18 false false false false false false = false := by decide
example : appliesTo_bd33d7233293_18 false false false false false true = true := by decide
example : appliesTo_bd33d7233293_18 false false false false true false = true := by decide
example : appliesTo_bd33d7233293_18 false false false true false false = true := by decide
example : appliesTo_bd33d7233293_18 false false true false false false = true := by decide
example : appliesTo_bd33d7233293_18 false true false false false false = true := by decide
example : appliesTo_bd33d7233293_18 true false false false false false = true := by decide
example : appliesTo_bd33d7233293_18 false false false false false false = false := by decide

end LocalLaw.Supplement
