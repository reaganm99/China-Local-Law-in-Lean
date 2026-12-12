import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第二十四条（节选）　市、县（市、区）人民政府对在煤矸石污染环境防治工作、综合利用活动、生态保护补偿工作中做出显著成绩的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4ebd1e790f6a_24 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在煤矸石污染环境防治工作、综合利用活动、生态保护补偿工作中做出显著成绩的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_4ebd1e790f6a_24 (e : Evidence) :
    review check_4ebd1e790f6a_24 e = .listed ↔ ready check_4ebd1e790f6a_24 e :=
  ready_iff check_4ebd1e790f6a_24 e
example : tests check_4ebd1e790f6a_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
