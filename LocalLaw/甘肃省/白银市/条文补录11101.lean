import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三条（节选）　黄河文化保护传承弘扬实行政府负责、部门协作、区域协同、社会参与的工作机制，遵循保护优先、分类施策、合理利用、创新发展的方针。
并列工作原则逐项记录
-/
def check_4f6fbe856662_3 : Rule :=
  ⟨"黄河文化保护传承弘扬实行政府负责、部门协作、区域协同、社会参与的工作机制，遵循保护优先、分类施策、合理利用、创新发展的方针。", ["保护优先", "分类施策", "合理利用", "创新发展"], .plain⟩
theorem rule_4f6fbe856662_3 (e : Evidence) :
    review check_4f6fbe856662_3 e = .recorded ↔ e.scope check_4f6fbe856662_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_4f6fbe856662_3.items ≠ [] ∧ (∀ x ∈ check_4f6fbe856662_3.items, e.item x = .yes) ∧
      relationFact check_4f6fbe856662_3 e = .yes :=
  recorded_iff check_4f6fbe856662_3 e
example : tests check_4f6fbe856662_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
