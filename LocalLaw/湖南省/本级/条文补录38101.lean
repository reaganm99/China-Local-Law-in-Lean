import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十一条（节选）　建设非洲在华非资源性产品集散、交易、加工中心，设立非洲特色产品品类展销馆，建设非洲特色非资源性产品"非洲投资生产---融资进口---保税加工---全球销售---易货贸易"产业链。
区域协作及地方政策中明确对应的对象与事项
-/
-- 非洲在华非资源性产品中心功能。第一项取「非资源性产品」这类主体或条件，第二项取「集散」这类对应事项。
def listedPair_d2f6b02d9abf_41 (scope item : String) : Bool :=
  (["非资源性产品"] : List String).contains scope && (["集散", "交易", "加工"] : List String).contains item
theorem rule_d2f6b02d9abf_41 (s i : String) :
    listedPair_d2f6b02d9abf_41 s i = true ↔ s ∈ (["非资源性产品"] : List String) ∧ i ∈ (["集散", "交易", "加工"] : List String) := by
  simp only [listedPair_d2f6b02d9abf_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2f6b02d9abf_41 "非资源性产品" "集散" = true := by decide
example : listedPair_d2f6b02d9abf_41 "非资源性产品" "加工" = true := by decide
example : listedPair_d2f6b02d9abf_41 "非资源性产品" "未列事项" = false := by decide
example : listedPair_d2f6b02d9abf_41 "未列对象" "加工" = false := by decide

end LocalLaw.Supplement
