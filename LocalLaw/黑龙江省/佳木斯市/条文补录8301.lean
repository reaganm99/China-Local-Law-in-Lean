import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第一条（节选）　为了树立文明祭祀新风，鼓励和倡导文明、绿色祭祀，促进社会主义精神文明和生态文明建设，根据《中华人民共和国生态环境法典》、《殡葬管理条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7f0e6b209e7f_1 : Rule :=
  ⟨"树立文明祭祀新风，鼓励和倡导文明、绿色祭祀，促进社会主义精神文明和生态文明建设", ["中华人民共和国生态环境法典", "殡葬管理条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_7f0e6b209e7f_1 (e : Point → Fact) :
    review check_7f0e6b209e7f_1 e = .consistent ↔
    e (.aim check_7f0e6b209e7f_1.purpose) = .yes ∧ e (.localFacts check_7f0e6b209e7f_1.locality) = .yes ∧
    (∀ s ∈ check_7f0e6b209e7f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7f0e6b209e7f_1.general, e (.general s) = .yes) :=
  consistent_iff check_7f0e6b209e7f_1 e
example : tests check_7f0e6b209e7f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第一条（节选）　为了坚持社会主义核心价值体系，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_13543cb89a2a_1 : Rule :=
  ⟨"坚持社会主义核心价值体系，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_13543cb89a2a_1 (e : Point → Fact) :
    review check_13543cb89a2a_1 e = .consistent ↔
    e (.aim check_13543cb89a2a_1.purpose) = .yes ∧ e (.localFacts check_13543cb89a2a_1.locality) = .yes ∧
    (∀ s ∈ check_13543cb89a2a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13543cb89a2a_1.general, e (.general s) = .yes) :=
  consistent_iff check_13543cb89a2a_1 e
example : tests check_13543cb89a2a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
