import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二十三条（节选）　河道采砂监督检查的主要内容包括：（一）河道采砂许可证申领情况；（二）河道采砂许可规定落实情况；
列举前两项归类核对
-/
def check_f451e0e16617_23 : Rule :=
  ⟨"河道采砂监督检查的主要内容包括", .member, "河道采砂许可证申领情况", "河道采砂许可规定落实情况"⟩
theorem rule_f451e0e16617_23 (e : Evidence) (i : Position) :
    review check_f451e0e16617_23 e i = .listed ↔
    e.applies check_f451e0e16617_23 i (words check_f451e0e16617_23 i) = .yes ∧
    e.fact check_f451e0e16617_23 i (words check_f451e0e16617_23 i) = .yes :=
  positive_iff check_f451e0e16617_23 e i
example : tests check_f451e0e16617_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
