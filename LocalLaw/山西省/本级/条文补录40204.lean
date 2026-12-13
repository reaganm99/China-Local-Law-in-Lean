import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十一条（节选）　国家综合性消防救援队、专职消防队的消防车在执行火灾扑救或者应急救援任务的往返途中，免收车辆通行费。
消防车辆通行费豁免
-/
-- 仅判断两类队伍消防车执行指定任务往返途中的免收条件。
def appliesTo_926a84e4ae54_51 (nationalRescueTeam fullTimeBrigade fireTruck firefighting rescue outwardOrReturn : Bool) : Bool :=
  (nationalRescueTeam || fullTimeBrigade) && fireTruck && (firefighting || rescue) && outwardOrReturn
theorem rule_926a84e4ae54_51 : appliesTo_926a84e4ae54_51 false true true false true true = true ∧ appliesTo_926a84e4ae54_51 false false true false true true = false := by decide
example : appliesTo_926a84e4ae54_51 false true true false true true = true := by decide
example : appliesTo_926a84e4ae54_51 false true true true false true = true := by decide
example : appliesTo_926a84e4ae54_51 true false true false true true = true := by decide
example : appliesTo_926a84e4ae54_51 true false true true false true = true := by decide
example : appliesTo_926a84e4ae54_51 false false true false true true = false := by decide
example : appliesTo_926a84e4ae54_51 false true false false true true = false := by decide
example : appliesTo_926a84e4ae54_51 false true true false false true = false := by decide
example : appliesTo_926a84e4ae54_51 false true true false true false = false := by decide

end LocalLaw.Supplement
