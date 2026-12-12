import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十三条（节选）　市和县、区人民政府应当对在生活垃圾分类工作中取得显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_31ab88d00845_13 : Rule :=
  ⟨"市和县、区人民政府应当对", "在生活垃圾分类工作中取得显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_31ab88d00845_13 (e : Evidence) :
    review check_31ab88d00845_13 e = .both ↔ ready check_31ab88d00845_13 e :=
  ready_iff check_31ab88d00845_13 e
example : tests check_31ab88d00845_13 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
