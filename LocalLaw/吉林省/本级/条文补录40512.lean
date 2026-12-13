import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十五条（节选）　公安消防队、专职消防队、志愿消防队前往执行火灾扑救或者应急救援的车辆，收费公路和桥梁免收车辆通行费，免予超限超载检测。
前往执行消防任务通行费豁免
-/
-- 限列明队伍车辆前往执行任务的方向，不含返程或其他收费。
def appliesTo_25a3e998ed82_45 (publicTeam dedicatedTeam volunteerTeam outbound firefighting rescue tollRoad bridge : Bool) : Bool :=
  (publicTeam || dedicatedTeam || volunteerTeam) && outbound && (firefighting || rescue) && (tollRoad || bridge)
theorem rule_25a3e998ed82_45 : appliesTo_25a3e998ed82_45 false false true true false true false true = true ∧ appliesTo_25a3e998ed82_45 false false false true false true false true = false := by decide
example : appliesTo_25a3e998ed82_45 false false true true false true false true = true := by decide
example : appliesTo_25a3e998ed82_45 false false true true false true true false = true := by decide
example : appliesTo_25a3e998ed82_45 false false true true true false false true = true := by decide
example : appliesTo_25a3e998ed82_45 false false true true true false true false = true := by decide
example : appliesTo_25a3e998ed82_45 false true false true false true false true = true := by decide
example : appliesTo_25a3e998ed82_45 false true false true false true true false = true := by decide
example : appliesTo_25a3e998ed82_45 false true false true true false false true = true := by decide
example : appliesTo_25a3e998ed82_45 false true false true true false true false = true := by decide
example : appliesTo_25a3e998ed82_45 true false false true false true false true = true := by decide
example : appliesTo_25a3e998ed82_45 true false false true false true true false = true := by decide
example : appliesTo_25a3e998ed82_45 true false false true true false false true = true := by decide
example : appliesTo_25a3e998ed82_45 true false false true true false true false = true := by decide
example : appliesTo_25a3e998ed82_45 false false false true false true false true = false := by decide
example : appliesTo_25a3e998ed82_45 false false true false false true false true = false := by decide
example : appliesTo_25a3e998ed82_45 false false true true false false false true = false := by decide
example : appliesTo_25a3e998ed82_45 false false true true false true false false = false := by decide

end LocalLaw.Supplement
