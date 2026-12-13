import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第四条（节选）　怒江美丽公路路域环境管理坚持科学规划、保障畅通、保护环境、综合治理、属地管理的原则。
并列工作原则逐项记录
-/
def check_c75d590da3b6_4 : Rule :=
  ⟨"怒江美丽公路路域环境管理坚持科学规划、保障畅通、保护环境、综合治理、属地管理的原则。", ["科学规划", "保障畅通", "保护环境", "综合治理", "属地管理"], .plain⟩
theorem rule_c75d590da3b6_4 (e : Evidence) :
    review check_c75d590da3b6_4 e = .recorded ↔ e.scope check_c75d590da3b6_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_c75d590da3b6_4.items ≠ [] ∧ (∀ x ∈ check_c75d590da3b6_4.items, e.item x = .yes) ∧
      relationFact check_c75d590da3b6_4 e = .yes :=
  recorded_iff check_c75d590da3b6_4 e
example : tests check_c75d590da3b6_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
