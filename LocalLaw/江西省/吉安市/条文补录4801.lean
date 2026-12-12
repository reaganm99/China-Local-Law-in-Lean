import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第七条（节选）　对市容和环境卫生工作中做出显著成绩的单位和个人，由市容和环境卫生主管部门报请同级人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8c7b31f3f7b5_7 : Rule :=
  ⟨"对", "市容和环境卫生工作中做出显著成绩的", true, true, "，由市容和环境卫生主管部门报请同级人民政府给予", .both⟩
theorem rule_8c7b31f3f7b5_7 (e : Evidence) :
    review check_8c7b31f3f7b5_7 e = .both ↔ ready check_8c7b31f3f7b5_7 e :=
  ready_iff check_8c7b31f3f7b5_7 e
example : tests check_8c7b31f3f7b5_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
