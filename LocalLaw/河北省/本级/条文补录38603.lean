import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十四条（节选）　纳入城市规划建设用地范围内的镇、乡和村庄不再单独编制镇总体规划、乡规划和村庄规划；纳入镇规划建设用地范围内的村庄，不再单独编制村庄规划。近期建设规划确定撤销的村庄，不再编制村庄规划。
村庄不另编规划的情形
-/
-- 限村庄规划。城市或镇规划建设用地范围内不单独编制，近期建设规划确定撤销则不再编制。
def appliesTo_0713ee63705a_14 (village urbanConstructionLand townConstructionLand withdrawalPlanned : Bool) : Bool :=
  village && (urbanConstructionLand || townConstructionLand || withdrawalPlanned)
theorem rule_0713ee63705a_14 : appliesTo_0713ee63705a_14 true false false true = true ∧ appliesTo_0713ee63705a_14 false false false true = false := by decide
example : appliesTo_0713ee63705a_14 true false false true = true := by decide
example : appliesTo_0713ee63705a_14 true false true false = true := by decide
example : appliesTo_0713ee63705a_14 true true false false = true := by decide
example : appliesTo_0713ee63705a_14 false false false true = false := by decide
example : appliesTo_0713ee63705a_14 true false false false = false := by decide

end LocalLaw.Supplement
