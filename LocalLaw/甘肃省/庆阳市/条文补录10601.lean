import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的法规案在各代表团审议法规案的同时，由有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议。
所列场合的承办核对
-/
def check_ccda66aa0b63_21 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案在各代表团审议法规案的同时", .atOccasion, "有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议"⟩
theorem rule_ccda66aa0b63_21 (e : Evidence) :
    review check_ccda66aa0b63_21 e = .recorded ↔ e.scope check_ccda66aa0b63_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ccda66aa0b63_21 e = .yes ∧ e.office check_ccda66aa0b63_21.handling = .yes ∧
      e.action check_ccda66aa0b63_21.handling = .yes :=
  recorded_iff check_ccda66aa0b63_21 e
example : tests check_ccda66aa0b63_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

end LocalLaw.Supplement
