import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十条（节选）　市、县（市、区）人民政府对在市容和环境卫生工作中作出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9747cfaed074_10 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在市容和环境卫生工作中作出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_9747cfaed074_10 (e : Evidence) :
    review check_9747cfaed074_10 e = .both ↔ ready check_9747cfaed074_10 e :=
  ready_iff check_9747cfaed074_10 e
example : tests check_9747cfaed074_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
