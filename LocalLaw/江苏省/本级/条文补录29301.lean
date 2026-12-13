import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第五十四条（节选）　家庭成员以外共同生活的人之间实施的暴力行为，参照本条例规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_dd8c7fba045f_54 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_dd8c7fba045f_54 (m s r v : Bool) :
    reference_dd8c7fba045f_54 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_dd8c7fba045f_54, and_assoc]
example : reference_dd8c7fba045f_54 false true true true = true := rfl
example : reference_dd8c7fba045f_54 true true true true = false := rfl
example : reference_dd8c7fba045f_54 false false true true = false := rfl
example : reference_dd8c7fba045f_54 false true false true = false := rfl
example : reference_dd8c7fba045f_54 false true true false = false := rfl

end LocalLaw.Supplement
