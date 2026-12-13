import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十三条（节选）　机动车在行驶中发生故障、事故的，应当立即开启危险报警闪光灯、示廓灯、后位灯，按照道路停车规定设置警告标志，除抢救伤员、灭火等紧急情况外，驾驶人、乘车人应当迅速离开车辆和车行道。
驾驶人与乘车人迅速撤离义务的例外
-/
-- 限行驶中发生故障或事故后的迅速离车及离开车行道义务，抢救伤员、灭火等紧急情况除外。
def appliesTo_50e39f718b2e_43 (vehicleInMotion breakdown accident driver passenger emergency : Bool) : Bool :=
  vehicleInMotion && (breakdown || accident) && (driver || passenger) && !emergency
theorem rule_50e39f718b2e_43 : appliesTo_50e39f718b2e_43 true false true false true false = true ∧ appliesTo_50e39f718b2e_43 false false true false true false = false := by decide
example : appliesTo_50e39f718b2e_43 true false true false true false = true := by decide
example : appliesTo_50e39f718b2e_43 true false true true false false = true := by decide
example : appliesTo_50e39f718b2e_43 true true false false true false = true := by decide
example : appliesTo_50e39f718b2e_43 true true false true false false = true := by decide
example : appliesTo_50e39f718b2e_43 false false true false true false = false := by decide
example : appliesTo_50e39f718b2e_43 true false false false true false = false := by decide
example : appliesTo_50e39f718b2e_43 true false true false false false = false := by decide
example : appliesTo_50e39f718b2e_43 true false true false true true = false := by decide

end LocalLaw.Supplement
