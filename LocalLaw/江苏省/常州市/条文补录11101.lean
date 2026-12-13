import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释等多种形式，增强立法的系统性、整体性、协同性、时效性，发挥地方立法实施性、补充性、探索性作用。
并列措施记录核对
-/
def check_35f278c2ae71_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释等多种形式，增强立法的系统性、整体性、协同性、时效性，发挥地方立法实施性、补充性、探索性作用。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_35f278c2ae71_5 (e : Evidence) :
    review check_35f278c2ae71_5 e = .recorded ↔ e.scope check_35f278c2ae71_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_35f278c2ae71_5.items ≠ [] ∧ (∀ x ∈ check_35f278c2ae71_5.items, e.item x = .yes) ∧
      relationFact check_35f278c2ae71_5 e = .yes :=
  recorded_iff check_35f278c2ae71_5 e
example : tests check_35f278c2ae71_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
