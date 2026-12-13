import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导文明风尚，促进文明行为，提升社会文明程度，建设文明宜春，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_380079c54302_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导文明风尚，促进文明行为，提升社会文明程度，建设文明宜春", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_380079c54302_1 (e : Point → Fact) :
    review check_380079c54302_1 e = .consistent ↔
    e (.aim check_380079c54302_1.purpose) = .yes ∧ e (.localFacts check_380079c54302_1.locality) = .yes ∧
    (∀ s ∈ check_380079c54302_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_380079c54302_1.general, e (.general s) = .yes) :=
  consistent_iff check_380079c54302_1 e
example : tests check_380079c54302_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第一条（节选）　为了动员全社会开展爱国卫生运动，提高人民健康水平，推进健康宜春建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1657d9fc1d42_1 : Rule :=
  ⟨"动员全社会开展爱国卫生运动，提高人民健康水平，推进健康宜春建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1657d9fc1d42_1 (e : Point → Fact) :
    review check_1657d9fc1d42_1 e = .consistent ↔
    e (.aim check_1657d9fc1d42_1.purpose) = .yes ∧ e (.localFacts check_1657d9fc1d42_1.locality) = .yes ∧
    (∀ s ∈ check_1657d9fc1d42_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1657d9fc1d42_1.general, e (.general s) = .yes) :=
  consistent_iff check_1657d9fc1d42_1 e
example : tests check_1657d9fc1d42_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
