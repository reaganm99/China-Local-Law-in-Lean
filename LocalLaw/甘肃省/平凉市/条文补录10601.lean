import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十七条（节选）　日常养护责任人不明确或者有异议的，由古树名木所在地县（市、区）古树名木行政主管部门确定。
明示前提的承办核对
-/
def check_a498fa4a2b5b_17 : Rule :=
  ⟨"日常养护责任人不明确或者有异议的", .ifCase, "古树名木所在地县（市、区）古树名木行政主管部门确定"⟩
theorem rule_a498fa4a2b5b_17 (e : Evidence) :
    review check_a498fa4a2b5b_17 e = .recorded ↔ e.scope check_a498fa4a2b5b_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a498fa4a2b5b_17 e = .yes ∧ e.office check_a498fa4a2b5b_17.handling = .yes ∧
      e.action check_a498fa4a2b5b_17.handling = .yes :=
  recorded_iff check_a498fa4a2b5b_17 e
example : tests check_a498fa4a2b5b_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
