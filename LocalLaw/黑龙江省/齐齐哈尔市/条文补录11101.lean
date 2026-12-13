import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第五条（节选）　应当贯彻统一管理、科学养护、积极改善、逐步提高的方针，保证道路设施的完好和正常运行。
并列工作原则逐项记录
-/
def check_a8236ae3b22d_5 : Rule :=
  ⟨"应当贯彻统一管理、科学养护、积极改善、逐步提高的方针，保证道路设施的完好和正常运行。", ["统一管理", "科学养护", "积极改善", "逐步提高"], .plain⟩
theorem rule_a8236ae3b22d_5 (e : Evidence) :
    review check_a8236ae3b22d_5 e = .recorded ↔ e.scope check_a8236ae3b22d_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_a8236ae3b22d_5.items ≠ [] ∧ (∀ x ∈ check_a8236ae3b22d_5.items, e.item x = .yes) ∧
      relationFact check_a8236ae3b22d_5 e = .yes :=
  recorded_iff check_a8236ae3b22d_5 e
example : tests check_a8236ae3b22d_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第六条（节选）　坚持优先利用地表水、合理开发利用浅层地下水、严格限制开采深层承压地下水的原则，服从防洪的总体安排，兴利与除害并举，确保水资源的可持续利用。
并列工作原则逐项记录
-/
def check_a63113e4cea6_6 : Rule :=
  ⟨"坚持优先利用地表水、合理开发利用浅层地下水、严格限制开采深层承压地下水的原则，服从防洪的总体安排，兴利与除害并举，确保水资源的可持续利用。", ["优先利用地表水", "合理开发利用浅层地下水", "严格限制开采深层承压地下水"], .plain⟩
theorem rule_a63113e4cea6_6 (e : Evidence) :
    review check_a63113e4cea6_6 e = .recorded ↔ e.scope check_a63113e4cea6_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_a63113e4cea6_6.items ≠ [] ∧ (∀ x ∈ check_a63113e4cea6_6.items, e.item x = .yes) ∧
      relationFact check_a63113e4cea6_6 e = .yes :=
  recorded_iff check_a63113e4cea6_6 e
example : tests check_a63113e4cea6_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
