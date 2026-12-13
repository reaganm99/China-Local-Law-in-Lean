import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提升公民文明素质和社会文明程度，根据有关法律法规，结合德阳市实际，制定本条例。
制定目的与概括依据核对
-/
def check_75944c281c74_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提升公民文明素质和社会文明程度", [], some "有关法律法规", "结合德阳市实际"⟩
theorem rule_75944c281c74_1 (e : Point → Fact) :
    review check_75944c281c74_1 e = .consistent ↔
    e (.aim check_75944c281c74_1.purpose) = .yes ∧ e (.localFacts check_75944c281c74_1.locality) = .yes ∧
    (∀ s ∈ check_75944c281c74_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_75944c281c74_1.general, e (.general s) = .yes) :=
  consistent_iff check_75944c281c74_1 e
example : tests check_75944c281c74_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第一条（节选）　为了规范海绵城市建设管理，涵养城市水资源，增强城市防洪排涝减灾能力，保护和改善城市生态环境，根据有关法律法规，结合德阳市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6807aac419f3_1 : Rule :=
  ⟨"规范海绵城市建设管理，涵养城市水资源，增强城市防洪排涝减灾能力，保护和改善城市生态环境", [], some "有关法律法规", "结合德阳市实际"⟩
theorem rule_6807aac419f3_1 (e : Point → Fact) :
    review check_6807aac419f3_1 e = .consistent ↔
    e (.aim check_6807aac419f3_1.purpose) = .yes ∧ e (.localFacts check_6807aac419f3_1.locality) = .yes ∧
    (∀ s ∈ check_6807aac419f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6807aac419f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_6807aac419f3_1 e
example : tests check_6807aac419f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
