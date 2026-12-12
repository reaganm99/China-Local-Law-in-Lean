import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第七条（节选）　各级人民政府或者爱国卫生运动委员会（以下简称爱卫会）对开展爱国卫生工作成绩显著的单位或者个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_56ab34e53f30_7 : Rule :=
  ⟨"各级人民政府或者爱国卫生运动委员会（以下简称爱卫会）对", "开展爱国卫生工作成绩显著的", true, true, "，应当给予", .either⟩
theorem rule_56ab34e53f30_7 (e : Evidence) :
    review check_56ab34e53f30_7 e = .either ↔ ready check_56ab34e53f30_7 e :=
  ready_iff check_56ab34e53f30_7 e
example : tests check_56ab34e53f30_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
