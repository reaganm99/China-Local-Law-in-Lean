import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第十七条（节选）　山体的修复治理遵循谁管理谁负责、谁破坏谁修复治理的原则。
并列工作原则逐项记录
-/
def check_4fb45ad8b517_17 : Rule :=
  ⟨"山体的修复治理遵循谁管理谁负责、谁破坏谁修复治理的原则。", ["谁管理谁负责", "谁破坏谁修复治理"], .plain⟩
theorem rule_4fb45ad8b517_17 (e : Evidence) :
    review check_4fb45ad8b517_17 e = .recorded ↔ e.scope check_4fb45ad8b517_17.passage = .yes ∧ e.sameCase = .yes ∧
      check_4fb45ad8b517_17.items ≠ [] ∧ (∀ x ∈ check_4fb45ad8b517_17.items, e.item x = .yes) ∧
      relationFact check_4fb45ad8b517_17 e = .yes :=
  recorded_iff check_4fb45ad8b517_17 e
example : tests check_4fb45ad8b517_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
