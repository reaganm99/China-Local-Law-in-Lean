import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十四条（节选）　鼓励单位将设置的火灾自动报警系统与城市消防远程监控系统联网。鼓励、引导公众聚集场所和生产、储存、运输、销售易燃易爆危险品的企业投保火灾公众责任保险。
公共政策、机构分工与行政管理事项
-/
-- 仅指保险政策鼓励对象。第一项取「公众聚集场所」这类主体或条件，第二项取「火灾公众责任保险」这类对应事项。
def listedPair_c61207ddad50_44 (scope item : String) : Bool :=
  (["公众聚集场所"] : List String).contains scope && (["火灾公众责任保险"] : List String).contains item
theorem rule_c61207ddad50_44 (s i : String) :
    listedPair_c61207ddad50_44 s i = true ↔ s ∈ (["公众聚集场所"] : List String) ∧ i ∈ (["火灾公众责任保险"] : List String) := by
  simp only [listedPair_c61207ddad50_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c61207ddad50_44 "公众聚集场所" "火灾公众责任保险" = true := by decide
example : listedPair_c61207ddad50_44 "公众聚集场所" "火灾公众责任保险" = true := by decide
example : listedPair_c61207ddad50_44 "公众聚集场所" "未列事项" = false := by decide
example : listedPair_c61207ddad50_44 "未列对象" "火灾公众责任保险" = false := by decide

end LocalLaw.Supplement
