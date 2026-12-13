import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0e8aec98c0c4_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0e8aec98c0c4_1 (e : Point → Fact) :
    review check_0e8aec98c0c4_1 e = .consistent ↔
    e (.aim check_0e8aec98c0c4_1.purpose) = .yes ∧ e (.localFacts check_0e8aec98c0c4_1.locality) = .yes ∧
    (∀ s ∈ check_0e8aec98c0c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0e8aec98c0c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_0e8aec98c0c4_1 e
example : tests check_0e8aec98c0c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第一条（节选）　为了加强茶马古道文化遗产的保护和利用，传承中华民族优秀历史文化，铸牢中华民族共同体意识，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a6f9c0e63912_1 : Rule :=
  ⟨"加强茶马古道文化遗产的保护和利用，传承中华民族优秀历史文化，铸牢中华民族共同体意识", ["中华人民共和国文物保护法", "中华人民共和国非物质文化遗产法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_a6f9c0e63912_1 (e : Point → Fact) :
    review check_a6f9c0e63912_1 e = .consistent ↔
    e (.aim check_a6f9c0e63912_1.purpose) = .yes ∧ e (.localFacts check_a6f9c0e63912_1.locality) = .yes ∧
    (∀ s ∈ check_a6f9c0e63912_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a6f9c0e63912_1.general, e (.general s) = .yes) :=
  consistent_iff check_a6f9c0e63912_1 e
example : tests check_a6f9c0e63912_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
