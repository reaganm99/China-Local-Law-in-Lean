import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十八条（节选）　发现儿童计划免疫相关疾病麻疹、脊髓灰质炎、白喉等有流行指征时，应当对患者周围适龄儿童
分项核对（适用对象范围）
-/
-- 仅译本条所列疾病有流行指征时所涉儿童的范围，专业判断均由外部给定，不判断个人医学适宜性。
def appliesTo_b889432c816e_18 (epidemicIndication inPatientVicinity ageEligible : Bool) : Bool :=
  epidemicIndication && (inPatientVicinity && ageEligible)
theorem rule_b889432c816e_18 (epidemicIndication inPatientVicinity ageEligible : Bool) :
    appliesTo_b889432c816e_18 epidemicIndication inPatientVicinity ageEligible = true ↔ epidemicIndication = true ∧ (inPatientVicinity = true ∧ ageEligible = true) := by
  simp [appliesTo_b889432c816e_18]
example : appliesTo_b889432c816e_18 true true true = true := by decide
example : appliesTo_b889432c816e_18 true true false = false := by decide
example : appliesTo_b889432c816e_18 true false true = false := by decide
example : appliesTo_b889432c816e_18 true false false = false := by decide
example : appliesTo_b889432c816e_18 false true true = false := by decide
example : appliesTo_b889432c816e_18 false true false = false := by decide

end LocalLaw.Supplement
