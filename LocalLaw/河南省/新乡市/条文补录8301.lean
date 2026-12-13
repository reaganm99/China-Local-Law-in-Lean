import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第一条（节选）　为了规范政务服务行为，推进政务服务标准化、规范化、便利化，提高行政效能，建设服务型政府，优化营商环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2ddb49be5c22_1 : Rule :=
  ⟨"规范政务服务行为，推进政务服务标准化、规范化、便利化，提高行政效能，建设服务型政府，优化营商环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2ddb49be5c22_1 (e : Point → Fact) :
    review check_2ddb49be5c22_1 e = .consistent ↔
    e (.aim check_2ddb49be5c22_1.purpose) = .yes ∧ e (.localFacts check_2ddb49be5c22_1.locality) = .yes ∧
    (∀ s ∈ check_2ddb49be5c22_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2ddb49be5c22_1.general, e (.general s) = .yes) :=
  consistent_iff check_2ddb49be5c22_1 e
example : tests check_2ddb49be5c22_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
