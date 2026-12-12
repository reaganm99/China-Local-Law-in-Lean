import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第八条（节选）　市、县（区）人民政府对在城市供水和节约用水工作中做出显著成绩的单位和个人，根据国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f00cbfab531b_8 : Rule :=
  ⟨"市、县（区）人民政府对", "在城市供水和节约用水工作中做出显著成绩的", true, true, "，根据国家和省有关规定给予", .both⟩
theorem rule_f00cbfab531b_8 (e : Evidence) :
    review check_f00cbfab531b_8 e = .both ↔ ready check_f00cbfab531b_8 e :=
  ready_iff check_f00cbfab531b_8 e
example : tests check_f00cbfab531b_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
