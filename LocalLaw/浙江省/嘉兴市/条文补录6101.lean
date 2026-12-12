import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第七条（节选）　西塘古镇的保护对象包括：（一）古镇的整体空间格局，包括传统格局、历史风貌、空间尺度以及与其相依存的自然景观和环境；（二）构成古镇空间形态特色的河湖水系与自然环境风貌；
列举前两项归类核对
-/
def check_91d68ef1e1d6_7 : Rule :=
  ⟨"西塘古镇的保护对象包括", .member, "古镇的整体空间格局，包括传统格局、历史风貌、空间尺度以及与其相依存的自然景观和环境", "构成古镇空间形态特色的河湖水系与自然环境风貌"⟩
theorem rule_91d68ef1e1d6_7 (e : Evidence) (i : Position) :
    review check_91d68ef1e1d6_7 e i = .listed ↔
    e.applies check_91d68ef1e1d6_7 i (words check_91d68ef1e1d6_7 i) = .yes ∧
    e.fact check_91d68ef1e1d6_7 i (words check_91d68ef1e1d6_7 i) = .yes :=
  positive_iff check_91d68ef1e1d6_7 e i
example : tests check_91d68ef1e1d6_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
