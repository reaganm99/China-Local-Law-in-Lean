import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第十七条（节选）　在各代表团审议地方性法规案的同时，由有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议。
所列场合的承办核对
-/
def check_212ad163d4c3_17 : Rule :=
  ⟨"在各代表团审议地方性法规案的同时", .atOccasion, "有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议"⟩
theorem rule_212ad163d4c3_17 (e : Evidence) :
    review check_212ad163d4c3_17 e = .recorded ↔ e.scope check_212ad163d4c3_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_212ad163d4c3_17 e = .yes ∧ e.office check_212ad163d4c3_17.handling = .yes ∧
      e.action check_212ad163d4c3_17.handling = .yes :=
  recorded_iff check_212ad163d4c3_17 e
example : tests check_212ad163d4c3_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

end LocalLaw.Supplement
