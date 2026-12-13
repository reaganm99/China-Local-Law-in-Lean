import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三条（节选）　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门联动、公众参与与社会监督相结合的原则。
原则的逐项及关联记录
-/
def check_9835f3a0e0aa_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门联动、公众参与与社会监督相结合的原则。", ["统一领导", "分级负责", "属地管理", "部门联动", "公众参与与社会监督相结合"], .link⟩
theorem rule_9835f3a0e0aa_3 (e : Evidence) :
    review check_9835f3a0e0aa_3 e = .recorded ↔ e.scope check_9835f3a0e0aa_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_9835f3a0e0aa_3.items ≠ [] ∧ (∀ x ∈ check_9835f3a0e0aa_3.items, e.item x = .yes) ∧
      relationFact check_9835f3a0e0aa_3 e = .yes :=
  recorded_iff check_9835f3a0e0aa_3 e
example : tests check_9835f3a0e0aa_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
