import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十三条（节选）　支持自贸试验区推进公铁联运一次委托、一单到底、一次结算，建立符合多式联运发展特点的业务模式和规则标准，探索赋予运单物权凭证功能，加快与国际联运规则衔接和标准互认。
区域协作及地方政策中明确对应的对象与事项
-/
-- 支持试验区推进的联运方式。第一项取「公铁联运」这类主体或条件，第二项取「一次委托」这类对应事项。
def listedPair_c8ed213a6287_43 (scope item : String) : Bool :=
  (["公铁联运"] : List String).contains scope && (["一次委托", "一单到底", "一次结算"] : List String).contains item
theorem rule_c8ed213a6287_43 (s i : String) :
    listedPair_c8ed213a6287_43 s i = true ↔ s ∈ (["公铁联运"] : List String) ∧ i ∈ (["一次委托", "一单到底", "一次结算"] : List String) := by
  simp only [listedPair_c8ed213a6287_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c8ed213a6287_43 "公铁联运" "一次委托" = true := by decide
example : listedPair_c8ed213a6287_43 "公铁联运" "一次结算" = true := by decide
example : listedPair_c8ed213a6287_43 "公铁联运" "未列事项" = false := by decide
example : listedPair_c8ed213a6287_43 "未列对象" "一次结算" = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十四条（节选）　试验区坚持绿色、低碳、环保、智慧原则，推广循环经济发展模式，应用节能减排、清洁生产等新技术，构建园区资源循环利用产业链，实现低碳发展。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对试验区坚持的原则。第一项取「试验区」这类主体或条件，第二项取「绿色」这类对应事项。
def listedPair_8f1bbb8eef54_24 (scope item : String) : Bool :=
  (["试验区"] : List String).contains scope && (["绿色", "低碳", "环保", "智慧"] : List String).contains item
theorem rule_8f1bbb8eef54_24 (s i : String) :
    listedPair_8f1bbb8eef54_24 s i = true ↔ s ∈ (["试验区"] : List String) ∧ i ∈ (["绿色", "低碳", "环保", "智慧"] : List String) := by
  simp only [listedPair_8f1bbb8eef54_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8f1bbb8eef54_24 "试验区" "绿色" = true := by decide
example : listedPair_8f1bbb8eef54_24 "试验区" "智慧" = true := by decide
example : listedPair_8f1bbb8eef54_24 "试验区" "未列事项" = false := by decide
example : listedPair_8f1bbb8eef54_24 "未列对象" "智慧" = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十五条（节选）　试验区科学规划产业布局，明确产业发展重点，促进产业融合、区域融合、兵地融合，构建差异化发展的特色优势产业体系。
区域协作及地方政策中明确对应的对象与事项
-/
-- 列明规划产业布局时促进的融合方向。第一项取「试验区」这类主体或条件，第二项取「产业融合」这类对应事项。
def listedPair_8f1bbb8eef54_25 (scope item : String) : Bool :=
  (["试验区"] : List String).contains scope && (["产业融合", "区域融合", "兵地融合"] : List String).contains item
theorem rule_8f1bbb8eef54_25 (s i : String) :
    listedPair_8f1bbb8eef54_25 s i = true ↔ s ∈ (["试验区"] : List String) ∧ i ∈ (["产业融合", "区域融合", "兵地融合"] : List String) := by
  simp only [listedPair_8f1bbb8eef54_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8f1bbb8eef54_25 "试验区" "产业融合" = true := by decide
example : listedPair_8f1bbb8eef54_25 "试验区" "兵地融合" = true := by decide
example : listedPair_8f1bbb8eef54_25 "试验区" "未列事项" = false := by decide
example : listedPair_8f1bbb8eef54_25 "未列对象" "兵地融合" = false := by decide

end LocalLaw.Supplement
