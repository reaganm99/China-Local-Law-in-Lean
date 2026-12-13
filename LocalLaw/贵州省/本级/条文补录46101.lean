import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第二十五条（节选）　（三）受患者委托，按照医师处方（一人一方）应用中药传统工艺加工而成的制品；
贵州中药制剂管理的患者委托排除项
-/
-- 本条首句为「符合下列情形之一的，不纳入医疗机构中药制剂管理」，仅译第三项，一人一方和传统工艺均须外部确认。
def appliesTo_4702428dd60a_25 (patientCommission physicianPrescription individualPrescription traditionalProcess : Bool) : Bool :=
  patientCommission && physicianPrescription && individualPrescription && traditionalProcess
theorem rule_4702428dd60a_25 : appliesTo_4702428dd60a_25 true true true true = true ∧ appliesTo_4702428dd60a_25 false true true true = false := by decide
example : appliesTo_4702428dd60a_25 true true true true = true := by decide
example : appliesTo_4702428dd60a_25 false true true true = false := by decide
example : appliesTo_4702428dd60a_25 true false true true = false := by decide
example : appliesTo_4702428dd60a_25 true true false true = false := by decide
example : appliesTo_4702428dd60a_25 true true true false = false := by decide

end LocalLaw.Supplement
