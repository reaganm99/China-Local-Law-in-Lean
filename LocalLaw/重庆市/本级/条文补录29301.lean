import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第四十四条（节选）　家庭成员以外，具有监护、抚养、扶养、寄养、同居等共同生活关系的人之间实施的暴力行为，参照本办法规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_dc0456dfb0b0_44 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_dc0456dfb0b0_44 (m s r v : Bool) :
    reference_dc0456dfb0b0_44 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_dc0456dfb0b0_44, and_assoc]
example : reference_dc0456dfb0b0_44 false true true true = true := rfl
example : reference_dc0456dfb0b0_44 true true true true = false := rfl
example : reference_dc0456dfb0b0_44 false false true true = false := rfl
example : reference_dc0456dfb0b0_44 false true false true = false := rfl
example : reference_dc0456dfb0b0_44 false true true false = false := rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十二条（节选）　定线旅游客运按照班车客运管理，非定线旅游客运按照包车客运管理。
两类旅游客运的分别管理
-/
def manage_054a00526d21_12 (tourism fixedRoute : Bool) : Option String :=
  if tourism then some (if fixedRoute then "班车客运" else "包车客运") else none
theorem rule_054a00526d21_12 (tourism fixedRoute : Bool) :
    manage_054a00526d21_12 tourism fixedRoute = some "班车客运" ↔ tourism = true ∧ fixedRoute = true := by
  cases tourism <;> cases fixedRoute <;> decide
example : manage_054a00526d21_12 true true = some "班车客运" := rfl
example : manage_054a00526d21_12 true false = some "包车客运" := rfl
example : manage_054a00526d21_12 false false = none := rfl

end LocalLaw.Supplement
