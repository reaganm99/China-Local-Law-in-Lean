import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第五条（节选）　市数据主管部门根据城市数字治理需求，按照绿色、安全、高效的原则统筹全市政务云和政务网络建设。
并列工作原则逐项记录
-/
def check_b209d5eb9e30_5 : Rule :=
  ⟨"市数据主管部门根据城市数字治理需求，按照绿色、安全、高效的原则统筹全市政务云和政务网络建设。", ["绿色", "安全", "高效"], .plain⟩
theorem rule_b209d5eb9e30_5 (e : Evidence) :
    review check_b209d5eb9e30_5 e = .recorded ↔ e.scope check_b209d5eb9e30_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_b209d5eb9e30_5.items ≠ [] ∧ (∀ x ∈ check_b209d5eb9e30_5.items, e.item x = .yes) ∧
      relationFact check_b209d5eb9e30_5 e = .yes :=
  recorded_iff check_b209d5eb9e30_5 e
example : tests check_b209d5eb9e30_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
