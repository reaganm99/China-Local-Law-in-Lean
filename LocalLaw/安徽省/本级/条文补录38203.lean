import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十二条（节选）　在保障急危重症和孕产妇等重点人群用血前提下，非急诊患者同等医疗状况下献血者优先用血。
同等医疗状况下的优先权
-/
-- 仅按外部给定事实核对献血者优先的条件，不作医疗判断。
def appliesTo_b50419df9aef_12 (priorityGroupsProtected nonEmergency sameCondition bloodDonor : Bool) : Bool :=
  priorityGroupsProtected && nonEmergency && sameCondition && bloodDonor
theorem rule_b50419df9aef_12 : appliesTo_b50419df9aef_12 true true true true = true ∧ appliesTo_b50419df9aef_12 false true true true = false := by decide
example : appliesTo_b50419df9aef_12 true true true true = true := by decide
example : appliesTo_b50419df9aef_12 false true true true = false := by decide
example : appliesTo_b50419df9aef_12 true false true true = false := by decide
example : appliesTo_b50419df9aef_12 true true false true = false := by decide
example : appliesTo_b50419df9aef_12 true true true false = false := by decide

end LocalLaw.Supplement
