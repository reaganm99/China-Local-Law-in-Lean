import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十九条（节选）　运输动物或者动物产品的，货主以及承运人应当按照《动物检疫合格证明》填写的目的地运抵，中途不得转运、销售、更换动物或者动物产品。
地方行政责任与适用对象的列举
-/
-- 限运输动物或者动物产品的途中禁止行为。第一项取「货主」这类主体或条件，第二项取「转运」这类对应事项。
def listedPair_d327951cded6_29 (scope item : String) : Bool :=
  (["货主", "承运人"] : List String).contains scope && (["转运", "销售", "更换"] : List String).contains item
theorem rule_d327951cded6_29 (s i : String) :
    listedPair_d327951cded6_29 s i = true ↔ s ∈ (["货主", "承运人"] : List String) ∧ i ∈ (["转运", "销售", "更换"] : List String) := by
  simp only [listedPair_d327951cded6_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d327951cded6_29 "货主" "转运" = true := by decide
example : listedPair_d327951cded6_29 "承运人" "更换" = true := by decide
example : listedPair_d327951cded6_29 "货主" "未列事项" = false := by decide
example : listedPair_d327951cded6_29 "未列对象" "更换" = false := by decide

end LocalLaw.Supplement
