import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第二条（节选）　不能利用公休假日与家属团聚在家居住一夜和休息半个白天的职工，应享受《探亲规定》待遇。
探亲待遇的时间条件
-/
-- 三项指同一次公休假日内能共同实现的条件，核对不能全部满足的分支。
def appliesTo_fab5dfd5c1aa_2 (employee holidayFamilyReunion nightAtHome halfDayRest : Bool) : Bool :=
  employee && !(holidayFamilyReunion && nightAtHome && halfDayRest)
theorem rule_fab5dfd5c1aa_2 : appliesTo_fab5dfd5c1aa_2 true false false false = true ∧ appliesTo_fab5dfd5c1aa_2 false false false false = false := by decide
example : appliesTo_fab5dfd5c1aa_2 true false false false = true := by decide
example : appliesTo_fab5dfd5c1aa_2 false false false false = false := by decide
example : appliesTo_fab5dfd5c1aa_2 true true true true = false := by decide

end LocalLaw.Supplement
