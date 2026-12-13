import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十七条（节选）　城市实行统一供水、计划用水、节约用水。
并列措施记录核对
-/
def check_66e083786c55_17 : Rule :=
  ⟨"城市实行统一供水、计划用水、节约用水。", ["统一供水", "计划用水", "节约用水"], .series⟩
theorem rule_66e083786c55_17 (e : Evidence) :
    review check_66e083786c55_17 e = .recorded ↔ e.scope check_66e083786c55_17.passage = .yes ∧ e.sameCase = .yes ∧
      check_66e083786c55_17.items ≠ [] ∧ (∀ x ∈ check_66e083786c55_17.items, e.item x = .yes) ∧
      relationFact check_66e083786c55_17 e = .yes :=
  recorded_iff check_66e083786c55_17 e
example : tests check_66e083786c55_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二十二条（节选）　城市生活垃圾实行定点投放、统一收集、封闭运输，推行分类投放、无害化处理和综合利用。
并列措施记录核对
-/
def check_66e083786c55_22 : Rule :=
  ⟨"城市生活垃圾实行定点投放、统一收集、封闭运输，推行分类投放、无害化处理和综合利用。", ["定点投放", "统一收集", "封闭运输"], .series⟩
theorem rule_66e083786c55_22 (e : Evidence) :
    review check_66e083786c55_22 e = .recorded ↔ e.scope check_66e083786c55_22.passage = .yes ∧ e.sameCase = .yes ∧
      check_66e083786c55_22.items ≠ [] ∧ (∀ x ∈ check_66e083786c55_22.items, e.item x = .yes) ∧
      relationFact check_66e083786c55_22 e = .yes :=
  recorded_iff check_66e083786c55_22 e
example : tests check_66e083786c55_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
