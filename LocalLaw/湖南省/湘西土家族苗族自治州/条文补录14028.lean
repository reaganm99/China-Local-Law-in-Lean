import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第三条（节选）　世界地质公园的保护与发展，应当以保护地质遗迹为重点，坚持科学规划、统一管理、保护优先、合理利用、可持续发展的原则。
并列工作原则逐项记录
-/
def check_da424802ed23_3 : Rule :=
  ⟨"世界地质公园的保护与发展，应当以保护地质遗迹为重点，坚持科学规划、统一管理、保护优先、合理利用、可持续发展的原则。", ["科学规划", "统一管理", "保护优先", "合理利用", "可持续发展"], .plain⟩
theorem rule_da424802ed23_3 (e : Evidence) :
    review check_da424802ed23_3 e = .recorded ↔ e.scope check_da424802ed23_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_da424802ed23_3.items ≠ [] ∧ (∀ x ∈ check_da424802ed23_3.items, e.item x = .yes) ∧
      relationFact check_da424802ed23_3 e = .yes :=
  recorded_iff check_da424802ed23_3 e
example : tests check_da424802ed23_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第四条（节选）　边城历史文化名镇的保护管理，应当遵循科学规划、严格保护的原则。
并列工作原则逐项记录
-/
def check_175780ba3bc3_4 : Rule :=
  ⟨"边城历史文化名镇的保护管理，应当遵循科学规划、严格保护的原则。", ["科学规划", "严格保护"], .plain⟩
theorem rule_175780ba3bc3_4 (e : Evidence) :
    review check_175780ba3bc3_4 e = .recorded ↔ e.scope check_175780ba3bc3_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_175780ba3bc3_4.items ≠ [] ∧ (∀ x ∈ check_175780ba3bc3_4.items, e.item x = .yes) ∧
      relationFact check_175780ba3bc3_4 e = .yes :=
  recorded_iff check_175780ba3bc3_4 e
example : tests check_175780ba3bc3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
