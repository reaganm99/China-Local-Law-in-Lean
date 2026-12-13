import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第十条（节选）　烟花爆竹经营单位的布点，应当遵循保障安全、统一规划、合理布局、总量控制、逐步减少的原则。
明示工作方针与并列要求
-/
def check_c4bf616964bd_10 : Rule :=
  ⟨"烟花爆竹经营单位的布点，应当遵循保障安全、统一规划、合理布局、总量控制、逐步减少的原则。", ["保障安全", "统一规划", "合理布局", "总量控制", "逐步减少"], .plain⟩
theorem rule_c4bf616964bd_10 (e : Evidence) :
    review check_c4bf616964bd_10 e = .recorded ↔ e.scope check_c4bf616964bd_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_c4bf616964bd_10.items ≠ [] ∧ (∀ x ∈ check_c4bf616964bd_10.items, e.item x = .yes) ∧
      relationFact check_c4bf616964bd_10 e = .yes :=
  recorded_iff check_c4bf616964bd_10 e
example : tests check_c4bf616964bd_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
