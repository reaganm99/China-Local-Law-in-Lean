import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十一条（节选）　张家口堡保护内容包括：（一）传统格局、历史风貌、空间肌理以及与其相互依存的自然景观和环境；（二）各级文物保护单位以及尚未核定公布为文物保护单位的不可移动文物；
列举前两项归类核对
-/
def check_31bb5a12b321_11 : Rule :=
  ⟨"张家口堡保护内容包括", .member, "传统格局、历史风貌、空间肌理以及与其相互依存的自然景观和环境", "各级文物保护单位以及尚未核定公布为文物保护单位的不可移动文物"⟩
theorem rule_31bb5a12b321_11 (e : Evidence) (i : Position) :
    review check_31bb5a12b321_11 e i = .listed ↔
    e.applies check_31bb5a12b321_11 i (words check_31bb5a12b321_11 i) = .yes ∧
    e.fact check_31bb5a12b321_11 i (words check_31bb5a12b321_11 i) = .yes :=
  positive_iff check_31bb5a12b321_11 e i
example : tests check_31bb5a12b321_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第八条（节选）　无障碍设施主要包括：（一）坡道、缘石坡道、盲道；（二）无障碍垂直电梯、升降台等升降装置；
列举前两项归类核对
-/
def check_6d97ed1f1c34_8 : Rule :=
  ⟨"无障碍设施主要包括", .member, "坡道、缘石坡道、盲道", "无障碍垂直电梯、升降台等升降装置"⟩
theorem rule_6d97ed1f1c34_8 (e : Evidence) (i : Position) :
    review check_6d97ed1f1c34_8 e i = .listed ↔
    e.applies check_6d97ed1f1c34_8 i (words check_6d97ed1f1c34_8 i) = .yes ∧
    e.fact check_6d97ed1f1c34_8 i (words check_6d97ed1f1c34_8 i) = .yes :=
  positive_iff check_6d97ed1f1c34_8 e i
example : tests check_6d97ed1f1c34_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
