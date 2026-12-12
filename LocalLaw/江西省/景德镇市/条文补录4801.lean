import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第八条（节选）　对在城市山体保护工作中作出突出贡献或者显著成绩的单位和个人，按照有关规定予以奖励。
奖励适用对象核对
-/
def check_01a0ac92ed24_8 : Rule :=
  ⟨"对", "在城市山体保护工作中作出突出贡献或者显著成绩的", true, true, "，按照有关规定予以", .reward⟩
theorem rule_01a0ac92ed24_8 (e : Evidence) :
    review check_01a0ac92ed24_8 e = .reward ↔ ready check_01a0ac92ed24_8 e :=
  ready_iff check_01a0ac92ed24_8 e
example : tests check_01a0ac92ed24_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
