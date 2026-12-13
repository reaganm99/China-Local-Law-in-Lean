import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十三条（节选）　社会保障性住房建设资金实行专项管理、分账核算、专款专用。
并列措施记录核对
-/
def check_8714938a5e45_13 : Rule :=
  ⟨"社会保障性住房建设资金实行专项管理、分账核算、专款专用。", ["专项管理", "分账核算", "专款专用"], .series⟩
theorem rule_8714938a5e45_13 (e : Evidence) :
    review check_8714938a5e45_13 e = .recorded ↔ e.scope check_8714938a5e45_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_8714938a5e45_13.items ≠ [] ∧ (∀ x ∈ check_8714938a5e45_13.items, e.item x = .yes) ∧
      relationFact check_8714938a5e45_13 e = .yes :=
  recorded_iff check_8714938a5e45_13 e
example : tests check_8714938a5e45_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
