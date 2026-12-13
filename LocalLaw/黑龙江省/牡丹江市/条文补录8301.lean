import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，美化生活环境，建设北方寒地特色山水园林城市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cbc12a4c2d66_1 : Rule :=
  ⟨"促进城市绿化事业的发展，保护和改善城市生态环境，美化生活环境，建设北方寒地特色山水园林城市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_cbc12a4c2d66_1 (e : Point → Fact) :
    review check_cbc12a4c2d66_1 e = .consistent ↔
    e (.aim check_cbc12a4c2d66_1.purpose) = .yes ∧ e (.localFacts check_cbc12a4c2d66_1.locality) = .yes ∧
    (∀ s ∈ check_cbc12a4c2d66_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cbc12a4c2d66_1.general, e (.general s) = .yes) :=
  consistent_iff check_cbc12a4c2d66_1 e
example : tests check_cbc12a4c2d66_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第一条（节选）　为了引导和促进文明行为，提升公民文明素质，促进社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_dddb7f1c173c_1 : Rule :=
  ⟨"引导和促进文明行为，提升公民文明素质，促进社会文明进步", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_dddb7f1c173c_1 (e : Point → Fact) :
    review check_dddb7f1c173c_1 e = .consistent ↔
    e (.aim check_dddb7f1c173c_1.purpose) = .yes ∧ e (.localFacts check_dddb7f1c173c_1.locality) = .yes ∧
    (∀ s ∈ check_dddb7f1c173c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dddb7f1c173c_1.general, e (.general s) = .yes) :=
  consistent_iff check_dddb7f1c173c_1 e
example : tests check_dddb7f1c173c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第一条（节选）　为了加强红色文化遗存的保护、管理和利用，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a2f0d393d55a_1 : Rule :=
  ⟨"加强红色文化遗存的保护、管理和利用，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_a2f0d393d55a_1 (e : Point → Fact) :
    review check_a2f0d393d55a_1 e = .consistent ↔
    e (.aim check_a2f0d393d55a_1.purpose) = .yes ∧ e (.localFacts check_a2f0d393d55a_1.locality) = .yes ∧
    (∀ s ∈ check_a2f0d393d55a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a2f0d393d55a_1.general, e (.general s) = .yes) :=
  consistent_iff check_a2f0d393d55a_1 e
example : tests check_a2f0d393d55a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
