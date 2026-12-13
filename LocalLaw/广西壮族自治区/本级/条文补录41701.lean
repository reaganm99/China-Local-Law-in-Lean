import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第十二条（节选）　受理举报机关工作人员滥用职权、徇私舞弊、包庇被举报人打击报复举报人的，依法从重处罚。
公共政策、机构分工与行政管理事项
-/
-- 仅限本条所列包庇打击报复等构成事实已查明情形。第一项取「受理举报机关工作人员」这类主体或条件，第二项取「依法从重处罚」这类对应事项。
def listedPair_971a5fdc17ba_12 (scope item : String) : Bool :=
  (["受理举报机关工作人员"] : List String).contains scope && (["依法从重处罚"] : List String).contains item
theorem rule_971a5fdc17ba_12 (s i : String) :
    listedPair_971a5fdc17ba_12 s i = true ↔ s ∈ (["受理举报机关工作人员"] : List String) ∧ i ∈ (["依法从重处罚"] : List String) := by
  simp only [listedPair_971a5fdc17ba_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_971a5fdc17ba_12 "受理举报机关工作人员" "依法从重处罚" = true := by decide
example : listedPair_971a5fdc17ba_12 "受理举报机关工作人员" "依法从重处罚" = true := by decide
example : listedPair_971a5fdc17ba_12 "受理举报机关工作人员" "未列事项" = false := by decide
example : listedPair_971a5fdc17ba_12 "未列对象" "依法从重处罚" = false := by decide

end LocalLaw.Supplement
