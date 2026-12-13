import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第一条（节选）　为了规范养犬行为，维护社会公共秩序，改善市容环境卫生，保障公众健康和人身安全，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2f4a81e183ee_1 : Rule :=
  ⟨"规范养犬行为，维护社会公共秩序，改善市容环境卫生，保障公众健康和人身安全", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2f4a81e183ee_1 (e : Point → Fact) :
    review check_2f4a81e183ee_1 e = .consistent ↔
    e (.aim check_2f4a81e183ee_1.purpose) = .yes ∧ e (.localFacts check_2f4a81e183ee_1.locality) = .yes ∧
    (∀ s ∈ check_2f4a81e183ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2f4a81e183ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_2f4a81e183ee_1 e
example : tests check_2f4a81e183ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬和传承中华民族传统美德，促进文明行为，提升公民文明素质，增强社会文明程度，推进社会和谐发展，建设幸福美好金昌，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_50a9c0b106b1_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬和传承中华民族传统美德，促进文明行为，提升公民文明素质，增强社会文明程度，推进社会和谐发展，建设幸福美好金昌", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_50a9c0b106b1_1 (e : Point → Fact) :
    review check_50a9c0b106b1_1 e = .consistent ↔
    e (.aim check_50a9c0b106b1_1.purpose) = .yes ∧ e (.localFacts check_50a9c0b106b1_1.locality) = .yes ∧
    (∀ s ∈ check_50a9c0b106b1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_50a9c0b106b1_1.general, e (.general s) = .yes) :=
  consistent_iff check_50a9c0b106b1_1 e
example : tests check_50a9c0b106b1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
