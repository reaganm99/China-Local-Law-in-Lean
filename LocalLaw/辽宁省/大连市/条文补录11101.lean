import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_36c6976a8d08_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_36c6976a8d08_10 (e : Evidence) :
    review check_36c6976a8d08_10 e = .recorded ↔ e.scope check_36c6976a8d08_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_36c6976a8d08_10.items ≠ [] ∧ (∀ x ∈ check_36c6976a8d08_10.items, e.item x = .yes) ∧
      relationFact check_36c6976a8d08_10 e = .yes :=
  recorded_iff check_36c6976a8d08_10 e
example : tests check_36c6976a8d08_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三条（节选）　殡葬活动与管理，坚持实行火葬、节约用地、保护环境、文明节俭的原则。
并列工作原则逐项记录
-/
def check_e2dbbb55ca39_3 : Rule :=
  ⟨"殡葬活动与管理，坚持实行火葬、节约用地、保护环境、文明节俭的原则。", ["火葬", "节约用地", "保护环境", "文明节俭"], .plain⟩
theorem rule_e2dbbb55ca39_3 (e : Evidence) :
    review check_e2dbbb55ca39_3 e = .recorded ↔ e.scope check_e2dbbb55ca39_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e2dbbb55ca39_3.items ≠ [] ∧ (∀ x ∈ check_e2dbbb55ca39_3.items, e.item x = .yes) ∧
      relationFact check_e2dbbb55ca39_3 e = .yes :=
  recorded_iff check_e2dbbb55ca39_3 e
example : tests check_e2dbbb55ca39_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
