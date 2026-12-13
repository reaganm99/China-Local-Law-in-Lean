import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第三条（节选）　文明行为促进工作坚持以人民为中心，遵循德法兼治、共建共享的原则，构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的工作机制。
并列工作原则逐项记录
-/
def check_26adc26992a1_3 : Rule :=
  ⟨"文明行为促进工作坚持以人民为中心，遵循德法兼治、共建共享的原则，构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的工作机制。", ["德法兼治", "共建共享"], .plain⟩
theorem rule_26adc26992a1_3 (e : Evidence) :
    review check_26adc26992a1_3 e = .recorded ↔ e.scope check_26adc26992a1_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_26adc26992a1_3.items ≠ [] ∧ (∀ x ∈ check_26adc26992a1_3.items, e.item x = .yes) ∧
      relationFact check_26adc26992a1_3 e = .yes :=
  recorded_iff check_26adc26992a1_3 e
example : tests check_26adc26992a1_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第五条（节选）　城中田园保护遵循科学规划、严格保护、生态优先、合理利用的原则。
并列工作原则逐项记录
-/
def check_75ff19f9805e_5 : Rule :=
  ⟨"城中田园保护遵循科学规划、严格保护、生态优先、合理利用的原则。", ["科学规划", "严格保护", "生态优先", "合理利用"], .plain⟩
theorem rule_75ff19f9805e_5 (e : Evidence) :
    review check_75ff19f9805e_5 e = .recorded ↔ e.scope check_75ff19f9805e_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_75ff19f9805e_5.items ≠ [] ∧ (∀ x ∈ check_75ff19f9805e_5.items, e.item x = .yes) ∧
      relationFact check_75ff19f9805e_5 e = .yes :=
  recorded_iff check_75ff19f9805e_5 e
example : tests check_75ff19f9805e_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
