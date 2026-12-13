import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三条（节选）　社会信用体系建设坚持政府主导、社会共建、依法依规、保障权益的原则，坚持政务诚信、商务诚信、社会诚信和司法公信多领域推进。
并列工作原则逐项记录
-/
def check_380fb232551f_3 : Rule :=
  ⟨"社会信用体系建设坚持政府主导、社会共建、依法依规、保障权益的原则，坚持政务诚信、商务诚信、社会诚信和司法公信多领域推进。", ["政府主导", "社会共建", "依法依规", "保障权益"], .plain⟩
theorem rule_380fb232551f_3 (e : Evidence) :
    review check_380fb232551f_3 e = .recorded ↔ e.scope check_380fb232551f_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_380fb232551f_3.items ≠ [] ∧ (∀ x ∈ check_380fb232551f_3.items, e.item x = .yes) ∧
      relationFact check_380fb232551f_3 e = .yes :=
  recorded_iff check_380fb232551f_3 e
example : tests check_380fb232551f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
