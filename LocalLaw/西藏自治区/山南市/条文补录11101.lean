import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第三条（节选）　农牧区人居环境治理实行党委领导、政府主导、部门联动、村民主体、社会参与的体制，坚持因地制宜、规划先行、整体提升、示范引领、建管并重的原则，建立农牧区人居环境治理统筹协调机制。
原则的逐项及关联记录
-/
def check_f82f8e034892_3 : Rule :=
  ⟨"农牧区人居环境治理实行党委领导、政府主导、部门联动、村民主体、社会参与的体制，坚持因地制宜、规划先行、整体提升、示范引领、建管并重的原则，建立农牧区人居环境治理统筹协调机制。", ["因地制宜", "规划先行", "整体提升", "示范引领", "建管并重"], .link⟩
theorem rule_f82f8e034892_3 (e : Evidence) :
    review check_f82f8e034892_3 e = .recorded ↔ e.scope check_f82f8e034892_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_f82f8e034892_3.items ≠ [] ∧ (∀ x ∈ check_f82f8e034892_3.items, e.item x = .yes) ∧
      relationFact check_f82f8e034892_3 e = .yes :=
  recorded_iff check_f82f8e034892_3 e
example : tests check_f82f8e034892_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
