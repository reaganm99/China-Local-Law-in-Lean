import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第二十二条（节选）　（三）受患者委托，按照医师开具的处方（一人一方）应用中药传统工艺加工成的制品；
浙江中药制剂管理的患者委托排除项
-/
-- 本条首句为「符合下列情形之一的，不纳入医疗机构中药制剂管理」，只译受托按医师处方一人一方的第三项，传统工艺的认定由外部给定。
def appliesTo_baf7d672ccde_22 (patientCommission physicianPrescription individualPrescription traditionalProcess : Bool) : Bool :=
  patientCommission && physicianPrescription && individualPrescription && traditionalProcess
theorem rule_baf7d672ccde_22 : appliesTo_baf7d672ccde_22 true true true true = true ∧ appliesTo_baf7d672ccde_22 false true true true = false := by decide
example : appliesTo_baf7d672ccde_22 true true true true = true := by decide
example : appliesTo_baf7d672ccde_22 false true true true = false := by decide
example : appliesTo_baf7d672ccde_22 true false true true = false := by decide
example : appliesTo_baf7d672ccde_22 true true false true = false := by decide
example : appliesTo_baf7d672ccde_22 true true true false = false := by decide

end LocalLaw.Supplement
