import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第一条（节选）　为了加强红色文化遗存的保护与管理，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》以及《福建省红色文化遗存保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1ba834c66766_1 : Rule :=
  ⟨"加强红色文化遗存的保护与管理，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法", "福建省红色文化遗存保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_1ba834c66766_1 (e : Point → Fact) :
    review check_1ba834c66766_1 e = .consistent ↔
    e (.aim check_1ba834c66766_1.purpose) = .yes ∧ e (.localFacts check_1ba834c66766_1.locality) = .yes ∧
    (∀ s ∈ check_1ba834c66766_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ba834c66766_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ba834c66766_1 e
example : tests check_1ba834c66766_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
