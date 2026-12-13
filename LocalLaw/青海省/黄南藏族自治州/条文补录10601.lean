import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十九条（节选）　立法规划和立法计划一般不作调整，确需调整的，由常务委员会法制工作委员会根据各专门委员会和有关方面的意见，提出调整方案，报请主任会议决定。
明示前提的承办核对
-/
def check_79f67560119f_19 : Rule :=
  ⟨"立法规划和立法计划一般不作调整，确需调整的", .ifCase, "常务委员会法制工作委员会根据各专门委员会和有关方面的意见，提出调整方案，报请主任会议决定"⟩
theorem rule_79f67560119f_19 (e : Evidence) :
    review check_79f67560119f_19 e = .recorded ↔ e.scope check_79f67560119f_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79f67560119f_19 e = .yes ∧ e.office check_79f67560119f_19.handling = .yes ∧
      e.action check_79f67560119f_19.handling = .yes :=
  recorded_iff check_79f67560119f_19 e
example : tests check_79f67560119f_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第二十五条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列事项的承办核对
-/
def check_79f67560119f_25 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案", .matter, "有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_79f67560119f_25 (e : Evidence) :
    review check_79f67560119f_25 e = .recorded ↔ e.scope check_79f67560119f_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79f67560119f_25 e = .yes ∧ e.office check_79f67560119f_25.handling = .yes ∧
      e.action check_79f67560119f_25.handling = .yes :=
  recorded_iff check_79f67560119f_25 e
example : tests check_79f67560119f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
