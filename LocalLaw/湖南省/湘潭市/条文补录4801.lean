import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十条（节选）　对在历史建筑和历史文化街区保护中做出突出贡献的单位和个人，市、县(市、区)人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_082a4fa46c50_10 : Rule :=
  ⟨"对", "在历史建筑和历史文化街区保护中做出突出贡献的", true, true, "，市、县(市、区)人民政府应当给予", .both⟩
theorem rule_082a4fa46c50_10 (e : Evidence) :
    review check_082a4fa46c50_10 e = .both ↔ ready check_082a4fa46c50_10 e :=
  ready_iff check_082a4fa46c50_10 e
example : tests check_082a4fa46c50_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
