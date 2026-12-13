import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第二十三条（节选）　定线旅游客运按照班车客运管理，非定线旅游客运按照包车客运管理。
两类旅游客运的分别管理
-/
def manage_1e792596ecdc_23 (tourism fixedRoute : Bool) : Option String :=
  if tourism then some (if fixedRoute then "班车客运" else "包车客运") else none
theorem rule_1e792596ecdc_23 (tourism fixedRoute : Bool) :
    manage_1e792596ecdc_23 tourism fixedRoute = some "班车客运" ↔ tourism = true ∧ fixedRoute = true := by
  cases tourism <;> cases fixedRoute <;> decide
example : manage_1e792596ecdc_23 true true = some "班车客运" := rfl
example : manage_1e792596ecdc_23 true false = some "包车客运" := rfl
example : manage_1e792596ecdc_23 false false = none := rfl

end LocalLaw.Supplement
