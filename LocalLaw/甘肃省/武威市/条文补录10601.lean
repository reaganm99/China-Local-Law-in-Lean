import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十六条（节选）　在各代表团审议法规案的同时，由有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议。
所列场合的承办核对
-/
def check_2655412843ea_26 : Rule :=
  ⟨"在各代表团审议法规案的同时", .atOccasion, "有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议"⟩
theorem rule_2655412843ea_26 (e : Evidence) :
    review check_2655412843ea_26 e = .recorded ↔ e.scope check_2655412843ea_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2655412843ea_26 e = .yes ∧ e.office check_2655412843ea_26.handling = .yes ∧
      e.action check_2655412843ea_26.handling = .yes :=
  recorded_iff check_2655412843ea_26 e
example : tests check_2655412843ea_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第五十八条（节选）　省人民代表大会常务委员会在批准决定中要求修改的，由市人民代表大会常务委员会法制工作机构在公布前修改，并向法规的制定和批准机关备案。
明示前提的承办核对
-/
def check_2655412843ea_58 : Rule :=
  ⟨"省人民代表大会常务委员会在批准决定中要求修改的", .ifCase, "市人民代表大会常务委员会法制工作机构在公布前修改，并向法规的制定和批准机关备案"⟩
theorem rule_2655412843ea_58 (e : Evidence) :
    review check_2655412843ea_58 e = .recorded ↔ e.scope check_2655412843ea_58.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2655412843ea_58 e = .yes ∧ e.office check_2655412843ea_58.handling = .yes ∧
      e.action check_2655412843ea_58.handling = .yes :=
  recorded_iff check_2655412843ea_58 e
example : tests check_2655412843ea_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
