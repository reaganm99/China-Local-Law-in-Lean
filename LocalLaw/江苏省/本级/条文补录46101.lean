import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十八条（节选）　（三）受患者委托，按照医师处方（一人一方）应用中药传统工艺加工而成的汤剂、丸剂、散剂、丹、锭等制品；
江苏中药制剂管理的患者委托排除项
-/
-- 本条首句为「符合下列情形之一的，不纳入医疗机构中药制剂管理」，仅译第三项，须一人一方且制品属所列传统工艺范围，其他排除情形另计。
def appliesTo_ce5961234a58_38 (patientCommission physicianPrescription individualPrescription traditionalProcess coveredPreparation : Bool) : Bool :=
  patientCommission && physicianPrescription && individualPrescription && traditionalProcess && coveredPreparation
theorem rule_ce5961234a58_38 : appliesTo_ce5961234a58_38 true true true true true = true ∧ appliesTo_ce5961234a58_38 false true true true true = false := by decide
example : appliesTo_ce5961234a58_38 true true true true true = true := by decide
example : appliesTo_ce5961234a58_38 false true true true true = false := by decide
example : appliesTo_ce5961234a58_38 true false true true true = false := by decide
example : appliesTo_ce5961234a58_38 true true false true true = false := by decide
example : appliesTo_ce5961234a58_38 true true true false true = false := by decide
example : appliesTo_ce5961234a58_38 true true true true false = false := by decide

end LocalLaw.Supplement
