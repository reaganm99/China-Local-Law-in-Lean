import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3a95945bff37_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3a95945bff37_1 (e : Point → Fact) :
    review check_3a95945bff37_1 e = .consistent ↔
    e (.aim check_3a95945bff37_1.purpose) = .yes ∧ e (.localFacts check_3a95945bff37_1.locality) = .yes ∧
    (∀ s ∈ check_3a95945bff37_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a95945bff37_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a95945bff37_1 e
example : tests check_3a95945bff37_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第一条（节选）　为了加强红色遗址遗迹保护，弘扬红色文化，传承红色基因，践行社会主义核心价值观，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_810167d00c5b_1 : Rule :=
  ⟨"加强红色遗址遗迹保护，弘扬红色文化，传承红色基因，践行社会主义核心价值观", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_810167d00c5b_1 (e : Point → Fact) :
    review check_810167d00c5b_1 e = .consistent ↔
    e (.aim check_810167d00c5b_1.purpose) = .yes ∧ e (.localFacts check_810167d00c5b_1.locality) = .yes ∧
    (∀ s ∈ check_810167d00c5b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_810167d00c5b_1.general, e (.general s) = .yes) :=
  consistent_iff check_810167d00c5b_1 e
example : tests check_810167d00c5b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
