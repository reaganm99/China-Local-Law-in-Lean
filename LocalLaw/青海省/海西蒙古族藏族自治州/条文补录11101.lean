import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第七条（节选）　自治州人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释自治条例、单行条例、地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_8d757626c2e2_7 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释自治条例、单行条例、地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_8d757626c2e2_7 (e : Evidence) :
    review check_8d757626c2e2_7 e = .recorded ↔ e.scope check_8d757626c2e2_7.passage = .yes ∧ e.sameCase = .yes ∧
      check_8d757626c2e2_7.items ≠ [] ∧ (∀ x ∈ check_8d757626c2e2_7.items, e.item x = .yes) ∧
      relationFact check_8d757626c2e2_7 e = .yes :=
  recorded_iff check_8d757626c2e2_7 e
example : tests check_8d757626c2e2_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
