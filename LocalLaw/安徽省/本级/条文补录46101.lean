import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十七条（节选）　（三）受患者委托，按医师处方（一人一方）应用中药传统工艺加工而成的制品；
安徽中药制剂管理的患者委托排除项
-/
-- 本条首句为「以下情形不作为医疗机构中药制剂管理」，仅译第三项，核对患者委托、医师处方、一人一方及传统工艺。
def appliesTo_bf5cddcf6d71_37 (patientCommission physicianPrescription individualPrescription traditionalProcess : Bool) : Bool :=
  patientCommission && physicianPrescription && individualPrescription && traditionalProcess
theorem rule_bf5cddcf6d71_37 : appliesTo_bf5cddcf6d71_37 true true true true = true ∧ appliesTo_bf5cddcf6d71_37 false true true true = false := by decide
example : appliesTo_bf5cddcf6d71_37 true true true true = true := by decide
example : appliesTo_bf5cddcf6d71_37 false true true true = false := by decide
example : appliesTo_bf5cddcf6d71_37 true false true true = false := by decide
example : appliesTo_bf5cddcf6d71_37 true true false true = false := by decide
example : appliesTo_bf5cddcf6d71_37 true true true false = false := by decide

end LocalLaw.Supplement
