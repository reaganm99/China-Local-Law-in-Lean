import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第四条（节选）　预防职务犯罪工作，应当坚持标本兼治、综合治理，立足于教育、防范，致力于制度建设，实行专门预防和社会预防相结合、专门工作和群众参与相结合的原则。
明示工作方针与协调关系
-/
def check_a6cfcb8bb40d_4 : Rule :=
  ⟨"预防职务犯罪工作，应当坚持标本兼治、综合治理，立足于教育、防范，致力于制度建设，实行专门预防和社会预防相结合、专门工作和群众参与相结合的原则。", ["专门预防和社会预防相结合", "专门工作和群众参与相结合"], .link⟩
theorem rule_a6cfcb8bb40d_4 (e : Evidence) :
    review check_a6cfcb8bb40d_4 e = .recorded ↔ e.scope check_a6cfcb8bb40d_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_a6cfcb8bb40d_4.items ≠ [] ∧ (∀ x ∈ check_a6cfcb8bb40d_4.items, e.item x = .yes) ∧
      relationFact check_a6cfcb8bb40d_4 e = .yes :=
  recorded_iff check_a6cfcb8bb40d_4 e
example : tests check_a6cfcb8bb40d_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
