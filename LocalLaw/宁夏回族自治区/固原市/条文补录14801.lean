import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十四条（节选）　城市生活垃圾实行分类收集、分类运输、分类处置。
并列措施记录核对
-/
def check_e7fe43f9acce_14 : Rule :=
  ⟨"城市生活垃圾实行分类收集、分类运输、分类处置。", ["分类收集", "分类运输", "分类处置"], .series⟩
theorem rule_e7fe43f9acce_14 (e : Evidence) :
    review check_e7fe43f9acce_14 e = .recorded ↔ e.scope check_e7fe43f9acce_14.passage = .yes ∧ e.sameCase = .yes ∧
      check_e7fe43f9acce_14.items ≠ [] ∧ (∀ x ∈ check_e7fe43f9acce_14.items, e.item x = .yes) ∧
      relationFact check_e7fe43f9acce_14 e = .yes :=
  recorded_iff check_e7fe43f9acce_14 e
example : tests check_e7fe43f9acce_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
