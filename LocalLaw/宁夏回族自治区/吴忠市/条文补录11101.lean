import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第三条（节选）　极端天气应对工作坚持人民至上、生命至上、科学应对、预防为主、防抗救相结合的原则，实行党委领导、政府负责、部门联动、社会协同、科技支撑的工作机制。
原则的逐项及关联记录
-/
def check_bc29fc91a236_3 : Rule :=
  ⟨"极端天气应对工作坚持人民至上、生命至上、科学应对、预防为主、防抗救相结合的原则，实行党委领导、政府负责、部门联动、社会协同、科技支撑的工作机制。", ["人民至上", "生命至上", "科学应对", "预防为主", "防抗救相结合"], .link⟩
theorem rule_bc29fc91a236_3 (e : Evidence) :
    review check_bc29fc91a236_3 e = .recorded ↔ e.scope check_bc29fc91a236_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_bc29fc91a236_3.items ≠ [] ∧ (∀ x ∈ check_bc29fc91a236_3.items, e.item x = .yes) ∧
      relationFact check_bc29fc91a236_3 e = .yes :=
  recorded_iff check_bc29fc91a236_3 e
example : tests check_bc29fc91a236_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
