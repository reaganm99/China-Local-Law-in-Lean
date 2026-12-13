import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第六条（节选）　涉案财物价格鉴证应遵循公平、公正、科学的原则。
并列工作原则逐项记录
-/
def check_c5d6f5f885ee_6 : Rule :=
  ⟨"涉案财物价格鉴证应遵循公平、公正、科学的原则。", ["公平", "公正", "科学"], .plain⟩
theorem rule_c5d6f5f885ee_6 (e : Evidence) :
    review check_c5d6f5f885ee_6 e = .recorded ↔ e.scope check_c5d6f5f885ee_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_c5d6f5f885ee_6.items ≠ [] ∧ (∀ x ∈ check_c5d6f5f885ee_6.items, e.item x = .yes) ∧
      relationFact check_c5d6f5f885ee_6 e = .yes :=
  recorded_iff check_c5d6f5f885ee_6 e
example : tests check_c5d6f5f885ee_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
