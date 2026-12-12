import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第九条（节选）　对在城市绿化工作中成绩显著的单位和个人，市、县（区）人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_025ff1eca78b_9 : Rule :=
  ⟨"对", "在城市绿化工作中成绩显著的", true, true, "，市、县（区）人民政府应当给予", .both⟩
theorem rule_025ff1eca78b_9 (e : Evidence) :
    review check_025ff1eca78b_9 e = .both ↔ ready check_025ff1eca78b_9 e :=
  ready_iff check_025ff1eca78b_9 e
example : tests check_025ff1eca78b_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
