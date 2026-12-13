import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三条（节选）　自治州农牧区人居环境治理坚持因地制宜、规划先行、整体提升、示范引领、共建共管的原则。
并列工作原则逐项记录
-/
def check_03f029b654ac_3 : Rule :=
  ⟨"自治州农牧区人居环境治理坚持因地制宜、规划先行、整体提升、示范引领、共建共管的原则。", ["因地制宜", "规划先行", "整体提升", "示范引领", "共建共管"], .plain⟩
theorem rule_03f029b654ac_3 (e : Evidence) :
    review check_03f029b654ac_3 e = .recorded ↔ e.scope check_03f029b654ac_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_03f029b654ac_3.items ≠ [] ∧ (∀ x ∈ check_03f029b654ac_3.items, e.item x = .yes) ∧
      relationFact check_03f029b654ac_3 e = .yes :=
  recorded_iff check_03f029b654ac_3 e
example : tests check_03f029b654ac_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第五条（节选）　冷湖天文观测环境保护坚持保护优先、科学管理、合理利用、促进发展的原则。
并列工作原则逐项记录
-/
def check_96408371ba92_5 : Rule :=
  ⟨"冷湖天文观测环境保护坚持保护优先、科学管理、合理利用、促进发展的原则。", ["保护优先", "科学管理", "合理利用", "促进发展"], .plain⟩
theorem rule_96408371ba92_5 (e : Evidence) :
    review check_96408371ba92_5 e = .recorded ↔ e.scope check_96408371ba92_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_96408371ba92_5.items ≠ [] ∧ (∀ x ∈ check_96408371ba92_5.items, e.item x = .yes) ∧
      relationFact check_96408371ba92_5 e = .yes :=
  recorded_iff check_96408371ba92_5 e
example : tests check_96408371ba92_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
