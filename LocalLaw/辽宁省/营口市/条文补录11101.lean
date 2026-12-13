import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三条（节选）　坚持平等对待、公平竞争、同等保护、共同发展的原则，促进民营经济发展壮大，持续优化稳定公平透明可预期的民营经济发展环境。
并列工作原则逐项记录
-/
def check_f29c50d73e8b_3 : Rule :=
  ⟨"坚持平等对待、公平竞争、同等保护、共同发展的原则，促进民营经济发展壮大，持续优化稳定公平透明可预期的民营经济发展环境。", ["平等对待", "公平竞争", "同等保护", "共同发展"], .plain⟩
theorem rule_f29c50d73e8b_3 (e : Evidence) :
    review check_f29c50d73e8b_3 e = .recorded ↔ e.scope check_f29c50d73e8b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_f29c50d73e8b_3.items ≠ [] ∧ (∀ x ∈ check_f29c50d73e8b_3.items, e.item x = .yes) ∧
      relationFact check_f29c50d73e8b_3 e = .yes :=
  recorded_iff check_f29c50d73e8b_3 e
example : tests check_f29c50d73e8b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
