import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八条（节选）　城市供水、排水和节约用水工程设施的建设，应当坚持统一规划、配套建设、合理布局、协调发展和谁投资谁受益的原则。
并列工作原则逐项记录
-/
def check_e7d249ff2f7c_8 : Rule :=
  ⟨"城市供水、排水和节约用水工程设施的建设，应当坚持统一规划、配套建设、合理布局、协调发展和谁投资谁受益的原则。", ["统一规划", "配套建设", "合理布局", "协调发展和谁投资谁受益"], .plain⟩
theorem rule_e7d249ff2f7c_8 (e : Evidence) :
    review check_e7d249ff2f7c_8 e = .recorded ↔ e.scope check_e7d249ff2f7c_8.passage = .yes ∧ e.sameCase = .yes ∧
      check_e7d249ff2f7c_8.items ≠ [] ∧ (∀ x ∈ check_e7d249ff2f7c_8.items, e.item x = .yes) ∧
      relationFact check_e7d249ff2f7c_8 e = .yes :=
  recorded_iff check_e7d249ff2f7c_8 e
example : tests check_e7d249ff2f7c_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第二十八条（节选）　城市供水价格实行政府定价管理，应当遵循生活用水保本微利、生产和经营用水合理计价的原则，按照居民生活用水、非居民生活用水、特种用水实行分类水价。
并列工作原则逐项记录
-/
def check_e7d249ff2f7c_28 : Rule :=
  ⟨"城市供水价格实行政府定价管理，应当遵循生活用水保本微利、生产和经营用水合理计价的原则，按照居民生活用水、非居民生活用水、特种用水实行分类水价。", ["生活用水保本微利", "生产和经营用水合理计价"], .plain⟩
theorem rule_e7d249ff2f7c_28 (e : Evidence) :
    review check_e7d249ff2f7c_28 e = .recorded ↔ e.scope check_e7d249ff2f7c_28.passage = .yes ∧ e.sameCase = .yes ∧
      check_e7d249ff2f7c_28.items ≠ [] ∧ (∀ x ∈ check_e7d249ff2f7c_28.items, e.item x = .yes) ∧
      relationFact check_e7d249ff2f7c_28 e = .yes :=
  recorded_iff check_e7d249ff2f7c_28 e
example : tests check_e7d249ff2f7c_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
