import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第六条（节选）　对维护市政设施做出显著成绩的单位和个人，由市人民政府给予表彰奖励。
表彰奖励适用对象核对
-/
def check_8307063fe04e_6 : Rule :=
  ⟨"对", "维护市政设施做出显著成绩的", true, true, "，由市人民政府给予", .combined⟩
theorem rule_8307063fe04e_6 (e : Evidence) :
    review check_8307063fe04e_6 e = .combined ↔ ready check_8307063fe04e_6 e :=
  ready_iff check_8307063fe04e_6 e
example : tests check_8307063fe04e_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
