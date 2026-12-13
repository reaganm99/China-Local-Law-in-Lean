import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十八条（节选）　经过调解组织或者公民调解，当事人依法达成的调解协议对于当事人具有法律约束力。
调解协议约束当事人的情形
-/
-- 核对依法达成的协议约束该当事人的情形，不涉及强制执行。
def appliesTo_982cf178c284_38 (mediatedByOrganization mediatedByCitizen lawfullyAgreed partyToAgreement : Bool) : Bool :=
  (mediatedByOrganization || mediatedByCitizen) && lawfullyAgreed && partyToAgreement
theorem rule_982cf178c284_38 : appliesTo_982cf178c284_38 false true true true = true ∧ appliesTo_982cf178c284_38 false false true true = false := by decide
example : appliesTo_982cf178c284_38 false true true true = true := by decide
example : appliesTo_982cf178c284_38 true false true true = true := by decide
example : appliesTo_982cf178c284_38 false false true true = false := by decide
example : appliesTo_982cf178c284_38 false true false true = false := by decide
example : appliesTo_982cf178c284_38 false true true false = false := by decide

end LocalLaw.Supplement
