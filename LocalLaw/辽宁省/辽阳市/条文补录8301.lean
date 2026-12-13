import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第一条（节选）　为加强对不可移动文物的保护，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_43395950b01d_1 : Rule :=
  ⟨"加强对不可移动文物的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "等法律、法规规定", "结合本市实际"⟩
theorem rule_43395950b01d_1 (e : Point → Fact) :
    review check_43395950b01d_1 e = .consistent ↔
    e (.aim check_43395950b01d_1.purpose) = .yes ∧ e (.localFacts check_43395950b01d_1.locality) = .yes ∧
    (∀ s ∈ check_43395950b01d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_43395950b01d_1.general, e (.general s) = .yes) :=
  consistent_iff check_43395950b01d_1 e
example : tests check_43395950b01d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第一条（节选）　为了规范和引导公民行为，提高公民文明素质，提升城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_94b247d91894_1 : Rule :=
  ⟨"规范和引导公民行为，提高公民文明素质，提升城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_94b247d91894_1 (e : Point → Fact) :
    review check_94b247d91894_1 e = .consistent ↔
    e (.aim check_94b247d91894_1.purpose) = .yes ∧ e (.localFacts check_94b247d91894_1.locality) = .yes ∧
    (∀ s ∈ check_94b247d91894_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_94b247d91894_1.general, e (.general s) = .yes) :=
  consistent_iff check_94b247d91894_1 e
example : tests check_94b247d91894_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
