import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十五条（节选）　交通等有关单位对执行预防和扑救森林火灾任务的森林消防专用车辆、专用电台免征（收）车辆购置税、车辆通行费、无线电通讯频率占用费等有关税费。
森林消防车辆通行费免收
-/
-- 仅核对执行两类任务的专用车辆通行费。
def appliesTo_d5c92af4539d_35 (dedicatedForestFireVehicle preventionDuty suppressionDuty toll : Bool) : Bool :=
  dedicatedForestFireVehicle && (preventionDuty || suppressionDuty) && toll
theorem rule_d5c92af4539d_35 : appliesTo_d5c92af4539d_35 true false true true = true ∧ appliesTo_d5c92af4539d_35 false false true true = false := by decide
example : appliesTo_d5c92af4539d_35 true false true true = true := by decide
example : appliesTo_d5c92af4539d_35 true true false true = true := by decide
example : appliesTo_d5c92af4539d_35 false false true true = false := by decide
example : appliesTo_d5c92af4539d_35 true false false true = false := by decide
example : appliesTo_d5c92af4539d_35 true false true false = false := by decide

end LocalLaw.Supplement
