import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十五条（节选）　立法规划和年度立法计划需要调整的，由常务委员会法制工作机构综合各方面意见，提出调整意见，提请主任会议决定，并报送省人民代表大会常务委员会法制工作机构。
明示前提的承办核对
-/
def check_b49fe23c210b_25 : Rule :=
  ⟨"立法规划和年度立法计划需要调整的", .ifCase, "常务委员会法制工作机构综合各方面意见，提出调整意见，提请主任会议决定，并报送省人民代表大会常务委员会法制工作机构"⟩
theorem rule_b49fe23c210b_25 (e : Evidence) :
    review check_b49fe23c210b_25 e = .recorded ↔ e.scope check_b49fe23c210b_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b49fe23c210b_25 e = .yes ∧ e.office check_b49fe23c210b_25.handling = .yes ∧
      e.action check_b49fe23c210b_25.handling = .yes :=
  recorded_iff check_b49fe23c210b_25 e
example : tests check_b49fe23c210b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十九条（节选）　保护管理责任不清或者有争议的城市绿地和树木，由所在县（市）、区城市绿化行政主管部门确定责任单位。
明列事项的承办核对
-/
def check_e84057daca7b_19 : Rule :=
  ⟨"保护管理责任不清或者有争议的城市绿地和树木", .matter, "所在县（市）、区城市绿化行政主管部门确定责任单位"⟩
theorem rule_e84057daca7b_19 (e : Evidence) :
    review check_e84057daca7b_19 e = .recorded ↔ e.scope check_e84057daca7b_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e84057daca7b_19 e = .yes ∧ e.office check_e84057daca7b_19.handling = .yes ∧
      e.action check_e84057daca7b_19.handling = .yes :=
  recorded_iff check_e84057daca7b_19 e
example : tests check_e84057daca7b_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
