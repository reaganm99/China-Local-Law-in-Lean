import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第四条（节选）　自治州坚持保护与传承、普及与提高相结合的原则，促进藏语言文字繁荣发展，发挥藏语言文字在自治州经济、政治、文化、社会和生态文明建设中的作用。
原则的逐项及关联记录
-/
def check_13bff76714e9_4 : Rule :=
  ⟨"自治州坚持保护与传承、普及与提高相结合的原则，促进藏语言文字繁荣发展，发挥藏语言文字在自治州经济、政治、文化、社会和生态文明建设中的作用。", ["保护与传承", "普及与提高相结合"], .link⟩
theorem rule_13bff76714e9_4 (e : Evidence) :
    review check_13bff76714e9_4 e = .recorded ↔ e.scope check_13bff76714e9_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_13bff76714e9_4.items ≠ [] ∧ (∀ x ∈ check_13bff76714e9_4.items, e.item x = .yes) ∧
      relationFact check_13bff76714e9_4 e = .yes :=
  recorded_iff check_13bff76714e9_4 e
example : tests check_13bff76714e9_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
