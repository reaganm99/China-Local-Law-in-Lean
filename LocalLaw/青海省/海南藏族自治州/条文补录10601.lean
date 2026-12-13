import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第二十五条（节选）　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列事项的承办核对
-/
def check_ce90999cf0a1_25 : Rule :=
  ⟨"列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案", .matter, "有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_ce90999cf0a1_25 (e : Evidence) :
    review check_ce90999cf0a1_25 e = .recorded ↔ e.scope check_ce90999cf0a1_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ce90999cf0a1_25 e = .yes ∧ e.office check_ce90999cf0a1_25.handling = .yes ∧
      e.action check_ce90999cf0a1_25.handling = .yes :=
  recorded_iff check_ce90999cf0a1_25 e
example : tests check_ce90999cf0a1_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十七条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果报告和修改情况及主要问题的汇报，由分组会议对地方性法规草案修改稿的重点、难点及分歧意见进行审议。
明列事项的承办核对
-/
def check_ce90999cf0a1_37 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果报告和修改情况及主要问题的汇报", .matter, "分组会议对地方性法规草案修改稿的重点、难点及分歧意见进行审议"⟩
theorem rule_ce90999cf0a1_37 (e : Evidence) :
    review check_ce90999cf0a1_37 e = .recorded ↔ e.scope check_ce90999cf0a1_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ce90999cf0a1_37 e = .yes ∧ e.office check_ce90999cf0a1_37.handling = .yes ∧
      e.action check_ce90999cf0a1_37.handling = .yes :=
  recorded_iff check_ce90999cf0a1_37 e
example : tests check_ce90999cf0a1_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
