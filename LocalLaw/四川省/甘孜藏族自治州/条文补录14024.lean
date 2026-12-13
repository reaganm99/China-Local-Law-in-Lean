import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三条（节选）　传统村落的保护与利用，应当坚持政府引导、村民自主、社会参与，遵循规划先行、整体保护、突出特色、活态传承、因地制宜、合理利用、促进发展的原则。
并列工作原则逐项记录
-/
def check_1a9fd1a0ccfc_3 : Rule :=
  ⟨"传统村落的保护与利用，应当坚持政府引导、村民自主、社会参与，遵循规划先行、整体保护、突出特色、活态传承、因地制宜、合理利用、促进发展的原则。", ["规划先行", "整体保护", "突出特色", "活态传承", "因地制宜", "合理利用", "促进发展"], .plain⟩
theorem rule_1a9fd1a0ccfc_3 (e : Evidence) :
    review check_1a9fd1a0ccfc_3 e = .recorded ↔ e.scope check_1a9fd1a0ccfc_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_1a9fd1a0ccfc_3.items ≠ [] ∧ (∀ x ∈ check_1a9fd1a0ccfc_3.items, e.item x = .yes) ∧
      relationFact check_1a9fd1a0ccfc_3 e = .yes :=
  recorded_iff check_1a9fd1a0ccfc_3 e
example : tests check_1a9fd1a0ccfc_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
