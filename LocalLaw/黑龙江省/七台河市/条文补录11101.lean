import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第三条（节选）　城市绿化实行政府统一领导、有关部门各负其责、社会力量广泛参与的工作机制，坚持生态优先、科学规划、因地制宜、建管并重的原则。
原则的逐项及关联记录
-/
def check_3394170469fc_3 : Rule :=
  ⟨"城市绿化实行政府统一领导、有关部门各负其责、社会力量广泛参与的工作机制，坚持生态优先、科学规划、因地制宜、建管并重的原则。", ["生态优先", "科学规划", "因地制宜", "建管并重"], .link⟩
theorem rule_3394170469fc_3 (e : Evidence) :
    review check_3394170469fc_3 e = .recorded ↔ e.scope check_3394170469fc_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_3394170469fc_3.items ≠ [] ∧ (∀ x ∈ check_3394170469fc_3.items, e.item x = .yes) ∧
      relationFact check_3394170469fc_3 e = .yes :=
  recorded_iff check_3394170469fc_3 e
example : tests check_3394170469fc_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
