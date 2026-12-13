import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第一条（节选）　为了防治散煤污染，积极有序推动散煤替代，保护和改善大气环境，推动绿色低碳发展，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e4025a4eb01d_1 : Rule :=
  ⟨"防治散煤污染，积极有序推动散煤替代，保护和改善大气环境，推动绿色低碳发展", ["中华人民共和国生态环境法典", "河南省大气污染防治条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_e4025a4eb01d_1 (e : Point → Fact) :
    review check_e4025a4eb01d_1 e = .consistent ↔
    e (.aim check_e4025a4eb01d_1.purpose) = .yes ∧ e (.localFacts check_e4025a4eb01d_1.locality) = .yes ∧
    (∀ s ∈ check_e4025a4eb01d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4025a4eb01d_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4025a4eb01d_1 e
example : tests check_e4025a4eb01d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1c24497c05ff_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1c24497c05ff_1 (e : Point → Fact) :
    review check_1c24497c05ff_1 e = .consistent ↔
    e (.aim check_1c24497c05ff_1.purpose) = .yes ∧ e (.localFacts check_1c24497c05ff_1.locality) = .yes ∧
    (∀ s ∈ check_1c24497c05ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c24497c05ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c24497c05ff_1 e
example : tests check_1c24497c05ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
