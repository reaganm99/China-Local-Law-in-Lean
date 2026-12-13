import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十条（节选）　农田防护林建设执行国家行业技术规程，遵循因害设防、因地制宜、节约用地的原则，充分利用农村道路、沟渠、田坎等现有空间新建和完善农田林网。
明示工作方针与并列要求
-/
def check_7174ab8b42b3_10 : Rule :=
  ⟨"农田防护林建设执行国家行业技术规程，遵循因害设防、因地制宜、节约用地的原则，充分利用农村道路、沟渠、田坎等现有空间新建和完善农田林网。", ["因害设防", "因地制宜", "节约用地"], .plain⟩
theorem rule_7174ab8b42b3_10 (e : Evidence) :
    review check_7174ab8b42b3_10 e = .recorded ↔ e.scope check_7174ab8b42b3_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_7174ab8b42b3_10.items ≠ [] ∧ (∀ x ∈ check_7174ab8b42b3_10.items, e.item x = .yes) ∧
      relationFact check_7174ab8b42b3_10 e = .yes :=
  recorded_iff check_7174ab8b42b3_10 e
example : tests check_7174ab8b42b3_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
