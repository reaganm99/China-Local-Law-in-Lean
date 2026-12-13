import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第一条（节选）　为了规范房地产开发经营行为，保障房地产权利人的合法权益，促进房地产业平稳健康发展，根据《中华人民共和国城市房地产管理法》《城市房地产开发经营管理条例》等法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_40da93d32d88_1 : Rule :=
  ⟨"规范房地产开发经营行为，保障房地产权利人的合法权益，促进房地产业平稳健康发展", ["中华人民共和国城市房地产管理法", "城市房地产开发经营管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_40da93d32d88_1 (e : Point → Fact) :
    review check_40da93d32d88_1 e = .consistent ↔
    e (.aim check_40da93d32d88_1.purpose) = .yes ∧ e (.localFacts check_40da93d32d88_1.locality) = .yes ∧
    (∀ s ∈ check_40da93d32d88_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_40da93d32d88_1.general, e (.general s) = .yes) :=
  consistent_iff check_40da93d32d88_1 e
example : tests check_40da93d32d88_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7584c1216666_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7584c1216666_1 (e : Point → Fact) :
    review check_7584c1216666_1 e = .consistent ↔
    e (.aim check_7584c1216666_1.purpose) = .yes ∧ e (.localFacts check_7584c1216666_1.locality) = .yes ∧
    (∀ s ∈ check_7584c1216666_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7584c1216666_1.general, e (.general s) = .yes) :=
  consistent_iff check_7584c1216666_1 e
example : tests check_7584c1216666_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
