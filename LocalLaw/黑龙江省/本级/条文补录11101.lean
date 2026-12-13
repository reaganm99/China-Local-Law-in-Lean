import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十五条（节选）　收费公路的收费站应实行统筹规划、合理布局、总量控制、规范建设、文明服务。
并列措施记录核对
-/
def check_847340ced319_35 : Rule :=
  ⟨"收费公路的收费站应实行统筹规划、合理布局、总量控制、规范建设、文明服务。", ["统筹规划", "合理布局", "总量控制", "规范建设", "文明服务"], .series⟩
theorem rule_847340ced319_35 (e : Evidence) :
    review check_847340ced319_35 e = .recorded ↔ e.scope check_847340ced319_35.passage = .yes ∧ e.sameCase = .yes ∧
      check_847340ced319_35.items ≠ [] ∧ (∀ x ∈ check_847340ced319_35.items, e.item x = .yes) ∧
      relationFact check_847340ced319_35 e = .yes :=
  recorded_iff check_847340ced319_35 e
example : tests check_847340ced319_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十六条（节选）　对在沙化耕地上营造的人工商品林，实行自主经营、自主采伐、备案管理。
并列措施记录核对
-/
def check_f772b2d3d01d_36 : Rule :=
  ⟨"对在沙化耕地上营造的人工商品林，实行自主经营、自主采伐、备案管理。", ["自主经营", "自主采伐", "备案管理"], .series⟩
theorem rule_f772b2d3d01d_36 (e : Evidence) :
    review check_f772b2d3d01d_36 e = .recorded ↔ e.scope check_f772b2d3d01d_36.passage = .yes ∧ e.sameCase = .yes ∧
      check_f772b2d3d01d_36.items ≠ [] ∧ (∀ x ∈ check_f772b2d3d01d_36.items, e.item x = .yes) ∧
      relationFact check_f772b2d3d01d_36 e = .yes :=
  recorded_iff check_f772b2d3d01d_36 e
example : tests check_f772b2d3d01d_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
