import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十六条（节选）　专职消防队执勤车辆在执行火灾扑救或者应急救援任务时，收费公路、桥梁免收车辆通行费。
专职消防队执勤车辆免通行费
-/
-- 仅限专职消防队执勤车辆正在执行本条两类任务。
def appliesTo_a2e0db76f97d_66 (dedicatedDutyVehicle firefighting rescue tollHighway bridge : Bool) : Bool :=
  dedicatedDutyVehicle && (firefighting || rescue) && (tollHighway || bridge)
theorem rule_a2e0db76f97d_66 : appliesTo_a2e0db76f97d_66 true false true false true = true ∧ appliesTo_a2e0db76f97d_66 false false true false true = false := by decide
example : appliesTo_a2e0db76f97d_66 true false true false true = true := by decide
example : appliesTo_a2e0db76f97d_66 true false true true false = true := by decide
example : appliesTo_a2e0db76f97d_66 true true false false true = true := by decide
example : appliesTo_a2e0db76f97d_66 true true false true false = true := by decide
example : appliesTo_a2e0db76f97d_66 false false true false true = false := by decide
example : appliesTo_a2e0db76f97d_66 true false false false true = false := by decide
example : appliesTo_a2e0db76f97d_66 true false true false false = false := by decide

end LocalLaw.Supplement
