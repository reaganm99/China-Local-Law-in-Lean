import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第八条（节选）　专职人民武装干部应当具备下列条件：（一）政治思想好；（二）身体健康；（三）热爱人民武装工作；（四）具有一定的军事素质和组织指挥能力。
专职干部任职条件的并列要求
-/
-- 四项明文条件须同时满足，末项分两部分核对，各项认定均来自外部。
def appliesTo_256171ac2db3_8 (politicalCriterion healthy interestedInRole militaryQualification organizingAbility : Bool) : Bool :=
  politicalCriterion && healthy && interestedInRole && militaryQualification && organizingAbility
theorem rule_256171ac2db3_8 : appliesTo_256171ac2db3_8 true true true true true = true ∧ appliesTo_256171ac2db3_8 false true true true true = false := by decide
example : appliesTo_256171ac2db3_8 true true true true true = true := by decide
example : appliesTo_256171ac2db3_8 false true true true true = false := by decide
example : appliesTo_256171ac2db3_8 true false true true true = false := by decide
example : appliesTo_256171ac2db3_8 true true false true true = false := by decide
example : appliesTo_256171ac2db3_8 true true true false true = false := by decide
example : appliesTo_256171ac2db3_8 true true true true false = false := by decide

end LocalLaw.Supplement
