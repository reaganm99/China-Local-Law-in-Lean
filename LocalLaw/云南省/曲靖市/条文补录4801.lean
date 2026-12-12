import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第九条（节选）　曲靖市、会泽县人民政府应当对在名城保护工作中做出突出贡献的单位和个人予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0fee583408cd_9 : Rule :=
  ⟨"曲靖市、会泽县人民政府应当对", "在名城保护工作中做出突出贡献的", true, true, "予以", .listed⟩
theorem rule_0fee583408cd_9 (e : Evidence) :
    review check_0fee583408cd_9 e = .listed ↔ ready check_0fee583408cd_9 e :=
  ready_iff check_0fee583408cd_9 e
example : tests check_0fee583408cd_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
