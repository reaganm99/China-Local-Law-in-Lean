import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十二条（节选）　公民献血，由依法成立并取得《采供血许可证》的血站（含血液中心、中心血站、基层血站或者中心血库，下同）进行采集。
公共政策、机构分工与行政管理事项
-/
-- 仅列依法成立的机构类别及许可证要求。第一项取「血液中心」这类主体或条件，第二项取「采供血许可证」这类对应事项。
def listedPair_cb6714bc0a13_12 (scope item : String) : Bool :=
  (["血液中心", "中心血站", "基层血站", "中心血库"] : List String).contains scope && (["采供血许可证"] : List String).contains item
theorem rule_cb6714bc0a13_12 (s i : String) :
    listedPair_cb6714bc0a13_12 s i = true ↔ s ∈ (["血液中心", "中心血站", "基层血站", "中心血库"] : List String) ∧ i ∈ (["采供血许可证"] : List String) := by
  simp only [listedPair_cb6714bc0a13_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb6714bc0a13_12 "血液中心" "采供血许可证" = true := by decide
example : listedPair_cb6714bc0a13_12 "中心血库" "采供血许可证" = true := by decide
example : listedPair_cb6714bc0a13_12 "血液中心" "未列事项" = false := by decide
example : listedPair_cb6714bc0a13_12 "未列对象" "采供血许可证" = false := by decide

end LocalLaw.Supplement
