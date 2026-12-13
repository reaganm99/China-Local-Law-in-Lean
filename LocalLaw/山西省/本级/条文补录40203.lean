import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十四条（节选）　高速公路设有应急车道的，除应急救援车辆外，其他车辆非因紧急情况不得在应急车道行驶或者停车。
应急车道行驶停车禁令
-/
-- 限高速公路应急车道，救援车辆和紧急情况不计入本分支。
def appliesTo_4729a5747ba5_44 (hasEmergencyLane rescueVehicle emergency drivingOnLane parkedOnLane : Bool) : Bool :=
  hasEmergencyLane && !rescueVehicle && !emergency && (drivingOnLane || parkedOnLane)
theorem rule_4729a5747ba5_44 : appliesTo_4729a5747ba5_44 true false false false true = true ∧ appliesTo_4729a5747ba5_44 false false false false true = false := by decide
example : appliesTo_4729a5747ba5_44 true false false false true = true := by decide
example : appliesTo_4729a5747ba5_44 true false false true false = true := by decide
example : appliesTo_4729a5747ba5_44 false false false false true = false := by decide
example : appliesTo_4729a5747ba5_44 true true false false true = false := by decide
example : appliesTo_4729a5747ba5_44 true false true false true = false := by decide
example : appliesTo_4729a5747ba5_44 true false false false false = false := by decide

end LocalLaw.Supplement
