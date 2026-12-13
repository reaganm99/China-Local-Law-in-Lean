import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十条（节选）　本市对在市容环境卫生管理工作中作出显著成绩的单位和个人给予表彰。
表彰适用对象核对
-/
def check_c1b654bc03ab_10 : Rule :=
  ⟨"本市对", "在市容环境卫生管理工作中作出显著成绩的", true, true, "给予", .praise⟩
theorem rule_c1b654bc03ab_10 (e : Evidence) :
    review check_c1b654bc03ab_10 e = .praise ↔ ready check_c1b654bc03ab_10 e :=
  ready_iff check_c1b654bc03ab_10 e
example : tests check_c1b654bc03ab_10 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
