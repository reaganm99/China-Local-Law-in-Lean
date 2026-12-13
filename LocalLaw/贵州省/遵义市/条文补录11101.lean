import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三条（节选）　农村公路管理养护工作遵循以县为主、分级负责、保障投入、社会参与和管养并重的原则，逐步建立权责明确、管养分离的管理养护体制。
原则的逐项及关联记录
-/
def check_be816bd445be_3 : Rule :=
  ⟨"农村公路管理养护工作遵循以县为主、分级负责、保障投入、社会参与和管养并重的原则，逐步建立权责明确、管养分离的管理养护体制。", ["以县为主", "分级负责", "保障投入", "社会参与和管养并重"], .link⟩
theorem rule_be816bd445be_3 (e : Evidence) :
    review check_be816bd445be_3 e = .recorded ↔ e.scope check_be816bd445be_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_be816bd445be_3.items ≠ [] ∧ (∀ x ∈ check_be816bd445be_3.items, e.item x = .yes) ∧
      relationFact check_be816bd445be_3 e = .yes :=
  recorded_iff check_be816bd445be_3 e
example : tests check_be816bd445be_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
