import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第八条（节选）　对在城市园林绿化工作中成绩显著的单位和个人，由市、县（市、区）人民政府按照有关规定给予表扬和奖励。
明列事项的承办核对
-/
def check_76e0923632b9_8 : Rule :=
  ⟨"对在城市园林绿化工作中成绩显著的单位和个人", .matter, "市、县（市、区）人民政府按照有关规定给予表扬和奖励"⟩
theorem rule_76e0923632b9_8 (e : Evidence) :
    review check_76e0923632b9_8 e = .recorded ↔ e.scope check_76e0923632b9_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_76e0923632b9_8 e = .yes ∧ e.office check_76e0923632b9_8.handling = .yes ∧
      e.action check_76e0923632b9_8.handling = .yes :=
  recorded_iff check_76e0923632b9_8 e
example : tests check_76e0923632b9_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十一条（节选）　所有人或者使用人委托他人管理维护的，由受委托人按照规定和约定承担安全主体责任。
明示前提的承办核对
-/
def check_9f4dbcbcf9e2_31 : Rule :=
  ⟨"所有人或者使用人委托他人管理维护的", .ifCase, "受委托人按照规定和约定承担安全主体责任"⟩
theorem rule_9f4dbcbcf9e2_31 (e : Evidence) :
    review check_9f4dbcbcf9e2_31 e = .recorded ↔ e.scope check_9f4dbcbcf9e2_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9f4dbcbcf9e2_31 e = .yes ∧ e.office check_9f4dbcbcf9e2_31.handling = .yes ∧
      e.action check_9f4dbcbcf9e2_31.handling = .yes :=
  recorded_iff check_9f4dbcbcf9e2_31 e
example : tests check_9f4dbcbcf9e2_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
