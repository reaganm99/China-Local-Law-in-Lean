import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十三条（节选）　其资金来源包括：（一）本级预算安排；（二）上级财政专项补助；
列举前两项归类核对
-/
def check_d2db3588535e_23 : Rule :=
  ⟨"其资金来源包括", .member, "本级预算安排", "上级财政专项补助"⟩
theorem rule_d2db3588535e_23 (e : Evidence) (i : Position) :
    review check_d2db3588535e_23 e i = .listed ↔
    e.applies check_d2db3588535e_23 i (words check_d2db3588535e_23 i) = .yes ∧
    e.fact check_d2db3588535e_23 i (words check_d2db3588535e_23 i) = .yes :=
  positive_iff check_d2db3588535e_23 e i
example : tests check_d2db3588535e_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
