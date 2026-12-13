import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十六条（节选）　家庭成员以外具有监护、扶养、寄养、同居等关系共同生活的人员之间实施的暴力行为，参照本办法规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_9820746e7b81_36 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_9820746e7b81_36 (m s r v : Bool) :
    reference_9820746e7b81_36 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_9820746e7b81_36, and_assoc]
example : reference_9820746e7b81_36 false true true true = true := rfl
example : reference_9820746e7b81_36 true true true true = false := rfl
example : reference_9820746e7b81_36 false false true true = false := rfl
example : reference_9820746e7b81_36 false true false true = false := rfl
example : reference_9820746e7b81_36 false true true false = false := rfl

end LocalLaw.Supplement
