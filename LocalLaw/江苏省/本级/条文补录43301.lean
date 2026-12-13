import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十二条（节选）　自贸试验区内海关特殊监管区域与境外之间的管理为一线管理，与境内区外之间的管理为二线管理，实行一线放开、二线安全高效管住的监管模式，优化监管措施，创新监管制度，提升贸易便利化水平。
一线管理所涉区域关系
-/
-- 核对自贸试验区内海关特殊监管区域与境外之间的管理归属一线，二线另计。
def appliesTo_3add263d9e0c_32 (inPilotZone specialCustomsZone otherSideAbroad : Bool) : Bool :=
  inPilotZone && specialCustomsZone && otherSideAbroad
theorem rule_3add263d9e0c_32 : appliesTo_3add263d9e0c_32 true true true = true ∧ appliesTo_3add263d9e0c_32 false true true = false := by decide
example : appliesTo_3add263d9e0c_32 true true true = true := by decide
example : appliesTo_3add263d9e0c_32 false true true = false := by decide
example : appliesTo_3add263d9e0c_32 true false true = false := by decide
example : appliesTo_3add263d9e0c_32 true true false = false := by decide

end LocalLaw.Supplement
