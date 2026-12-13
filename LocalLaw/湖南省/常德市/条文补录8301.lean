import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第一条（节选）　为了规范制定地方性法规活动，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规的有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5754e60f6ea6_1 : Rule :=
  ⟨"规范制定地方性法规活动", ["中华人民共和国立法法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等法律法规的有关规定", "结合本市实际"⟩
theorem rule_5754e60f6ea6_1 (e : Point → Fact) :
    review check_5754e60f6ea6_1 e = .consistent ↔
    e (.aim check_5754e60f6ea6_1.purpose) = .yes ∧ e (.localFacts check_5754e60f6ea6_1.locality) = .yes ∧
    (∀ s ∈ check_5754e60f6ea6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5754e60f6ea6_1.general, e (.general s) = .yes) :=
  consistent_iff check_5754e60f6ea6_1 e
example : tests check_5754e60f6ea6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第一条（节选）　为了保护城市河湖生态环境，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9be2a5f6bec0_1 : Rule :=
  ⟨"保护城市河湖生态环境", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_9be2a5f6bec0_1 (e : Point → Fact) :
    review check_9be2a5f6bec0_1 e = .consistent ↔
    e (.aim check_9be2a5f6bec0_1.purpose) = .yes ∧ e (.localFacts check_9be2a5f6bec0_1.locality) = .yes ∧
    (∀ s ∈ check_9be2a5f6bec0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9be2a5f6bec0_1.general, e (.general s) = .yes) :=
  consistent_iff check_9be2a5f6bec0_1 e
example : tests check_9be2a5f6bec0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范公民日常行为，提升公民文明素养，提高社会文明程度，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4abf8979d4ce_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范公民日常行为，提升公民文明素养，提高社会文明程度", [], some "有关法律法规规定", "结合本市实际"⟩
theorem rule_4abf8979d4ce_1 (e : Point → Fact) :
    review check_4abf8979d4ce_1 e = .consistent ↔
    e (.aim check_4abf8979d4ce_1.purpose) = .yes ∧ e (.localFacts check_4abf8979d4ce_1.locality) = .yes ∧
    (∀ s ∈ check_4abf8979d4ce_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4abf8979d4ce_1.general, e (.general s) = .yes) :=
  consistent_iff check_4abf8979d4ce_1 e
example : tests check_4abf8979d4ce_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
