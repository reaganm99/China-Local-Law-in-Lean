import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十条（节选）　市、县（市、区）人民政府对在城市绿化建设、养护、管理和科研等工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bd3a2edd12a5_10 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在城市绿化建设、养护、管理和科研等工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_bd3a2edd12a5_10 (e : Evidence) :
    review check_bd3a2edd12a5_10 e = .both ↔ ready check_bd3a2edd12a5_10 e :=
  ready_iff check_bd3a2edd12a5_10 e
example : tests check_bd3a2edd12a5_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
