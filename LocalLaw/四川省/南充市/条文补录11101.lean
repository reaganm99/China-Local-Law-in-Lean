import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第十九条（节选）　本市市辖城区的电动车管理遵循总量调控、合理疏导、分类对待、专项管理的原则。
并列工作原则逐项记录
-/
def check_6e3f3fc1d996_19 : Rule :=
  ⟨"本市市辖城区的电动车管理遵循总量调控、合理疏导、分类对待、专项管理的原则。", ["总量调控", "合理疏导", "分类对待", "专项管理"], .plain⟩
theorem rule_6e3f3fc1d996_19 (e : Evidence) :
    review check_6e3f3fc1d996_19 e = .recorded ↔ e.scope check_6e3f3fc1d996_19.passage = .yes ∧ e.sameCase = .yes ∧
      check_6e3f3fc1d996_19.items ≠ [] ∧ (∀ x ∈ check_6e3f3fc1d996_19.items, e.item x = .yes) ∧
      relationFact check_6e3f3fc1d996_19 e = .yes :=
  recorded_iff check_6e3f3fc1d996_19 e
example : tests check_6e3f3fc1d996_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
