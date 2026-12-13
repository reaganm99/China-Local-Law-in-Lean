import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度，根据《河北省文明行为促进条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a072fd6734b9_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度", ["河北省文明行为促进条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_a072fd6734b9_1 (e : Point → Fact) :
    review check_a072fd6734b9_1 e = .consistent ↔
    e (.aim check_a072fd6734b9_1.purpose) = .yes ∧ e (.localFacts check_a072fd6734b9_1.locality) = .yes ∧
    (∀ s ∈ check_a072fd6734b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a072fd6734b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_a072fd6734b9_1 e
example : tests check_a072fd6734b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第一条（节选）　为了保护和改善生态环境，推进生态文明建设，促进经济社会高质量发展，打造人与自然和谐共生的美丽衡水，根据《中华人民共和国环境保护法》、《河北省生态环境保护条例》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_30e576357e9a_1 : Rule :=
  ⟨"保护和改善生态环境，推进生态文明建设，促进经济社会高质量发展，打造人与自然和谐共生的美丽衡水", ["中华人民共和国环境保护法", "河北省生态环境保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_30e576357e9a_1 (e : Point → Fact) :
    review check_30e576357e9a_1 e = .consistent ↔
    e (.aim check_30e576357e9a_1.purpose) = .yes ∧ e (.localFacts check_30e576357e9a_1.locality) = .yes ∧
    (∀ s ∈ check_30e576357e9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30e576357e9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_30e576357e9a_1 e
example : tests check_30e576357e9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
