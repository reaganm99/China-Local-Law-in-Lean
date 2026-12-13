import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第四条（节选）　预防职务犯罪工作应当贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督、自律并重的原则，采取内部预防、专门预防和社会预防相结合的方式。
明示工作方针与协调关系
-/
def check_42ecadf79dfa_4 : Rule :=
  ⟨"预防职务犯罪工作应当贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督、自律并重的原则，采取内部预防、专门预防和社会预防相结合的方式。", ["标本兼治", "综合治理", "惩防并举", "注重预防"], .link⟩
theorem rule_42ecadf79dfa_4 (e : Evidence) :
    review check_42ecadf79dfa_4 e = .recorded ↔ e.scope check_42ecadf79dfa_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_42ecadf79dfa_4.items ≠ [] ∧ (∀ x ∈ check_42ecadf79dfa_4.items, e.item x = .yes) ∧
      relationFact check_42ecadf79dfa_4 e = .yes :=
  recorded_iff check_42ecadf79dfa_4 e
example : tests check_42ecadf79dfa_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
