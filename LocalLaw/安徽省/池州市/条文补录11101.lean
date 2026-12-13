import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第四条（节选）　养犬管理实行养犬人自律、政府监管、基层及社会组织参与和公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_97f30cab418c_4 : Rule :=
  ⟨"养犬管理实行养犬人自律、政府监管、基层及社会组织参与和公众监督相结合的原则。", ["养犬人自律", "政府监管", "基层及社会组织参与和公众监督相结合"], .link⟩
theorem rule_97f30cab418c_4 (e : Evidence) :
    review check_97f30cab418c_4 e = .recorded ↔ e.scope check_97f30cab418c_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_97f30cab418c_4.items ≠ [] ∧ (∀ x ∈ check_97f30cab418c_4.items, e.item x = .yes) ∧
      relationFact check_97f30cab418c_4 e = .yes :=
  recorded_iff check_97f30cab418c_4 e
example : tests check_97f30cab418c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
