import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十九条（节选）　家庭成员以外共同生活的人之间实施的暴力行为，参照本条例规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_4857007dc93b_39 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_4857007dc93b_39 (m s r v : Bool) :
    reference_4857007dc93b_39 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_4857007dc93b_39, and_assoc]
example : reference_4857007dc93b_39 false true true true = true := rfl
example : reference_4857007dc93b_39 true true true true = false := rfl
example : reference_4857007dc93b_39 false false true true = false := rfl
example : reference_4857007dc93b_39 false true false true = false := rfl
example : reference_4857007dc93b_39 false true true false = false := rfl

end LocalLaw.Supplement
