import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十一条（节选）　任何单位的住房供热费补贴等福利待遇，不得作出"以男为主"或者其他歧视妇女的规定。
住房供热等福利的性别限制
-/
-- 核对单位福利规定中以男为主或者其他歧视妇女的内容，任一命中即属本条禁止。
def appliesTo_2e9ac0e0265f_21 (unitBenefit menFirst otherDiscrimination : Bool) : Bool :=
  unitBenefit && (menFirst || otherDiscrimination)
theorem rule_2e9ac0e0265f_21 : appliesTo_2e9ac0e0265f_21 true false true = true ∧ appliesTo_2e9ac0e0265f_21 false false true = false := by decide
example : appliesTo_2e9ac0e0265f_21 true false true = true := by decide
example : appliesTo_2e9ac0e0265f_21 true true false = true := by decide
example : appliesTo_2e9ac0e0265f_21 false false true = false := by decide
example : appliesTo_2e9ac0e0265f_21 true false false = false := by decide

end LocalLaw.Supplement
