import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第四十条（节选）　管道燃气经营企业根据燃气安全事故应急预案暂停向事故涉及区域供气的，在查明事故原因、消除事故隐患，并达到安全供气条件后，方可恢复供气。
恢复供气的必要条件
-/
-- 仅限依预案向事故涉及区域暂停供气后，核对恢复所需三项事实。
def appliesTo_0a5e361c8c30_40 (causeEstablished hazardEliminated safeSupplyReady : Bool) : Bool :=
  causeEstablished && hazardEliminated && safeSupplyReady
theorem rule_0a5e361c8c30_40 : appliesTo_0a5e361c8c30_40 true true true = true ∧ appliesTo_0a5e361c8c30_40 false true true = false := by decide
example : appliesTo_0a5e361c8c30_40 true true true = true := by decide
example : appliesTo_0a5e361c8c30_40 false true true = false := by decide
example : appliesTo_0a5e361c8c30_40 true false true = false := by decide
example : appliesTo_0a5e361c8c30_40 true true false = false := by decide

end LocalLaw.Supplement
