import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十四条（节选）　本市坚持以人为本、主客共享，融合城市生态空间，注重街区、邻里空间人性化、艺术化、国际化设计，按照优化布局、集中塑造、彰显特色、四季均衡的原则实施增绿筑景工程，建设尺度宜人、亲切自然的社区环境，提升城市空间品质与文化品位，营造优美、安全、舒适、共享的国际化城市公共空间。
并列工作原则逐项记录
-/
def check_c2c9a1e27bee_14 : Rule :=
  ⟨"本市坚持以人为本、主客共享，融合城市生态空间，注重街区、邻里空间人性化、艺术化、国际化设计，按照优化布局、集中塑造、彰显特色、四季均衡的原则实施增绿筑景工程，建设尺度宜人、亲切自然的社区环境，提升城市空间品质与文化品位，营造优美、安全、舒适、共享的国际化城市公共空间。", ["优化布局", "集中塑造", "彰显特色", "四季均衡"], .plain⟩
theorem rule_c2c9a1e27bee_14 (e : Evidence) :
    review check_c2c9a1e27bee_14 e = .recorded ↔ e.scope check_c2c9a1e27bee_14.passage = .yes ∧ e.sameCase = .yes ∧
      check_c2c9a1e27bee_14.items ≠ [] ∧ (∀ x ∈ check_c2c9a1e27bee_14.items, e.item x = .yes) ∧
      relationFact check_c2c9a1e27bee_14 e = .yes :=
  recorded_iff check_c2c9a1e27bee_14 e
example : tests check_c2c9a1e27bee_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
