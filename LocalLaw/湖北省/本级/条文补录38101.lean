import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十五条（节选）　示范区依托“武汉·中国光谷”品牌，重点发展光电子信息、生物医药、新能源和新材料、节能环保、智能制造等战略性新兴产业，加快发展互联网、云计算、大数据、地球空间信息及应用服务以及科技服务、金融服务等现代服务业，建设国际先进水平的创新型产业集群。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限依托光谷品牌重点发展的部分产业。第一项取「示范区」这类主体或条件，第二项取「光电子信息」这类对应事项。
def listedPair_db4bbb9103b7_15 (scope item : String) : Bool :=
  (["示范区"] : List String).contains scope && (["光电子信息", "新能源和新材料", "节能环保", "智能制造"] : List String).contains item
theorem rule_db4bbb9103b7_15 (s i : String) :
    listedPair_db4bbb9103b7_15 s i = true ↔ s ∈ (["示范区"] : List String) ∧ i ∈ (["光电子信息", "新能源和新材料", "节能环保", "智能制造"] : List String) := by
  simp only [listedPair_db4bbb9103b7_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_db4bbb9103b7_15 "示范区" "光电子信息" = true := by decide
example : listedPair_db4bbb9103b7_15 "示范区" "智能制造" = true := by decide
example : listedPair_db4bbb9103b7_15 "示范区" "未列事项" = false := by decide
example : listedPair_db4bbb9103b7_15 "未列对象" "智能制造" = false := by decide

end LocalLaw.Supplement
