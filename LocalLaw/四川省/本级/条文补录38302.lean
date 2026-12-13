import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十八条（节选）　在汛期，执行抢险救灾任务的防汛指挥车辆和抢险救灾车辆免交过路（桥）费。
汛期抢险救灾车辆通行费
-/
-- 免交过路桥费要求汛期、任务及车辆类型同时符合。
def appliesTo_45377f78dd0a_18 (floodSeason onReliefDuty floodCommandVehicle rescueVehicle : Bool) : Bool :=
  floodSeason && onReliefDuty && (floodCommandVehicle || rescueVehicle)
theorem rule_45377f78dd0a_18 : appliesTo_45377f78dd0a_18 true true false true = true ∧ appliesTo_45377f78dd0a_18 false true false true = false := by decide
example : appliesTo_45377f78dd0a_18 true true false true = true := by decide
example : appliesTo_45377f78dd0a_18 true true true false = true := by decide
example : appliesTo_45377f78dd0a_18 false true false true = false := by decide
example : appliesTo_45377f78dd0a_18 true false false true = false := by decide
example : appliesTo_45377f78dd0a_18 true true false false = false := by decide

end LocalLaw.Supplement
