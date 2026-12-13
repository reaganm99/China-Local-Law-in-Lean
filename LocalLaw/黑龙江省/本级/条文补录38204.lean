import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第十六条（节选）　本条例规定公开的信息，涉及国家秘密、商业秘密或者个人隐私的信息除外。
信息公开的明示除外情形
-/
-- 只判定本条例规定公开信息的例外，秘密或隐私属性由外部认定。
def appliesTo_5c0b07f7e66c_16 (publicationRequired stateSecret commercialSecret personalPrivacy : Bool) : Bool :=
  publicationRequired && (stateSecret || commercialSecret || personalPrivacy)
theorem rule_5c0b07f7e66c_16 : appliesTo_5c0b07f7e66c_16 true false false true = true ∧ appliesTo_5c0b07f7e66c_16 false false false true = false := by decide
example : appliesTo_5c0b07f7e66c_16 true false false true = true := by decide
example : appliesTo_5c0b07f7e66c_16 true false true false = true := by decide
example : appliesTo_5c0b07f7e66c_16 true true false false = true := by decide
example : appliesTo_5c0b07f7e66c_16 false false false true = false := by decide
example : appliesTo_5c0b07f7e66c_16 true false false false = false := by decide

end LocalLaw.Supplement
