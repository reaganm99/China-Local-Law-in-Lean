import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_30107d6f4044_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_30107d6f4044_1 (e : Point → Fact) :
    review check_30107d6f4044_1 e = .consistent ↔
    e (.aim check_30107d6f4044_1.purpose) = .yes ∧ e (.localFacts check_30107d6f4044_1.locality) = .yes ∧
    (∀ s ∈ check_30107d6f4044_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30107d6f4044_1.general, e (.general s) = .yes) :=
  consistent_iff check_30107d6f4044_1 e
example : tests check_30107d6f4044_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，倡导和促进文明行为，提高公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b9227ab85a19_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导和促进文明行为，提高公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b9227ab85a19_1 (e : Point → Fact) :
    review check_b9227ab85a19_1 e = .consistent ↔
    e (.aim check_b9227ab85a19_1.purpose) = .yes ∧ e (.localFacts check_b9227ab85a19_1.locality) = .yes ∧
    (∀ s ∈ check_b9227ab85a19_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b9227ab85a19_1.general, e (.general s) = .yes) :=
  consistent_iff check_b9227ab85a19_1 e
example : tests check_b9227ab85a19_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
