import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十条（节选）　本市坚持精准治污、科学治污、依法治污，持续推进环境污染治理，不断改善生态环境质量，守住生态安全底线，提升环境质量指数。
并列措施记录核对
-/
def check_f0b4232fc984_30 : Rule :=
  ⟨"本市坚持精准治污、科学治污、依法治污，持续推进环境污染治理，不断改善生态环境质量，守住生态安全底线，提升环境质量指数。", ["精准治污", "科学治污", "依法治污"], .series⟩
theorem rule_f0b4232fc984_30 (e : Evidence) :
    review check_f0b4232fc984_30 e = .recorded ↔ e.scope check_f0b4232fc984_30.passage = .yes ∧ e.sameCase = .yes ∧
      check_f0b4232fc984_30.items ≠ [] ∧ (∀ x ∈ check_f0b4232fc984_30.items, e.item x = .yes) ∧
      relationFact check_f0b4232fc984_30 e = .yes :=
  recorded_iff check_f0b4232fc984_30 e
example : tests check_f0b4232fc984_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
