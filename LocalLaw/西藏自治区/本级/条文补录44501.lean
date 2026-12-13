import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第七条（节选）　驻藏人民解放军、武装警察部队依照国家和军队的有关规定，协助、支持地方人民政府开展国防教育，并根据需要，为驻地有组织的国防教育活动选派军事教员，提供军事训练场地及其他便利条件。
行政主体与所列义务或权限的对应范围
-/
-- 限驻藏部队按国家和军队规定就地方政府开展国防教育承担的职责。第一项取「驻藏人民解放军」这类主体或条件，第二项取「协助」这类对应事项。
def listedPair_0d8d622ac03a_7 (scope item : String) : Bool :=
  (["驻藏人民解放军", "武装警察部队"] : List String).contains scope && (["协助", "支持"] : List String).contains item
theorem rule_0d8d622ac03a_7 (s i : String) :
    listedPair_0d8d622ac03a_7 s i = true ↔ s ∈ (["驻藏人民解放军", "武装警察部队"] : List String) ∧ i ∈ (["协助", "支持"] : List String) := by
  simp only [listedPair_0d8d622ac03a_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0d8d622ac03a_7 "驻藏人民解放军" "协助" = true := by decide
example : listedPair_0d8d622ac03a_7 "武装警察部队" "支持" = true := by decide
example : listedPair_0d8d622ac03a_7 "驻藏人民解放军" "未列事项" = false := by decide
example : listedPair_0d8d622ac03a_7 "未列对象" "支持" = false := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十六条（节选）　血站是采集、提供临床用血的机构，是不以营利为目的的公益性组织。
行政主体与所列义务或权限的对应范围
-/
-- 只核对临床用血机构的非营利性和公益性质。第一项取「血站」这类主体或条件，第二项取「不以营利为目的」这类对应事项。
def listedPair_942944ab0fa6_16 (scope item : String) : Bool :=
  (["血站"] : List String).contains scope && (["不以营利为目的", "公益性组织"] : List String).contains item
theorem rule_942944ab0fa6_16 (s i : String) :
    listedPair_942944ab0fa6_16 s i = true ↔ s ∈ (["血站"] : List String) ∧ i ∈ (["不以营利为目的", "公益性组织"] : List String) := by
  simp only [listedPair_942944ab0fa6_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_942944ab0fa6_16 "血站" "不以营利为目的" = true := by decide
example : listedPair_942944ab0fa6_16 "血站" "公益性组织" = true := by decide
example : listedPair_942944ab0fa6_16 "血站" "未列事项" = false := by decide
example : listedPair_942944ab0fa6_16 "未列对象" "公益性组织" = false := by decide

end LocalLaw.Supplement
