import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第十五条（节选）　自治区积极参与共建“一带一路”和中蒙俄经济走廊建设，提升对外开放水平；
区域协作及地方政策中明确对应的对象与事项
-/
-- 自治区参与共建的两项倡议。第一项取「自治区」这类主体或条件，第二项取「“一带一路”」这类对应事项。
def listedPair_930d1af38599_15 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["“一带一路”", "中蒙俄经济走廊"] : List String).contains item
theorem rule_930d1af38599_15 (s i : String) :
    listedPair_930d1af38599_15 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["“一带一路”", "中蒙俄经济走廊"] : List String) := by
  simp only [listedPair_930d1af38599_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_930d1af38599_15 "自治区" "“一带一路”" = true := by decide
example : listedPair_930d1af38599_15 "自治区" "中蒙俄经济走廊" = true := by decide
example : listedPair_930d1af38599_15 "自治区" "未列事项" = false := by decide
example : listedPair_930d1af38599_15 "未列对象" "中蒙俄经济走廊" = false := by decide

end LocalLaw.Supplement
