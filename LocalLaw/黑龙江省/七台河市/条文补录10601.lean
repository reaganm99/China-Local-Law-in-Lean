import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十条（节选）　对实行一次常务委员会会议审议的地方性法规案，由提案人向全体会议作说明，听取有关专门委员会提出的审议意见。
明列事项的承办核对
-/
def check_d623301e6458_60 : Rule :=
  ⟨"对实行一次常务委员会会议审议的地方性法规案", .matter, "提案人向全体会议作说明，听取有关专门委员会提出的审议意见"⟩
theorem rule_d623301e6458_60 (e : Evidence) :
    review check_d623301e6458_60 e = .recorded ↔ e.scope check_d623301e6458_60.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d623301e6458_60 e = .yes ∧ e.office check_d623301e6458_60.handling = .yes ∧
      e.action check_d623301e6458_60.handling = .yes :=
  recorded_iff check_d623301e6458_60 e
example : tests check_d623301e6458_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
