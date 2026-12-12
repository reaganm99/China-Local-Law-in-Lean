import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第十一条（节选）　和顺古镇保护对象主要包括：（一）和顺古镇传统格局、历史风貌和空间尺度，以及与其相互依存的自然景观和环境；（二）文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑；
列举前两项归类核对
-/
def check_28c0b26859f3_11 : Rule :=
  ⟨"和顺古镇保护对象主要包括", .member, "和顺古镇传统格局、历史风貌和空间尺度，以及与其相互依存的自然景观和环境", "文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑"⟩
theorem rule_28c0b26859f3_11 (e : Evidence) (i : Position) :
    review check_28c0b26859f3_11 e i = .listed ↔
    e.applies check_28c0b26859f3_11 i (words check_28c0b26859f3_11 i) = .yes ∧
    e.fact check_28c0b26859f3_11 i (words check_28c0b26859f3_11 i) = .yes :=
  positive_iff check_28c0b26859f3_11 e i
example : tests check_28c0b26859f3_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
