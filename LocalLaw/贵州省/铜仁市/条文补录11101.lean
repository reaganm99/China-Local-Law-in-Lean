import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第十三条（节选）　水资源属于国家所有，应当按照先生活、后生产的原则调配饮用水资源，优先保障农村居民生活饮用水。
先后原则逐项记录
-/
def check_d65ba0f938fb_13 : Rule :=
  ⟨"水资源属于国家所有，应当按照先生活、后生产的原则调配饮用水资源，优先保障农村居民生活饮用水。", ["先生活", "后生产"], .first⟩
theorem rule_d65ba0f938fb_13 (e : Evidence) :
    review check_d65ba0f938fb_13 e = .recorded ↔ e.scope check_d65ba0f938fb_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_d65ba0f938fb_13.items ≠ [] ∧ (∀ x ∈ check_d65ba0f938fb_13.items, e.item x = .yes) ∧
      relationFact check_d65ba0f938fb_13 e = .yes :=
  recorded_iff check_d65ba0f938fb_13 e
example : tests check_d65ba0f938fb_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .wrongRelation, .pending] := by rfl

end LocalLaw.Supplement
