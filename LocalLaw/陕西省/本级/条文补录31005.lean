import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三条（节选）　坚持全面规划、统筹兼顾、综合治理、局部利益服从全局利益的原则。
明示工作方针与并列要求
-/
def check_0fe6b905fee2_3 : Rule :=
  ⟨"坚持全面规划、统筹兼顾、综合治理、局部利益服从全局利益的原则。", ["全面规划", "统筹兼顾", "综合治理", "局部利益服从全局利益"], .plain⟩
theorem rule_0fe6b905fee2_3 (e : Evidence) :
    review check_0fe6b905fee2_3 e = .recorded ↔ e.scope check_0fe6b905fee2_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_0fe6b905fee2_3.items ≠ [] ∧ (∀ x ∈ check_0fe6b905fee2_3.items, e.item x = .yes) ∧
      relationFact check_0fe6b905fee2_3 e = .yes :=
  recorded_iff check_0fe6b905fee2_3 e
example : tests check_0fe6b905fee2_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
