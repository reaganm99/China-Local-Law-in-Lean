import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十六条（节选）　森林防火专用车辆执行森林防火任务时，免缴车辆通行费。
分项核对（森林防火车辆通行费豁免）
-/
-- 仅译专用车辆在执行森林防火任务时免缴车辆通行费的分支。
def appliesTo_c93d9065b1c4_36 (dedicatedForestFireVehicle performingForestFireDuty : Bool) : Bool :=
  dedicatedForestFireVehicle && performingForestFireDuty
theorem rule_c93d9065b1c4_36 (dedicatedForestFireVehicle performingForestFireDuty : Bool) :
    appliesTo_c93d9065b1c4_36 dedicatedForestFireVehicle performingForestFireDuty = true ↔ dedicatedForestFireVehicle = true ∧ performingForestFireDuty = true := by
  simp [appliesTo_c93d9065b1c4_36]
example : appliesTo_c93d9065b1c4_36 true true = true := by decide
example : appliesTo_c93d9065b1c4_36 true false = false := by decide
example : appliesTo_c93d9065b1c4_36 false true = false := by decide
example : appliesTo_c93d9065b1c4_36 false false = false := by decide

end LocalLaw.Supplement
