import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第八条（节选）　对在生态文明建设工作中做出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d8d4949f1a9a_8 : Rule :=
  ⟨"对", "在生态文明建设工作中做出突出贡献的", true, true, "，按照国家和自治区有关规定给予", .listed⟩
theorem rule_d8d4949f1a9a_8 (e : Evidence) :
    review check_d8d4949f1a9a_8 e = .listed ↔ ready check_d8d4949f1a9a_8 e :=
  ready_iff check_d8d4949f1a9a_8 e
example : tests check_d8d4949f1a9a_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第五条（节选）　对在粮食安全保障工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_81ffe1dcd294_5 : Rule :=
  ⟨"对", "在粮食安全保障工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_81ffe1dcd294_5 (e : Evidence) :
    review check_81ffe1dcd294_5 e = .listed ↔ ready check_81ffe1dcd294_5 e :=
  ready_iff check_81ffe1dcd294_5 e
example : tests check_81ffe1dcd294_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
