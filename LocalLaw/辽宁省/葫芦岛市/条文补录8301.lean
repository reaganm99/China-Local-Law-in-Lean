import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第一条（节选）　为了提高公民道德水准和文明素养，引导和促进文明行为，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_23b6aaa64ac6_1 : Rule :=
  ⟨"提高公民道德水准和文明素养，引导和促进文明行为，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_23b6aaa64ac6_1 (e : Point → Fact) :
    review check_23b6aaa64ac6_1 e = .consistent ↔
    e (.aim check_23b6aaa64ac6_1.purpose) = .yes ∧ e (.localFacts check_23b6aaa64ac6_1.locality) = .yes ∧
    (∀ s ∈ check_23b6aaa64ac6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_23b6aaa64ac6_1.general, e (.general s) = .yes) :=
  consistent_iff check_23b6aaa64ac6_1 e
example : tests check_23b6aaa64ac6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第一条（节选）　为了加强机动车停车管理，优化停车设施配置，规范停车行为，改善交通环境，促进城市协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5ddcb8b48d9d_1 : Rule :=
  ⟨"加强机动车停车管理，优化停车设施配置，规范停车行为，改善交通环境，促进城市协调发展", ["中华人民共和国城乡规划法", "中华人民共和国道路交通安全法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_5ddcb8b48d9d_1 (e : Point → Fact) :
    review check_5ddcb8b48d9d_1 e = .consistent ↔
    e (.aim check_5ddcb8b48d9d_1.purpose) = .yes ∧ e (.localFacts check_5ddcb8b48d9d_1.locality) = .yes ∧
    (∀ s ∈ check_5ddcb8b48d9d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5ddcb8b48d9d_1.general, e (.general s) = .yes) :=
  consistent_iff check_5ddcb8b48d9d_1 e
example : tests check_5ddcb8b48d9d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
