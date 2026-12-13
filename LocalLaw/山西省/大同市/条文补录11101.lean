import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十六条（节选）　再生资源回收经营者设立的再生资源回收站点，应按照统一标识、统一着装、统一衡器、统一车辆、统一管理、统一时间、经营规范的要求，开展回收经营活动。
并列工作原则逐项记录
-/
def check_b32ac3500a45_16 : Rule :=
  ⟨"再生资源回收经营者设立的再生资源回收站点，应按照统一标识、统一着装、统一衡器、统一车辆、统一管理、统一时间、经营规范的要求，开展回收经营活动。", ["统一标识", "统一着装", "统一衡器", "统一车辆", "统一管理", "统一时间", "经营规范"], .plain⟩
theorem rule_b32ac3500a45_16 (e : Evidence) :
    review check_b32ac3500a45_16 e = .recorded ↔ e.scope check_b32ac3500a45_16.passage = .yes ∧ e.sameCase = .yes ∧
      check_b32ac3500a45_16.items ≠ [] ∧ (∀ x ∈ check_b32ac3500a45_16.items, e.item x = .yes) ∧
      relationFact check_b32ac3500a45_16 e = .yes :=
  recorded_iff check_b32ac3500a45_16 e
example : tests check_b32ac3500a45_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
