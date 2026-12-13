import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百一十三条（节选）　驾驶非机动车与处于合法停放状态的机动车发生道路交通事故，机动车一方不承担赔偿责任。
机动车一方不担责的分支
-/
-- 判断本条所列道路交通事故的机动车方赔偿责任豁免。
def appliesTo_d3f68cd1e21b_113 (nonMotoristDriving roadAccidentWithMotorVehicle legallyParkedMotorVehicle : Bool) : Bool :=
  nonMotoristDriving && roadAccidentWithMotorVehicle && legallyParkedMotorVehicle
theorem rule_d3f68cd1e21b_113 : appliesTo_d3f68cd1e21b_113 true true true = true ∧ appliesTo_d3f68cd1e21b_113 false true true = false := by decide
example : appliesTo_d3f68cd1e21b_113 true true true = true := by decide
example : appliesTo_d3f68cd1e21b_113 false true true = false := by decide
example : appliesTo_d3f68cd1e21b_113 true false true = false := by decide
example : appliesTo_d3f68cd1e21b_113 true true false = false := by decide

end LocalLaw.Supplement
