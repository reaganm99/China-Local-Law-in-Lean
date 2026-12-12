import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第三条（节选）　包括：（一）重要旧址、遗址、纪念设施和场所等；（二）重要档案、文献、手稿、声像资料和实物等；
列举前两项归类核对
-/
def check_5de7790272c4_3 : Rule :=
  ⟨"包括", .member, "重要旧址、遗址、纪念设施和场所等", "重要档案、文献、手稿、声像资料和实物等"⟩
theorem rule_5de7790272c4_3 (e : Evidence) (i : Position) :
    review check_5de7790272c4_3 e i = .listed ↔
    e.applies check_5de7790272c4_3 i (words check_5de7790272c4_3 i) = .yes ∧
    e.fact check_5de7790272c4_3 i (words check_5de7790272c4_3 i) = .yes :=
  positive_iff check_5de7790272c4_3 e i
example : tests check_5de7790272c4_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
