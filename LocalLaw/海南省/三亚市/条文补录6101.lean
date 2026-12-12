import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十一条（节选）　历史文化名镇、名村的保护内容包括：（一）崖州古城；（二）崖城学宫、迎旺塔、大小洞天摩崖石刻等文物；
列举前两项归类核对
-/
def check_f3a2a7d50f39_11 : Rule :=
  ⟨"历史文化名镇、名村的保护内容包括", .member, "崖州古城", "崖城学宫、迎旺塔、大小洞天摩崖石刻等文物"⟩
theorem rule_f3a2a7d50f39_11 (e : Evidence) (i : Position) :
    review check_f3a2a7d50f39_11 e i = .listed ↔
    e.applies check_f3a2a7d50f39_11 i (words check_f3a2a7d50f39_11 i) = .yes ∧
    e.fact check_f3a2a7d50f39_11 i (words check_f3a2a7d50f39_11 i) = .yes :=
  positive_iff check_f3a2a7d50f39_11 e i
example : tests check_f3a2a7d50f39_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第十六条（节选）　本规定所称较重的行政处罚包括：（一）依照行政处罚裁量基准，按照从重处罚原则处以罚款；（二）降低资质等级；
列举前两项归类核对
-/
def check_d585718991e0_16 : Rule :=
  ⟨"本规定所称较重的行政处罚包括", .member, "依照行政处罚裁量基准，按照从重处罚原则处以罚款", "降低资质等级"⟩
theorem rule_d585718991e0_16 (e : Evidence) (i : Position) :
    review check_d585718991e0_16 e i = .listed ↔
    e.applies check_d585718991e0_16 i (words check_d585718991e0_16 i) = .yes ∧
    e.fact check_d585718991e0_16 i (words check_d585718991e0_16 i) = .yes :=
  positive_iff check_d585718991e0_16 e i
example : tests check_d585718991e0_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
