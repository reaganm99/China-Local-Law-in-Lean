import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第一条（节选）　为了加强中心城区山体保护，彰显城市自然景观和人文风貌，促进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国森林法》、《中华人民共和国土地管理法》、《城市绿化条例》等法律、法规，结合资阳市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a770aac2e55d_1 : Rule :=
  ⟨"加强中心城区山体保护，彰显城市自然景观和人文风貌，促进生态文明建设", ["中华人民共和国生态环境法典", "中华人民共和国城乡规划法", "中华人民共和国森林法", "中华人民共和国土地管理法", "城市绿化条例"], some "等法律、法规", "结合资阳市实际"⟩
theorem rule_a770aac2e55d_1 (e : Point → Fact) :
    review check_a770aac2e55d_1 e = .consistent ↔
    e (.aim check_a770aac2e55d_1.purpose) = .yes ∧ e (.localFacts check_a770aac2e55d_1.locality) = .yes ∧
    (∀ s ∈ check_a770aac2e55d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a770aac2e55d_1.general, e (.general s) = .yes) :=
  consistent_iff check_a770aac2e55d_1 e
example : tests check_a770aac2e55d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，根据有关法律法规的规定，结合资阳市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8467c397cbfe_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度", [], some "有关法律法规的规定", "结合资阳市实际"⟩
theorem rule_8467c397cbfe_1 (e : Point → Fact) :
    review check_8467c397cbfe_1 e = .consistent ↔
    e (.aim check_8467c397cbfe_1.purpose) = .yes ∧ e (.localFacts check_8467c397cbfe_1.locality) = .yes ∧
    (∀ s ∈ check_8467c397cbfe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8467c397cbfe_1.general, e (.general s) = .yes) :=
  consistent_iff check_8467c397cbfe_1 e
example : tests check_8467c397cbfe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
