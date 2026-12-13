import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十二条（节选）　民兵分为基干民兵和普通民兵。
地方条文中可独立核对的职责、事项和对象
-/
-- 本条规定的分类。第一项取「民兵」这类主体或条件，第二项取「基干民兵」这类对应事项。
def listedPair_36f94840e319_12 (scope item : String) : Bool :=
  (["民兵"] : List String).contains scope && (["基干民兵", "普通民兵"] : List String).contains item
theorem rule_36f94840e319_12 (s i : String) :
    listedPair_36f94840e319_12 s i = true ↔ s ∈ (["民兵"] : List String) ∧ i ∈ (["基干民兵", "普通民兵"] : List String) := by
  simp only [listedPair_36f94840e319_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_12 "民兵" "基干民兵" = true := by decide
example : listedPair_36f94840e319_12 "民兵" "普通民兵" = true := by decide
example : listedPair_36f94840e319_12 "民兵" "未列事项" = false := by decide
example : listedPair_36f94840e319_12 "未列对象" "普通民兵" = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第三十四条（节选）　民兵事业费由省财政按预算拨付省军区。
地方条文中可独立核对的职责、事项和对象
-/
-- 按预算拨付民兵事业费的双方。第一项取「省财政」这类主体或条件，第二项取「省军区」这类对应事项。
def listedPair_36f94840e319_34 (scope item : String) : Bool :=
  (["省财政"] : List String).contains scope && (["省军区"] : List String).contains item
theorem rule_36f94840e319_34 (s i : String) :
    listedPair_36f94840e319_34 s i = true ↔ s ∈ (["省财政"] : List String) ∧ i ∈ (["省军区"] : List String) := by
  simp only [listedPair_36f94840e319_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_34 "省财政" "省军区" = true := by decide
example : listedPair_36f94840e319_34 "省财政" "省军区" = true := by decide
example : listedPair_36f94840e319_34 "省财政" "未列事项" = false := by decide
example : listedPair_36f94840e319_34 "未列对象" "省军区" = false := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十条（节选）　旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等服务和娱乐场所应当在显著位置设立禁毒警示标识，公布举报方式，张贴或者摆放禁毒宣传教育资料，
地方条文中可独立核对的职责、事项和对象
-/
-- 明列场所应履行的告知义务。第一项取「旅馆」这类主体或条件，第二项取「公布举报方式」这类对应事项。
def listedPair_dc3f6704bba5_20 (scope item : String) : Bool :=
  (["旅馆", "洗浴", "会所", "茶馆", "酒吧", "歌舞厅", "网吧"] : List String).contains scope && (["公布举报方式", "张贴或者摆放禁毒宣传教育资料"] : List String).contains item
theorem rule_dc3f6704bba5_20 (s i : String) :
    listedPair_dc3f6704bba5_20 s i = true ↔ s ∈ (["旅馆", "洗浴", "会所", "茶馆", "酒吧", "歌舞厅", "网吧"] : List String) ∧ i ∈ (["公布举报方式", "张贴或者摆放禁毒宣传教育资料"] : List String) := by
  simp only [listedPair_dc3f6704bba5_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dc3f6704bba5_20 "旅馆" "公布举报方式" = true := by decide
example : listedPair_dc3f6704bba5_20 "网吧" "张贴或者摆放禁毒宣传教育资料" = true := by decide
example : listedPair_dc3f6704bba5_20 "旅馆" "未列事项" = false := by decide
example : listedPair_dc3f6704bba5_20 "未列对象" "张贴或者摆放禁毒宣传教育资料" = false := by decide

end LocalLaw.Supplement
