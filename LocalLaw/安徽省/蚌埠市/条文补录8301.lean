import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，维护市容环境和社会公共秩序，保障公民的身体健康和生命安全，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_43cdc5e12ee2_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，维护市容环境和社会公共秩序，保障公民的身体健康和生命安全", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_43cdc5e12ee2_1 (e : Point → Fact) :
    review check_43cdc5e12ee2_1 e = .consistent ↔
    e (.aim check_43cdc5e12ee2_1.purpose) = .yes ∧ e (.localFacts check_43cdc5e12ee2_1.locality) = .yes ∧
    (∀ s ∈ check_43cdc5e12ee2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_43cdc5e12ee2_1.general, e (.general s) = .yes) :=
  consistent_iff check_43cdc5e12ee2_1 e
example : tests check_43cdc5e12ee2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第一条（节选）　为了促进文明行为，培育和践行社会主义核心价值观，提高公民文明素养和社会文明程度，建设崇德向善、文化厚重、和谐宜居、人民满意的文明城市，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_21fdee3ac3dc_1 : Rule :=
  ⟨"促进文明行为，培育和践行社会主义核心价值观，提高公民文明素养和社会文明程度，建设崇德向善、文化厚重、和谐宜居、人民满意的文明城市", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_21fdee3ac3dc_1 (e : Point → Fact) :
    review check_21fdee3ac3dc_1 e = .consistent ↔
    e (.aim check_21fdee3ac3dc_1.purpose) = .yes ∧ e (.localFacts check_21fdee3ac3dc_1.locality) = .yes ∧
    (∀ s ∈ check_21fdee3ac3dc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_21fdee3ac3dc_1.general, e (.general s) = .yes) :=
  consistent_iff check_21fdee3ac3dc_1 e
example : tests check_21fdee3ac3dc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
