import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第十一条（节选）　辅警招聘时，应聘人员具有国家和省规定的优先情形的，在同等条件下优先聘用。
招聘时的优先聘用条件
-/
-- 国家和省规定的优先情形另核，同等条件为优先聘用前提。
def appliesTo_ffd170fc038b_11 (auxiliaryApplication statutoryPriority otherwiseEqual : Bool) : Bool :=
  auxiliaryApplication && statutoryPriority && otherwiseEqual
theorem rule_ffd170fc038b_11 : appliesTo_ffd170fc038b_11 true true true = true ∧ appliesTo_ffd170fc038b_11 false true true = false := by decide
example : appliesTo_ffd170fc038b_11 true true true = true := by decide
example : appliesTo_ffd170fc038b_11 false true true = false := by decide
example : appliesTo_ffd170fc038b_11 true false true = false := by decide
example : appliesTo_ffd170fc038b_11 true true false = false := by decide

end LocalLaw.Supplement
