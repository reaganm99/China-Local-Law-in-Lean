import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_16ad97ea7912_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_16ad97ea7912_1 (e : Point → Fact) :
    review check_16ad97ea7912_1 e = .consistent ↔
    e (.aim check_16ad97ea7912_1.purpose) = .yes ∧ e (.localFacts check_16ad97ea7912_1.locality) = .yes ∧
    (∀ s ∈ check_16ad97ea7912_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_16ad97ea7912_1.general, e (.general s) = .yes) :=
  consistent_iff check_16ad97ea7912_1 e
example : tests check_16ad97ea7912_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第一条（节选）　为了制止餐饮浪费行为，弘扬和践行社会主义核心价值观，传承中华民族崇尚节俭传统美德，营造厉行节约、反对浪费的社会风尚，根据《中华人民共和国反食品浪费法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_67362e82c276_1 : Rule :=
  ⟨"制止餐饮浪费行为，弘扬和践行社会主义核心价值观，传承中华民族崇尚节俭传统美德，营造厉行节约、反对浪费的社会风尚", ["中华人民共和国反食品浪费法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_67362e82c276_1 (e : Point → Fact) :
    review check_67362e82c276_1 e = .consistent ↔
    e (.aim check_67362e82c276_1.purpose) = .yes ∧ e (.localFacts check_67362e82c276_1.locality) = .yes ∧
    (∀ s ∈ check_67362e82c276_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67362e82c276_1.general, e (.general s) = .yes) :=
  consistent_iff check_67362e82c276_1 e
example : tests check_67362e82c276_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第一条（节选）　为了加强对黑山岩画的保护、管理和合理利用，根据《中华人民共和国文物保护法》《甘肃省文物保护条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_15c215a38152_1 : Rule :=
  ⟨"加强对黑山岩画的保护、管理和合理利用", ["中华人民共和国文物保护法", "甘肃省文物保护条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_15c215a38152_1 (e : Point → Fact) :
    review check_15c215a38152_1 e = .consistent ↔
    e (.aim check_15c215a38152_1.purpose) = .yes ∧ e (.localFacts check_15c215a38152_1.locality) = .yes ∧
    (∀ s ∈ check_15c215a38152_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_15c215a38152_1.general, e (.general s) = .yes) :=
  consistent_iff check_15c215a38152_1 e
example : tests check_15c215a38152_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
