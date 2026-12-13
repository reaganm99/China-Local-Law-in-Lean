import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十一条（节选）　自贸试验区探索建立生物医药企业进口研发用物品“白名单”制度，允许免予办理进口药品通关单。探索建立进口食药物质“白名单”制度，允许食品用途的食药物质按照实际用途通关。
进口食药物质按用途通关的政策分支
-/
-- 第二句仅译探索的白名单制度下食品用途按实际用途通关的许可，未断言制度已经实施。
def appliesTo_91637a509686_31 (pilotFreeTradeZone coveredDualUseImports foodPurpose : Bool) : Bool :=
  pilotFreeTradeZone && coveredDualUseImports && foodPurpose
theorem rule_91637a509686_31 : appliesTo_91637a509686_31 true true true = true ∧ appliesTo_91637a509686_31 false true true = false := by decide
example : appliesTo_91637a509686_31 true true true = true := by decide
example : appliesTo_91637a509686_31 false true true = false := by decide
example : appliesTo_91637a509686_31 true false true = false := by decide
example : appliesTo_91637a509686_31 true true false = false := by decide

end LocalLaw.Supplement
