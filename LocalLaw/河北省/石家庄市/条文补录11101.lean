import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十七条（节选）　办理政务服务事项应当实行当场办结、一次办结、限时办结。
并列措施记录核对
-/
def check_cc0a9c3d7703_27 : Rule :=
  ⟨"办理政务服务事项应当实行当场办结、一次办结、限时办结。", ["当场办结", "一次办结", "限时办结"], .series⟩
theorem rule_cc0a9c3d7703_27 (e : Evidence) :
    review check_cc0a9c3d7703_27 e = .recorded ↔ e.scope check_cc0a9c3d7703_27.passage = .yes ∧ e.sameCase = .yes ∧
      check_cc0a9c3d7703_27.items ≠ [] ∧ (∀ x ∈ check_cc0a9c3d7703_27.items, e.item x = .yes) ∧
      relationFact check_cc0a9c3d7703_27 e = .yes :=
  recorded_iff check_cc0a9c3d7703_27 e
example : tests check_cc0a9c3d7703_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
