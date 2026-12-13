import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第一条（节选）　为了规范人大代表联络站工作，密切人大代表同人民群众的联系，践行全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b7bcab7ca50f_1 : Rule :=
  ⟨"规范人大代表联络站工作，密切人大代表同人民群众的联系，践行全过程人民民主", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和有关法律法规", "结合本市实际"⟩
theorem rule_b7bcab7ca50f_1 (e : Point → Fact) :
    review check_b7bcab7ca50f_1 e = .consistent ↔
    e (.aim check_b7bcab7ca50f_1.purpose) = .yes ∧ e (.localFacts check_b7bcab7ca50f_1.locality) = .yes ∧
    (∀ s ∈ check_b7bcab7ca50f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b7bcab7ca50f_1.general, e (.general s) = .yes) :=
  consistent_iff check_b7bcab7ca50f_1 e
example : tests check_b7bcab7ca50f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范、引导和促进公民文明行为，提升公民文明素质和社会文明程度，建设美好商丘，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_441ce5c388cc_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范、引导和促进公民文明行为，提升公民文明素质和社会文明程度，建设美好商丘", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_441ce5c388cc_1 (e : Point → Fact) :
    review check_441ce5c388cc_1 e = .consistent ↔
    e (.aim check_441ce5c388cc_1.purpose) = .yes ∧ e (.localFacts check_441ce5c388cc_1.locality) = .yes ∧
    (∀ s ∈ check_441ce5c388cc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_441ce5c388cc_1.general, e (.general s) = .yes) :=
  consistent_iff check_441ce5c388cc_1 e
example : tests check_441ce5c388cc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
