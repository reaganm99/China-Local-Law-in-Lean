import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第二十条（节选）　禁止下列不文明养犬行为：（一）饲养犬只未办理准养证；（二）养犬人未履行犬只免疫义务；
按共同前提逐项核对前两项归属
-/
def check_d9f392250866_20 : Rule :=
  ⟨"禁止下列不文明养犬行为", .member, "饲养犬只未办理准养证", "养犬人未履行犬只免疫义务"⟩
theorem rule_d9f392250866_20 (e : Evidence) (i : Position) :
    review check_d9f392250866_20 e i = .listed ↔
    e.applies check_d9f392250866_20 i (words check_d9f392250866_20 i) = .yes ∧
    e.fact check_d9f392250866_20 i (words check_d9f392250866_20 i) = .yes :=
  positive_iff check_d9f392250866_20 e i
example : tests check_d9f392250866_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
