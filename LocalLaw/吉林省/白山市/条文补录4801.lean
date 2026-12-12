import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第七条（节选）　对在杨靖宇将军殉国地保护中做出突出贡献的单位或者个人，依照国家、省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a37af1cb31b6_7 : Rule :=
  ⟨"对", "在杨靖宇将军殉国地保护中做出突出贡献的", true, true, "，依照国家、省有关规定给予", .both⟩
theorem rule_a37af1cb31b6_7 (e : Evidence) :
    review check_a37af1cb31b6_7 e = .both ↔ ready check_a37af1cb31b6_7 e :=
  ready_iff check_a37af1cb31b6_7 e
example : tests check_a37af1cb31b6_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
