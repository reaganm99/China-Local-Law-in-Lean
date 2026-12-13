import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第三条（节选）　文物工作坚持保护为主、抢救第一、合理利用、加强管理的原则。
明示工作方针与并列要求
-/
def check_fa2ed1f8c149_3 : Rule :=
  ⟨"文物工作坚持保护为主、抢救第一、合理利用、加强管理的原则。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_fa2ed1f8c149_3 (e : Evidence) :
    review check_fa2ed1f8c149_3 e = .recorded ↔ e.scope check_fa2ed1f8c149_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_fa2ed1f8c149_3.items ≠ [] ∧ (∀ x ∈ check_fa2ed1f8c149_3.items, e.item x = .yes) ∧
      relationFact check_fa2ed1f8c149_3 e = .yes :=
  recorded_iff check_fa2ed1f8c149_3 e
example : tests check_fa2ed1f8c149_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
