import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与和社会监督相结合的原则。
原则的逐项及关联记录
-/
def check_8c3326efec32_3 : Rule :=
  ⟨"养犬管理实行政府部门监管、养犬人自律、基层组织参与和社会监督相结合的原则。", ["政府部门监管", "养犬人自律", "基层组织参与和社会监督相结合"], .link⟩
theorem rule_8c3326efec32_3 (e : Evidence) :
    review check_8c3326efec32_3 e = .recorded ↔ e.scope check_8c3326efec32_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_8c3326efec32_3.items ≠ [] ∧ (∀ x ∈ check_8c3326efec32_3.items, e.item x = .yes) ∧
      relationFact check_8c3326efec32_3 e = .yes :=
  recorded_iff check_8c3326efec32_3 e
example : tests check_8c3326efec32_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
