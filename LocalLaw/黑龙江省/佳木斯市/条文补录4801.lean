import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第八条（节选）　对红色文化资源保护利用方面做出突出贡献的单位和个人，由市、县（市、区）人民政府给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_1215724c5a0a_8 : Rule :=
  ⟨"对", "红色文化资源保护利用方面做出突出贡献的", true, true, "，由市、县（市、区）人民政府给予", .either⟩
theorem rule_1215724c5a0a_8 (e : Evidence) :
    review check_1215724c5a0a_8 e = .either ↔ ready check_1215724c5a0a_8 e :=
  ready_iff check_1215724c5a0a_8 e
example : tests check_1215724c5a0a_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
