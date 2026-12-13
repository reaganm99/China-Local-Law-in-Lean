import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第一条（节选）　为了树立文明祭祀新风，规范祭祀行为，促进社会文明进步，推进社会主义精神文明和生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c60ebdb02dd1_1 : Rule :=
  ⟨"树立文明祭祀新风，规范祭祀行为，促进社会文明进步，推进社会主义精神文明和生态文明建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_c60ebdb02dd1_1 (e : Point → Fact) :
    review check_c60ebdb02dd1_1 e = .consistent ↔
    e (.aim check_c60ebdb02dd1_1.purpose) = .yes ∧ e (.localFacts check_c60ebdb02dd1_1.locality) = .yes ∧
    (∀ s ∈ check_c60ebdb02dd1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c60ebdb02dd1_1.general, e (.general s) = .yes) :=
  consistent_iff check_c60ebdb02dd1_1 e
example : tests check_c60ebdb02dd1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
