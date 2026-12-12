import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十四条（节选）　对在柳州螺蛳粉产业发展工作中做出突出贡献的单位和个人，市、县（区）人民政府按照有关规定给予奖励。
奖励适用对象核对
-/
def check_5515cb2c5de3_14 : Rule :=
  ⟨"对", "在柳州螺蛳粉产业发展工作中做出突出贡献的", true, true, "，市、县（区）人民政府按照有关规定给予", .reward⟩
theorem rule_5515cb2c5de3_14 (e : Evidence) :
    review check_5515cb2c5de3_14 e = .reward ↔ ready check_5515cb2c5de3_14 e :=
  ready_iff check_5515cb2c5de3_14 e
example : tests check_5515cb2c5de3_14 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
