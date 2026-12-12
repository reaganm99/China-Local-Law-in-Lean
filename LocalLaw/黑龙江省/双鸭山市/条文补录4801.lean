import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十四条（节选）　市、县（区）人民政府对在煤矸石污染环境防治和综合利用活动中做出突出成绩的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b9de4df9ca9e_24 : Rule :=
  ⟨"市、县（区）人民政府对", "在煤矸石污染环境防治和综合利用活动中做出突出成绩的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_b9de4df9ca9e_24 (e : Evidence) :
    review check_b9de4df9ca9e_24 e = .listed ↔ ready check_b9de4df9ca9e_24 e :=
  ready_iff check_b9de4df9ca9e_24 e
example : tests check_b9de4df9ca9e_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
