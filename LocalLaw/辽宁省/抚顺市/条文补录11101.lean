import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二十六条（节选）　按照路内高于路外、地上高于地下、日间高于夜间、中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段、短时免费的原则确定停车收费标准。
并列工作原则逐项记录
-/
def check_6ed75a1ca7b4_26 : Rule :=
  ⟨"按照路内高于路外、地上高于地下、日间高于夜间、中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段、短时免费的原则确定停车收费标准。", ["路内高于路外", "地上高于地下", "日间高于夜间", "中心区域高于外围区域", "重点区域高于非重点区域", "拥堵时段高于空闲时段", "短时免费"], .plain⟩
theorem rule_6ed75a1ca7b4_26 (e : Evidence) :
    review check_6ed75a1ca7b4_26 e = .recorded ↔ e.scope check_6ed75a1ca7b4_26.passage = .yes ∧ e.sameCase = .yes ∧
      check_6ed75a1ca7b4_26.items ≠ [] ∧ (∀ x ∈ check_6ed75a1ca7b4_26.items, e.item x = .yes) ∧
      relationFact check_6ed75a1ca7b4_26 e = .yes :=
  recorded_iff check_6ed75a1ca7b4_26 e
example : tests check_6ed75a1ca7b4_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
