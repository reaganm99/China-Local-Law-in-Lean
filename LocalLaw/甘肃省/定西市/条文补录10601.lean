import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第二十三条（节选）　在各代表团审议法规案的同时，由市人民代表大会有关的专门委员会进行审议，向大会主席团提出书面审议意见，并印发会议。
所列场合的承办核对
-/
def check_fe4c05c628f2_23 : Rule :=
  ⟨"在各代表团审议法规案的同时", .atOccasion, "市人民代表大会有关的专门委员会进行审议，向大会主席团提出书面审议意见，并印发会议"⟩
theorem rule_fe4c05c628f2_23 (e : Evidence) :
    review check_fe4c05c628f2_23 e = .recorded ↔ e.scope check_fe4c05c628f2_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fe4c05c628f2_23 e = .yes ∧ e.office check_fe4c05c628f2_23.handling = .yes ∧
      e.action check_fe4c05c628f2_23.handling = .yes :=
  recorded_iff check_fe4c05c628f2_23 e
example : tests check_fe4c05c628f2_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第十六条（节选）　对其他不可移动红色资源的保护范围和建设控制地带，由批准的市、县（区）人民政府确定，并向社会公布。
明列事项的承办核对
-/
def check_36b7e20ad8e0_16 : Rule :=
  ⟨"对其他不可移动红色资源的保护范围和建设控制地带", .matter, "批准的市、县（区）人民政府确定，并向社会公布"⟩
theorem rule_36b7e20ad8e0_16 (e : Evidence) :
    review check_36b7e20ad8e0_16 e = .recorded ↔ e.scope check_36b7e20ad8e0_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_36b7e20ad8e0_16 e = .yes ∧ e.office check_36b7e20ad8e0_16.handling = .yes ∧
      e.action check_36b7e20ad8e0_16.handling = .yes :=
  recorded_iff check_36b7e20ad8e0_16 e
example : tests check_36b7e20ad8e0_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
