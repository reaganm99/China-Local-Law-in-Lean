import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第一条（节选）　为了促进公民文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bae0ef3174bd_1 : Rule :=
  ⟨"促进公民文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_bae0ef3174bd_1 (e : Point → Fact) :
    review check_bae0ef3174bd_1 e = .consistent ↔
    e (.aim check_bae0ef3174bd_1.purpose) = .yes ∧ e (.localFacts check_bae0ef3174bd_1.locality) = .yes ∧
    (∀ s ∈ check_bae0ef3174bd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bae0ef3174bd_1.general, e (.general s) = .yes) :=
  consistent_iff check_bae0ef3174bd_1 e
example : tests check_bae0ef3174bd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第一条（节选）　为了加强机动车停车管理和服务工作，促进停车设施规划、建设，挖掘停车资源，优化停车秩序，提升城市管理水平，推进精致城市建设，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_59751a7ced43_1 : Rule :=
  ⟨"加强机动车停车管理和服务工作，促进停车设施规划、建设，挖掘停车资源，优化停车秩序，提升城市管理水平，推进精致城市建设", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_59751a7ced43_1 (e : Point → Fact) :
    review check_59751a7ced43_1 e = .consistent ↔
    e (.aim check_59751a7ced43_1.purpose) = .yes ∧ e (.localFacts check_59751a7ced43_1.locality) = .yes ∧
    (∀ s ∈ check_59751a7ced43_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_59751a7ced43_1.general, e (.general s) = .yes) :=
  consistent_iff check_59751a7ced43_1 e
example : tests check_59751a7ced43_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
