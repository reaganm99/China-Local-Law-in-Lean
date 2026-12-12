import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第十条（节选）　市、卫河流域县级人民政府应当对在卫河保护工作中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_83843349cb10_10 : Rule :=
  ⟨"市、卫河流域县级人民政府应当对", "在卫河保护工作中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_83843349cb10_10 (e : Evidence) :
    review check_83843349cb10_10 e = .both ↔ ready check_83843349cb10_10 e :=
  ready_iff check_83843349cb10_10 e
example : tests check_83843349cb10_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第八条（节选）　对在城市绿化工作中成绩显著的单位和个人，市、县（市、区）人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bb090d543ca6_8 : Rule :=
  ⟨"对", "在城市绿化工作中成绩显著的", true, true, "，市、县（市、区）人民政府应当给予", .both⟩
theorem rule_bb090d543ca6_8 (e : Evidence) :
    review check_bb090d543ca6_8 e = .both ↔ ready check_bb090d543ca6_8 e :=
  ready_iff check_bb090d543ca6_8 e
example : tests check_bb090d543ca6_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
