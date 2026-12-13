import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第五条（节选）　国际单位制计量单位和国家选定的其他计量单位为国家法定计量单位。
国家法定计量单位范围
-/
-- 仅翻译本地条例在该条采用的法定单位范围。
def appliesTo_1cb93e0d50bb_5 (internationalSystem otherSelectedByState : Bool) : Bool :=
  internationalSystem || otherSelectedByState
theorem rule_1cb93e0d50bb_5 : appliesTo_1cb93e0d50bb_5 false true = true ∧ appliesTo_1cb93e0d50bb_5 false false = false := by decide
example : appliesTo_1cb93e0d50bb_5 false true = true := by decide
example : appliesTo_1cb93e0d50bb_5 true false = true := by decide
example : appliesTo_1cb93e0d50bb_5 false false = false := by decide

end LocalLaw.Supplement
