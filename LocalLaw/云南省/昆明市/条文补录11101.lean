import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第十六条（节选）　水源保护区实行封山育林、退耕还林、林分改造，发展水源涵养林和水土保持林，增强森林植被涵养水源功能，防治水土流失，改善生态环境。
并列措施记录核对
-/
def check_846d07661d62_16 : Rule :=
  ⟨"水源保护区实行封山育林、退耕还林、林分改造，发展水源涵养林和水土保持林，增强森林植被涵养水源功能，防治水土流失，改善生态环境。", ["封山育林", "退耕还林", "林分改造"], .series⟩
theorem rule_846d07661d62_16 (e : Evidence) :
    review check_846d07661d62_16 e = .recorded ↔ e.scope check_846d07661d62_16.passage = .yes ∧ e.sameCase = .yes ∧
      check_846d07661d62_16.items ≠ [] ∧ (∀ x ∈ check_846d07661d62_16.items, e.item x = .yes) ∧
      relationFact check_846d07661d62_16 e = .yes :=
  recorded_iff check_846d07661d62_16 e
example : tests check_846d07661d62_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
