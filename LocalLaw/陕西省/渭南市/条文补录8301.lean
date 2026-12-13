import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第一条（节选）　为了规范潼关肉夹馍生产经营活动，提升潼关肉夹馍品质，打造潼关肉夹馍特色品牌，促进潼关肉夹馍产业可持续、高质量发展，根据《中华人民共和国食品安全法》、《中华人民共和国商标法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8836b28851b8_1 : Rule :=
  ⟨"规范潼关肉夹馍生产经营活动，提升潼关肉夹馍品质，打造潼关肉夹馍特色品牌，促进潼关肉夹馍产业可持续、高质量发展", ["中华人民共和国食品安全法", "中华人民共和国商标法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_8836b28851b8_1 (e : Point → Fact) :
    review check_8836b28851b8_1 e = .consistent ↔
    e (.aim check_8836b28851b8_1.purpose) = .yes ∧ e (.localFacts check_8836b28851b8_1.locality) = .yes ∧
    (∀ s ∈ check_8836b28851b8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8836b28851b8_1.general, e (.general s) = .yes) :=
  consistent_iff check_8836b28851b8_1 e
example : tests check_8836b28851b8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
