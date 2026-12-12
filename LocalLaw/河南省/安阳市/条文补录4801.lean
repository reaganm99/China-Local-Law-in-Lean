import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第八条（节选）　建立健全奖惩机制，接受社会公众监督，对在政务服务工作中做出显著成绩的单位和个人，根据有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d835a1b409e5_8 : Rule :=
  ⟨"建立健全奖惩机制，接受社会公众监督，对", "在政务服务工作中做出显著成绩的", true, true, "，根据有关规定给予", .both⟩
theorem rule_d835a1b409e5_8 (e : Evidence) :
    review check_d835a1b409e5_8 e = .both ↔ ready check_d835a1b409e5_8 e :=
  ready_iff check_d835a1b409e5_8 e
example : tests check_d835a1b409e5_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
