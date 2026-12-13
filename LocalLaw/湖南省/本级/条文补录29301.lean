import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十八条（节选）　家庭成员以外共同生活的人员之间实施的暴力行为，参照本办法规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_953d6b5ac9f7_18 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_953d6b5ac9f7_18 (m s r v : Bool) :
    reference_953d6b5ac9f7_18 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_953d6b5ac9f7_18, and_assoc]
example : reference_953d6b5ac9f7_18 false true true true = true := rfl
example : reference_953d6b5ac9f7_18 true true true true = false := rfl
example : reference_953d6b5ac9f7_18 false false true true = false := rfl
example : reference_953d6b5ac9f7_18 false true false true = false := rfl
example : reference_953d6b5ac9f7_18 false true true false = false := rfl

end LocalLaw.Supplement
