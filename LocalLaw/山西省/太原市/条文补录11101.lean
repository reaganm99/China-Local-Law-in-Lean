import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三条（节选）　城市排水实行统一规划、配套建设、集中处理、循环利用和建设、维护、管理并重的原则。
原则的逐项及关联记录
-/
def check_67c417e9b154_3 : Rule :=
  ⟨"城市排水实行统一规划、配套建设、集中处理、循环利用和建设、维护、管理并重的原则。", ["统一规划", "配套建设", "集中处理", "循环利用和建设", "维护", "管理并重"], .link⟩
theorem rule_67c417e9b154_3 (e : Evidence) :
    review check_67c417e9b154_3 e = .recorded ↔ e.scope check_67c417e9b154_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_67c417e9b154_3.items ≠ [] ∧ (∀ x ∈ check_67c417e9b154_3.items, e.item x = .yes) ∧
      relationFact check_67c417e9b154_3 e = .yes :=
  recorded_iff check_67c417e9b154_3 e
example : tests check_67c417e9b154_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
