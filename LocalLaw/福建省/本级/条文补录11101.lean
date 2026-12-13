import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第六条（节选）　应当本着精干、效能、便于活动的原则组织执法检查监督组。
并列工作原则逐项记录
-/
def check_7567bd1001b7_6 : Rule :=
  ⟨"应当本着精干、效能、便于活动的原则组织执法检查监督组。", ["精干", "效能", "便于活动"], .plain⟩
theorem rule_7567bd1001b7_6 (e : Evidence) :
    review check_7567bd1001b7_6 e = .recorded ↔ e.scope check_7567bd1001b7_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_7567bd1001b7_6.items ≠ [] ∧ (∀ x ∈ check_7567bd1001b7_6.items, e.item x = .yes) ∧
      relationFact check_7567bd1001b7_6 e = .yes :=
  recorded_iff check_7567bd1001b7_6 e
example : tests check_7567bd1001b7_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第三条（节选）　坚持平等对待、公平竞争、同等保护、共同发展的原则，为民营经济营造稳定、公平、透明、可预期的发展环境，促进民营经济发展壮大。
并列工作原则逐项记录
-/
def check_7598e0f34fdd_3 : Rule :=
  ⟨"坚持平等对待、公平竞争、同等保护、共同发展的原则，为民营经济营造稳定、公平、透明、可预期的发展环境，促进民营经济发展壮大。", ["平等对待", "公平竞争", "同等保护", "共同发展"], .plain⟩
theorem rule_7598e0f34fdd_3 (e : Evidence) :
    review check_7598e0f34fdd_3 e = .recorded ↔ e.scope check_7598e0f34fdd_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_7598e0f34fdd_3.items ≠ [] ∧ (∀ x ∈ check_7598e0f34fdd_3.items, e.item x = .yes) ∧
      relationFact check_7598e0f34fdd_3 e = .yes :=
  recorded_iff check_7598e0f34fdd_3 e
example : tests check_7598e0f34fdd_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第三条（节选）　爱国卫生工作实行政府组织、分级负责、部门分工、全民动手、科学治理、社会监督的方针。
并列工作原则逐项记录
-/
def check_25d68d00f837_3 : Rule :=
  ⟨"爱国卫生工作实行政府组织、分级负责、部门分工、全民动手、科学治理、社会监督的方针。", ["政府组织", "分级负责", "部门分工", "全民动手", "科学治理", "社会监督"], .plain⟩
theorem rule_25d68d00f837_3 (e : Evidence) :
    review check_25d68d00f837_3 e = .recorded ↔ e.scope check_25d68d00f837_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_25d68d00f837_3.items ≠ [] ∧ (∀ x ∈ check_25d68d00f837_3.items, e.item x = .yes) ∧
      relationFact check_25d68d00f837_3 e = .yes :=
  recorded_iff check_25d68d00f837_3 e
example : tests check_25d68d00f837_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
