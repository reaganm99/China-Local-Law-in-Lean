import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第十八条（节选）　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列事项的承办核对
-/
def check_8a2adb595eb6_18 : Rule :=
  ⟨"列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案", .matter, "有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_8a2adb595eb6_18 (e : Evidence) :
    review check_8a2adb595eb6_18 e = .recorded ↔ e.scope check_8a2adb595eb6_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8a2adb595eb6_18 e = .yes ∧ e.office check_8a2adb595eb6_18.handling = .yes ∧
      e.action check_8a2adb595eb6_18.handling = .yes :=
  recorded_iff check_8a2adb595eb6_18 e
example : tests check_8a2adb595eb6_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
