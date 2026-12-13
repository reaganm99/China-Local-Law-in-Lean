import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三条（节选）　本办法所称地名包括：（一）区、县（市）、乡、镇、街道、居民区、村等名称；（二）山、山峰、山脉、山谷、河流、湖泊、岛屿、礁、沙洲、滩涂、水道等地形实体和地理实体名称；
列举前两项归类核对
-/
def check_de0b118bafec_3 : Rule :=
  ⟨"本办法所称地名包括", .member, "区、县（市）、乡、镇、街道、居民区、村等名称", "山、山峰、山脉、山谷、河流、湖泊、岛屿、礁、沙洲、滩涂、水道等地形实体和地理实体名称"⟩
theorem rule_de0b118bafec_3 (e : Evidence) (i : Position) :
    review check_de0b118bafec_3 e i = .listed ↔
    e.applies check_de0b118bafec_3 i (words check_de0b118bafec_3 i) = .yes ∧
    e.fact check_de0b118bafec_3 i (words check_de0b118bafec_3 i) = .yes :=
  positive_iff check_de0b118bafec_3 e i
example : tests check_de0b118bafec_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
