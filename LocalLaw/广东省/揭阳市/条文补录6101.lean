import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第二十五条（节选）　历史文化街区和历史风貌区的保护责任人应当履行以下职责：（一）保持传统格局、历史风貌、空间尺度和历史环境要素的完整性；（二）在保护街道空间尺度和风貌的情况下，改善基础设施、公共设施和居住环境；
列举前两项分别核对
-/
def check_be9b879c95b4_25 : Rule :=
  ⟨"历史文化街区和历史风貌区的保护责任人应当履行以下职责", .must, "保持传统格局、历史风貌、空间尺度和历史环境要素的完整性", "在保护街道空间尺度和风貌的情况下，改善基础设施、公共设施和居住环境"⟩
theorem rule_be9b879c95b4_25 (e : Evidence) (i : Position) :
    review check_be9b879c95b4_25 e i = .fulfilled ↔
    e.applies check_be9b879c95b4_25 i (words check_be9b879c95b4_25 i) = .yes ∧
    e.fact check_be9b879c95b4_25 i (words check_be9b879c95b4_25 i) = .yes :=
  positive_iff check_be9b879c95b4_25 e i
example : tests check_be9b879c95b4_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
