import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第一条（节选）　为了建设宜居宜业和美乡村，保持乡村环境干净、整洁、有序，推进生态文明建设，根据《中华人民共和国生态环境法典》、《四川省城乡环境综合治理条例》等法律法规，结合巴中市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d3b3ec594ca7_1 : Rule :=
  ⟨"建设宜居宜业和美乡村，保持乡村环境干净、整洁、有序，推进生态文明建设", ["中华人民共和国生态环境法典", "四川省城乡环境综合治理条例"], some "等法律法规", "结合巴中市实际"⟩
theorem rule_d3b3ec594ca7_1 (e : Point → Fact) :
    review check_d3b3ec594ca7_1 e = .consistent ↔
    e (.aim check_d3b3ec594ca7_1.purpose) = .yes ∧ e (.localFacts check_d3b3ec594ca7_1.locality) = .yes ∧
    (∀ s ∈ check_d3b3ec594ca7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d3b3ec594ca7_1.general, e (.general s) = .yes) :=
  consistent_iff check_d3b3ec594ca7_1 e
example : tests check_d3b3ec594ca7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第一条（节选）　为了引导和促进文明行为，培育社会主义核心价值观，提升公民文明素养和社会文明程度，根据有关法律、法规，结合巴中市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fcefaa2f431f_1 : Rule :=
  ⟨"引导和促进文明行为，培育社会主义核心价值观，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合巴中市实际"⟩
theorem rule_fcefaa2f431f_1 (e : Point → Fact) :
    review check_fcefaa2f431f_1 e = .consistent ↔
    e (.aim check_fcefaa2f431f_1.purpose) = .yes ∧ e (.localFacts check_fcefaa2f431f_1.locality) = .yes ∧
    (∀ s ∈ check_fcefaa2f431f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fcefaa2f431f_1.general, e (.general s) = .yes) :=
  consistent_iff check_fcefaa2f431f_1 e
example : tests check_fcefaa2f431f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
