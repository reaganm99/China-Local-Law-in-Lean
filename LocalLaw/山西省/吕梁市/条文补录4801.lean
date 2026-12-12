import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第八条（节选）　5.对扬尘污染防治做出显著成绩的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_c3575f281dbf_8 : Rule :=
  ⟨"5.对", "扬尘污染防治做出显著成绩的", true, true, "给予", .combined⟩
theorem rule_c3575f281dbf_8 (e : Evidence) :
    review check_c3575f281dbf_8 e = .combined ↔ ready check_c3575f281dbf_8 e :=
  ready_iff check_c3575f281dbf_8 e
example : tests check_c3575f281dbf_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
