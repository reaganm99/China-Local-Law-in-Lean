import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第四条（节选）　国际单位制计量单位和国家选定的其他计量单位为国家法定计量单位。
国家法定计量单位范围
-/
-- 仅翻译本地条例在该条采用的法定单位范围。
def appliesTo_43fb2cfbb66b_4 (internationalSystem otherSelectedByState : Bool) : Bool :=
  internationalSystem || otherSelectedByState
theorem rule_43fb2cfbb66b_4 : appliesTo_43fb2cfbb66b_4 false true = true ∧ appliesTo_43fb2cfbb66b_4 false false = false := by decide
example : appliesTo_43fb2cfbb66b_4 false true = true := by decide
example : appliesTo_43fb2cfbb66b_4 true false = true := by decide
example : appliesTo_43fb2cfbb66b_4 false false = false := by decide

end LocalLaw.Supplement
