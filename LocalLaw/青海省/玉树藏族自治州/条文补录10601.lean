import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二十二条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列事项的承办核对
-/
def check_210033aa5c82_22 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案", .matter, "有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_210033aa5c82_22 (e : Evidence) :
    review check_210033aa5c82_22 e = .recorded ↔ e.scope check_210033aa5c82_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_210033aa5c82_22 e = .yes ∧ e.office check_210033aa5c82_22.handling = .yes ∧
      e.action check_210033aa5c82_22.handling = .yes :=
  recorded_iff check_210033aa5c82_22 e
example : tests check_210033aa5c82_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
