import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第十条（节选）　对工业遗产保护与利用做出突出贡献的单位或者个人，由市、县级人民政府给予奖励。
奖励适用对象核对
-/
def check_0f896e9abd33_10 : Rule :=
  ⟨"对", "工业遗产保护与利用做出突出贡献的", true, true, "，由市、县级人民政府给予", .reward⟩
theorem rule_0f896e9abd33_10 (e : Evidence) :
    review check_0f896e9abd33_10 e = .reward ↔ ready check_0f896e9abd33_10 e :=
  ready_iff check_0f896e9abd33_10 e
example : tests check_0f896e9abd33_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
