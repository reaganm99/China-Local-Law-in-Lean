import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二十一条（节选）　养护管理责任不清或者有争议的绿地，由所在地区（县）人民政府确定养护管理责任人。
明列事项的承办核对
-/
def check_ac4ce39fa7fc_21 : Rule :=
  ⟨"养护管理责任不清或者有争议的绿地", .matter, "所在地区（县）人民政府确定养护管理责任人"⟩
theorem rule_ac4ce39fa7fc_21 (e : Evidence) :
    review check_ac4ce39fa7fc_21 e = .recorded ↔ e.scope check_ac4ce39fa7fc_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ac4ce39fa7fc_21 e = .yes ∧ e.office check_ac4ce39fa7fc_21.handling = .yes ∧
      e.action check_ac4ce39fa7fc_21.handling = .yes :=
  recorded_iff check_ac4ce39fa7fc_21 e
example : tests check_ac4ce39fa7fc_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
