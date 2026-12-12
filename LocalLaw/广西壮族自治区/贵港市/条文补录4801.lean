import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十条（节选）　对古码头保护有突出贡献的单位和个人，由市、县（市、区）人民政府按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_1956de628438_10 : Rule :=
  ⟨"对", "古码头保护有突出贡献的", true, true, "，由市、县（市、区）人民政府按照有关规定给予", .listed⟩
theorem rule_1956de628438_10 (e : Evidence) :
    review check_1956de628438_10 e = .listed ↔ ready check_1956de628438_10 e :=
  ready_iff check_1956de628438_10 e
example : tests check_1956de628438_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
