import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第一条（节选）　为了加强红色文化遗址保护和管理，传承红色基因，赓续红色血脉，弘扬红色文化，开展爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_53e49207fe77_1 : Rule :=
  ⟨"加强红色文化遗址保护和管理，传承红色基因，赓续红色血脉，弘扬红色文化，开展爱国主义和革命传统教育，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_53e49207fe77_1 (e : Point → Fact) :
    review check_53e49207fe77_1 e = .consistent ↔
    e (.aim check_53e49207fe77_1.purpose) = .yes ∧ e (.localFacts check_53e49207fe77_1.locality) = .yes ∧
    (∀ s ∈ check_53e49207fe77_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_53e49207fe77_1.general, e (.general s) = .yes) :=
  consistent_iff check_53e49207fe77_1 e
example : tests check_53e49207fe77_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
