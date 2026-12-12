import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第七条（节选）　对革命遗址遗迹保护作出突出贡献的单位和个人，市、县（市、区）人民政府应当给予奖励。
奖励适用对象核对
-/
def check_4b8fcd4debff_7 : Rule :=
  ⟨"对", "革命遗址遗迹保护作出突出贡献的", true, true, "，市、县（市、区）人民政府应当给予", .reward⟩
theorem rule_4b8fcd4debff_7 (e : Evidence) :
    review check_4b8fcd4debff_7 e = .reward ↔ ready check_4b8fcd4debff_7 e :=
  ready_iff check_4b8fcd4debff_7 e
example : tests check_4b8fcd4debff_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
