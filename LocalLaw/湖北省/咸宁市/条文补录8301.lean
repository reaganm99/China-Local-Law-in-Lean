import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第一条（节选）　为了加强城区山体保护，优化人居环境，彰显香城泉都特色，推进生态文明建设，根据《中华人民共和国森林法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《中华人民共和国环境保护法》《湖北省林地管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a8a6ce332521_1 : Rule :=
  ⟨"加强城区山体保护，优化人居环境，彰显香城泉都特色，推进生态文明建设", ["中华人民共和国森林法", "中华人民共和国城乡规划法", "中华人民共和国土地管理法", "中华人民共和国环境保护法", "湖北省林地管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_a8a6ce332521_1 (e : Point → Fact) :
    review check_a8a6ce332521_1 e = .consistent ↔
    e (.aim check_a8a6ce332521_1.purpose) = .yes ∧ e (.localFacts check_a8a6ce332521_1.locality) = .yes ∧
    (∀ s ∈ check_a8a6ce332521_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a8a6ce332521_1.general, e (.general s) = .yes) :=
  consistent_iff check_a8a6ce332521_1 e
example : tests check_a8a6ce332521_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第一条（节选）　为了加强城市管理，规范综合执法行为，提高城市管理和公共服务水平，建设文明、和谐、美丽、宜居城市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_750efd66a66d_1 : Rule :=
  ⟨"加强城市管理，规范综合执法行为，提高城市管理和公共服务水平，建设文明、和谐、美丽、宜居城市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_750efd66a66d_1 (e : Point → Fact) :
    review check_750efd66a66d_1 e = .consistent ↔
    e (.aim check_750efd66a66d_1.purpose) = .yes ∧ e (.localFacts check_750efd66a66d_1.locality) = .yes ∧
    (∀ s ∈ check_750efd66a66d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_750efd66a66d_1.general, e (.general s) = .yes) :=
  consistent_iff check_750efd66a66d_1 e
example : tests check_750efd66a66d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和倡导文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fadb820f5d6d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和倡导文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_fadb820f5d6d_1 (e : Point → Fact) :
    review check_fadb820f5d6d_1 e = .consistent ↔
    e (.aim check_fadb820f5d6d_1.purpose) = .yes ∧ e (.localFacts check_fadb820f5d6d_1.locality) = .yes ∧
    (∀ s ∈ check_fadb820f5d6d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fadb820f5d6d_1.general, e (.general s) = .yes) :=
  consistent_iff check_fadb820f5d6d_1 e
example : tests check_fadb820f5d6d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
