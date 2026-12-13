import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十八条（节选）　登记机构在限制处分期限内，限制房屋权利人处分登记簿载明的权利。
限制处分的期间与权利范围
-/
-- 仅判断登记机构在限制处分期限内对应登记簿所载权利的限制分支。
def appliesTo_9305dbd0e8f0_58 (withinRestriction houseRightHolder rightRecorded : Bool) : Bool :=
  withinRestriction && houseRightHolder && rightRecorded
theorem rule_9305dbd0e8f0_58 : appliesTo_9305dbd0e8f0_58 true true true = true ∧ appliesTo_9305dbd0e8f0_58 false true true = false := by decide
example : appliesTo_9305dbd0e8f0_58 true true true = true := by decide
example : appliesTo_9305dbd0e8f0_58 false true true = false := by decide
example : appliesTo_9305dbd0e8f0_58 true false true = false := by decide
example : appliesTo_9305dbd0e8f0_58 true true false = false := by decide

end LocalLaw.Supplement
