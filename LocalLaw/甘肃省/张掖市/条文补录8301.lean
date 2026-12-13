import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第一条（节选）　为了规范和引导文明行为，培育和践行社会主义核心价值观，传承和弘扬中华传统美德，促进公民文明行为养成，提升社会文明程度，加快建设幸福美好新张掖，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f91168fe104d_1 : Rule :=
  ⟨"规范和引导文明行为，培育和践行社会主义核心价值观，传承和弘扬中华传统美德，促进公民文明行为养成，提升社会文明程度，加快建设幸福美好新张掖", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_f91168fe104d_1 (e : Point → Fact) :
    review check_f91168fe104d_1 e = .consistent ↔
    e (.aim check_f91168fe104d_1.purpose) = .yes ∧ e (.localFacts check_f91168fe104d_1.locality) = .yes ∧
    (∀ s ∈ check_f91168fe104d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f91168fe104d_1.general, e (.general s) = .yes) :=
  consistent_iff check_f91168fe104d_1 e
example : tests check_f91168fe104d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
