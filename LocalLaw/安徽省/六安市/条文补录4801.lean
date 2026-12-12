import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第六条（节选）　对在城市管理行政执法活动中取得显著成绩的单位和个人，市、县（区）人民政府以及有关部门可以按照规定予以奖励。
奖励适用对象核对
-/
def check_dd412df72c76_6 : Rule :=
  ⟨"对", "在城市管理行政执法活动中取得显著成绩的", true, true, "，市、县（区）人民政府以及有关部门可以按照规定予以", .reward⟩
theorem rule_dd412df72c76_6 (e : Evidence) :
    review check_dd412df72c76_6 e = .reward ↔ ready check_dd412df72c76_6 e :=
  ready_iff check_dd412df72c76_6 e
example : tests check_dd412df72c76_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第九条（节选）　对在革命遗址遗迹保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_11cf1ac2f1c6_9 : Rule :=
  ⟨"对", "在革命遗址遗迹保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_11cf1ac2f1c6_9 (e : Evidence) :
    review check_11cf1ac2f1c6_9 e = .listed ↔ ready check_11cf1ac2f1c6_9 e :=
  ready_iff check_11cf1ac2f1c6_9 e
example : tests check_11cf1ac2f1c6_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
