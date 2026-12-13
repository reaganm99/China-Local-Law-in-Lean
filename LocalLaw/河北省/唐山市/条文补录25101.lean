import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第二条（节选）　清东陵的保护和管理，贯彻保护为主、抢救第一、合理利用、加强管理的方针，正确处理文物保护与经济建设、社会发展的关系，确保世界文化遗产的真实性和完整性。
明示工作方针与并列要求
-/
def check_6b15441ca0f6_2 : Rule :=
  ⟨"清东陵的保护和管理，贯彻保护为主、抢救第一、合理利用、加强管理的方针，正确处理文物保护与经济建设、社会发展的关系，确保世界文化遗产的真实性和完整性。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_6b15441ca0f6_2 (e : Evidence) :
    review check_6b15441ca0f6_2 e = .recorded ↔ e.scope check_6b15441ca0f6_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_6b15441ca0f6_2.items ≠ [] ∧ (∀ x ∈ check_6b15441ca0f6_2.items, e.item x = .yes) ∧
      relationFact check_6b15441ca0f6_2 e = .yes :=
  recorded_iff check_6b15441ca0f6_2 e
example : tests check_6b15441ca0f6_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
