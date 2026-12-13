import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第四条（节选）　天然林保护坚持保护优先、科学规划、严格管理、合理利用、持续发展的原则。
并列工作原则逐项记录
-/
def check_10e42e71b973_4 : Rule :=
  ⟨"天然林保护坚持保护优先、科学规划、严格管理、合理利用、持续发展的原则。", ["保护优先", "科学规划", "严格管理", "合理利用", "持续发展"], .plain⟩
theorem rule_10e42e71b973_4 (e : Evidence) :
    review check_10e42e71b973_4 e = .recorded ↔ e.scope check_10e42e71b973_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_10e42e71b973_4.items ≠ [] ∧ (∀ x ∈ check_10e42e71b973_4.items, e.item x = .yes) ∧
      relationFact check_10e42e71b973_4 e = .yes :=
  recorded_iff check_10e42e71b973_4 e
example : tests check_10e42e71b973_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第四条（节选）　樟江流域保护遵循统一规划、保护优先、科学开发、合理利用的原则。
并列工作原则逐项记录
-/
def check_8afa5423811a_4 : Rule :=
  ⟨"樟江流域保护遵循统一规划、保护优先、科学开发、合理利用的原则。", ["统一规划", "保护优先", "科学开发", "合理利用"], .plain⟩
theorem rule_8afa5423811a_4 (e : Evidence) :
    review check_8afa5423811a_4 e = .recorded ↔ e.scope check_8afa5423811a_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_8afa5423811a_4.items ≠ [] ∧ (∀ x ∈ check_8afa5423811a_4.items, e.item x = .yes) ∧
      relationFact check_8afa5423811a_4 e = .yes :=
  recorded_iff check_8afa5423811a_4 e
example : tests check_8afa5423811a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
