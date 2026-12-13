import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十七条（节选）　家庭成员以外具有监护、扶养、寄养、同居等关系且共同生活的人之间实施的暴力行为，参照本条例规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_b285b05dbf89_37 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_b285b05dbf89_37 (m s r v : Bool) :
    reference_b285b05dbf89_37 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_b285b05dbf89_37, and_assoc]
example : reference_b285b05dbf89_37 false true true true = true := rfl
example : reference_b285b05dbf89_37 true true true true = false := rfl
example : reference_b285b05dbf89_37 false false true true = false := rfl
example : reference_b285b05dbf89_37 false true false true = false := rfl
example : reference_b285b05dbf89_37 false true true false = false := rfl

end LocalLaw.Supplement
