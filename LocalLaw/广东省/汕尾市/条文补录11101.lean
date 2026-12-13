import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第三条（节选）　乡村绿美坚持党委领导、政府主导、部门联动、社会参与，遵循以人为本、生态优先、系统谋划、科学绿美、建管并重的原则。
原则的逐项及关联记录
-/
def check_2e46446fe4ad_3 : Rule :=
  ⟨"乡村绿美坚持党委领导、政府主导、部门联动、社会参与，遵循以人为本、生态优先、系统谋划、科学绿美、建管并重的原则。", ["以人为本", "生态优先", "系统谋划", "科学绿美", "建管并重"], .link⟩
theorem rule_2e46446fe4ad_3 (e : Evidence) :
    review check_2e46446fe4ad_3 e = .recorded ↔ e.scope check_2e46446fe4ad_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_2e46446fe4ad_3.items ≠ [] ∧ (∀ x ∈ check_2e46446fe4ad_3.items, e.item x = .yes) ∧
      relationFact check_2e46446fe4ad_3 e = .yes :=
  recorded_iff check_2e46446fe4ad_3 e
example : tests check_2e46446fe4ad_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
