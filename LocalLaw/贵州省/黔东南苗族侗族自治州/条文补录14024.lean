import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第四条（节选）　月亮山梯田的保护、管理与利用，应当遵循保护优先、科学规划、严格管理、合理利用、可持续发展的原则。
并列工作原则逐项记录
-/
def check_97375c274624_4 : Rule :=
  ⟨"月亮山梯田的保护、管理与利用，应当遵循保护优先、科学规划、严格管理、合理利用、可持续发展的原则。", ["保护优先", "科学规划", "严格管理", "合理利用", "可持续发展"], .plain⟩
theorem rule_97375c274624_4 (e : Evidence) :
    review check_97375c274624_4 e = .recorded ↔ e.scope check_97375c274624_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_97375c274624_4.items ≠ [] ∧ (∀ x ∈ check_97375c274624_4.items, e.item x = .yes) ∧
      relationFact check_97375c274624_4 e = .yes :=
  recorded_iff check_97375c274624_4 e
example : tests check_97375c274624_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
