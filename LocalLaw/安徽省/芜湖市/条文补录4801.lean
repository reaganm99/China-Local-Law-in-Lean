import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第二十二条（节选）　对在建筑垃圾利用工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_307eb7b3cb39_22 : Rule :=
  ⟨"对", "在建筑垃圾利用工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_307eb7b3cb39_22 (e : Evidence) :
    review check_307eb7b3cb39_22 e = .both ↔ ready check_307eb7b3cb39_22 e :=
  ready_iff check_307eb7b3cb39_22 e
example : tests check_307eb7b3cb39_22 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
