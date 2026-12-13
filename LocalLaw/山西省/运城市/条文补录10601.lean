import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十三条（节选）　常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议对法规草案修改稿进行审议。
所列节点之后的承办核对
-/
def check_5da7cfe53458_43 : Rule :=
  ⟨"常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议对法规草案修改稿进行审议"⟩
theorem rule_5da7cfe53458_43 (e : Evidence) :
    review check_5da7cfe53458_43 e = .recorded ↔ e.scope check_5da7cfe53458_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5da7cfe53458_43 e = .yes ∧ e.office check_5da7cfe53458_43.handling = .yes ∧
      e.action check_5da7cfe53458_43.handling = .yes :=
  recorded_iff check_5da7cfe53458_43 e
example : tests check_5da7cfe53458_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十五条（节选）　需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议进行审议。
所列节点之后的承办核对
-/
def check_5da7cfe53458_45 : Rule :=
  ⟨"需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议进行审议"⟩
theorem rule_5da7cfe53458_45 (e : Evidence) :
    review check_5da7cfe53458_45 e = .recorded ↔ e.scope check_5da7cfe53458_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5da7cfe53458_45 e = .yes ∧ e.office check_5da7cfe53458_45.handling = .yes ∧
      e.action check_5da7cfe53458_45.handling = .yes :=
  recorded_iff check_5da7cfe53458_45 e
example : tests check_5da7cfe53458_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
