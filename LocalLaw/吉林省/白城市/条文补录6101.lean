import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十二条（节选）　城址保护对象包括：（一）保护范围内的城墙、地面建筑遗存及古城传统格局；（二）城址保护范围内的古墓葬；
列举前两项归类核对
-/
def check_ad708deb756c_12 : Rule :=
  ⟨"城址保护对象包括", .member, "保护范围内的城墙、地面建筑遗存及古城传统格局", "城址保护范围内的古墓葬"⟩
theorem rule_ad708deb756c_12 (e : Evidence) (i : Position) :
    review check_ad708deb756c_12 e i = .listed ↔
    e.applies check_ad708deb756c_12 i (words check_ad708deb756c_12 i) = .yes ∧
    e.fact check_ad708deb756c_12 i (words check_ad708deb756c_12 i) = .yes :=
  positive_iff check_ad708deb756c_12 e i
example : tests check_ad708deb756c_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
