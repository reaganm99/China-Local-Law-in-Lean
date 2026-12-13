import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第五条（节选）　市政设施实行统一规划、配套建设、协调发展及建设、管理、养护并重的原则。
原则的逐项及关联记录
-/
def check_e302e78354fc_5 : Rule :=
  ⟨"市政设施实行统一规划、配套建设、协调发展及建设、管理、养护并重的原则。", ["统一规划", "配套建设", "协调发展及建设", "管理", "养护并重"], .link⟩
theorem rule_e302e78354fc_5 (e : Evidence) :
    review check_e302e78354fc_5 e = .recorded ↔ e.scope check_e302e78354fc_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_e302e78354fc_5.items ≠ [] ∧ (∀ x ∈ check_e302e78354fc_5.items, e.item x = .yes) ∧
      relationFact check_e302e78354fc_5 e = .yes :=
  recorded_iff check_e302e78354fc_5 e
example : tests check_e302e78354fc_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十六条（节选）　推进垃圾处理减量化、资源化、无害化，逐步实行垃圾分类投放、分类收集、分类运输、分类处置。
并列措施记录核对
-/
def check_bc8565d3c73d_26 : Rule :=
  ⟨"推进垃圾处理减量化、资源化、无害化，逐步实行垃圾分类投放、分类收集、分类运输、分类处置。", ["垃圾分类投放", "分类收集", "分类运输", "分类处置"], .series⟩
theorem rule_bc8565d3c73d_26 (e : Evidence) :
    review check_bc8565d3c73d_26 e = .recorded ↔ e.scope check_bc8565d3c73d_26.passage = .yes ∧ e.sameCase = .yes ∧
      check_bc8565d3c73d_26.items ≠ [] ∧ (∀ x ∈ check_bc8565d3c73d_26.items, e.item x = .yes) ∧
      relationFact check_bc8565d3c73d_26 e = .yes :=
  recorded_iff check_bc8565d3c73d_26 e
example : tests check_bc8565d3c73d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
