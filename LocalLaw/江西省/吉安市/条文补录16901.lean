import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十九条（节选）　禁止在水库水域从事下列活动：（一）向水体排放油类、酸液、碱液和剧毒废液；（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
按共同前提逐项核对前两项归属
-/
def check_63b72d68c5c6_19 : Rule :=
  ⟨"禁止在水库水域从事下列活动", .member, "向水体排放油类、酸液、碱液和剧毒废液", "在水体清洗装贮过油类或者有毒污染物的车辆和容器"⟩
theorem rule_63b72d68c5c6_19 (e : Evidence) (i : Position) :
    review check_63b72d68c5c6_19 e i = .listed ↔
    e.applies check_63b72d68c5c6_19 i (words check_63b72d68c5c6_19 i) = .yes ∧
    e.fact check_63b72d68c5c6_19 i (words check_63b72d68c5c6_19 i) = .yes :=
  positive_iff check_63b72d68c5c6_19 e i
example : tests check_63b72d68c5c6_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
