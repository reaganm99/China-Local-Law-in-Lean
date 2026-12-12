import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第七条（节选）　保护区管理机构负责江西阳际峰保护区的保护和管理工作，主要职责是：（一）贯彻执行有关自然保护区的法律、法规和规章；（二）编制江西阳际峰保护区的相关规划（以下简称江西阳际峰保护区规划），依法报批并组织实施；
列举前两项归类核对
-/
def check_af16bb8c4a13_7 : Rule :=
  ⟨"保护区管理机构负责江西阳际峰保护区的保护和管理工作，主要职责是", .member, "贯彻执行有关自然保护区的法律、法规和规章", "编制江西阳际峰保护区的相关规划（以下简称江西阳际峰保护区规划），依法报批并组织实施"⟩
theorem rule_af16bb8c4a13_7 (e : Evidence) (i : Position) :
    review check_af16bb8c4a13_7 e i = .listed ↔
    e.applies check_af16bb8c4a13_7 i (words check_af16bb8c4a13_7 i) = .yes ∧
    e.fact check_af16bb8c4a13_7 i (words check_af16bb8c4a13_7 i) = .yes :=
  positive_iff check_af16bb8c4a13_7 e i
example : tests check_af16bb8c4a13_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
