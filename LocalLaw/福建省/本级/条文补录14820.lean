import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第七条（节选）　公益林建设规划按照因害设防、因地制宜、合理布局的原则编制。
并列工作原则逐项记录
-/
def check_16e65e9f344c_7 : Rule :=
  ⟨"公益林建设规划按照因害设防、因地制宜、合理布局的原则编制。", ["因害设防", "因地制宜", "合理布局"], .plain⟩
theorem rule_16e65e9f344c_7 (e : Evidence) :
    review check_16e65e9f344c_7 e = .recorded ↔ e.scope check_16e65e9f344c_7.passage = .yes ∧ e.sameCase = .yes ∧
      check_16e65e9f344c_7.items ≠ [] ∧ (∀ x ∈ check_16e65e9f344c_7.items, e.item x = .yes) ∧
      relationFact check_16e65e9f344c_7 e = .yes :=
  recorded_iff check_16e65e9f344c_7 e
example : tests check_16e65e9f344c_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
