import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十条（节选）　在文明饲养宠物方面，自觉遵守下列规定：（一）不在城市建成区内饲养烈性犬只；（二）管理好所养宠物，避免干扰他人正常生活；
按共同前提逐项核对前两项归属
-/
def check_16a035487d98_20 : Rule :=
  ⟨"在文明饲养宠物方面，自觉遵守下列规定", .member, "不在城市建成区内饲养烈性犬只", "管理好所养宠物，避免干扰他人正常生活"⟩
theorem rule_16a035487d98_20 (e : Evidence) (i : Position) :
    review check_16a035487d98_20 e i = .listed ↔
    e.applies check_16a035487d98_20 i (words check_16a035487d98_20 i) = .yes ∧
    e.fact check_16a035487d98_20 i (words check_16a035487d98_20 i) = .yes :=
  positive_iff check_16a035487d98_20 e i
example : tests check_16a035487d98_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
