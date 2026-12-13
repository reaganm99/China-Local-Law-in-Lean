import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十一条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_a9ef6a47ad76_11 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_a9ef6a47ad76_11 (e : Evidence) :
    review check_a9ef6a47ad76_11 e = .recorded ↔ e.scope check_a9ef6a47ad76_11.passage = .yes ∧ e.sameCase = .yes ∧
      check_a9ef6a47ad76_11.items ≠ [] ∧ (∀ x ∈ check_a9ef6a47ad76_11.items, e.item x = .yes) ∧
      relationFact check_a9ef6a47ad76_11 e = .yes :=
  recorded_iff check_a9ef6a47ad76_11 e
example : tests check_a9ef6a47ad76_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_232e4e643036_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_232e4e643036_2 (e : Evidence) :
    review check_232e4e643036_2 e = .recorded ↔ e.scope check_232e4e643036_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_232e4e643036_2.items ≠ [] ∧ (∀ x ∈ check_232e4e643036_2.items, e.item x = .yes) ∧
      relationFact check_232e4e643036_2 e = .yes :=
  recorded_iff check_232e4e643036_2 e
example : tests check_232e4e643036_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
