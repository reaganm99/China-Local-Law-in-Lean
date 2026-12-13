import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二条（节选）　坚持平等对待、公平竞争、同等保护、共同发展的原则，保障民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利，营造稳定、公平、透明、可预期的发展环境，促进民营经济高质量发展。
并列工作原则逐项记录
-/
def check_3156a40e9e32_2 : Rule :=
  ⟨"坚持平等对待、公平竞争、同等保护、共同发展的原则，保障民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利，营造稳定、公平、透明、可预期的发展环境，促进民营经济高质量发展。", ["平等对待", "公平竞争", "同等保护", "共同发展"], .plain⟩
theorem rule_3156a40e9e32_2 (e : Evidence) :
    review check_3156a40e9e32_2 e = .recorded ↔ e.scope check_3156a40e9e32_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_3156a40e9e32_2.items ≠ [] ∧ (∀ x ∈ check_3156a40e9e32_2.items, e.item x = .yes) ∧
      relationFact check_3156a40e9e32_2 e = .yes :=
  recorded_iff check_3156a40e9e32_2 e
example : tests check_3156a40e9e32_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三条（节选）　铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、行业监管与属地管理相结合、企业负责、社会参与的工作机制。
并列工作原则逐项记录
-/
def check_312269b9ddcc_3 : Rule :=
  ⟨"铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、行业监管与属地管理相结合、企业负责、社会参与的工作机制。", ["安全第一", "预防为主", "综合治理"], .plain⟩
theorem rule_312269b9ddcc_3 (e : Evidence) :
    review check_312269b9ddcc_3 e = .recorded ↔ e.scope check_312269b9ddcc_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_312269b9ddcc_3.items ≠ [] ∧ (∀ x ∈ check_312269b9ddcc_3.items, e.item x = .yes) ∧
      relationFact check_312269b9ddcc_3 e = .yes :=
  recorded_iff check_312269b9ddcc_3 e
example : tests check_312269b9ddcc_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
