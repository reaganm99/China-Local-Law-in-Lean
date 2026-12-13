import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三条（节选）　社会救助制度坚持托底线、救急难、可持续，与其他社会保障制度相衔接，社会救助水平与经济社会发展水平相适应。
并列措施记录核对
-/
def check_341d47226214_3 : Rule :=
  ⟨"社会救助制度坚持托底线、救急难、可持续，与其他社会保障制度相衔接，社会救助水平与经济社会发展水平相适应。", ["托底线", "救急难", "可持续"], .series⟩
theorem rule_341d47226214_3 (e : Evidence) :
    review check_341d47226214_3 e = .recorded ↔ e.scope check_341d47226214_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_341d47226214_3.items ≠ [] ∧ (∀ x ∈ check_341d47226214_3.items, e.item x = .yes) ∧
      relationFact check_341d47226214_3 e = .yes :=
  recorded_iff check_341d47226214_3 e
example : tests check_341d47226214_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
