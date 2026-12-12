import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十三条（节选）　对在畜禽养殖污染防治工作中做出突出贡献的单位和个人，按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_7429da386683_13 : Rule :=
  ⟨"对", "在畜禽养殖污染防治工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .reward⟩
theorem rule_7429da386683_13 (e : Evidence) :
    review check_7429da386683_13 e = .reward ↔ ready check_7429da386683_13 e :=
  ready_iff check_7429da386683_13 e
example : tests check_7429da386683_13 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
