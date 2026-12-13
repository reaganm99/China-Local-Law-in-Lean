import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第四条（节选）　遗体捐献遵循自愿、无偿的原则。
并列工作原则逐项记录
-/
def check_f5adfa62d31a_4 : Rule :=
  ⟨"遗体捐献遵循自愿、无偿的原则。", ["自愿", "无偿"], .plain⟩
theorem rule_f5adfa62d31a_4 (e : Evidence) :
    review check_f5adfa62d31a_4 e = .recorded ↔ e.scope check_f5adfa62d31a_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_f5adfa62d31a_4.items ≠ [] ∧ (∀ x ∈ check_f5adfa62d31a_4.items, e.item x = .yes) ∧
      relationFact check_f5adfa62d31a_4 e = .yes :=
  recorded_iff check_f5adfa62d31a_4 e
example : tests check_f5adfa62d31a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
