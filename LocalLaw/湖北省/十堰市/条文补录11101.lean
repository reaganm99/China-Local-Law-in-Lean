import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第九条（节选）　市、县（市、区）燃气主管部门应当按照统筹城乡、合理布局的原则，会同本级发展和改革、自然资源和城乡建设、住房和城市更新等部门，依法编制本行政区域的燃气专项规划，经本级人民政府批准后组织实施，并报上一级人民政府燃气主管部门备案。
并列工作原则逐项记录
-/
def check_0a8b83b4af27_9 : Rule :=
  ⟨"市、县（市、区）燃气主管部门应当按照统筹城乡、合理布局的原则，会同本级发展和改革、自然资源和城乡建设、住房和城市更新等部门，依法编制本行政区域的燃气专项规划，经本级人民政府批准后组织实施，并报上一级人民政府燃气主管部门备案。", ["统筹城乡", "合理布局"], .plain⟩
theorem rule_0a8b83b4af27_9 (e : Evidence) :
    review check_0a8b83b4af27_9 e = .recorded ↔ e.scope check_0a8b83b4af27_9.passage = .yes ∧ e.sameCase = .yes ∧
      check_0a8b83b4af27_9.items ≠ [] ∧ (∀ x ∈ check_0a8b83b4af27_9.items, e.item x = .yes) ∧
      relationFact check_0a8b83b4af27_9 e = .yes :=
  recorded_iff check_0a8b83b4af27_9 e
example : tests check_0a8b83b4af27_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
