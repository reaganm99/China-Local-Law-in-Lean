import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十五条（节选）　除法律法规规定的禁止行为外，在新丰江水库饮用水水源保护区还禁止以下行为：（一）在新丰江水库饮用水水源一级保护区进行冲浪、划桨板等行为。（二）在新丰江水库饮用水水源二级保护区进行投料施肥用药水产养殖、投放窝料垂钓等污染饮用水水体的行为。
按共同前提逐项核对前两项归属
-/
def check_55b6f8f85cc9_15 : Rule :=
  ⟨"除法律法规规定的禁止行为外，在新丰江水库饮用水水源保护区还禁止以下行为", .member, "在新丰江水库饮用水水源一级保护区进行冲浪、划桨板等行为", "在新丰江水库饮用水水源二级保护区进行投料施肥用药水产养殖、投放窝料垂钓等污染饮用水水体的行为"⟩
theorem rule_55b6f8f85cc9_15 (e : Evidence) (i : Position) :
    review check_55b6f8f85cc9_15 e i = .listed ↔
    e.applies check_55b6f8f85cc9_15 i (words check_55b6f8f85cc9_15 i) = .yes ∧
    e.fact check_55b6f8f85cc9_15 i (words check_55b6f8f85cc9_15 i) = .yes :=
  positive_iff check_55b6f8f85cc9_15 e i
example : tests check_55b6f8f85cc9_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
