import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第一条（节选）　为了规范和促进公民文明行为，提高公民文明素质和社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_04fb399c6b68_1 : Rule :=
  ⟨"规范和促进公民文明行为，提高公民文明素质和社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_04fb399c6b68_1 (e : Point → Fact) :
    review check_04fb399c6b68_1 e = .consistent ↔
    e (.aim check_04fb399c6b68_1.purpose) = .yes ∧ e (.localFacts check_04fb399c6b68_1.locality) = .yes ∧
    (∀ s ∈ check_04fb399c6b68_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_04fb399c6b68_1.general, e (.general s) = .yes) :=
  consistent_iff check_04fb399c6b68_1 e
example : tests check_04fb399c6b68_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
