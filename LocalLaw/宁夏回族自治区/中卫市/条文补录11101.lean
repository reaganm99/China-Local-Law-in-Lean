import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第三条（节选）　文明行为促进工作坚持党的领导，建立政府组织、部门负责、全社会共同参与的工作机制，坚持教育、引导、管理、监督相结合的原则。
原则的逐项及关联记录
-/
def check_3f5cbf1f075b_3 : Rule :=
  ⟨"文明行为促进工作坚持党的领导，建立政府组织、部门负责、全社会共同参与的工作机制，坚持教育、引导、管理、监督相结合的原则。", ["教育", "引导", "管理", "监督相结合"], .link⟩
theorem rule_3f5cbf1f075b_3 (e : Evidence) :
    review check_3f5cbf1f075b_3 e = .recorded ↔ e.scope check_3f5cbf1f075b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_3f5cbf1f075b_3.items ≠ [] ∧ (∀ x ∈ check_3f5cbf1f075b_3.items, e.item x = .yes) ∧
      relationFact check_3f5cbf1f075b_3 e = .yes :=
  recorded_iff check_3f5cbf1f075b_3 e
example : tests check_3f5cbf1f075b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
