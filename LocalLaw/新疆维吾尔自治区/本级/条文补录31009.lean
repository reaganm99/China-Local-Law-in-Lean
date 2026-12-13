import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三条（节选）　沙治沙工作应当坚持预防为主、保护优先、因地制宜、突出重点、分区施策、以水定绿、科学防治、合理利用的原则，统筹推进山水林田湖草沙系统治理，实现生态效益、经济效益和社会效益相统一。
明示工作方针与并列要求
-/
def check_dfe7bd8f41df_3 : Rule :=
  ⟨"沙治沙工作应当坚持预防为主、保护优先、因地制宜、突出重点、分区施策、以水定绿、科学防治、合理利用的原则，统筹推进山水林田湖草沙系统治理，实现生态效益、经济效益和社会效益相统一。", ["预防为主", "保护优先", "因地制宜", "突出重点", "分区施策", "以水定绿", "科学防治", "合理利用"], .plain⟩
theorem rule_dfe7bd8f41df_3 (e : Evidence) :
    review check_dfe7bd8f41df_3 e = .recorded ↔ e.scope check_dfe7bd8f41df_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_dfe7bd8f41df_3.items ≠ [] ∧ (∀ x ∈ check_dfe7bd8f41df_3.items, e.item x = .yes) ∧
      relationFact check_dfe7bd8f41df_3 e = .yes :=
  recorded_iff check_dfe7bd8f41df_3 e
example : tests check_dfe7bd8f41df_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
明示工作方针与协调关系
-/
def check_314815dd714e_3 : Rule :=
  ⟨"防震减灾工作实行预防为主、防御与救助相结合的方针。", ["预防为主", "防御与救助相结合"], .link⟩
theorem rule_314815dd714e_3 (e : Evidence) :
    review check_314815dd714e_3 e = .recorded ↔ e.scope check_314815dd714e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_314815dd714e_3.items ≠ [] ∧ (∀ x ∈ check_314815dd714e_3.items, e.item x = .yes) ∧
      relationFact check_314815dd714e_3 e = .yes :=
  recorded_iff check_314815dd714e_3 e
example : tests check_314815dd714e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
