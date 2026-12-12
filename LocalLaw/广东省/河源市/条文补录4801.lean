import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十一条（节选）　对在革命旧址的保护工作中做出突出成绩和重要贡献的单位或者个人，市、县（区）人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_3639ae57cd04_11 : Rule :=
  ⟨"对", "在革命旧址的保护工作中做出突出成绩和重要贡献的", true, true, "，市、县（区）人民政府应当给予", .both⟩
theorem rule_3639ae57cd04_11 (e : Evidence) :
    review check_3639ae57cd04_11 e = .both ↔ ready check_3639ae57cd04_11 e :=
  ready_iff check_3639ae57cd04_11 e
example : tests check_3639ae57cd04_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
