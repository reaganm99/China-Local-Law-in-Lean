import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第一条（节选）　为了促进本市全域旅游科学、健康、协调、有序发展，根据《中华人民共和国旅游法》《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国旅游法〉办法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3511dabcf897_1 : Rule :=
  ⟨"促进本市全域旅游科学、健康、协调、有序发展", ["中华人民共和国旅游法", "中华人民共和国城乡规划法", "湖南省实施〈中华人民共和国旅游法〉办法"], some "等法律法规", "结合本市实际"⟩
theorem rule_3511dabcf897_1 (e : Point → Fact) :
    review check_3511dabcf897_1 e = .consistent ↔
    e (.aim check_3511dabcf897_1.purpose) = .yes ∧ e (.localFacts check_3511dabcf897_1.locality) = .yes ∧
    (∀ s ∈ check_3511dabcf897_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3511dabcf897_1.general, e (.general s) = .yes) :=
  consistent_iff check_3511dabcf897_1 e
example : tests check_3511dabcf897_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第一条（节选）　为引导和规范旅游市场健康、有序发展，根据《中华人民共和国旅游法》《中华人民共和国消费者权益保护法》等有关法律法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_a99f6600d799_1 : Rule :=
  ⟨"引导和规范旅游市场健康、有序发展", ["中华人民共和国旅游法", "中华人民共和国消费者权益保护法"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_a99f6600d799_1 (e : Point → Fact) :
    review check_a99f6600d799_1 e = .consistent ↔
    e (.aim check_a99f6600d799_1.purpose) = .yes ∧ e (.localFacts check_a99f6600d799_1.locality) = .yes ∧
    (∀ s ∈ check_a99f6600d799_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a99f6600d799_1.general, e (.general s) = .yes) :=
  consistent_iff check_a99f6600d799_1 e
example : tests check_a99f6600d799_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
