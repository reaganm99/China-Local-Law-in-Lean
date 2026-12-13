import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第三十一条（节选）　母婴保健医学技术鉴定委员会成员与申请鉴定的当事人有利害关系的应当回避。
鉴定委员利害关系回避
-/
-- 以申请鉴定的当事人及该鉴定委员会为范围，核对应当回避的主体。
def appliesTo_6fb228e6e27c_31 (committeeMember interestWithApplicant : Bool) : Bool :=
  committeeMember && interestWithApplicant
theorem rule_6fb228e6e27c_31 : appliesTo_6fb228e6e27c_31 true true = true ∧ appliesTo_6fb228e6e27c_31 false true = false := by decide
example : appliesTo_6fb228e6e27c_31 true true = true := by decide
example : appliesTo_6fb228e6e27c_31 false true = false := by decide
example : appliesTo_6fb228e6e27c_31 true false = false := by decide

end LocalLaw.Supplement
