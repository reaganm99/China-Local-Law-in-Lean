import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十八条（节选）　常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议对法规草案修改稿进行审议。
所列节点之后的承办核对
-/
def check_f3155e3327e6_38 : Rule :=
  ⟨"常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议对法规草案修改稿进行审议"⟩
theorem rule_f3155e3327e6_38 (e : Evidence) :
    review check_f3155e3327e6_38 e = .recorded ↔ e.scope check_f3155e3327e6_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f3155e3327e6_38 e = .yes ∧ e.office check_f3155e3327e6_38.handling = .yes ∧
      e.action check_f3155e3327e6_38.handling = .yes :=
  recorded_iff check_f3155e3327e6_38 e
example : tests check_f3155e3327e6_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十条（节选）　需要经常务委员会会议第三次审议的法规案，第三次审议时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议进行审议。
所列节点之后的承办核对
-/
def check_f3155e3327e6_40 : Rule :=
  ⟨"需要经常务委员会会议第三次审议的法规案，第三次审议时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议进行审议"⟩
theorem rule_f3155e3327e6_40 (e : Evidence) :
    review check_f3155e3327e6_40 e = .recorded ↔ e.scope check_f3155e3327e6_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f3155e3327e6_40 e = .yes ∧ e.office check_f3155e3327e6_40.handling = .yes ∧
      e.action check_f3155e3327e6_40.handling = .yes :=
  recorded_iff check_f3155e3327e6_40 e
example : tests check_f3155e3327e6_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
