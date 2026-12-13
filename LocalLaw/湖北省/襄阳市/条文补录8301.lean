import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民道德素质和社会文明水平，推进城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_67eb48eeb82e_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民道德素质和社会文明水平，推进城乡文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_67eb48eeb82e_1 (e : Point → Fact) :
    review check_67eb48eeb82e_1 e = .consistent ↔
    e (.aim check_67eb48eeb82e_1.purpose) = .yes ∧ e (.localFacts check_67eb48eeb82e_1.locality) = .yes ∧
    (∀ s ∈ check_67eb48eeb82e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67eb48eeb82e_1.general, e (.general s) = .yes) :=
  consistent_iff check_67eb48eeb82e_1 e
example : tests check_67eb48eeb82e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
