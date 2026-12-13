import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十五条（节选）　在中小学校、幼儿园周边进行规划建设，应当符合国家规定的间距、消防、安全和环保等要求，遵守下列规定，保障中小学校、幼儿园的通风、采光、日照和师生身心健康：（一）周边一千米范围内，不得新建殡仪馆、垃圾填埋场；（二）周边五百米范围内，不得新建看守所、强制戒毒所、监狱等羁押场所；
按共同前提逐项核对前两项归属
-/
def check_7629b2acbbe3_15 : Rule :=
  ⟨"在中小学校、幼儿园周边进行规划建设，应当符合国家规定的间距、消防、安全和环保等要求，遵守下列规定，保障中小学校、幼儿园的通风、采光、日照和师生身心健康", .member, "周边一千米范围内，不得新建殡仪馆、垃圾填埋场", "周边五百米范围内，不得新建看守所、强制戒毒所、监狱等羁押场所"⟩
theorem rule_7629b2acbbe3_15 (e : Evidence) (i : Position) :
    review check_7629b2acbbe3_15 e i = .listed ↔
    e.applies check_7629b2acbbe3_15 i (words check_7629b2acbbe3_15 i) = .yes ∧
    e.fact check_7629b2acbbe3_15 i (words check_7629b2acbbe3_15 i) = .yes :=
  positive_iff check_7629b2acbbe3_15 e i
example : tests check_7629b2acbbe3_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
