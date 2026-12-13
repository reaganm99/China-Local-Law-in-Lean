import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第八条（节选）　县级以上人民政府对在养老服务中作出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_89febef5e369_8 : Rule :=
  ⟨"县级以上人民政府对", "在养老服务中作出显著成绩的", true, true, "给予", .both⟩
theorem rule_89febef5e369_8 (e : Evidence) :
    review check_89febef5e369_8 e = .both ↔ ready check_89febef5e369_8 e :=
  ready_iff check_89febef5e369_8 e
example : tests check_89febef5e369_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
