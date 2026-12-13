import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第二十六条（节选）　（三）受患者委托，医疗机构按照医师为该患者开具的处方应用中药传统工艺加工而成的制品。
河北中药制剂管理的患者委托排除项
-/
-- 本条首句为「以下情形不作为医疗机构中药制剂管理」，第三项要求医疗机构受患者委托，并依该患者的医师处方采用传统工艺。
def appliesTo_d4b8ae194634_26 (patientCommission medicalInstitution physicianPrescribedForSamePatient traditionalProcess : Bool) : Bool :=
  patientCommission && medicalInstitution && physicianPrescribedForSamePatient && traditionalProcess
theorem rule_d4b8ae194634_26 : appliesTo_d4b8ae194634_26 true true true true = true ∧ appliesTo_d4b8ae194634_26 false true true true = false := by decide
example : appliesTo_d4b8ae194634_26 true true true true = true := by decide
example : appliesTo_d4b8ae194634_26 false true true true = false := by decide
example : appliesTo_d4b8ae194634_26 true false true true = false := by decide
example : appliesTo_d4b8ae194634_26 true true false true = false := by decide
example : appliesTo_d4b8ae194634_26 true true true false = false := by decide

end LocalLaw.Supplement
