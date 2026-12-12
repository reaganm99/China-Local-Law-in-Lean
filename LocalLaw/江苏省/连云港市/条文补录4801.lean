import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第九条（节选）　对在东海水晶产业发展中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8bf48785989b_9 : Rule :=
  ⟨"对", "在东海水晶产业发展中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_8bf48785989b_9 (e : Evidence) :
    review check_8bf48785989b_9 e = .listed ↔ ready check_8bf48785989b_9 e :=
  ready_iff check_8bf48785989b_9 e
example : tests check_8bf48785989b_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第六条（节选）　对在河长制工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_57a5cf561ff8_6 : Rule :=
  ⟨"对", "在河长制工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_57a5cf561ff8_6 (e : Evidence) :
    review check_57a5cf561ff8_6 e = .listed ↔ ready check_57a5cf561ff8_6 e :=
  ready_iff check_57a5cf561ff8_6 e
example : tests check_57a5cf561ff8_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第九条（节选）　对在生活垃圾分类管理工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_27144837d422_9 : Rule :=
  ⟨"对", "在生活垃圾分类管理工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_27144837d422_9 (e : Evidence) :
    review check_27144837d422_9 e = .listed ↔ ready check_27144837d422_9 e :=
  ready_iff check_27144837d422_9 e
example : tests check_27144837d422_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
