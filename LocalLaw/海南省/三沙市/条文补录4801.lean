import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第八条（节选）　市人民政府对保护、改善海洋环境作出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_461eca087b79_8 : Rule :=
  ⟨"市人民政府对", "保护、改善海洋环境作出突出贡献的", true, true, "给予", .both⟩
theorem rule_461eca087b79_8 (e : Evidence) :
    review check_461eca087b79_8 e = .both ↔ ready check_461eca087b79_8 e :=
  ready_iff check_461eca087b79_8 e
example : tests check_461eca087b79_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
