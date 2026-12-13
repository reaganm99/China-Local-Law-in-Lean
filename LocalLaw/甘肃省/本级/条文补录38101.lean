import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第九条（节选）　兰白自创区重点发展生物医药、高端装备制造、新能源、新材料、信息技术、节能环保等产业，加快发展物联网、云计算、人工智能、区块链、大数据应用服务以及科技服务、金融服务等现代服务业。
区域协作及地方政策中明确对应的对象与事项
-/
-- 列明部分重点发展产业。第一项取「兰白自创区」这类主体或条件，第二项取「高端装备制造」这类对应事项。
def listedPair_32685eeb93e6_9 (scope item : String) : Bool :=
  (["兰白自创区"] : List String).contains scope && (["高端装备制造", "新能源", "新材料", "信息技术", "节能环保"] : List String).contains item
theorem rule_32685eeb93e6_9 (s i : String) :
    listedPair_32685eeb93e6_9 s i = true ↔ s ∈ (["兰白自创区"] : List String) ∧ i ∈ (["高端装备制造", "新能源", "新材料", "信息技术", "节能环保"] : List String) := by
  simp only [listedPair_32685eeb93e6_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_32685eeb93e6_9 "兰白自创区" "高端装备制造" = true := by decide
example : listedPair_32685eeb93e6_9 "兰白自创区" "节能环保" = true := by decide
example : listedPair_32685eeb93e6_9 "兰白自创区" "未列事项" = false := by decide
example : listedPair_32685eeb93e6_9 "未列对象" "节能环保" = false := by decide

end LocalLaw.Supplement
