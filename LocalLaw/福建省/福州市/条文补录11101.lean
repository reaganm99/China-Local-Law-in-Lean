import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三条（节选）　物业管理实行党建引领、政府监管、业主自治、专业服务相结合的原则，建立属地管理、分级负责的工作机制，并纳入基层治理体系。
原则的逐项及关联记录
-/
def check_e2cc5eec283e_3 : Rule :=
  ⟨"物业管理实行党建引领、政府监管、业主自治、专业服务相结合的原则，建立属地管理、分级负责的工作机制，并纳入基层治理体系。", ["党建引领", "政府监管", "业主自治", "专业服务相结合"], .link⟩
theorem rule_e2cc5eec283e_3 (e : Evidence) :
    review check_e2cc5eec283e_3 e = .recorded ↔ e.scope check_e2cc5eec283e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e2cc5eec283e_3.items ≠ [] ∧ (∀ x ∈ check_e2cc5eec283e_3.items, e.item x = .yes) ∧
      relationFact check_e2cc5eec283e_3 e = .yes :=
  recorded_iff check_e2cc5eec283e_3 e
example : tests check_e2cc5eec283e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
