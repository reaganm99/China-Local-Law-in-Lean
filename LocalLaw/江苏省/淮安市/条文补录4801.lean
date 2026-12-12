import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第五条（节选）　对在永久性绿地保护工作中成绩显著的单位和个人，由市、县（区）人民政府按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9fdb08eda5ed_5 : Rule :=
  ⟨"对", "在永久性绿地保护工作中成绩显著的", true, true, "，由市、县（区）人民政府按照国家和省有关规定给予", .listed⟩
theorem rule_9fdb08eda5ed_5 (e : Evidence) :
    review check_9fdb08eda5ed_5 e = .listed ↔ ready check_9fdb08eda5ed_5 e :=
  ready_iff check_9fdb08eda5ed_5 e
example : tests check_9fdb08eda5ed_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
