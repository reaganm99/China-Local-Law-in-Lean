import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第一条（节选）　《国务院关于职工探亲待遇的规定》（以下简称《探亲规定》）所称的父母，包括自幼抚养职工长大，现在仍与职工保持一定联系的亲属。
探亲待遇中父母的扩展范围
-/
-- 仅判定原文列举的亲属扩展分支，未覆盖通常的父母关系。
def appliesTo_fab5dfd5c1aa_1 (relative raisedSinceChildhood remainsInTouch : Bool) : Bool :=
  relative && raisedSinceChildhood && remainsInTouch
theorem rule_fab5dfd5c1aa_1 : appliesTo_fab5dfd5c1aa_1 true true true = true ∧ appliesTo_fab5dfd5c1aa_1 false true true = false := by decide
example : appliesTo_fab5dfd5c1aa_1 true true true = true := by decide
example : appliesTo_fab5dfd5c1aa_1 false true true = false := by decide
example : appliesTo_fab5dfd5c1aa_1 true false true = false := by decide
example : appliesTo_fab5dfd5c1aa_1 true true false = false := by decide

end LocalLaw.Supplement
