import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十二条（节选）　立法计划项目需要变更调整的，由常务委员会法制工作机构综合各方面意见，提请主任会议决定。
明示前提的承办核对
-/
def check_51f6c3c38542_22 : Rule :=
  ⟨"立法计划项目需要变更调整的", .ifCase, "常务委员会法制工作机构综合各方面意见，提请主任会议决定"⟩
theorem rule_51f6c3c38542_22 (e : Evidence) :
    review check_51f6c3c38542_22 e = .recorded ↔ e.scope check_51f6c3c38542_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_51f6c3c38542_22 e = .yes ∧ e.office check_51f6c3c38542_22.handling = .yes ∧
      e.action check_51f6c3c38542_22.handling = .yes :=
  recorded_iff check_51f6c3c38542_22 e
example : tests check_51f6c3c38542_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
