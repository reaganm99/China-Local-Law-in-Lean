import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第四条（节选）　乡村清洁遵循政府引导、村民主体、因地制宜、多元投入、注重实效的原则。
并列工作原则逐项记录
-/
def check_aa0fa60bb8b3_4 : Rule :=
  ⟨"乡村清洁遵循政府引导、村民主体、因地制宜、多元投入、注重实效的原则。", ["政府引导", "村民主体", "因地制宜", "多元投入", "注重实效"], .plain⟩
theorem rule_aa0fa60bb8b3_4 (e : Evidence) :
    review check_aa0fa60bb8b3_4 e = .recorded ↔ e.scope check_aa0fa60bb8b3_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_aa0fa60bb8b3_4.items ≠ [] ∧ (∀ x ∈ check_aa0fa60bb8b3_4.items, e.item x = .yes) ∧
      relationFact check_aa0fa60bb8b3_4 e = .yes :=
  recorded_iff check_aa0fa60bb8b3_4 e
example : tests check_aa0fa60bb8b3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
