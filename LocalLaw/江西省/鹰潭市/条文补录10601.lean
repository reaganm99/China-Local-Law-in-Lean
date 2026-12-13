import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十一条（节选）　立法规划项目库和年度立法计划在实施中需要根据实际情况进行调整的，由常务委员会法制工作机构根据市人民代表大会专门委员会、常务委员会工作机构和有关方面的意见建议，提出意见，报请常务委员会主任会议通过。
明示前提的承办核对
-/
def check_ac889c8e4b5b_11 : Rule :=
  ⟨"立法规划项目库和年度立法计划在实施中需要根据实际情况进行调整的", .ifCase, "常务委员会法制工作机构根据市人民代表大会专门委员会、常务委员会工作机构和有关方面的意见建议，提出意见，报请常务委员会主任会议通过"⟩
theorem rule_ac889c8e4b5b_11 (e : Evidence) :
    review check_ac889c8e4b5b_11 e = .recorded ↔ e.scope check_ac889c8e4b5b_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ac889c8e4b5b_11 e = .yes ∧ e.office check_ac889c8e4b5b_11.handling = .yes ∧
      e.action check_ac889c8e4b5b_11.handling = .yes :=
  recorded_iff check_ac889c8e4b5b_11 e
example : tests check_ac889c8e4b5b_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
